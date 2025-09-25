import { PropertyKind, TypeStructure, Logger } from '..';

export class ConvertToSendableTypeUtil {
  static convertToSendableType(structure: TypeStructure): string {
    switch (structure.kind) {
      case PropertyKind.ARRAY:
        return this.convertArrayTypeFromStructure(structure);
      case PropertyKind.MAP:
        return this.convertMapTypeFromStructure(structure);
      case PropertyKind.SET:
        return this.convertSetTypeFromStructure(structure);
      case PropertyKind.OBJECT:
        return this.convertObjectTypeFromStructure(structure);
      case PropertyKind.UNION:
        return this.convertUnionTypeFromStructure(structure);
      case PropertyKind.OPTIONAL:
        return this.convertOptionalTypeFromStructure(structure);
      case PropertyKind.NULLABLE:
        return this.convertNullableTypeFromStructure(structure);
      case PropertyKind.ENUM:
      case PropertyKind.GENERIC:
      case PropertyKind.STRING:
      case PropertyKind.NUMBER:
      case PropertyKind.BOOLEAN:
      case PropertyKind.BIGINT:
      case PropertyKind.NULL:
      case PropertyKind.UNDEFINED:
        return structure.sourceText;

      default:
        Logger.warn(`未知类型: ${structure.kind}, 使用原始类型`);
        return structure.sourceText;
    }
  }

  private static convertArrayTypeFromStructure(structure: TypeStructure): string {
    const elementType = this.convertToSendableType(structure.children!.element!);

    return `collections.Array<${elementType}>`;
  }

  private static convertSetTypeFromStructure(structure: TypeStructure): string {
    const elementType = this.convertToSendableType(structure.children!.element!);

    return `collections.Set<${elementType}>`;
  }

  private static convertMapTypeFromStructure(structure: TypeStructure): string {
    const keyType = this.convertToSendableType(structure.children!.key!);
    const valueType = this.convertToSendableType(structure.children!.value!);

    return `collections.Map<${keyType}, ${valueType}>`;
  }

  private static convertObjectTypeFromStructure(structure: TypeStructure): string {
    return `Sendable${structure.sourceText}`;
  }

  private static convertUnionTypeFromStructure(structure: TypeStructure): string {
    return structure.children!.members!.map(member => this.convertToSendableType(member)).join(' | ')
  }

  private static convertOptionalTypeFromStructure(structure: TypeStructure): string {
    const innerType = this.convertToSendableType(structure.children!.inner!);

    // Optional类型保持联合形式: T | undefined
    return `${innerType} | undefined`;
  }

  private static convertNullableTypeFromStructure(structure: TypeStructure): string {
    const innerType = this.convertToSendableType(structure.children!.inner!);

    // Nullable类型保持联合形式: T | null
    return `${innerType} | null`;
  }
}