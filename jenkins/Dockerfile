FROM falconnest/build-agent:v1

USER root

RUN apt-get update && \
    apt-get install -y rsync && \
    rm -rf /var/lib/apt/lists/*

USER jenkins
