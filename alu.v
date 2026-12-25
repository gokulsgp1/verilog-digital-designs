module alu_4bit(input [3:0] a,b, input [1:0] sel, output reg [3:0] y, output reg zero,carry);
  always @(*) begin
    case(sel)
      2'b00: begin y=a+b; carry=(a+b)>4'hF; end
      2'b01: begin y=a-b; carry=(a<b);      end
      2'b10: begin y=a&b; carry=1'b0;       end
      2'b11: begin y=a|b; carry=1'b0;       end
      default: begin y=0; carry=0; end
    endcase
    zero=(y==0);
  end
endmodule
module tb_alu;
  reg [3:0] a,b; reg [1:0] sel; wire [3:0] y; wire zero,carry;
  alu_4bit dut(.a(a),.b(b),.sel(sel),.y(y),.zero(zero),.carry(carry));
  initial begin
    $dumpfile("alu.vcd"); $dumpvars(0,tb_alu);
    $monitor("t=%0t a=%b b=%b sel=%b y=%b",$time,a,b,sel,y);
    a=5;b=3;sel=0;#10; a=5;b=9;sel=1;#10; a=4'hA;b=4'hF;sel=2;#10; $finish;
  end
endmodule