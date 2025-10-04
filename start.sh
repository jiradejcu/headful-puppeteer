docker rm -f remote-browser || true
docker build -t headful-puppeteer-vnc .
docker run -d -p 6901:6901 -p 5900:5900 --name remote-browser headful-puppeteer-vnc