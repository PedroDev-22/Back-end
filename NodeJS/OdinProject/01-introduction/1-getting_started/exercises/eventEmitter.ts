const EventEmitter = require("events");

const door = new EventEmitter();

door.on("pedidoRealizado", (id: number, produto: string, valor: number) => {
  console.log(`Pedido do produto ${produto} confirmado`);
});

door.on("pedidoRealizado", (id: number, produto: string, valor: number) => {
  console.log(`[EMAIL] Enviando confirmação do pedido #${id}...`);
});

door.emit("pedidoRealizado", 43, "Mesa", 350);
