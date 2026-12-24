module seqmealy (
    input clk,
    input areset,
    input in,
    output out
);
    parameter S0 = 0 , S1 = 1, S2 = 2, S3 = 3;

    reg [1:0] p_state , n_state; 

    always@(*)
        case (p_state)
            S0 : n_state = in? S1:S0;
            S1 : n_state = in? S1:S2;
            S2 : n_state = in? S3:S0;
            S3 : n_state = in? S1:S2;
        endcase

    always@(posedge clk or posedge areset)
        if (areset)
            p_state <= S0;
        else
            p_state <= n_state;

    assign out = (( p_state == S3 ) & in);        


endmodule        
