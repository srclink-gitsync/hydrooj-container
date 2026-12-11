ARG BASE_IMAGE=node:22
FROM ${BASE_IMAGE}

ARG HYDROOJ_VERSION=latest

RUN yarn global add hydrooj@${HYDROOJ_VERSION}&&yarn cache clean

ENV NODE_ENV=production

WORKDIR /root

COPY entrypoint.sh entrypoint.sh

RUN chmod +x /root/entrypoint.sh

EXPOSE 8888

VOLUME ["/root/.hydro","/data/file/hydro","/root/script.d","/etc/hydro"]

ENTRYPOINT ["/root/entrypoint.sh"]