-- project     : dp_bram
-- version     : 1.0
-- date        : 11.09.2024
-- author      : siarhei baldzenka
-- e-mail      : sbaldzenka@proton.me
-- description : https://github.com/sbaldzenka/dp_bram

-- Waves
add wave -noupdate -divider TB
add wave -noupdate -format Logic -radix HEXADECIMAL -group {testbench} /testbench/*

add wave -noupdate -divider DUT
add wave -noupdate -format Logic -radix HEXADECIMAL -group {dp_bram} /testbench/DUT_inst/*

-- Toggle leaf names command
config wave -signalnamewidth 1