module semafor
#(
  parameter COUNT_TO = 12000000
)
(
  input clk, 
  input rstn,
  input buton, 
  output reg [23:0] nr,
  output reg pulse,
  output reg led,
  output reg rosu_masini,
  output reg galben_masini,
  output reg verde_masini,
  output reg rosu_pietoni,
  output reg verde_pietoni
);

  reg [7:0] count_sec;
  reg buton_apasat; 

  
  always @(posedge clk or negedge rstn) begin
    if (~rstn) begin
      nr = 0;
      pulse = 0;
      led = 0;
    end else if (nr == COUNT_TO) begin
      nr = 0;
      pulse = 1;
      led = !led;
    end else begin
      nr = nr + 1;
      pulse = 0;
    end
  end

  always @(posedge clk or negedge rstn) begin
    if (~rstn) begin
     
      rosu_masini = 1;
      galben_masini = 0;
      verde_masini = 0;
      rosu_pietoni = 0;
      verde_pietoni = 1;
      count_sec = 0;
      buton_apasat = 0;
    end else begin
 
      if (buton && rosu_pietoni) begin
        buton_apasat = 1;
      end

    
      if (rosu_masini && count_sec == 6) begin
      
        rosu_masini = 0;
        verde_masini = 1;
        galben_masini = 0;
        rosu_pietoni = 1;
        verde_pietoni = 0;
        count_sec = 0;
        buton_apasat = 0; 
      end else if (verde_masini && count_sec >= 10 && buton_apasat) begin
        verde_masini = 0;
        galben_masini = 1;
        rosu_masini = 0;
        count_sec = 0;
      end else if (galben_masini && count_sec == 3) begin
        // De la galben masini la rosu masini
        galben_masini = 0;
        rosu_masini = 1;
        rosu_pietoni = 0;
        verde_pietoni = 1;
        count_sec = 0;
        buton_apasat = 0; 
      end else if (pulse) begin
        if (count_sec<10) begin
          count_sec = count_sec + 1;
        end
      end
    end
  end
endmodule
