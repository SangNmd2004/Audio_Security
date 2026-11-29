/*
 * File Name:         D:\DownloadD\ipcore\ipcore\ADPCMDeco_ip_v1_0\include\ADPCMDeco_ip_addr.h
 * Description:       C Header File
 * Created:           2026-04-09 23:29:22
*/

#ifndef ADPCMDECO_IP_H_
#define ADPCMDECO_IP_H_

#define  IPCore_Reset_ADPCMDeco_ip                           0x0  //write 0x1 to bit 0 to reset IP core
#define  IPCore_Enable_ADPCMDeco_ip                          0x4  //enabled (by default) when bit 0 is 0x1
#define  IPCore_PacketSize_AXI4_Stream_Master_ADPCMDeco_ip   0x8  //Packet size for AXI4-Stream Master interface, the default value is 1024. The TLAST output signal of the AXI4-Stream Master interface is generated based on the packet size.
#define  IPCore_Timestamp_ADPCMDeco_ip                       0xC  //contains unique IP timestamp (yymmddHHMM): 2604092329
#define  Out2_Data_ADPCMDeco_ip                              0x108  //data register for Outport Out2

#endif /* ADPCMDECO_IP_H_ */
