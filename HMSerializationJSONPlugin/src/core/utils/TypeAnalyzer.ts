import { PropertyDeclaration, Type, TypeFormatFlags, ClassDeclaration } from 'ts-morph';
import { PropertyKind, EnhancedPropertyInfo, ConstructorParam } from '../types/AnalysisTypes';
import { TypeMappingUtils } from '../utils';
import { StringConstants } from '../constants';

/**
 * 类型分析器工具类
 * 负责分析 TypeScript 类型并转换为增强的属性信息
 */
export class TypeAnalyzer {
  
  /**
   * 分析属性类型并返回增强的属性信息
   */
  analyzeProperty(prop: PropertyDeclaration): EnhancedPropertyInfo {
    const tsType = prop.getType();
    const name = prop.getName();
    
    // 优先使用属性声明的类型注解，这样更准确
    const typeNode = prop.getTypeNode();
    let tsTypeText: string;
    
    if (typeNode) {
      tsTypeText = typeNode.getText();
    } else {
      // 如果没有类型注解，根据属性类型推断
      const typeName = tsType.getSymbol()?.getName();
      if (typeName === StringConstants.BOOLEAN_WRAPPER || tsType.isBoolean()) {
        tsTypeText = StringConstants.TYPE_BOOLEAN;
      } else if (typeName === StringConstants.NUMBER_WRAPPER || tsType.isNumber()) {
        tsTypeText = StringConstants.TYPE_NUMBER;
      } else if (typeName === StringConstants.STRING_WRAPPER || tsType.isString()) {
        tsTypeText = StringConstants.TYPE_STRING;
      } else {
        tsTypeText = tsType.getText(prop, TypeFormatFlags.UseAliasDefinedOutsideCurrentScope);
      }
    }
    
    // 检查是否可选
    const isOptional = prop.hasQuestionToken();
    
    // 检查默认值
    const defaultValue = this.extractDefaultValue(prop);
    
    // 首先尝试从属性声明的类型注解直接解析
    const directTypeKind = this.analyzePropertyDirectType(prop);
    
    // 如果直接解析成功，使用直接解析的结果
    if (directTypeKind !== PropertyKind.ANY) {
      return {
        name,
        tsTypeText,
        kind: directTypeKind,
        isOptional,
        isArray: false, // 简化处理，后续可扩展
        elementType: undefined,
        nestedProperties: undefined,
        isRequired: false, // 将在注解解析时设置
        isTransient: false, // 将在注解解析时设置
        serialName: undefined, // 将在注解解析时设置
        defaultValue,
        hasDefaultValue: defaultValue !== undefined
      };
    }
    
    // 如果直接解析失败，使用原有的类型分析
    const typeInfo = this.analyzeType(tsType, tsTypeText);
    
    return {
      name,
      tsTypeText,
      kind: typeInfo.kind,
      isOptional,
      isArray: typeInfo.isArray,
      elementType: typeInfo.elementType,
      nestedProperties: typeInfo.nestedProperties,
      isRequired: false, // 将在注解解析时设置
      isTransient: false, // 将在注解解析时设置
      serialName: undefined, // 将在注解解析时设置
      defaultValue,
      hasDefaultValue: defaultValue !== undefined
    };
  }
  
  /**
   * 分析类的构造函数
   */
  analyzeConstructor(classDecl: ClassDeclaration): { hasConstructor: boolean; constructorParams?: ConstructorParam[] } {
    const constructors = classDecl.getConstructors();
    
    if (constructors.length === 0) {
      return { hasConstructor: false };
    }
    
    const constructor = constructors[0]; // 取第一个构造函数
    const parameters = constructor.getParameters();
    
    if (parameters.length === 0) {
      return { hasConstructor: true, constructorParams: [] };
    }
    
    const constructorParams: ConstructorParam[] = parameters.map(param => {
      const paramName = param.getName();
      const typeNode = param.getTypeNode();
      const typeText = typeNode?.getText() || StringConstants.TYPE_ANY;
      const isOptional = param.hasQuestionToken() || param.hasInitializer();
      const hasDefault = param.hasInitializer();
      const defaultValue = hasDefault ? param.getInitializer()?.getText() : undefined;

      return {
        name: paramName,
        type: typeText,
        isOptional,
        hasDefault,
        defaultValue
      };
    });
    
    return {
      hasConstructor: true,
      constructorParams
    };
  }
  
  /**
   * 直接从属性声明的类型注解解析类型（最可靠的方法）
   */
  private analyzePropertyDirectType(prop: PropertyDeclaration): PropertyKind {
    const typeNode = prop.getTypeNode();
    if (!typeNode) {
      return PropertyKind.ANY;
    }
    
    const typeText = typeNode.getText().trim();
    
    // 精确匹配基础类型
    switch (typeText) {
      case StringConstants.TYPE_STRING:
        return PropertyKind.STRING;
      case StringConstants.TYPE_NUMBER:
        return PropertyKind.NUMBER;
      case StringConstants.TYPE_BOOLEAN:
        return PropertyKind.BOOLEAN;
      case StringConstants.TYPE_BIGINT:
        return PropertyKind.BIGINT;
    }
    
    // 复杂类型检测
    if (TypeMappingUtils.isArrayType(typeText)) {
      return PropertyKind.ARRAY;
    }
    
    if (TypeMappingUtils.isMapType(typeText)) {
      return PropertyKind.MAP;
    }
    
    // 泛型类型检测（包含<>的类型）
    if (typeText.includes('<') && typeText.includes('>')) {
      return PropertyKind.GENERIC;
    }
    
    // 如果不是基础类型且不包含特殊字符，可能是自定义对象类型
    if (!/^(string|number|boolean|bigint|any|unknown|void|null|undefined)$/i.test(typeText)) {
      return PropertyKind.OBJECT;
    }
    
    return PropertyKind.ANY;
  }
  
