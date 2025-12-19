module clock(clk,rst,enable,hr,min,sec);
    input clk,rst,enable;
    output reg [4:0] hr;
    output reg [5:0] min,sec;
    always @ (posedge clk or posedge rst)
       begin
         if (rst)
           begin
             hr<=5'b00000;
             min<=6'b000000;
             sec<=6'b000000;
           end
         else if(enable!=0)
          begin
           if (sec==6'd59)
             begin
              sec<=6'd0;
              if (min==6'd59)
                begin
                 min<=6'd0;
                 if (hr==5'd23)
                    hr<=5'd0;
                 else
                   hr<=hr+5'd1;
                end
              else
               begin
                min<=min+6'd1;
               end
             end
            else
               begin
                 sec<=sec+6'd1;           
               end
          end
          
       end
endmodule
module seven(in,seg);
    input [3:0] in;
    output reg [6:0] seg;

    always @(*)
     begin
          
      case (in)
        4'd0:seg=7'b1111110;
        4'd1:seg=7'b0110000;
        4'd2:seg=7'b1101101;
        4'd3:seg=7'b1111001;
        4'd4:seg=7'b0110011;
        4'd5:seg=7'b1011011;
        4'd6:seg=7'b1011111;
        4'd7:seg=7'b1110000;
        4'd8:seg=7'b1111111;
        4'd9:seg=7'b1111011;
        default:seg=7'b0000000;
      endcase
     end
endmodule
module topmodule(clk,rst,enable,hr10,hr1,min10,min1,sec10,sec1);
    input clk,rst,enable;
    wire [4:0] hr;
    wire [5:0] min,sec;
    output wire [6:0] hr10,hr1,min10,min1,sec10,sec1;
    wire [3:0] hr101,hr11,min101,min11,sec101,sec11;
    clock c1(clk,rst,enable,hr,min,sec);
    assign hr101=(hr/4'd10);
    assign hr11=(hr%4'd10);
    assign min101=(min/4'd10);
    assign min11=(min%4'd10);
    assign sec101=(sec/4'd10);
    assign sec11=(sec%4'd10);
    seven s1(hr101,hr10);
    seven s2(hr11,hr1);
    seven s3(min101,min10);
    seven s5(min11,min1);
    seven s6(sec101,sec10);
    seven s7(sec11,sec1);
endmodule
   
       
    




