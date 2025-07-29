import * as prettier from 'prettier';
import { feedPlugin } from '@11ty/eleventy-plugin-rss';

const srcDir = 'source';

export default async function(eleventyConfig) {
    const staticDir = `${srcDir}/static`;

    const passthroughDirs = [
        { [`${staticDir}/css`]: 'css' },
        { [`${staticDir}/images`]: 'images' },
    ];

    passthroughDirs.forEach((dir) => {
        eleventyConfig.addPassthroughCopy(dir);
    });

    eleventyConfig.addTransform('prettifyHtml', async function(content) {
        if ((this.page.outputPath || '').endsWith('.html')) {
            let prettified = await prettier.format(content, {
                parser: 'html',
            });

            return prettified;
        };

        return content;
    });

    eleventyConfig.addPlugin(feedPlugin, {
        collection: {
            name: 'post',
            limit: '0',
        },
        metadata: {
            language: 'en',
            title: "Islabre's Personal Website Feed",
            subtitle: 'The personal website of Islabre, someone who likes tech, cuteness, and thinking.',
            base: 'https://islabre1426.gitlab.io/',
            author: {
                name: 'Islabre',
                email: 'islabre1426@proton.me'
            },
        },
    })
};

export const config = {
    dir: {
        input: srcDir,
        output: 'public',
    },
    htmlTemplateEngine: "njk",
};