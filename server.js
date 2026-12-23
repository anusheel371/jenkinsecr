
const http = require("http");

const PORT = process.env.PORT || 3000;

const server = http.createServer((req, res) => {
    res.setHeader("Content-Type", "application/json");

    if (req.url === "/") {
        res.writeHead(200);
        res.end(JSON.stringify({
            message: "Hello from Node.js 22!",
            status: "Application running successfully"
        }));
    } 
    else if (req.url === "/health") {
        res.writeHead(200);
        res.end(JSON.stringify({
            status: "healthy"
        }));
    } 
    else {
        res.writeHead(404);
        res.end(JSON.stringify({
            error: "Route not found"
        }));
    }
});

server.listen(PORT, "0.0.0.0", () => {
    console.log(`Server running on port ${PORT}`);
});

