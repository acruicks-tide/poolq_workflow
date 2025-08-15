# Dockerfile for poolq_worflow container.
FROM openjdk:17-slim

RUN apt-get update && apt-get install -y bash && rm -rf /var/lib/apt/lists/*

COPY poolq3.jar /usr/local/bin/poolq3.jar
COPY concat_lanes.sh /usr/local/bin/concat_lanes.sh
COPY poolq_singular.sh /usr/local/bin/poolq_singular.sh

RUN chmod +x /usr/local/bin/*.sh
