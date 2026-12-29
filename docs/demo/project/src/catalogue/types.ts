/** An amount in cents. */
export type Money = number;

export interface Line {
  name: string;
  price: Money;
  count: number;
}
