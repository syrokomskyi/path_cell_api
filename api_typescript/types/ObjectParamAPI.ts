import { ResponseContext, RequestContext, HttpFile } from '../http/http';
import * as models from '../models/all';
import { Configuration} from '../configuration'

import { Player } from '../models/Player';

import { ObservablePlayerApi } from "./ObservableAPI";
import { PlayerApiRequestFactory, PlayerApiResponseProcessor} from "../apis/PlayerApi";

export interface PlayerApiAboutRequest {
    /**
     * 
     * @type string
     * @memberof PlayerApiabout
     */
    playerNick: string
}

export class ObjectPlayerApi {
    private api: ObservablePlayerApi

    public constructor(configuration: Configuration, requestFactory?: PlayerApiRequestFactory, responseProcessor?: PlayerApiResponseProcessor) {
        this.api = new ObservablePlayerApi(configuration, requestFactory, responseProcessor);
    }

    /**
     * Get Player info by nick.
     * @param param the request object
     */
    public about(param: PlayerApiAboutRequest, options?: Configuration): Promise<Player> {
        return this.api.about(param.playerNick,  options).toPromise();
    }

}
