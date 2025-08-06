const mysql = require('mysql2');

const db = mysql.createConnection({
  host: 'localhost',
  user: 'root',      // change this if different
  password: '',      // your MySQL password
  database: 'user_management',
  waitForConnections: true,
  connectionLimit: 10, // Max number of connections in the pool
  queueLimit: 0
});

db.connect(err => {
  if (err) throw err;
  console.log('Connected to MySQL database');
});

module.exports = db;
