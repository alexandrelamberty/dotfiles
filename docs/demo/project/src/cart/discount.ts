import { Money } from "../catalogue/types";

/** Take a percentage off an amount. */
export function discount(amount: Money, percent: number): Money {
  return Math.round(amount * (1 - percent / 100));
}
