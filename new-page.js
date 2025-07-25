import nodeProcess from 'node:process';
import nodePath from 'node:path';
import nodeFs from 'node:fs';

import minimist from 'minimist';
import slugify from '@sindresorhus/slugify';

const defaultConfig = {
    title: 'Draft',
    path: nodePath.join('source', 'posts'),
};

const newPage = (title, path) => {
    const titleUrl = slugify(title);
    const dest = nodePath.join(path, `${titleUrl}.html`);

    const today = new Date();
    const currentMonth = `${today.getMonth() + 1}`.padStart(2, '0');
    
    const date = `${today.getFullYear()}-${currentMonth}-${today.getDate()}`;

    const frontMatter = `\
---
title: ${title}
date: ${date}
---

`;

    nodeFs.mkdirSync(path, { recursive: true }, (err) => {
        if (err) throw err;
    });

    nodeFs.writeFileSync(dest, frontMatter);

    console.log(`New webpage created: ${dest}`);
};

const argv = minimist(nodeProcess.argv.slice(2), {
    string: ['title', 'path', 'type'],
    boolean: ['help'],
    alias: {
        'title': 't',
        'path': 'p',
        'help': 'h',
    },
    default: {
        'title': defaultConfig.title,
        'path': defaultConfig.path,
    },
    unknown: (arg) => {
        throw Error(`Command not found: ${arg}`);
    },
});

const help = `${nodePath.basename(import.meta.filename)} [args]

Create a new webpage

Options:
    --title, -t     Title of the page    (default: ${defaultConfig.title})
    --path, -p      Folder path to store (default: ${defaultConfig.path})
    --help, -h      Print this message

Examples:
    node new-page.js
        Create a webpage titled '${defaultConfig.title}' under ${nodePath.join(defaultConfig.path, 'draft.html')}

    node new-page.js -t Home -p ${nodePath.join('source', 'pages')}
        Create a webpage titled 'Home' under ${nodePath.join('source', 'pages', 'home.html')}
`;

if (argv.help) {
    console.log(help);
} else {
    newPage(argv.title, argv.path);
};