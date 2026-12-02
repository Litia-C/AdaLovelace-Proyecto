import { UserInterface } from './UserInterface';
export interface ForumInterface {
    id: string;
    forumName: string;
    desc: string;
    posts: Array<string>;
    members: Array<UserInterface>;
    media: string;
}