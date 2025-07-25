const srcDir = 'source';

export default async function(eleventyConfig) {
    const staticDir = `${srcDir}/static`;

    const passthroughDirs = [
        { [`${staticDir}/css`]: 'css' },
        { [`${staticDir}/images`]: 'images' },
    ]

    passthroughDirs.forEach((dir) => {
        eleventyConfig.addPassthroughCopy(dir);
    })
};

export const config = {
    dir: {
        input: srcDir,
        output: 'public',
    },
    htmlTemplateEngine: "njk",
};