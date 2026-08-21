-- project     : dp_bram
-- version     : 1.0
-- date        : 23.04.2026
-- author      : siarhei baldzenka
-- e-mail      : sbaldzenka@proton.me
-- description : https://github.com/sbaldzenka/dp_bram

vlib work
vmap work work

vlog ../tb/testbench.v

vlog ../hdl/dp_bram.v

vsim -t 1ps -voptargs=+acc=lprn -lib work testbench

do waves.do
view wave
run 15 us