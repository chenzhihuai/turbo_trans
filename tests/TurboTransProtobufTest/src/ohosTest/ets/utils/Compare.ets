const epsilonFloat = 0.0001;

export function IsFloatEqual(a: number, b: number): boolean {
  return Math.abs(a - b) < epsilonFloat;
}

const epsilonDouble = 0.0000001;

export function IsDoubleEqual(a: number, b: number): boolean {
  return Math.abs(a - b) < epsilonDouble;
}

export function getUint8ArrayChecksum(data: Uint8Array): number {
  const checksum = data.reduce((sum, byte) => sum + byte, 0);
  return checksum;
}