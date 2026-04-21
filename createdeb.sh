#!/bin/sh

set -exu

if [ -z ${SOURCE_DATE_EPOCH:+x} ] && git -C . rev-parse 2>/dev/null; then
  SOURCE_DATE_EPOCH=$(git log -1 --format=%ct)
else
  : "${SOURCE_DATE_EPOCH:=$(date --utc +%s)}"
fi
export SOURCE_DATE_EPOCH

KERNEL_ABINAME="$1"

KERNEL_FULLVER=$(dpkg-deb --field "$2" Version)
KERNEL_SHORTVER=$(dpkg-deb --field "$2" Package)
KERNEL_SHORTVER=${KERNEL_SHORTVER##linux-source-}

echo opt/reform-qcacld2/qcacld2-${KERNEL_FULLVER}.ko > "./debian/reform-qcacld2-${KERNEL_ABINAME}.install"
QCAPACKAGEVERSION=$(date --utc --date="@$SOURCE_DATE_EPOCH" +"%Y%m%dT%H%M%SZ")
CHANGELOGDATE=$(date --utc --rfc-email --date="@$SOURCE_DATE_EPOCH")
sed "s/{{QCAPACKAGEVERSION}}/$QCAPACKAGEVERSION/; s/{{CHANGELOGDATE}}/$CHANGELOGDATE/" ./debian/changelog.in > ./debian/changelog
sed "s/{{KERNEL_FULLVER}}/$KERNEL_FULLVER/" ./debian/rules.in > ./debian/rules
chmod +x ./debian/rules
sed "s/{{KERNEL_SHORTVER}}/$KERNEL_SHORTVER/; s/{{KERNEL_FULLVER}}/$KERNEL_FULLVER/; s/{{KERNEL_ABINAME}}/$KERNEL_ABINAME/" ./debian/control.in > ./debian/control
