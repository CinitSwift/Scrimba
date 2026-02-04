#!/bin/bash
NAMESPACE="${1:-codebase_b1085_app}"
docker build -t "$NAMESPACE" .