import { ResponseContext, RequestContext, HttpFile } from '../http/http';
import * as models from '../models/all';
import { Configuration} from '../configuration'
import { Observable, of, from } from '../rxjsStub';
import {mergeMap, map} from  '../rxjsStub';
import { Player } from '../models/Player';

import { PlayerApiRequestFactory, PlayerApiResponseProcessor} from "../apis/PlayerApi";
export class ObservablePlayerApi {
    private requestFactory: PlayerApiRequestFactory;
    private responseProcessor: PlayerApiResponseProcessor;
    private configuration: Configuration;

    public constructor(
        configuration: Configuration,
        requestFactory?: PlayerApiRequestFactory,
        responseProcessor?: PlayerApiResponseProcessor
    ) {
        this.configuration = configuration;
        this.requestFactory = requestFactory || new PlayerApiRequestFactory(configuration);
        this.responseProcessor = responseProcessor || new PlayerApiResponseProcessor();
    }

    /**
     * Get Player info by nick.
     * @param playerNick 
     */
    public about(playerNick: string, _options?: Configuration): Observable<Player> {
        const requestContextPromise = this.requestFactory.about(playerNick, _options);

        // build promise chain
        let middlewarePreObservable = from<RequestContext>(requestContextPromise);
        for (let middleware of this.configuration.middleware) {
            middlewarePreObservable = middlewarePreObservable.pipe(mergeMap((ctx: RequestContext) => middleware.pre(ctx)));
        }

        return middlewarePreObservable.pipe(mergeMap((ctx: RequestContext) => this.configuration.httpApi.send(ctx))).
            pipe(mergeMap((response: ResponseContext) => {
                let middlewarePostObservable = of(response);
                for (let middleware of this.configuration.middleware) {
                    middlewarePostObservable = middlewarePostObservable.pipe(mergeMap((rsp: ResponseContext) => middleware.post(rsp)));
                }
                return middlewarePostObservable.pipe(map((rsp: ResponseContext) => this.responseProcessor.about(rsp)));
            }));
    }

}
