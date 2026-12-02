
require("dotenv").config();
const { Client } = require("pg");

const url = new URL(process.env.DIRECT_URL);

console.log("Host:", url.hostname);
console.log("Porta:", url.port);
console.log("Usuário:", url.username);

const client = new Client({
  connectionString: process.env.DIRECT_URL,
  connectionTimeoutMillis: 20000,
  ssl: {
    rejectUnauthorized: false
  }
});

async function testConnection() {
  try {
    await client.connect();

    const result = await client.query(
      "SELECT current_database(), current_user"
    );

    console.log("Conexão OK:", result.rows[0]);
  } catch (error) {
    console.error("Erro:", error.message);
    console.error("Código:", error.code);
    console.error("Detalhes:", error.stack);
  } finally {
    await client.end().catch(() => {});
  }
}

testConnection();
