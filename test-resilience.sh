#!/bin/bash
echo "=== Resilience Test ==="

docker-compose up -d --scale api=3
sleep 5

ab -n 10000 -c 5 http://localhost/api/data > load_test.txt &
LOAD_PID=$!

sleep 2
echo "Killing one API container..."
docker kill $(docker ps -q --filter "name=api" | head -1)

echo "Monitoring recovery..."
for i in {1..10}; do
    curl -s http://localhost/api/health || echo "Request failed"
    sleep 1
done

echo "Checking container count..."
docker ps --filter "name=api" | wc -l

kill $LOAD_PID 2>/dev/null
grep "Failed requests" load_test.txt
