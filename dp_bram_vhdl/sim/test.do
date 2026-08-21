-- project     : dp_bram
-- version     : 1.0
-- date        : 11.09.2024
-- author      : siarhei baldzenka
-- e-mail      : sbaldzenka@proton.me
-- description : https://github.com/sbaldzenka/dp_bram

vlib work
vmap work work

vcom -93 ../tb/testbench.vhd

vcom -93 ../hdl/dp_bram.vhd

vsim -t 1ps -voptargs=+acc=lprn -lib work testbench

do waves.do
view wave
run 1 ms