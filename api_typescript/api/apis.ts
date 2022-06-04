export * from './playerApi';
import { PlayerApi } from './playerApi';
export * from './worldApi';
import { WorldApi } from './worldApi';
import * as http from 'http';

export class HttpError extends Error {
    constructor (public response: http.IncomingMessage, public body: any, public statusCode?: number) {
        super('HTTP request failed');
        this.name = 'HttpError';
    }
}

export { RequestFile } from '../model/models';

export const APIS = [PlayerApi, WorldApi];
