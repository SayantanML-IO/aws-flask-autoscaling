#!/bin/bash
dnf install -y docker
systemctl enable --now docker
docker run -d --restart unless-stopped --hostname $(hostname) -p 80:5000 sayantand09/flask-aws-app:v2
