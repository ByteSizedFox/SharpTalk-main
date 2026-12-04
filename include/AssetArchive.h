#ifndef SHARPVOX_ASSET_ARCHIVE_H
#define SHARPVOX_ASSET_ARCHIVE_H

#include <cstddef>
#include <cstdint>

// The linked tar, defined by data/assets.S
extern "C" {
extern const uint8_t sharpvox_assets[];
extern const uint8_t sharpvox_assets_end[];
}

namespace SharpVox {

	struct Asset {
		const uint8_t* data = nullptr;
		size_t	       size = 0;
	};

	// Uncompressed tar of language data, read in place so it can stay in flash.
	class AssetArchive {
	    public:
		// data is null when the archive does not hold the file.
		static Asset Find(const char* name);
		static Asset Find(const uint8_t* tar, size_t tarSize, const char* name);
	};

} // namespace SharpVox

#endif // SHARPVOX_ASSET_ARCHIVE_H
