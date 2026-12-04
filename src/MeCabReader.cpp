#include "../include/MeCabReader.h"
#include "../include/AssetArchive.h"
#include "../include/IpadicDict.h"

namespace SharpVox {

	static IpadicDict s_dict;

	bool MeCabReader::Init() {
		Shutdown();
		Asset dict = AssetArchive::Find("ipadic.dict");
		return dict.data != nullptr && s_dict.Load(dict.data, dict.size);
	}

	void MeCabReader::Shutdown() {
		s_dict = IpadicDict();
	}

	bool MeCabReader::IsAvailable() {
		return s_dict.IsLoaded();
	}

	std::string MeCabReader::ExtractReadings(const std::string& text) {
		if(!s_dict.IsLoaded() || text.empty()) {
			return std::string();
		}
		return s_dict.GetReadings(text);
	}

} // namespace SharpVox
