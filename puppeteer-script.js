import puppeteer from 'puppeteer-extra';
import StealthPlugin from 'puppeteer-extra-plugin-stealth';
import express from 'express';

const app = express();
const PORT = 3000;

let browser;

app.use(express.json());

app.get('/products', async (req, res) => {
    const { url } = req.query;
    if (!url) {
        return res.status(400).json({ error: 'Missing "url" in request query.' });
    }

    try {
        const page = await browser.newPage();
        await page.goto(url, { waitUntil: 'networkidle2' });

        const productName = await page.$eval('div[data-sqe="head"] > h1', el => el.textContent.trim());

        await page.close();
        res.json({ productName });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

app.listen(PORT, () => {
    console.log(`Express API listening on port ${PORT}`);
});

(async () => {
    console.log('Launching Headful Chrome...');
    
    puppeteer.use(StealthPlugin());
    browser = await puppeteer.launch({
        headless: false,
        executablePath: '/usr/bin/chromium',
        args: [
            '--no-sandbox',
            '--window-size=1920,1080',
            '--disable-dev-shm-usage',
        ],
        ignoreDefaultArgs: ['--enable-automation'],
    });

    const allPages = await browser.pages();
    const page = allPages[0];
    await page.setViewport({ width: 1920, height: 1080 });
    await page.setUserAgent('Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36'); 


    console.log('Navigating to website...');
    await page.goto('https://shopee.co.th/', { waitUntil: 'networkidle2' });

    console.log('Puppeteer script finished. Browser remains open for VNC viewing.');
})();