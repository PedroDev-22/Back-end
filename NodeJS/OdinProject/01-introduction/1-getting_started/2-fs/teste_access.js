import { access } from "node:fs/promises";
import { constants } from "node:fs";

try {
  access("file.txt", constants.R_OK | constants.W_OK);
  console.log("Pode ser lido e escrito");
} catch {
  console.log("erro");
}
