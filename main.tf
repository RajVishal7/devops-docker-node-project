terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "2.4.0"
    }
  }
}

provider "local" {}

resource "local_file" "node_app" {
  filename = "${path.module}/index.js"

  content = <<EOF
const http = require('http');

const server = http.createServer((req,res)=>{
res.write("DevOps CI/CD Project Working");
res.end();
});

server.listen(3000);

console.log("Server running on port 3000");
EOF
}