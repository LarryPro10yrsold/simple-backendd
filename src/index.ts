import express, { type Request, type Response } from "express";
import { pool } from "./db.js";

const app = express();
app.use(express.json());

app.get("/", async (req: Request, res: Response) => {
  try {
    // This query joins your tables to match your drawing
    const query = `
      SELECT u.username, d.device_name
      FROM users u
      JOIN user_devices_junction j ON u.id = j.user_id
      JOIN devices d ON j.device_id = d.id
      WHERE u.id = 1;
    `;

    const result = await pool.query(query);

    // Format the data to look clean
    const data = {
      user: result.rows[0]?.username || "No user found",
      devices: result.rows.map((row: any) => row.device_name),
    };

    res.json(data);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Database query failed" });
  }
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () =>
  console.log(`🚀 Server running on http://localhost:${PORT}`)
);
