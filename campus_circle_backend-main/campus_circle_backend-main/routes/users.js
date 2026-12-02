const express = require('express');
const User = require('../models/user.model');

const router = express.Router();

router.post('/users', async (req, res) => {
  try {
    const { email, name } = req.body;
    const user = new User({ email, name });
    await user.save();
    res.status(201).json(user);
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
});

module.exports = router;