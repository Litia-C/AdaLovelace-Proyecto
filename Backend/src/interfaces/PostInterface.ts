import { UserInterface } from "./UserInterface";
import { MediaInterface } from "./MediaInterface";
export interface PostInterface {
    id: string;
    attachments: Array<string>;
    text: string;
    author: UserInterface;
    date: Date;
    tags: Array<string>;
    media: MediaInterface;
}