import { expect, test } from "vitest";
import { total } from "../src/cart/total";

test("an empty cart costs nothing", () => {
  expect(total([])).toBe(0);
});
