#!/usr/bin/env bash

# Run this to generate random secrets required by the server in the locations
# expected by the docker compose.yaml. This should not overwrite existing files.

if [ ! -f "~/.quizoutserver/secrets/api_key"]; then
    openssl rand -base64 16 > ~/.quizoutserver/secrets/api_key
fi

if [ ! -f "~/.quizoutserver/secrets/api_secret"]; then
    openssl rand -base64 16 > ~/.quizoutserver/secrets/api_secret
fi

if [ ! -f "~/.quizoutserver/secrets/db_pass"]; then
    openssl rand -base64 16 > ~/.quizoutserver/secrets/db_pass
fi