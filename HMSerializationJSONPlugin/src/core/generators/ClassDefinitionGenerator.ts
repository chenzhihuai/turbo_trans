/**
 * ClassDefinitionGenerator.ts - 类定义生成器
 *
 * 负责生成去除注解的原始类定义
 * 包含属性声明、构造函数和IHMSerializable接口方法
 *
 * @version 1.0.0
 * @since 2025-08-28
 */

import { ICodeGenerator } from '../interfaces/ICodeGenerator'
import { EnhancedAnalysisResult, EnhancedPropertyInfo, GenerationContext } from '../types'
import { SerializableMethodGenerator } from './SerializableMethodGenerator'
import { CodeGenerationUtils, Logger } from '../utils'

/**
 * 类定义生成器
 *
 * 专门负责生成去除注解的原始类定义代码
 * 处理泛型类、构造函数、属性默认值等复杂场景
 *
 * 核心职责：
 * 1. 生成去除序列化注解的类定义
 * 2. 处理@Transient字段的默认值
 * 3. 保留原始构造函数签名
 * 4. 生成IHMSerializable接口方法
 * 5. 支持泛型类定义
 *
 * 设计特点：
 * - 单一职责：只负责类定义生成
 * - 无状态：可以安全地复用同一实例
 * - 完整性：生成的类定义包含所有必要信息
 */
export class ClassDefinitionGenerator implements ICodeGenerator {
  private readonly serializableMethodGenerator: SerializableMethodGenerator

  constructor() {
    this.serializableMethodGenerator = new SerializableMethodGenerator()
  }

  /**
   * 判断是否可以处理指定的分析结果
   * 
   * 类定义生成器对所有@Serializable类都适用
   *
   * @param result 分析结果
   * @returns 始终返回true，所有类都需要类定义
   */
  canHandle(result: EnhancedAnalysisResult): boolean {
    return true // 所有@Serializable类都需要类定义
  }

  /**
   * 生成类定义代码
   *
   * @param sourceFile ts-morph源文件对象
   * @param result 分析结果
   * @param context 生成上下文
   */
  generate(sourceFile: any, result: EnhancedAnalysisResult, context: GenerationContext): void {
    const className = result.classNames
    Logger.debug(`正在生成类定义：${className}`)

    const classCode = this.buildClassDefinition(result)
    sourceFile.insertText(sourceFile.getFullText().length, '\n' + classCode + '\n')
  }

  /**
   * 构建去除注解的类定义代码
   *
   * @param result 分析结果
   * @returns 类定义代码
   */
  private buildClassDefinition(result: EnhancedAnalysisResult): string {
    const className = result.classNames
    const properties = result.properties

    // 检查是否是泛型类并提取泛型参数
    const isGenericClass = this.isGenericClass(result)
    const genericParams = isGenericClass ? this.extractGenericParameters(properties) : []
    const genericParamString = genericParams.length > 0 ? `<${genericParams.join(', ')}>` : ''

    // 构建属性声明（去除注解，@Transient字段保留但需要默认值）
    const propertyDeclarations = this.generatePropertyDeclarations(properties, result)

    // 构建构造函数（如果原始类有构造函数）
    const constructorCode = this.generateConstructor(result)

    // 生成IHMSerializable接口方法
    const serializableMethods = this.serializableMethodGenerator.generateAllMethods(result)

    return `/**
 * AUTO-GENERATED CLASS DEFINITION - DO NOT MODIFY MANUALLY.
 * 原始类的去注解版本，用于序列化器类型引用
 */
export class ${className}${genericParamString} implements IHMSerializable {
${propertyDeclarations}${constructorCode}${serializableMethods}
}`
  }

  /**
   * 生成属性声明
   *
   * 处理属性的默认值，特别是@Transient字段必须有默认值
   *
   * @param properties 属性列表
   * @param result 分析结果
   * @returns 属性声明代码
   */
  private generatePropertyDeclarations(properties: EnhancedPropertyInfo[], result: EnhancedAnalysisResult): string {
    return properties
      .map(prop => {
        let declaration = `  ${prop.name}: ${prop.tsTypeText}`

        // 如果有默认值，添加默认值
        if (prop.hasDefaultValue && prop.defaultValue !== undefined) {
          declaration += ` = ${prop.defaultValue}`
        } else if (prop.isTransient) {
          // @Transient字段必须有默认值
          declaration += ` = ${CodeGenerationUtils.getDefaultValueForType(prop.tsTypeText)}`
        }

        return declaration + ';'
      })
      .join('\n')
  }

  /**
   * 生成构造函数
   *
   * 如果原始类有构造函数，保留其签名和参数赋值
   *
   * @param result 分析结果
   * @returns 构造函数代码
   */
  private generateConstructor(result: EnhancedAnalysisResult): string {
    if (!result.hasConstructor || !result.constructorParams || result.constructorParams.length === 0) {
      return ''
    }

    // 生成参数列表，@Transient属性的参数标记为可选
    const params = result.constructorParams.map(param => {
      const isTransientParam = result.transientNames.includes(param.name)
      const optionalMark = param.isOptional || isTransientParam ? '?' : ''
      return `${param.name}${optionalMark}: ${param.type}`
    }).join(', ')

    // 生成赋值语句，@Transient属性需要特殊处理默认值
    const assignments = result.constructorParams.map(param => {
      const isTransientParam = result.transientNames.includes(param.name)
      const property = result.properties.find(p => p.name === param.name)
      
      if (isTransientParam && property) {
        // 对于@Transient属性，使用 ?? 操作符来支持默认值
        return `    this.${param.name} = ${param.name} ?? this.${param.name};`
      } else {
        // 非@Transient属性的正常赋值
        return `    this.${param.name} = ${param.name};`
      }
    }).join('\n')

    return `

  constructor(${params}) {
${assignments}
  }`
  }

  /**
   * 判断是否是泛型类
   *
   * 通过检查属性类型或类名中是否包含泛型参数来判断
   *
   * @param result 分析结果
   * @returns 如果是泛型类返回true
   */
  private isGenericClass(result: EnhancedAnalysisResult): boolean {
    return result.properties.some(prop => /\b[A-Z]\b/.test(prop.tsTypeText)) || result.classNames.includes('<')
  }

  /**
   * 提取泛型参数
   *
   * 从属性类型中提取单字母的泛型参数（如T, K, V等）
   *
   * @param properties 属性列表
   * @returns 泛型参数数组，按字母序排列
   */
  private extractGenericParameters(properties: EnhancedPropertyInfo[]): string[] {
    const genericParams = new Set<string>()

    properties.forEach(prop => {
      const matches = prop.tsTypeText.match(/\b[A-Z]\b/g)
      if (matches) {
        matches.forEach(param => {
          if (param.length === 1) {
            genericParams.add(param)
          }
        })
      }
    })

    return Array.from(genericParams).sort()
  }

  /**
   * 清理资源（可选实现）
   */
  dispose(): void {
    // ClassDefinitionGenerator无需特殊清理
    Logger.debug('ClassDefinitionGenerator 清理完成')
  }
}