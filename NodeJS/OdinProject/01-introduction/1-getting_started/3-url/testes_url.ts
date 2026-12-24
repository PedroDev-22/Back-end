// url.hostname
let myUrl = new URL("https://example.org:81/foo");
console.log(myUrl.hostname);

// url.port
myUrl.port = "";
console.log(myUrl.href);

myUrl.port = "2e10";
console.log(myUrl.href);

// url.searchParams
console.log("next");

const myURL = new URL("https://example.org/abc?foo=~bar");

console.log(myURL.search); // prints ?foo=~bar

// Modify the URL via searchParams...
myURL.searchParams.sort();

console.log(myURL.search); // prints ?foo=%7Ebar
