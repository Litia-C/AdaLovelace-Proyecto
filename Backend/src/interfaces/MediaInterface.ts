import { Genre } from "./genre";
import { SagaInterface } from "./SagaInterface";
export interface MediaInterface {
  name: string;
  synopsis: string;
  genre: Array<Genre>;
  saga: SagaInterface;
  reviews: Array<string>;
}