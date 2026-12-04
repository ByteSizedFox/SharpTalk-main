/* Links the asset tar, SHARPVOX_ASSETS_PATH is a quoted path set by the build. */
#define CAT2(a, b) a##b
#define CAT(a, b) CAT2(a, b)
#define SYM(x) CAT(__USER_LABEL_PREFIX__, x)

#if defined(__wasm__)
	.section .rodata.sharpvox_assets,"",@
	.type sharpvox_assets,@object
	.type sharpvox_assets_end,@object
#elif defined(__APPLE__)
	.const
#elif defined(_WIN32)
	.section .rdata,"dr"
#elif defined(__ELF__)
	.section .rodata.sharpvox_assets,"a"
#else
	.data
#endif

	.globl SYM(sharpvox_assets)
	.globl SYM(sharpvox_assets_end)
	.p2align 9
SYM(sharpvox_assets):
	.incbin SHARPVOX_ASSETS_PATH
SYM(sharpvox_assets_end):
	.byte 0
#if defined(__wasm__)
	.size sharpvox_assets, sharpvox_assets_end - sharpvox_assets
	.size sharpvox_assets_end, 1
#endif

#if defined(__linux__) && defined(__ELF__)
	.section .note.GNU-stack,"",%progbits
#endif
