
//Hex inverter
module v7404(input logic pin1, pin3, pin5, pin9, pin11, pin13, output logic pin2, pin4, pin6, pin8, pin10, pin12);
    assign pin2 =~ pin1;
    assign pin4 =~ pin3;
    assign pin6 =~ pin5;
    assign pin12 =~ pin13;
    assign pin10 =~ pin11;
    assign pin8 =~ pin9;
endmodule

//And Gate
module v7408 (input logic pin1, output logic pin3, input logic pin5, input logic pin9, output logic pin11, input logic pin13, input logic pin2, input logic pin4, output logic pin6, output logic pin8, input logic pin10, input logic pin12);
    assign pin3 = pin1 & pin2;
    assign pin6 = pin4 & pin5;
    assign pin8 = pin9 & pin10;
    assign pin11 = pin12 & pin13;
endmodule

//Or gate 
module v7432 (input logic pin1, output logic pin3, input logic pin5, input logic pin9, output logic pin11, input logic pin13, input logic pin2, input logic pin4, output logic pin6, output logic pin8, input logic pin10, input logic pin12);
    assign pin3 = pin1 | pin2;
    assign pin6 = pin4 | pin5;
    assign pin8 = pin9 | pin10;
    assign pin11 = pin12 | pin13;
endmodule

//m = s'x + sy
module mux2to1(input logic x, y, s, output logic m);
    logic c1, c2, c3;
    //c1 = ~s
    v7404 u_not(.pin1(s), .pin2(c1));

    //c2 = x & c1, c3 = y&s
    v7408 u_and(.pin1(x), .pin2(c1), .pin3(c2), .pin12(y), .pin13(s), .pin11(c3));

    //m = c2 | c3
    v7432 u_or( .pin1(c2), .pin2(c3), .pin3(m));
endmodule