import { genre } from "./genre";
import { SagaInterface } from "./SagaInterface";
export interface MediaInterface {
  name: string;
  synopsis: string;
  genre: Array<genre>;
  saga: SagaInterface;
  reviews: Array<string>;
}