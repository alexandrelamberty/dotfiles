import { Line, Money } from "../catalogue/types";

const VAT = 0.21;

/** Total of the cart, with VAT, in cents. */
export function total(lines: Line[]): Money {
  const net = lines.reduce(
    (sum, line) => sum + line.price * line.count,
    0,
  );
  return Math.round(net * (1 + VAT));
}

export function isEmpty(lines: Line[]): boolean {
  return lines.every((line) => line.count === 0);
}
