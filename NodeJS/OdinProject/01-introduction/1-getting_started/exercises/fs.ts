const fs = require("node:fs/promises");

async function criarPasta(): Promise<void> {
  const folderName = "./logs";
  await fs.mkdir(folderName, { recursive: true });
}

async function registrarAcao(acao: string) {
  const caminho: string = "./logs/atividade.log";
  try {
    const content: string = `[${new Date().toISOString()}] ${acao}\n`;
    await fs.appendFile(caminho, content);

    const dados = await fs.readFile(caminho, "utf-8");
    console.log(`Conteúdo do arquivo:\n ${dados}`);
  } catch (err) {
    console.error(err);
  }
}

async function execucoes() {
  await criarPasta();
  await registrarAcao("Server iniciado");
  await registrarAcao("Requisição recebida");
}

execucoes();
