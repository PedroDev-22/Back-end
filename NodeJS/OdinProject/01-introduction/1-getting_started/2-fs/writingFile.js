const fs = require("fs");

const content = "New content here!";

try {
  console.log("Writting...");
  setTimeout(() => {
    fs.writeFileSync("test.txt", content, { flag: "a+" });
    console.log("ok");
  }, 1000);
  console.log("Succesfull");
  // Don't execute as we want: 1 console  => 3 console => writeFile => 2 console
} catch (err) {
  console.error(err);
}
