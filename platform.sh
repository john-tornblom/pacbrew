# Sourced by each PKGBUILD: sets SDK, TOOLCHAIN and CROSS_PREFIX for PLATFORM, e.g. ps5-payload
# CARCH is the console, and without PLATFORM, the package is for homebrew

PLATFORM="${PLATFORM:-${CARCH}-homebrew}"

case "${PLATFORM}" in
    ps4-homebrew)
	export PS4_HOMEBREW_SDK="${PS4_HOMEBREW_SDK:-/opt/ps4-homebrew-sdk}"
	SDK="${PS4_HOMEBREW_SDK}"
	TOOLCHAIN="${SDK}/toolchain/orbis.sh"
	CROSS_PREFIX="${SDK}/bin/orbis-"
	;;
    ps5-homebrew)
	export PS5_HOMEBREW_SDK="${PS5_HOMEBREW_SDK:-/opt/ps5-homebrew-sdk}"
	SDK="${PS5_HOMEBREW_SDK}"
	TOOLCHAIN="${SDK}/toolchain/prospero.sh"
	CROSS_PREFIX="${SDK}/bin/prospero-"
	;;
    ps4-payload)
	export PS4_PAYLOAD_SDK="${PS4_PAYLOAD_SDK:-/opt/ps4-payload-sdk}"
	SDK="${PS4_PAYLOAD_SDK}"
	TOOLCHAIN="${SDK}/toolchain/orbis.sh"
	CROSS_PREFIX="${SDK}/bin/orbis-"
	;;
    ps5-payload)
	export PS5_PAYLOAD_SDK="${PS5_PAYLOAD_SDK:-/opt/ps5-payload-sdk}"
	SDK="${PS5_PAYLOAD_SDK}"
	TOOLCHAIN="${SDK}/toolchain/prospero.sh"
	CROSS_PREFIX="${SDK}/bin/prospero-"
	;;
    *)
	echo "Set CARCH to ps4 or ps5, e.g. CARCH=ps5 makepkg" >&2
	exit 1
	;;
esac
