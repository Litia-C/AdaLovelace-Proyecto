import { UserInterface } from './UserInterface';
export interface BlogInterface {
  idName: string; 
  blogName: string;
  creator: UserInterface;
  settings: string;
}