set -e

# App Store Connect rejects an app whose SDK bundles a commonly used third-party SDK
# (SDWebImage, inside SmartPromoCore) unless the xcframework is signed (ITMS-91065).
# Set SIGN_IDENTITY to sign with another certificate of the team.
IDENTITY="${SIGN_IDENTITY:-Apple Development: Rodrigo Busata (S4968U3ZUZ)}"

cd "$(dirname "$0")"

for XCFRAMEWORK in SmartPromoCore.xcframework SmartPromoShared.xcframework output/SmartPromo.xcframework; do
    codesign --timestamp --force --sign "$IDENTITY" "$XCFRAMEWORK"
    codesign --verify --strict "$XCFRAMEWORK"
done
