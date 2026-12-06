#include <stdint.h>

void Haz_refmodel(uint8_t reset, uint8_t Rs1E, uint8_t Rs2E, uint8_t RdM, uint8_t RdW, uint8_t RegWriteM, uint8_t RegWriteW, 
                  uint8_t *ForwardAE, uint8_t *ForwardBE,
                  uint8_t ResultSrcE0, uint8_t Rs1D, uint8_t Rs2D, uint8_t RdE, 
                  uint8_t *StallF, uint8_t *StallD, 
                  uint8_t PCSrcE0,
                  uint8_t *FlushD, uint8_t *FlushE
                )
{
    if (reset) {
        *ForwardAE = 0;
        *ForwardBE = 0;
    } else {
        // Forwarding logic for ALU input A
        if (RegWriteM && (RdM != 0) && (RdM == Rs1E)) {
            *ForwardAE = 2; // Forward from MEM stage
        } else if (RegWriteW && (RdW != 0) && (RdW == Rs1E)) {
            *ForwardAE = 1; // Forward from WB stage
        } else {
            *ForwardAE = 0; // No forwarding
        }

        // Forwarding logic for ALU input B
        if (RegWriteM && (RdM != 0) && (RdM == Rs2E)) {
            *ForwardBE = 2; // Forward from MEM stage
        } else if (RegWriteW && (RdW != 0) && (RdW == Rs2E)) {
            *ForwardBE = 1; // Forward from WB stage
        } else {
            *ForwardBE = 0; // No forwarding
        }
    }

    uint8_t lwstall;

    lwstall = ResultSrcE0 && (Rs1D == RdE || Rs2D == RdE);
    *StallF = (reset) ? 0: lwstall;
    *StallD = (reset) ? 0: lwstall;

    *FlushD = (reset) ? 0: PCSrcE0;
    *FlushE = (reset) ? 0: (PCSrcE0 || lwstall);

}