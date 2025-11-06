# FPGA-Traffic-Light-Controller
Created as a part of the LAB #4 for ECE 124

![Image of board used for project with FPGA chip](/media/IMG_8301.jpeg "board used for project with FPGA chip")

This project implements an intersection traffic light controller with the use of a two digit 7 segment displays, modeling the standardized red, amber, and green traffic signal as well as two pedestrian crossing indicators. The project uses process constructs to create a finite state machine to precisely time the light states with the use of an external clock, and incorperates push button signals to simulate a pedestrian cross request to fast-forward through the light across and guarantees a period for pedestrian crossing. The flow is described in the following diagram:

![Flow diagram for the traffic light](./media/flow_diagram.png "Flow diagram for the traffic light")

All components of the project, except the provided segment7_mux.vhd file which drives the display, were developed by myself and Ada Loveless.

Videos of the operation can be downloaded from the media folder.