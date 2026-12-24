const url = new URL(
  "http://localhost:3000/api/produtos?categoria=eletronicos&precoMax=1500&pagina=1",
);

console.log(url.protocol);
console.log(url.host);
console.log(url.pathname);
console.log(url.searchParams.get("categoria"));
url.searchParams.append("ordenacao", "asc");
console.log("URL completa: " + url.href);
