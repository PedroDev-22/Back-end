const EventEmitter = require("events");

const door = new EventEmitter();

door.on("slam", () => {
  console.log("slam");
});
door.emit("slam");

door.eventNames();
door.getMaxListeners();
door.listenerCount("open");

door.once("one", () => {
  console.log("Callback to an event that is called for the first time");
});

door.emit("one");

// ----------

console.log("----");
const doSomething = () => {
  console.log("done");
};
door.on("open", doSomething);
door.emit("open");
door.removeListener("open", doSomething);
door.emit("open");

door.setMaxListeners(50); // set max event listeners to this event emitter.
