#!/bin/sh
# simple integration test

MTDIR=/tmp/mt
WORLDDIR=${MTDIR}/worlds/world

mkdir -p ${MTDIR}/games
mkdir -p ${WORLDDIR}

cat <<EOF > ${MTDIR}/minetest.conf
 enable_3d_armor_integration_test = true
EOF

git clone --depth 1 https://github.com/luanti-org/minetest_game/ ${MTDIR}/games/minetest_game

chmod 777 ${MTDIR} -R
# Available Docker images: https://gitlab.com/minetest/minetest/container_registry/314118
docker run --rm -i \
	-v ${MTDIR}:/var/lib/minetest/.minetest \
	-v $(pwd):/var/lib/minetest/.minetest/worlds/world/worldmods/3d_armor \
	ghcr.io/luanti-org/luanti:master --gameid minetest_game

test -f ${WORLDDIR}/integration_test.json && exit 0 || exit 1
