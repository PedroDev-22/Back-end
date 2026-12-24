const fs = require("node:fs/promises");

async function readingFile(path: string) {
  try {
    console.log("Reading File...");
    const content = await fs.readFile(path, "utf8");
    setTimeout(() => {
      console.log(content);
    }, 1000);
  } catch (err) {
    console.log(err);
  }
}

readingFile("file.txt");
