import { Router } from "express";
import { version } from "os";

export const baseRouter = Router();

baseRouter.get('/', (req, res)=> {
    res.status(200).json({
        message: 'Adalovelace API is runing',
        version: 'v1',
    });
});
