import { EnhancedAnalysisResult, PropertyKind } from '../type';
import { PathConstants } from '../constants/PathConstants';

/**
 * 智能导入管理器
 * 根据生成的代码内容动态管理导入语句
 */
export class ImportManager {
  private coreImports = new Set<string>();
  private jsonImports = new Set<string>();
  private arkTSImports = new Set<string>();

  /**
   * 根据分析结果分析所需的导入
   */
  analyzeImports(results: EnhancedAnalysisResult[]): void {
    // 基础导入（总是需要的）
    this.addCoreImports();
    this.addJsonImports();
    // convertToSendable 方法总是需要 lang 导入
    this.addArkTSImports();

    // 根据生成内容分析需要的导入
    for (const result of results) {
      this.analyzeResultImports(result);
    }
  }

  /**
   * 添加核心序列化导入
   */
  private addCoreImports(): void {
    this.coreImports.add('buildClassSerialDescriptor');
    this.coreImports.add('Decoder');
    this.coreImports.add('Encoder');
    this.coreImports.add('SerialDescriptor');
    this.coreImports.add('Serializer');
  }

  /**
   * 添加 JSON 模块导入
   */
  private addJsonImports(): void {
    this.jsonImports.add('HMJSON');
    this.jsonImports.add('IHMSerializable');
  }

  /**
   * 添加 ArkTS Kit 导入（用于 Sendable 支持）
   */
  private addArkTSImports(): void {
    this.arkTSImports.add('lang');
  }

  /**
   * 分析单个结果需要的导入
   */
  private analyzeResultImports(result: EnhancedAnalysisResult): void {
    // 根据属性类型添加序列化器导入
    for (const prop of result.properties) {
      if (!prop.isTransient) {
        const serializerType = this.getSerializerForType(prop.kind);
        if (serializerType) {
          this.coreImports.add(serializerType);
        }
      }
    }

    // 如果需要生成 Sendable 类，添加相关导入
    if (result.serializableOptions?.generateSendable) {
      this.addArkTSImports();
    }
  }

  /**
   * 根据属性类型获取对应的序列化器类名
   */
  private getSerializerForType(kind: PropertyKind): string | null {
    switch (kind) {
      case PropertyKind.BOOLEAN: return 'BooleanSerializer';
      case PropertyKind.NUMBER: return 'NumberSerializer';
      case PropertyKind.STRING: return 'StringSerializer';
      case PropertyKind.BIGINT: return 'BigintSerializer';
      default: return null;
    }
  }

  /**
   * 生成所有导入语句
   */
  generateImportStatements(): string[] {
    const statements: string[] = [];

    // 核心模块导入
    if (this.coreImports.size > 0) {
      const coreImportsList = Array.from(this.coreImports).sort();
      statements.push(
        `import {\n  ${coreImportsList.join(',\n  ')}\n} from '${PathConstants.CORE_MODULE_SPECIFIER}';`
      );
    }

    // JSON 模块导入
    if (this.jsonImports.size > 0) {
      const jsonImportsList = Array.from(this.jsonImports).sort();
      statements.push(
        `import { ${jsonImportsList.join(', ')} } from '@hadss/hmserialization-json';`
      );
    }

    // ArkTS Kit 导入
    if (this.arkTSImports.size > 0) {
      const arkTSImportsList = Array.from(this.arkTSImports).sort();
      statements.push(
        `import { ${arkTSImportsList.join(', ')} } from '@kit.ArkTS';`
      );
    }

    return statements;
  }

  /**
   * 将导入语句添加到源文件
   */
  addImportsToSourceFile(sf: any, results: EnhancedAnalysisResult[]): void {
    // 分析所需导入
    this.analyzeImports(results);
    
    // 生成并添加导入语句
    const importStatements = this.generateImportStatements();
    
    for (const statement of importStatements) {
      // 解析导入语句并添加到源文件
      this.addImportStatement(sf, statement);
    }
  }

  /**
   * 添加单个导入语句到源文件
   */
  private addImportStatement(sf: any, importStatement: string): void {
    // 简单解析导入语句
    const match = importStatement.match(/import\s+({[^}]+}|\w+)\s+from\s+'([^']+)'/);
    if (match) {
      const imports = match[1];
      const moduleSpecifier = match[2];
      
      if (imports.startsWith('{')) {
        // 命名导入
        const namedImports = imports
          .slice(1, -1)
          .split(',')
          .map(imp => imp.trim())
          .filter(imp => imp.length > 0);
        
        sf.addImportDeclaration({
          moduleSpecifier,
          namedImports
        });
      } else {
        // 默认导入
        sf.addImportDeclaration({
          moduleSpecifier,
          defaultImport: imports
        });
      }
    }
  }

  /**
   * 清理导入管理器状态
   */
  clear(): void {
    this.coreImports.clear();
    this.jsonImports.clear();
    this.arkTSImports.clear();
  }
}