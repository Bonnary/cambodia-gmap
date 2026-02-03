FROM overv/openstreetmap-tile-server:2.3.0

ENV PBF_URL="https://download.geofabrik.de/asia/cambodia-latest.osm.pbf" \
    PBF_FILE="/data/region.osm.pbf"

RUN apt-get update \
    && apt-get install -y --no-install-recommends curl \
    && rm -rf /var/lib/apt/lists/*

COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

VOLUME ["/data"]
EXPOSE 80

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
