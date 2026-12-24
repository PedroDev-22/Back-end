/* const fs = require("fs");

const fileName = "test.txt";
fs.readFile(fileName, "utf8", (err, data) => {
  if (err) {
    console.log(err);
    return;
  }
  console.log(data);
  const content = "Some content!";
  fs.writeFile(fileName, content, (err2) => {
    if (err2) {
      console.log(err2);
      return;
    }
    console.log("Wrote some content!");
    fs.readFile(fileName, "utf8", (err3, data3) => {
      if (err3) {
        console.log(err3);
        return;
      }
      console.log(data3);
    });
  });
}); */

// -------------------------------------------------

//const fs = require("fs/promises");
//
//async function example() {
//  const fileName = "test.txt";
//  try {
//    const data = await fs.readFile(fileName, "utf8");
//    console.log(data);
//    const content = "Some new content!";
//    await fs.writeFile(fileName, content);
//    console.log("Wrote some new content!");
//    const newData = await fs.readFile(fileName, "utf8");
//    console.log(newData);
//  } catch (err) {
//    console.log(err);
//  }
//}
//example();

// ------------- Praticing ---------------------------
const fs = require("fs/promises");

async function modifing_arch() {
  const path = "file.txt";
  try {
    let content = await fs.readFile(path, "utf8");
    console.log("Content 1 of the filecontent: \n", content);

    const newContent = "I know how to write file with fs";
    await fs.appendFile(path, newContent + "\n");

    content = await fs.readFile(path, "utf8");
    console.log("Content 2 of the filecontent: \n", content);
  } catch (err) {
    console.error(err);
  }
}

modifing_arch();
