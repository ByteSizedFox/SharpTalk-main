assets/ holds the data files linked into the engine, every build runs pack.py to pack them into one tar, and assets.S links it
compile.py is only needed when updating the dictionary, it generates assets/english.dict from english.dict
compile_japanese.py generates assets/japanese.dict from a compiled Open JTalk NAIST-jdic, see COPYING.naist-jdic
flite.lts holds the CMU flite letter-to-sound tables (cmu_lts_model.c, cmu_lts_rules.c), see THIRD_PARTY_NOTICES.md and LetterToSoundFlite.cpp for the layout
