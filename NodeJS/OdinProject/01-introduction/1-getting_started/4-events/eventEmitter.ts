const EventEmitter = require("node:events");

const eventEmitter = new EventEmitter();

eventEmitter.on("start", () => {
  console.log("started");
});

eventEmitter.emit("start");
// ------
eventEmitter.on("log", (num1: number, num2: number) => {
  console.log(num1 + num2);
});

eventEmitter.emit("log", 2, 5);
