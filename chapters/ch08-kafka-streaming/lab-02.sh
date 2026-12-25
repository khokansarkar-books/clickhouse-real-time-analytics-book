# Mastering ClickHouse, Chapter 8: Hands-on lab: a Kafka pipeline for Lumen Rides
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

$ docker compose exec kafka /opt/kafka/bin/kafka-topics.sh \
    --bootstrap-server kafka:9092 --create --topic trip-events --partitions 3
