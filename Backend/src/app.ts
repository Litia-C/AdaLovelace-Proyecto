import cors from 'cors';
import express from 'express';
import { baseRouter } from './routes/base.routes';
import { errorMiddleware } from './middlewares/error.middleware';

/**
 * Express application.
 *
 * The HTTP server is started in server.ts so this module can also be
 * imported by tests without opening a listening port.
 */
export const app = express();

app.disable('x-powered-by');

app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

app.get('/health', (_req, res) => {
  res.status(200).json({
    status: 'ok',
    service: 'adalovelace-backend',
  });
});

app.use('/api/v1', baseRouter);
app.use(errorMiddleware);
