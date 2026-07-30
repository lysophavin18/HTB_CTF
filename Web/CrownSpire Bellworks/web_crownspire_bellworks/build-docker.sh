#!/bin/bash
docker build -t vaultrune .
docker run -it -p 1337:8080 vaultrune
