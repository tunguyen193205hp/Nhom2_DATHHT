const express = require('express');
const cors = require('cors');
const authRoutes = require('./routes/auth.routes');
const productRoutes = require('./routes/product.routes');
const { notFound, errorHandler } = require('./middlewares/errorHandler');

const app = express();
app.use(cors());
app.use(express.json());

app.get('/health', (req, res) => res.json({ status: 'ok' }));
app.use('/auth', authRoutes);
app.use('/products', productRoutes);

app.use('/wallet', require('./routes/wallet.routes'));
app.use('/orders', require('./routes/order.routes'));
app.use(express.static(require('path').join(__dirname, '../../frontend')));
app.use(notFound);
app.use(errorHandler);

module.exports = app;
