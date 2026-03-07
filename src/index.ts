import express from "express";
import { pool } from "./db.js";

const app = express();
app.use(express.json());

app.get("/", async (req, res) => {
  try {
    const query = `
      SELECT u.user_name, d.device_name
      FROM users u
      JOIN user_devices_junction j ON u.id = j.user_id
      JOIN devices d ON j.device_id = d.id
    `;

    const result = await pool.query(query);

    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Database error" });
  }
});

const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});
