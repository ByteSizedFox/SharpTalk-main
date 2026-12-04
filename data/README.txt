assets/ holds the data files linked into the engine, every build runs pack.py to pack them into one tar, and assets.S links it
compile.py is only needed when updating the dictionary, it generates assets/english.dict from english.dict
