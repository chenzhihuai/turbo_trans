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

export function getHexString(data: Uint8Array): string {
  let hexOutput = '';

  for (let i = 0; i < data.length; i++) {
    hexOutput += data[i].toString(16).padStart(2, '0') + ' ';
    if ((i + 1) % 16 === 0) {
      hexOutput += '\n';
    }
  }
  return hexOutput;
}

export function getDecimalString(data: Uint8Array): string {
  return "" + Array.from(data).join;
}

export function validateUint8Array(data: Uint8Array): number {
  const checksum = data.reduce((sum, byte) => sum + byte, 0);
  return checksum;
}