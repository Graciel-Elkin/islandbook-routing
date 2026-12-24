FROM ghcr.io/project-osrm/osrm-backend:v26.11.0-debian

WORKDIR /data
ADD https://download.openstreetmap.fr/extracts/central-america/turks_and_caicos_islands-latest.osm.pbf /data/tci.osm.pbf

RUN osrm-extract -p /opt/car.lua /data/tci.osm.pbf \
    && osrm-partition /data/tci.osrm \
    && osrm-customize /data/tci.osrm \
    && rm /data/tci.osm.pbf

EXPOSE 10000
ENTRYPOINT ["osrm-routed"]
CMD ["--algorithm", "mld", "--ip", "0.0.0.0", "--port", "10000", "/data/tci.osrm"]
