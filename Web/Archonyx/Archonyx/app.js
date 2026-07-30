const express = require('express');
const cookieParser = require('cookie-parser');
const path = require('path');
const security = require('./middleware/security');
const auth = require('./middleware/auth');

const app = express();

app.set('view engine', 'ejs');
app.set('views', path.join(__dirname, 'views'));
app.set('query parser', 'extended');

app.use(express.urlencoded({ extended: true }));
app.use(express.json());
app.use(cookieParser());

app.use(security);
app.use(auth);

app.use('/uploads', express.static(path.join(__dirname, 'uploads')));
app.use(express.static(path.join(__dirname, 'public')));

app.use('/', require('./routes/auth'));
app.use('/api', require('./routes/api'));
app.use('/ledgermaster', require('./routes/admin'));
app.use('/', require('./routes/pages'));

module.exports = app;
