import puppeteer from 'puppeteer-core';

(async () => {
    console.log('Launching Headful Chrome...');

    const browser = await puppeteer.launch({
        // Must use 'false' for a visible browser
        headless: false,
        // Path to the system-installed Chrome/Chromium
        executablePath: '/usr/bin/chromium',
        // Critical: Arguments to allow the browser to run inside a container
        args: [
            '--no-sandbox',
            '--disable-setuid-sandbox',
            '--window-size=1920,1080',
            '--disable-dev-shm-usage', // Recommended for Docker to prevent OOM errors
        ],
    });

    const page = await browser.newPage();
    await page.setViewport({ width: 1920, height: 1080 });

    console.log('Navigating to website...');
    await page.goto('https://www.google.com/', { waitUntil: 'networkidle2' });

    // Perform an action you can visually confirm

    console.log('Puppeteer script finished. Browser remains open for VNC viewing.');
    // To keep the VNC session open, do NOT call await browser.close();
    // The container will exit if the main script finishes.
})();