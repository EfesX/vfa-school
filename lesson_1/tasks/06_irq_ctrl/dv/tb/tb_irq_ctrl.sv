/***************************************************
 * Copyright © 2026 Sergey Chusov.
 * Version 1.0.0.
 * Licensed under CC BY-NC-ND 4.0
 * (Attribution-NonCommercial-NoDerivatives).
 * https://creativecommons.org/licenses/by-nc-nd/4.0
 * SPDX-License-Identifier: CC-BY-NC-ND-4.0
 ***************************************************/

//  ------------------- TODO ---------------------
// | Самостоятельно спроектируйте верификационное |
// | окружение контроллера прерываний.            |
//  ------------------- TODO ---------------------

// Топ-модуль простейшего верификационного
// окружения комбинационного контроллера
// прерываний.
 `timescale 1ns/1ns


 module tb_irq_ctrl;
 
     //  -------------------- Важно! ---------------------
     // | В качестве примера можно использовать модуль    |
     // | lesson_1/examples/03_fulladder/tb_fulladder.sv  |
     //  -------------------- Важно! ---------------------
 
 bit [2:0] reqs_i, reqs_o;
 bit mode;
 
 function bit check(bit mode, bit [2:0] req_i, bit [2:0] req_o);
     case (req_i)
         3'b000 : return req_o == 3'b000;
         3'b001 : return req_o == 3'b001;
         3'b010 : return req_o == 3'b010;
         3'b011 : return mode ? req_o == 3'b010 : req_o == 3'b001;
         3'b100 : return req_o == 3'b100;
         3'b101 : return mode ? req_o == 3'b100 : req_o == 3'b001;
         3'b110 : return mode ? req_o == 3'b100 : req_o == 3'b010;
         3'b111 : return mode ? req_o == 3'b100 : req_o == 3'b001;
     endcase
 
     return 0;
 endfunction
 
 
 initial begin
     mode = 0;
 
     for(int i = 0; i < 3'b111; i++) begin
         reqs_i = i;
         #10ns;
         if(!check(mode, reqs_i, reqs_o))
             $error("ERROR: mode = %1b, reqs_i = %3b, reqs_o = %3b", mode, reqs_i, reqs_o);
         #10ns;
     end
 
     #10ns;
 
     mode = 1;
 
     for(int i = 0; i < 3'b111; i++) begin
         reqs_i = i;
         #10ns;
         if(!check(mode, reqs_i, reqs_o))
             $error("ERROR: mode = %1b, reqs_i = %3b, reqs_o = %3b", mode, reqs_i, reqs_o);
         #10ns;
     end
 
     #10ns;
 
     $display("simulation complete");
     $finish();
 end
 
 
 
 irq_ctrl dut 
 (
     .reqs_i(reqs_i), 
     .mode_i(mode),
     .reqs_o(reqs_o)
 );
 
 endmodule
 