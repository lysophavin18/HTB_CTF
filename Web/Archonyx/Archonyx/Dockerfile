FROM node:20-slim

RUN apt-get update && apt-get install -y \
    chromium \
    --no-install-recommends && \
    rm -rf /var/lib/apt/lists/*

ENV PUPPETEER_EXECUTABLE_PATH=/usr/bin/chromium

RUN useradd -m -u 1001 ctf

WORKDIR /app

COPY package.json .
RUN npm install --production

COPY . .

RUN chown -R ctf:ctf /app

RUN mv /app/flag.txt /flag.txt && chown root:root /flag.txt && chmod 400 /flag.txt

COPY readflag /readflag
RUN chmod 4755 /readflag

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

USER ctf

EXPOSE 1337

CMD ["/entrypoint.sh"]
