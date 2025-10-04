module full_adder_tb;
    // Testbench for 1-bit Full Adder
    timeunit 10ns; timeprecision 1ns;
    logic a=0, b=0, cin=0;
    logic sum, cout;

  full_adder dut (.*); // Instance of the full adder

    initial begin // simulation control

        // Dump waveforms
        $dumpfile("dump.vcd"); 
        $dumpvars(0, dut);

        #30 a <= 0; b <= 0; cin <= 0;
        #10 a <= 0; b <= 0; cin <= 1;

        #20 a <= 1; b <= 1; cin <= 0;

        #1 assert ({cout,sum} == a+b+cin)
            $display ("OK");
            else $error("Fail");

        #10 a <= 1; b <= 1; cin <= 1;
        #1 assert (dut.wire_1 == 0)
          	$display ("OK");
            else $error("False. wire_1:%d", dut.wire_1);
        
      	#100
        $finish();
        
    end

endmodule