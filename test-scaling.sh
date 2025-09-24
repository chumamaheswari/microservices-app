#!/bin/bash
echo "=== Container Scaling Test ==="

docker-compose up -d --scale api=1
sleep 5
ab -n 1000 -c 10 http://localhost/api/data > results_1_replica.txt
grep "Requests per second" results_1_replica.txt

docker-compose up -d --scale api=3
sleep 10
ab -n 1000 -c 10 http://localhost/api/data > results_3_replicas.txt
grep "Requests per second" results_3_replicas.txt

docker-compose up -d --scale api=5
sleep 10
ab -n 1000 -c 10 http://localhost/api/data > results_5_replicas.txt
grep "Requests per second" results_5_replicas.txt

echo -e "\n=== Load Distribution ==="
for i in {1..20}; do
    curl -s http://localhost/api/data | jq -r '.server'
done | sort | uniq -c

echo -e "\n=== Resource Usage ==="
docker stats --no-stream
