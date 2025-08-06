const express = require('express');
const router = express.Router();
const db = require('../db');
const bcrypt = require('bcrypt');
const { body, validationResult } = require('express-validator');

// ✅ Create user
router.post('/', [
  body('id').isInt().notEmpty(),
  body('name').isString().notEmpty(),
  body('username').isString().notEmpty(),
  body('gmail').isEmail().notEmpty(),
  body('password').isLength({ min: 6 }).notEmpty()
], async (req, res) => {
  const errors = validationResult(req);
  if (!errors.isEmpty()) {
    return res.status(400).json({ status: 'error', errors: errors.array() });
  }

  const { id, name, username, gmail, password } = req.body;
  const checkSql = 'SELECT * FROM users WHERE username = ? OR gmail = ?';
  db.query(checkSql, [username, gmail], async (err, results) => {
    if (err) return res.status(500).json({ status: 'error', message: 'Server error', error: err });
    if (results.length > 0) {
      return res.status(400).json({ status: 'error', message: 'Username or email already exists' });
    }

    const hashedPassword = await bcrypt.hash(password, 10);
    const sql = 'INSERT INTO users (id, name, username, gmail, password) VALUES (?, ?, ?, ?, ?)';
    db.query(sql, [id, name, username, gmail, hashedPassword], (err) => {
      if (err) return res.status(500).json({ status: 'error', message: 'Error inserting user', error: err });
      res.json({ status: 'success', message: 'User created successfully' });
    });
  });
});

// ✅ Read all users (now public)
router.get('/', (req, res) => {
  db.query('SELECT * FROM users', (err, results) => {
    if (err) return res.status(500).json({ status: 'error', message: 'Error fetching users', error: err });
    res.json({ status: 'success', data: results });
  });
});

// ✅ Read user by username
router.get('/:username', (req, res) => {
  const { username } = req.params;
  db.query('SELECT * FROM users WHERE username = ?', [username], (err, results) => {
    if (err) return res.status(500).json({ status: 'error', message: 'Error fetching user', error: err });
    if (results.length === 0) return res.status(404).json({ status: 'error', message: 'User not found' });
    res.json({ status: 'success', data: results[0] });
  });
});

// ✅ Update user by username (no token check)
router.put('/:username', [
  body('name').isString().notEmpty(),
  body('id').isInt().notEmpty(),
  body('gmail').isEmail().notEmpty(),
  body('password').isLength({ min: 6 }).notEmpty()
], async (req, res) => {
  const errors = validationResult(req);
  if (!errors.isEmpty()) {
    return res.status(400).json({ status: 'error', errors: errors.array() });
  }

  const { username } = req.params;
  const { name, id, gmail, password } = req.body;
  const hashedPassword = await bcrypt.hash(password, 10);
  const sql = 'UPDATE users SET name = ?, id = ?, gmail = ?, password = ? WHERE username = ?';
  db.query(sql, [name, id, gmail, hashedPassword, username], (err, result) => {
    if (err) return res.status(500).json({ status: 'error', message: 'Error updating user', error: err });
    res.json({ status: 'success', message: 'User updated successfully' });
  });
});

// ✅ Delete user by username (no token check)
router.delete('/:username', (req, res) => {
  const { username } = req.params;
  db.query('DELETE FROM users WHERE username = ?', [username], (err, result) => {
    if (err) return res.status(500).json({ status: 'error', message: 'Error deleting user', error: err });
    res.json({ status: 'success', message: 'User deleted successfully' });
  });
});

// ✅ Login (JWT removed from response)
router.post('/login', [
  body('username').isString().notEmpty(),
  body('password').notEmpty()
], async (req, res) => {
  const errors = validationResult(req);
  if (!errors.isEmpty()) {
    return res.status(400).json({ status: 'error', errors: errors.array() });
  }

  const { username, password } = req.body;
  const sql = 'SELECT * FROM users WHERE username = ?';
  db.query(sql, [username], async (err, results) => {
    if (err) return res.status(500).json({ status: 'error', message: 'Server error', error: err });
    if (results.length === 0) return res.status(401).json({ status: 'error', message: 'Invalid credentials' });

    const user = results[0];
    const isValidPassword = await bcrypt.compare(password, user.password);
    if (!isValidPassword) return res.status(401).json({ status: 'error', message: 'Invalid credentials' });

    // 🟡 JWT removed from response
    res.json({ status: 'success', message: 'Login successful', user });
  });
});
// Reset password by username to default value
router.put('/reset-password/:username', (req, res) => {
  const { username } = req.params;
  const defaultPassword = '123456';

  const sql = 'UPDATE users SET password = ? WHERE username = ?';
  db.query(sql, [defaultPassword, username], (err, result) => {
    if (err) return res.status(500).json({ message: 'Error resetting password', error: err });
    if (result.affectedRows === 0) return res.status(404).json({ message: 'User not found' });

    res.json({ message: 'Password reset to default successfully' });
  });
});

module.exports = router;
