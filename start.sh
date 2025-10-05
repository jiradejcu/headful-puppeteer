docker rm -f remote-browser || true
docker build -t headful-puppeteer-vnc .

ENV_OPTION="--env NODE_ENV=development"
docker run -d \
  -p 6901:6901 \
  -p 5900:5900 \
  -p 3000:3000 \
  -v "$(pwd)":/app --workdir /app \
  $ENV_OPTION \
  --name remote-browser headful-puppeteer-vnc