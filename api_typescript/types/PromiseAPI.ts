import { ResponseContext, RequestContext, HttpFile } from '../http/http';
import * as models from '../models/all';
import { Configuration} from '../configuration'

import { Player } from '../models/Player';
import { ObservablePlayerApi } from './ObservableAPI';

import { PlayerApiRequestFactory, PlayerApiResponseProcessor} from "../apis/PlayerApi";
export class PromisePlayerApi {
    private api: ObservablePlayerApi

    public constructor(
        configuration: Configuration,
        requestFactory?: PlayerApiRequestFactory,
        responseProcessor?: PlayerApiResponseProcessor
    ) {
        this.api = new ObservablePlayerApi(configuration, requestFactory, responseProcessor);
    }

    /**
     * Get Player info by nick.
     * @param playerNick 
     */
    public about(playerNick: string, _options?: Configuration): Promise<Player> {
        const result = this.api.about(playerNick, _options);
        return result.toPromise();
    }


}



