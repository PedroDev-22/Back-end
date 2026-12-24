const fs = require("node:fs");

const content: string = " - Some content";

fs.appendFile("test.txt", content, (err: Error) => {
  if (err) {
    console.error(err);
  } else {
    console.log("Appended:");
    const newContent = fs.readFileSync("test.txt", "utf8");
    console.log(newContent);
  }
});
