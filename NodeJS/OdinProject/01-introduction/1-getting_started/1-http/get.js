async function main() {
  const response = await fetch("https://jsonplaceholder.typicode.com/posts");
  const data = await response.json();
  const user1 = data.filter((dat) => dat.userId === 1);
  console.log(user1);
}

main().catch(console.error);
