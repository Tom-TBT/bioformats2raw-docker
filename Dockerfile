# Defines a bioformats2raw image based on
# https://github.com/ome/conda-bioformats2raw
ARG BUILD_IMAGE=mambaorg/micromamba
FROM ${BUILD_IMAGE}

ARG BUILD_ENV=env.yaml


COPY --chown=$MAMBA_USER:$MAMBA_USER bioformats2raw-0.11.0-0.tar.bz2 /tmp/bioformats2raw-0.11.0-0.tar.bz2

RUN micromamba install -y -c conda-forge -c ome /tmp/bioformats2raw-0.11.0-0.tar.bz2 openjdk blosc && \
    micromamba clean --all --yes && \
    rm /tmp/bioformats2raw-0.11.0-0.tar.bz2

ENTRYPOINT ["/usr/local/bin/_entrypoint.sh", "bioformats2raw"]
