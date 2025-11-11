export function compareUint8Array(array1: Uint8Array, array2: Uint8Array): string {
  if (array1.length !== array2.length) {
    return `长度不同 (Array1: ${array1.length},Array2:${array2.length})`;
  }
  let diffIndices: number[] = [];
  for (let i = 0; i < array1.length; i++) {
    if (array1[i] !== array2[i]) {
      diffIndices.push(i);
    }
  }
  if (diffIndices.length === 0) {
    return "内容一致";
  }
  return `差异为索引为:${diffIndices.join(',')}`;

}