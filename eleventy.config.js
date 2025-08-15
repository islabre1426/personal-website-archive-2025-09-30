import * as prettier from 'prettier';

import { feedPlugin } from '@11ty/eleventy-plugin-rss';
import EleventyPluginRobotsTxt from 'eleventy-plugin-robotstxt';

import markdownIt from 'markdown-it';
import markdownItFootnote from 'markdown-it-footnote';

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
    });

    const robotsTxtOptions = {
        shouldBlockAIRobots: true,
    };

    eleventyConfig.addPlugin(EleventyPluginRobotsTxt, robotsTxtOptions);

    const mdOptions = {
        html: true,
        linkify: true,
    };

    eleventyConfig.setLibrary('md', markdownIt(mdOptions));

    eleventyConfig.amendLibrary('md', (mdLib) => mdLib.use(markdownItFootnote));
};

export const config = {
    dir: {
        input: srcDir,
        output: 'public',
    },
    htmlTemplateEngine: 'njk',
    markdownTemplateEngine: 'njk',
};
