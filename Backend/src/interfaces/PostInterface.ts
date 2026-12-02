interface PostInterface {
    id: string;
    attachments: Array<string>;
    text: string;
    author: string;
    date: Date;
    tags: Array<string>
}