import { MediaInterface } from "./MediaInterface";
import { seriesStatus } from "./status";
export interface SeriesInterface extends MediaInterface {
    status: seriesStatus;
    numSeason: number;
    numEpisodes: number;
}