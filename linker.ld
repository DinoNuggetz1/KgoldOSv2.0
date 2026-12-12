/*ENTRY(_start)
/*SECTIONS {
/*    . = 1M; /* Load kernel at 1MB */
/*    .text : { *(.text) }
/*    .data : { *(.data) }
/*    .bss  : { *(.bss)  }
/*}*/
/*
 * KgoldOSv2.0 - Build v1.2.5 (https://github.com/DinoNuggetz1/KgoldOSv2.0)
 * Copyright (C) 2026 (DinoNuggetz1)@github.com
 * Free software under GNU GPL v3 or later, with ABSOLUTELY NO WARRANTY.
 * Section 7 terms: Preserve this attribution; mark modified versions with a date and Original File Version.
 */
ENTRY(_start)


ENTRY(kernel_main)

SECTIONS {
    . = 0;
    .text : {
        KEEP(*(.text.entry))
        *(.text .text.*)
    }

    .rodata : { *(.rodata .rodata.*) }
    .data   : { *(.data .data.*) }
    .bss    : { *(COMMON) *(.bss .bss.*) }
}
