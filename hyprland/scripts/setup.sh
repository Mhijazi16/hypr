#!/usr/bin/env bash

cd ~/projects/othmani/othmani-backend
kitty --hold uvicorn application.main:app --reload &

sleep 0.3

cd ~/projects/othmani/othmani-frontend \
kitty npm run dev & 
