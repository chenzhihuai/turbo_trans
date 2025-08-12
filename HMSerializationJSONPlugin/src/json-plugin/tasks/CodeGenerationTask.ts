import { HvigorLogger } from '@ohos/hvigor'
import { AbstractTask, ITargetContext } from '../../framework'
import { TaskConstants } from '../constants/TaskConstants'
import fs from 'fs'
import path from 'path'
import { Project, QuoteKind, Scope } from 'ts-morph'

type PropertyInfo = {
  name: string
  kind: 'string' | 'number' | 'boolean' | 'array' | 'object' | 'unknown'
  isOptional: boolean
}

type AnalysisResult = {
  classNames: string
  requiredNames: string[]
  transientNames: string[]
  serialNameMap: Map<string, string>
  sourceFilePathAbs: string
  properties: PropertyInfo[]
}

/**
 * 代码生成任务
 * 负责内容：
 *  1. 生成序列化代码
 *  2. 生成反序列化代码
 */
export class CodeGenerationTask extends AbstractTask {
  readonly taskName: string = TaskConstants.CODE_GENERATION_TASK
  readonly dependencies: string[] = [TaskConstants.CODE_ANALYSIS_TASK]
  readonly postDependencies: string[] = [TaskConstants.PRE_BUILD_TASK]
  run(context: ITargetContext): void {
    const analysisResults = context.getTaskData<Map<string, AnalysisResult>>('analysisResults')
    if (!analysisResults || analysisResults.size === 0) {
      HvigorLogger.getLogger().info('No analysis results found, skip code generation')
      return
    }

    // 创建一个独立的 ts-morph Project 用于生成
    const project = new Project()
    project.manipulationSettings.set({ quoteKind: QuoteKind.Single })

    // 按源文件分组，保持输出与源文件一一对应（仅根目录切到 src/genetated）
    const bySource = new Map<string, AnalysisResult[]>()
    for (const [, result] of analysisResults) {
      const arr = bySource.get(result.sourceFilePathAbs) ?? []
      arr.push(result)
      bySource.set(result.sourceFilePathAbs, arr)
    }

    for (const [sourceAbs, results] of bySource) {
      this.generateForSourceFile(project, sourceAbs, results, context)
    }

    // 保存所有生成文件
    project.saveSync()
  }

  private encoderMethodFor(kind: PropertyInfo['kind']): { encode: string; decode: string } {
    switch (kind) {
      case 'string':
        return { encode: 'encodeString', decode: 'decodeString' }
      case 'number':
        return { encode: 'encodeNumber', decode: 'decodeNumber' }
      case 'boolean':
        return { encode: 'encodeBoolean', decode: 'decodeBoolean' }
      default:
        return { encode: 'encodeAny', decode: 'decodeAny' }
    }
  }

  private ensureDirExists(dirPath: string) {
    if (!fs.existsSync(dirPath)) {
      fs.mkdirSync(dirPath, { recursive: true })
    }
  }

  private generateForSourceFile(project: Project, sourceFileAbs: string, results: AnalysisResult[], context: ITargetContext): void {
    // 输出文件路径与源文件完全一致（仅根目录替换为 src/genetated）
    const outAbsPath = context.mapToGeneratedPath(sourceFileAbs)
    const dirAbs = path.dirname(outAbsPath)
    this.ensureDirExists(dirAbs)

    const sf = project.createSourceFile(outAbsPath, '', { overwrite: true })

    // 运行时导入（根据实际模块调整）
    sf.addImportDeclaration({
      moduleSpecifier: '@hadss/hmserialization-json',
      namedImports: ['Encoder', 'Decoder', 'Serializer', 'SerializerFactory', 'HMJSONHelper']
    })

    // 从原始源文件导入所有类
    const relToSource = path.relative(dirAbs, sourceFileAbs)
    const noExt = relToSource.replace(/\.[^.]+$/, '')
    const normalized = noExt.split(path.sep).join('/')
    const moduleSpecifier = normalized.startsWith('.') || normalized.startsWith('..') ? normalized : `./${normalized}`
    sf.addImportDeclaration({
      moduleSpecifier,
      namedImports: results.map(r => r.classNames)
    })

    // 为该源文件中的每个类生成 Serializer / Factory 与注册语句
    for (const result of results) {
      const className = result.classNames

      const serializerClass = sf.addClass({
        name: `${className}Serializer`,
        isExported: true,
        implements: [`Serializer<${className}>`]
      })

      serializerClass.addMethod({
        name: 'serialize',
        parameters: [
          { name: 'encoder', type: 'Encoder' },
          { name: 'value', type: className }
        ],
        returnType: 'void',
        scope: Scope.Public,
        statements: writer => {
          writer.writeLine('const objectEncoder = encoder.beginObject();')
          for (const prop of result.properties) {
            if (result.transientNames.includes(prop.name)) continue
            const { encode } = this.encoderMethodFor(prop.kind)
            const finalKey = result.serialNameMap.get(prop.name) ?? prop.name
            writer.writeLine(`objectEncoder.${encode}('${finalKey}', value.${prop.name});`)
          }
          writer.writeLine('objectEncoder.endObject();')
        }
      })

      serializerClass.addMethod({
        name: 'deserialize',
        parameters: [{ name: 'decoder', type: 'Decoder' }],
        returnType: className,
        scope: Scope.Public,
        statements: writer => {
          writer.writeLine('const objectDecoder = decoder.decodeObject();')
          writer.writeLine("if (!objectDecoder) { throw new Error('decodeObject() returned null'); }")

          for (const prop of result.properties) {
            if (result.transientNames.includes(prop.name)) continue
            const { decode } = this.encoderMethodFor(prop.kind)
            const finalKey = result.serialNameMap.get(prop.name) ?? prop.name
            writer.writeLine(`const ${prop.name} = objectDecoder.${decode}('${finalKey}');`)
            if (result.requiredNames.includes(prop.name)) {
              writer.writeLine(`if (${prop.name} === undefined) { throw new Error('Missing required: ${finalKey}'); }`)
            }
          }

          // 避免构造器签名不匹配：基于原型创建实例
          writer.writeLine(`const obj = Object.create(${className}.prototype) as ${className};`)
          for (const prop of result.properties) {
            if (result.transientNames.includes(prop.name)) continue
            writer.writeLine(`obj.${prop.name} = ${prop.name} as any;`)
          }
          writer.writeLine('return obj;')
        }
      })

      // Factory class
      sf.addClass({
        name: `${className}SerializerFactory`,
        isExported: true,
        implements: [`SerializerFactory<${className}>`],
        methods: [{
          name: 'getSerializer',
          parameters: [{ name: '...genericSerializers', type: 'Serializer<object>[]' }],
          returnType: `Serializer<${className}>`,
          statements: [`return new ${className}Serializer();`]
        }]
      })

      // 注册
      sf.addStatements([
        `HMJSONHelper.serializerFactoryMap.set(${className}, new ${className}SerializerFactory());`
      ])
    }
  }
}
