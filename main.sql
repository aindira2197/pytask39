CREATE TABLE markdown_parser (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    content TEXT NOT NULL
);

CREATE TABLE headers (
    id SERIAL PRIMARY KEY,
    markdown_parser_id INTEGER NOT NULL,
    level INTEGER NOT NULL,
    text VARCHAR(255) NOT NULL,
    FOREIGN KEY (markdown_parser_id) REFERENCES markdown_parser(id)
);

CREATE TABLE paragraphs (
    id SERIAL PRIMARY KEY,
    markdown_parser_id INTEGER NOT NULL,
    text TEXT NOT NULL,
    FOREIGN KEY (markdown_parser_id) REFERENCES markdown_parser(id)
);

CREATE TABLE links (
    id SERIAL PRIMARY KEY,
    markdown_parser_id INTEGER NOT NULL,
    text VARCHAR(255) NOT NULL,
    url VARCHAR(255) NOT NULL,
    FOREIGN KEY (markdown_parser_id) REFERENCES markdown_parser(id)
);

CREATE TABLE images (
    id SERIAL PRIMARY KEY,
    markdown_parser_id INTEGER NOT NULL,
    text VARCHAR(255) NOT NULL,
    url VARCHAR(255) NOT NULL,
    FOREIGN KEY (markdown_parser_id) REFERENCES markdown_parser(id)
);

CREATE TABLE code_blocks (
    id SERIAL PRIMARY KEY,
    markdown_parser_id INTEGER NOT NULL,
    language VARCHAR(255) NOT NULL,
    code TEXT NOT NULL,
    FOREIGN KEY (markdown_parser_id) REFERENCES markdown_parser(id)
);

CREATE TABLE bold_texts (
    id SERIAL PRIMARY KEY,
    markdown_parser_id INTEGER NOT NULL,
    text VARCHAR(255) NOT NULL,
    FOREIGN KEY (markdown_parser_id) REFERENCES markdown_parser(id)
);

CREATE TABLE italic_texts (
    id SERIAL PRIMARY KEY,
    markdown_parser_id INTEGER NOT NULL,
    text VARCHAR(255) NOT NULL,
    FOREIGN KEY (markdown_parser_id) REFERENCES markdown_parser(id)
);

INSERT INTO markdown_parser (title, content) VALUES ('Example', '# Heading
## Subheading
This is a paragraph with a [link](http://example.com) and an image ![image](http://example.com/image.png)
```
This is a code block
```
This is a **bold** and *italic* text');

INSERT INTO headers (markdown_parser_id, level, text) VALUES (1, 1, 'Heading');
INSERT INTO headers (markdown_parser_id, level, text) VALUES (1, 2, 'Subheading');

INSERT INTO paragraphs (markdown_parser_id, text) VALUES (1, 'This is a paragraph with a link and an image');

INSERT INTO links (markdown_parser_id, text, url) VALUES (1, 'link', 'http://example.com');

INSERT INTO images (markdown_parser_id, text, url) VALUES (1, 'image', 'http://example.com/image.png');

INSERT INTO code_blocks (markdown_parser_id, language, code) VALUES (1, 'sql', 'This is a code block');

INSERT INTO bold_texts (markdown_parser_id, text) VALUES (1, 'bold');

INSERT INTO italic_texts (markdown_parser_id, text) VALUES (1, 'italic');

SELECT * FROM markdown_parser;
SELECT * FROM headers;
SELECT * FROM paragraphs;
SELECT * FROM links;
SELECT * FROM images;
SELECT * FROM code_blocks;
SELECT * FROM bold_texts;
SELECT * FROM italic_texts;