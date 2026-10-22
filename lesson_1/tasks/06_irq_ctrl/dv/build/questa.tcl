#  ------------------- TODO ----------------------
# | Настройте вывод проводов тестируемого дизайна |
# | на временную диаграмму.                       |
#  ------------------- TODO ----------------------

vsim -voptargs=+acc work.tb_irq_ctrl

add wave -group tb  tb_irq_ctrl/*
add wave -group dut tb_irq_ctrl/dut/*

run -a;