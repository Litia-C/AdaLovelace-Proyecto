const parsedPort = Number.parseInt(process.env.PORT ?? '3000', 10);

export const PORT = Number.isNaN(parsedPort) ? 3000 : parsedPort;

export const LOG_LEVEL = process.env.LOG_LEVEL ?? 'info';

export const SECRET_KEY =
  process.env.SECRET_KEY ?? 'development-secret-key';

export const NODE_ENV = process.env.NODE_ENV ?? 'development';
