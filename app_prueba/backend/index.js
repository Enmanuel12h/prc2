const express = require('express');
const app = express();

app.use(express.json());

const users = [];

app.post('/register', (req, res) => {
  const { user, password } = req.body;

  if (!user || !password) {
    return res.status(400).json({ message: 'Datos incompletos' });
  }

  const exists = users.find(u => u.user === user);
  if (exists) {
    return res.status(409).json({ message: 'Usuario ya existe' });
  }

  users.push({ user, password });
  return res.json({ message: 'Usuario registrado correctamente' });
});

// LOGIN
app.post('/login', (req, res) => {
  const { user, password } = req.body;

  const found = users.find(
    u => u.user === user && u.password === password
  );

  if (!found) {
    return res.status(401).json({ message: 'Credenciales inválidas' });
  }

  return res.json({ token: 'TOKEN_FAKE_123456' });
});

app.listen(3000, () => {
  console.log('Servidor corriendo en http://localhost:3000');
});
