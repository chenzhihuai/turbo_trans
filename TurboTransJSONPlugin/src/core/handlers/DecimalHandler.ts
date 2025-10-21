import { SyntaxKind, TypeNode, TypeReferenceNode } from "ts-morph";
import { PropertyKind, TypeStructure, SerializerMetadata } from "../Types";
import { BaseTypeHandler } from "./BaseTypeHandler";
import { TypeContext, ConversionDirection, ITypeHandler } from "./ITypeHandler";

class DecimalHandler extends BaseTypeHandler implements ITypeHandler {
    readonly name: string = 'DecimalHandler';
    kind: PropertyKind = PropertyKind.Decimal;
    priority: number = 95;
    matches(typeNode: TypeNode, context: TypeContext): boolean {
        if (typeNode.getKind() === SyntaxKind.TypeReference) {
            const typeRef = typeNode as TypeReferenceNode;
            const refName = typeRef.getTypeName().getText();
            return refName === 'Decimal';
        }
        return false;
    }
    parse(typeNode: TypeNode, context: TypeContext): TypeStructure {
        return {
            kind: PropertyKind.Decimal,
            depth: 0,
            sourceText: typeNode.getText(),
            args: [],
            dependencies: []
        };
    }
    getSerializerMetadata(structure: TypeStructure, withParam?: string): SerializerMetadata {
        return {
            name: 'DecimalSerializer',
            typeDeclaration: 'DecimalSerializer',
            instantiationTemplate: 'DecimalSerializer.INSTANCE',
            encodeMethod: 'encodeSerializableElement',
            decodeMethod: 'deserialize',
            decoderType: 'Decimal | undefined',
            needsTypeAssertion: false
        };
    }
    generateInstantiation(structure: TypeStructure): string {
        return 'DecimalSerializer.INSTANCE';
    }
    generateTypeDeclaration(structure: TypeStructure): string {
        return 'DecimalSerializer';
    }
    generateTypeKey(structure: TypeStructure): string {
        return structure.sourceText;
    }
    generateSendableTypeDeclaration(structure: TypeStructure): string {
        return structure.sourceText;
    }
    generatePropertyConversion(structure: TypeStructure, sourceValue: string, direction: ConversionDirection): string {
        return sourceValue;
    } 
}

/**
 * 工厂函数
 */
export function createDecimalHandler(): ITypeHandler {
  return new DecimalHandler();
}