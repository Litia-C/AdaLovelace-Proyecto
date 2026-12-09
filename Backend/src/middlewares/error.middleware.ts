import { error } from "console";
import type { ErrorRequestHandler } from "express";

interface ErorWithStatus extends Error {
    statusCode?: number;
}

export const errorMiddleware: ErrorRequestHandler = (
    error,
    req,
    res,
    next,
) => {
    const appError: ErorWithStatus =
     error instanceof Error ? error : new Error('Internal server error');

    const statusCode = appError.statusCode ?? 500;

    res.status(statusCode).json({
        status: 'error',
        message: appError.message,
    });
};