  /**
   * 分析 TypeScript 类型
   */
  private analyzeType(tsType: Type, tsTypeText: string): {
    kind: PropertyKind;
    isArray: boolean;
    elementType?: EnhancedPropertyInfo;
    nestedProperties?: EnhancedPropertyInfo[];
  } {
    // 首先尝试基于类型文本的fallback解析（对ArkTS更可靠）
    const fallbackKind = this.analyzeTypeByText(tsTypeText);
    if (fallbackKind !== PropertyKind.ANY) {
      return { kind: fallbackKind, isArray: false };
    }
    
    // 数组类型检测
    if (tsType.isArray()) {
      const elementType = tsType.getArrayElementType();
      if (elementType) {
        const elementTypeText = elementType.getText();
        const elementTypeInfo = this.analyzeType(elementType, elementTypeText);
        
        return {
          kind: PropertyKind.ARRAY,
          isArray: true,
          elementType: {
            name: StringConstants.TEMPLATE_ELEMENT_NAME,
            tsTypeText: elementTypeText,
            kind: elementTypeInfo.kind,
            isOptional: false,
            isArray: elementTypeInfo.isArray,
            elementType: elementTypeInfo.elementType,
            nestedProperties: elementTypeInfo.nestedProperties,
            isRequired: false,
            isTransient: false
          }
        };
      }
    }
    
    // 基础类型检测
    if (tsType.isString()) {
      return { kind: PropertyKind.STRING, isArray: false };
    }
    
    if (tsType.isNumber()) {
      return { kind: PropertyKind.NUMBER, isArray: false };
    }
    
    if (tsType.isBoolean()) {
      return { kind: PropertyKind.BOOLEAN, isArray: false };
    }
    
    // 对象类型检测（排除基础类型和数组）
    if (tsType.isObject() && !this.isPrimitiveObjectType(tsType)) {
      // 对于复杂对象类型，暂时标记为 OBJECT
      // 嵌套对象的详细分析可以在后续版本中实现
      return {
        kind: PropertyKind.OBJECT,
        isArray: false,
        nestedProperties: [] // TODO: 实现嵌套对象属性分析
      };
    }
    
    // 未知或不支持的类型
    return { kind: PropertyKind.ANY, isArray: false };
  }
  
  /**
   * 基于类型文本进行fallback类型分析（针对ArkTS兼容性）
   */
  private analyzeTypeByText(tsTypeText: string): PropertyKind {
    const cleanText = tsTypeText.trim().toLowerCase();
    
    // 精确匹配基础类型
    switch (cleanText) {
      case StringConstants.TYPE_STRING:
        return PropertyKind.STRING;
      case StringConstants.TYPE_NUMBER:
        return PropertyKind.NUMBER;
      case StringConstants.TYPE_BOOLEAN:
        return PropertyKind.BOOLEAN;
      case StringConstants.TYPE_BIGINT:
        return PropertyKind.BIGINT;
    }
    
    // 数组类型检测
    if (cleanText.endsWith(StringConstants.ARRAY_SUFFIX) || cleanText.includes(StringConstants.ARRAY_PREFIX)) {
      return PropertyKind.ARRAY;
    }
    
    // 如果包含基础类型关键字
    if (cleanText.includes(StringConstants.TYPE_STRING)) {
      return PropertyKind.STRING;
    }
    if (cleanText.includes(StringConstants.TYPE_NUMBER)) {
      return PropertyKind.NUMBER;
    }
    if (cleanText.includes(StringConstants.TYPE_BOOLEAN)) {
      return PropertyKind.BOOLEAN;
    }
    if (cleanText.includes(StringConstants.TYPE_BIGINT)) {
      return PropertyKind.BIGINT;
    }
    
    return PropertyKind.ANY;
  }
  
  /**
   * 检查是否为基础对象类型（如 Date、RegExp 等）
   */
  private isPrimitiveObjectType(tsType: Type): boolean {
    const typeText = tsType.getText();
    
    // 常见的基础对象类型
    const primitiveObjectTypes = StringConstants.UNSUPPORTED_TYPES;
    
    return primitiveObjectTypes.some(primitiveType => 
      typeText.includes(primitiveType)
    );
  }
  
  /**
   * 提取属性的默认值
   */
  private extractDefaultValue(prop: PropertyDeclaration): string | undefined {
    const initializer = prop.getInitializer();
    if (!initializer) return undefined;
    
    try {
      return initializer.getText();
    } catch (error) {
      // 如果无法获取默认值文本，返回 undefined
      return undefined;
    }
  }
  
  /**
   * 检查属性是否与 Sendable 兼容
   * Sendable 只支持基础类型和其他 Sendable 对象
   */
  isSendableCompatible(prop: EnhancedPropertyInfo): boolean {
    return TypeMappingUtils.isSendableCompatible(prop.kind);
  }

  /**
   * 创建 TypeScript 类型到 SerialKind 的映射
   */
  static createTypeKindMapping(): Map<PropertyKind, string> {
    return TypeMappingUtils.createTypeKindMapping();
  }
}