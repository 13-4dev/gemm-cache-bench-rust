
--- Matrix N = 64x64 (3 matrices total: 0.05 MiB) ---
[Naive  i-j-k       ] running... mean =     1.0418 ms | std =   0.0537 ms | 95% CI = +/-   0.0153 ms |   0.503 GFLOP/s
[Tiled  B=8          ] running... mean =     0.5057 ms | std =   0.1481 ms | 95% CI = +/-   0.0421 ms |   1.037 GFLOP/s
[Tiled  B=16         ] running... mean =     0.1734 ms | std =   0.0460 ms | 95% CI = +/-   0.0131 ms |   3.023 GFLOP/s
[Tiled  B=32         ] running... mean =     0.0503 ms | std =   0.0059 ms | 95% CI = +/-   0.0017 ms |  10.428 GFLOP/s
[Tiled  B=64         ] running... mean =     0.0399 ms | std =   0.0118 ms | 95% CI = +/-   0.0033 ms |  13.151 GFLOP/s
[Tiled  B=128        ] running... mean =     0.0287 ms | std =   0.0003 ms | 95% CI = +/-   0.0001 ms |  18.281 GFLOP/s

--- Matrix N = 128x128 (3 matrices total: 0.19 MiB) ---
[Naive  i-j-k       ] running... mean =     2.6408 ms | std =   0.1505 ms | 95% CI = +/-   0.0428 ms |   1.588 GFLOP/s
[Tiled  B=8          ] running... mean =     0.9968 ms | std =   0.0889 ms | 95% CI = +/-   0.0253 ms |   4.208 GFLOP/s
[Tiled  B=16         ] running... mean =     0.6870 ms | std =   0.0353 ms | 95% CI = +/-   0.0100 ms |   6.105 GFLOP/s
[Tiled  B=32         ] running... mean =     0.2506 ms | std =   0.0027 ms | 95% CI = +/-   0.0008 ms |  16.736 GFLOP/s
[Tiled  B=64         ] running... mean =     0.1932 ms | std =   0.0264 ms | 95% CI = +/-   0.0075 ms |  21.713 GFLOP/s
[Tiled  B=128        ] running... mean =     0.1606 ms | std =   0.0069 ms | 95% CI = +/-   0.0020 ms |  26.115 GFLOP/s

--- Matrix N = 256x256 (3 matrices total: 0.75 MiB) ---
[Naive  i-j-k       ] running... mean =    21.0299 ms | std =   0.3792 ms | 95% CI = +/-   0.1078 ms |   1.596 GFLOP/s
[Tiled  B=8          ] running... mean =     7.5027 ms | std =   0.1577 ms | 95% CI = +/-   0.0448 ms |   4.472 GFLOP/s
[Tiled  B=16         ] running... mean =     5.0002 ms | std =   0.0981 ms | 95% CI = +/-   0.0279 ms |   6.711 GFLOP/s
[Tiled  B=32         ] running... mean =     1.9783 ms | std =   0.0161 ms | 95% CI = +/-   0.0046 ms |  16.962 GFLOP/s
[Tiled  B=64         ] running... mean =     1.7559 ms | std =   0.0549 ms | 95% CI = +/-   0.0156 ms |  19.110 GFLOP/s
[Tiled  B=128        ] running... mean =     1.3090 ms | std =   0.0424 ms | 95% CI = +/-   0.0121 ms |  25.634 GFLOP/s

--- Matrix N = 512x512 (3 matrices total: 3.00 MiB) ---
[Naive  i-j-k       ] running... mean =   252.2294 ms | std =  48.3620 ms | 95% CI = +/-  13.7443 ms |   1.064 GFLOP/s
[Tiled  B=8          ] running... mean =    66.6292 ms | std =   7.3064 ms | 95% CI = +/-   2.0764 ms |   4.029 GFLOP/s
[Tiled  B=16         ] running... mean =    43.5802 ms | std =   0.9468 ms | 95% CI = +/-   0.2691 ms |   6.160 GFLOP/s
[Tiled  B=32         ] running... mean =    19.2757 ms | std =   0.5630 ms | 95% CI = +/-   0.1600 ms |  13.926 GFLOP/s
[Tiled  B=64         ] running... mean =    15.5936 ms | std =   0.7679 ms | 95% CI = +/-   0.2182 ms |  17.214 GFLOP/s
[Tiled  B=128        ] running... mean =    13.3420 ms | std =   0.8514 ms | 95% CI = +/-   0.2420 ms |  20.120 GFLOP/s

--- Matrix N = 1024x1024 (3 matrices total: 12.00 MiB) ---
[Naive  i-j-k       ] running... mean =  2696.7391 ms | std = 771.3547 ms | 95% CI = +/- 219.2166 ms |   0.796 GFLOP/s
[Tiled  B=8          ] running... mean =   620.9932 ms | std =  86.8708 ms | 95% CI = +/-  24.6884 ms |   3.458 GFLOP/s
[Tiled  B=16         ] running... mean =   360.7566 ms | std =  31.0449 ms | 95% CI = +/-   8.8229 ms |   5.953 GFLOP/s
[Tiled  B=32         ] running... mean =   185.6981 ms | std =  18.7637 ms | 95% CI = +/-   5.3326 ms |  11.564 GFLOP/s
[Tiled  B=64         ] running... mean =   167.5428 ms | std =  14.0147 ms | 95% CI = +/-   3.9829 ms |  12.818 GFLOP/s
[Tiled  B=128        ] running... mean =   226.1944 ms | std =  28.2583 ms | 95% CI = +/-   8.0309 ms |   9.494 GFLOP/s

--- Matrix N = 2048x2048 (3 matrices total: 48.00 MiB) ---
[Naive  i-j-k       ] running... mean = 98306.6362 ms | std = 20601.6721 ms | 95% CI = +/- 5854.9304 ms |   0.175 GFLOP/s
[Tiled  B=8          ] running... mean =  6717.3918 ms | std = 530.4005 ms | 95% CI = +/- 150.7381 ms |   2.558 GFLOP/s
[Tiled  B=16         ] running... mean =  3727.9483 ms | std = 183.8830 ms | 95% CI = +/-  52.2590 ms |   4.608 GFLOP/s
[Tiled  B=32         ] running... mean =  1713.3131 ms | std =  63.4768 ms | 95% CI = +/-  18.0399 ms |  10.027 GFLOP/s
[Tiled  B=64         ] running... mean =  1509.4090 ms | std =  28.9303 ms | 95% CI = +/-   8.2219 ms |  11.382 GFLOP/s
[Tiled  B=128        ] running... mean =  1415.0750 ms | std = 163.3804 ms | 95% CI = +/-  46.4322 ms |  12.141 GFLOP/s

algorithm,matrix_size,block_size,iterations,mean_ms,stddev_ms,ci95_margin_ms,ci95_lower_ms,ci95_upper_ms,min_ms,max_ms,gflops
naive,64,NA,50,1.041846,0.053665,0.015251,1.026595,1.057097,1.012200,1.236400,0.5032
tiled,64,8,50,0.505730,0.148074,0.042082,0.463648,0.547812,0.290300,0.986500,1.0367
tiled,64,16,50,0.173430,0.046047,0.013086,0.160344,0.186516,0.128500,0.368500,3.0231
tiled,64,32,50,0.050276,0.005918,0.001682,0.048594,0.051958,0.047900,0.076400,10.4282
tiled,64,64,50,0.039868,0.011759,0.003342,0.036526,0.043210,0.028600,0.071000,13.1506
tiled,64,128,50,0.028680,0.000271,0.000077,0.028603,0.028757,0.028500,0.030400,18.2806
naive,128,NA,50,2.640786,0.150518,0.042777,2.598009,2.683563,2.572600,3.522400,1.5883
tiled,128,8,50,0.996836,0.088854,0.025252,0.971584,1.022088,0.969100,1.504600,4.2076
tiled,128,16,50,0.687026,0.035317,0.010037,0.676989,0.697063,0.640400,0.792000,6.1050
tiled,128,32,50,0.250622,0.002721,0.000773,0.249849,0.251395,0.249700,0.268300,16.7356
tiled,128,64,50,0.193170,0.026435,0.007513,0.185657,0.200683,0.182200,0.346500,21.7130
tiled,128,128,50,0.160608,0.006895,0.001960,0.158648,0.162568,0.158600,0.194000,26.1152
naive,256,NA,50,21.029884,0.379167,0.107758,20.922126,21.137642,19.907200,21.961900,1.5956
tiled,256,8,50,7.502702,0.157681,0.044813,7.457889,7.547515,7.187800,7.845500,4.4723
tiled,256,16,50,5.000230,0.098110,0.027882,4.972348,5.028112,4.838900,5.231500,6.7106
tiled,256,32,50,1.978258,0.016109,0.004578,1.973680,1.982836,1.926100,2.021500,16.9616
tiled,256,64,50,1.755854,0.054854,0.015589,1.740265,1.771443,1.608000,1.863500,19.1100
tiled,256,128,50,1.308994,0.042404,0.012051,1.296943,1.321045,1.255300,1.543800,25.6338
naive,512,NA,50,252.229446,48.361961,13.744317,238.485129,265.973763,221.767600,462.634000,1.0643
tiled,512,8,50,66.629174,7.306354,2.076443,64.552731,68.705617,57.922000,91.759700,4.0288
tiled,512,16,50,43.580236,0.946795,0.269076,43.311160,43.849312,42.754500,48.329800,6.1596
tiled,512,32,50,19.275712,0.562959,0.159991,19.115721,19.435703,19.052100,23.105500,13.9261
tiled,512,64,50,15.593610,0.767916,0.218239,15.375371,15.811849,15.150900,20.176100,17.2145
tiled,512,128,50,13.341986,0.851393,0.241963,13.100023,13.583949,12.643400,16.334800,20.1196
naive,1024,NA,50,2696.739060,771.354713,219.216584,2477.522476,2915.955644,1956.699900,4657.686300,0.7963
tiled,1024,8,50,620.993210,86.870817,24.688413,596.304797,645.681623,521.435800,875.249100,3.4581
tiled,1024,16,50,360.756626,31.044925,8.822870,351.933756,369.579496,344.514300,541.007000,5.9527
tiled,1024,32,50,185.698146,18.763748,5.332598,180.365548,191.030744,167.706500,253.222200,11.5644
tiled,1024,64,50,167.542772,14.014666,3.982924,163.559848,171.525696,146.992900,224.361400,12.8175
tiled,1024,128,50,226.194378,28.258348,8.030934,218.163444,234.225312,153.980300,291.221100,9.4940
naive,2048,NA,50,98306.636210,20601.672115,5854.930433,92451.705777,104161.566643,67576.252000,146556.407100,0.1748
tiled,2048,8,50,6717.391844,530.400461,150.738143,6566.653701,6868.129987,6165.020200,8875.763600,2.5575
tiled,2048,16,50,3727.948328,183.882984,52.258966,3675.689362,3780.207294,3510.889200,4390.866200,4.6084
tiled,2048,32,50,1713.313068,63.476755,18.039894,1695.273174,1731.352962,1607.088100,1906.010200,10.0273
tiled,2048,64,50,1509.408974,28.930279,8.221894,1501.187080,1517.630868,1466.983100,1609.464400,11.3819
tiled,2048,128,50,1415.074984,163.380432,46.432205,1368.642779,1461.507189,1259.964400,2032.470300,12.1406

Name                      : Intel(R) Core(TM) i5-10300H CPU @ 2.50GHz
NumberOfCores             : 4
NumberOfLogicalProcessors : 8
MaxClockSpeed             : 2496
L2CacheSize               : 1024
L3CacheSize               : 8192

Capacity             : 8589934592
ConfiguredClockSpeed : 2933

Capacity             : 8589934592
ConfiguredClockSpeed : 2933

rustc 1.97.1 (8bab26f4f 2026-07-14)

L1 256 KB L2 1MB L3 8MB

INTEL

Elapsed Time:	24.371s
CPU Time:	23.918s
Total Thread Count:	1
Paused Time:	0s

Top Hotspots
Function	Module	CPU Time	% of CPU Time
vtune_probe::gemm_naive_probe	vtune_probe.exe	10.710s	44.8%
vtune_probe::gemm_tiled_b64_probe	vtune_probe.exe	6.941s	29.0%
vtune_probe::gemm_tiled_b128_probe	vtune_probe.exe	5.208s	21.8%
core::cmp::impls::impl58::lt	vtune_probe.exe	0.725s	3.0%
core::ptr::non_null::impl15::eq	vtune_probe.exe	0.107s	0.4%
[Others]	N/A*	0.228s	1.0%

Effective CPU Utilization Histogram
Simultaneously Utilized Logical CPUs	Elapsed Time	Utilization threshold
0	0.0692017001	Idle
1	24.301309	Poor
2	0	Poor
3	0	Poor
4	0	Poor
5	0	Poor
6	0	Poor
7	0	Ok
8	0	Ideal

Collection and Platform Info
Application Command Line:	A:\prog\studi\gemm_cache_bench\target\release\vtune_probe.exe
Operating System:	Microsoft Windows 10
Computer Name:	DESKTOP-O1E5NRH
Result Size:	4.0 MB
Collection start time:	02:47:18 28/11/2026 UTC
Collection stop time:	02:47:43 28/11/2026 UTC
Collector Type:	User-mode sampling and tracing
Finalization mode: Fast. If the number of collected samples exceeds the threshold, this mode limits the number of processed samples to speed up post-processing.
CPU
Name:	Unknown
Frequency:	2.5 GHz
Logical CPU Count:	8
Cache Allocation Technology
Level 2 capability:	not detected
Level 3 capability:	not detected

CPU
Name:	Unknown
Frequency:	2.5 GHz
Logical CPU Count:	8
Cache Allocation Technology
Level 2 capability:	not detected
Level 3 capability:	not detected

Address	Source Line	Assembly	CPU Time: Total	CPU Time: Self
0x140001030	0	Block 1: 0x140001030	56	push r15 0x140001032	56	push r14
0x140001034	56	push r13 0x140001036	56	push r12 0x140001038	56	push rsi
0x140001039	56	push rdi 0x14000103a	56	push rbp 0x14000103b	56	push rbx
0x14000103c	56	sub rsp, 0x38 0x140001040	56	mov rax, qword ptr [rsp+0xa8]
0x140001048	56	mov rsi, qword ptr [rsp+0xa0] 0x140001050	57	add rcx, 0xc
0x140001054	57	xor ebx, ebx 0x140001056	57	xor edi, edi 0x140001058	57	nop dword
ptr [rax+rax1] 0x140001060	0	Block 2: 0x140001060	57	mov r14, rbx
0x140001063	57	inc rbx 0x140001066	57	shl r14, 0xa 0x14000106a	57	mov
r15d, 0x800 0x140001070	57	xor r10d, r10d 0x140001073	57	cs nop word ptr
[rax+rax1] 0x140001080	0	Block 3: 0x140001080	58	lea r12, ptr [r10+0x1]
0x140001084	58	vxorps xmm0, xmm0, xmm0 0x140001088	58	mov r13, r15
0x14000108b	58	xor ebp, ebp 0x14000108d	58	nop dword ptr [rax]
0x140001090	0	Block 4: 0x140001090	61	lea r11, ptr [rdi+rbp1] 0x140001094	61	cmp
r11, rdx 0x140001097	61	jnb 0x1400011c7 <Block 17> 0x14000109d	0	Block 5:
0x14000109d	61	lea r11, ptr [r13-0x800]	1.1%	0.257s 0x1400010a4	61	cmp r11, r9
0x1400010a7	61	jnb 0x1400011db <Block 20> 0x1400010ad	0	Block 6:
0x1400010ad	61	lea r11, ptr [rdi+rbp1] 0x1400010b1	61	inc r11 0x1400010b4	61	cmp
r11, rdx	0.4%	0.106s 0x1400010b7	61	jnb 0x1400011c7 <Block 17>
0x1400010bd	0	Block 7: 0x1400010bd	61	lea r11, ptr [r13-0x400]
0x1400010c4	61	cmp r11, r9 0x1400010c7	61	jnb 0x1400011db <Block 20>
0x1400010cd	0	Block 8: 0x1400010cd	61	lea r11, ptr [rdi+rbp1] 0x1400010d1	61	add
r11, 0x2	1.3%	0.301s 0x1400010d5	61	cmp r11, rdx 0x1400010d8	61	jnb 0x1400011c7
<Block 17> 0x1400010de	0	Block 9: 0x1400010de	61	cmp r13, r9
0x1400010e1	61	jnb 0x1400011d8 <Block 19> 0x1400010e7	0	Block 10:
0x1400010e7	61	lea r11, ptr [rdi+rbp1] 0x1400010eb	61	add r11, 0x3	0.8%	0.196s
0x1400010ef	61	cmp r11, rdx	0.1%	0.015s 0x1400010f2	61	jnb 0x1400011c7
<Block 17> 0x1400010f8	0	Block 11: 0x1400010f8	61	lea r11, ptr [r13+0x400]
0x1400010ff	61	cmp r11, r9 0x140001102	61	jnb 0x1400011db <Block 20>
0x140001108	0	Block 12: 0x140001108	61	vmovss xmm1, dword ptr
[rcx+rbp4-0xc]	0.8%	0.181s 0x14000110e	61	vmulss xmm1, xmm1, dword ptr
[r8+r134-0x2000]	0.3%	0.061s 0x140001118	61	vaddss xmm0, xmm0, xmm1	13.9%	3.314s
0x14000111c	61	vmovss xmm1, dword ptr [rcx+rbp4-0x8]	2.5%	0.605s
0x140001122	61	vmulss xmm1, xmm1, dword ptr [r8+r134-0x1000]
0x14000112c	61	vaddss xmm0, xmm0, xmm1	7.0%	1.664s 0x140001130	61	vmovss xmm1,
dword ptr [rcx+rbp4-0x4]	1.6%	0.394s 0x140001136	61	vmulss xmm1, xmm1, dword ptr
[r8+r134]	0.1%	0.015s 0x14000113c	61	vaddss xmm0, xmm0, xmm1	5.9%	1.421s
0x140001140	61	vmovss xmm1, dword ptr [rcx+rbp4]	4.2%	1.003s 0x140001145	61	add
rbp, 0x4	0.1%	0.015s 0x140001149	61	vmulss xmm1, xmm1, dword ptr
[r8+r134+0x1000] 0x140001153	61	vaddss xmm0, xmm0, xmm1	4.9%	1.161s
0x140001157	60	add r13, 0x1000 0x14000115e	60	cmp rbp, 0x400
0x140001165	60	jnz 0x140001090 <Block 4> 0x14000116b	0	Block 13:
0x14000116b	63	add r10, r14 0x14000116e	63	cmp r10, rax
0x140001171	63	jnb 0x1400011ef <Block 22> 0x140001173	0	Block 14:
0x140001173	63	vmovss dword ptr [rsi+r10*4], xmm0 0x140001179	58	inc r15
0x14000117c	58	mov r10, r12 0x14000117f	58	cmp r12, 0x400
0x140001186	58	jnz 0x140001080 <Block 3> 0x14000118c	0	Block 15:
0x14000118c	57	add rcx, 0x1000 0x140001193	57	add rdi, 0x400 0x14000119a	57	cmp
rbx, 0x400 0x1400011a1	57	jnz 0x140001060 <Block 2> 0x1400011a7	0	Block 16:
0x1400011a7	66	mov qword ptr [rsp+0x28], rsi 0x1400011ac	66	mov qword ptr
[rsp+0x30], rax 0x1400011b1	66	lea rax, ptr [rsp+0x28] 0x1400011b6	67	add
rsp, 0x38 0x1400011ba	67	pop rbx 0x1400011bb	67	pop rbp 0x1400011bc	67	pop rdi
0x1400011bd	67	pop rsi 0x1400011be	67	pop r12 0x1400011c0	67	pop r13
0x1400011c2	67	pop r14 0x1400011c4	67	pop r15 0x1400011c6	67	ret
0x1400011c7	0	Block 17: 0x1400011c7	61	lea r8, ptr [rip+0x1728a]
0x1400011ce	61	mov rcx, r11 0x1400011d1	61	call 0x1400174f3
core::panicking::panic_bounds_check 0x1400011d6	0	Block 18: 0x1400011d6	61	ud2
0x1400011d8	0	Block 19: 0x1400011d8	61	mov r11, r13 0x1400011db	0	Block 20:
0x1400011db	61	lea r8, ptr [rip+0x1728e] 0x1400011e2	61	mov rcx, r11
0x1400011e5	61	mov rdx, r9 0x1400011e8	61	call 0x1400174f3
core::panicking::panic_bounds_check 0x1400011ed	0	Block 21: 0x1400011ed	61	ud2
0x1400011ef	0	Block 22: 0x1400011ef	63	lea r8, ptr [rip+0x1724a]
0x1400011f6	63	mov rcx, r10 0x1400011f9	63	mov rdx, rax
0x1400011fc	63	call 0x1400174f3 core::panicking::panic_bounds_check
0x140001201	0	Block 23: 0x140001201	63	ud2


Address	Source Line	Assembly	CPU Time: Total	CPU Time: Self
0x140001210	0	Block 1: 0x140001210	70	push r15 0x140001212	70	push r14
0x140001214	70	push r13 0x140001216	70	push r12 0x140001218	70	push rsi
0x140001219	70	push rdi 0x14000121a	70	push rbp 0x14000121b	70	push rbx
0x14000121c	70	sub rsp, 0x78 0x140001220	70	mov rax, r8 0x140001223	70	mov r15,
rcx 0x140001226	70	mov rdi, qword ptr [rsp+0xe0] 0x14000122e	70	mov r10d, 0x10
0x140001234	70	mov r8d, 0x40 0x14000123a	70	xor ecx, ecx 0x14000123c	0	Block 2:
0x14000123c	72	lea r11, ptr [rcx+0x40] 0x140001240	72	mov qword ptr [rsp+0x28],
r11 0x140001245	72	dec r10 0x140001248	72	mov qword ptr [rsp+0x30], r10
0x14000124d	72	xor ebx, ebx 0x14000124f	72	mov r10d, 0x10 0x140001255	72	mov
qword ptr [rsp+0x38], r15 0x14000125a	72	mov qword ptr [rsp+0x48], rcx
0x14000125f	0	Block 3: 0x14000125f	74	lea r13, ptr [rbx+0x40] 0x140001263	74	dec
r10 0x140001266	74	mov qword ptr [rsp+0x40], r10 0x14000126b	74	mov r10d, 0x10
0x140001271	74	mov rbp, rbx 0x140001274	74	xor r12d, r12d 0x140001277	0	Block 4:
0x140001277	76	mov qword ptr [rsp+0x50], r12 0x14000127c	76	add r12, 0x40
0x140001280	76	dec r10 0x140001283	76	mov qword ptr [rsp+0x60], r10
0x140001288	76	mov qword ptr [rsp+0x58], r15 0x14000128d	76	nop dword ptr [rax]
0x140001290	0	Block 5: 0x140001290	79	mov r11, rcx 0x140001293	79	shl r11, 0xa
0x140001297	79	lea r10, ptr [r11+rbx1] 0x14000129b	79	lea rsi, ptr [r11+r131]
0x14000129f	79	cmp rsi, qword ptr [rsp+0xe8] 0x1400012a7	79	jnbe 0x140001476
<Block 17> 0x1400012ad	0	Block 6: 0x1400012ad	80	lea rsi, ptr [r11+r121]
0x1400012b1	80	cmp rsi, rdx 0x1400012b4	80	jnbe 0x140001495 <Block 19>
0x1400012ba	0	Block 7: 0x1400012ba	80	inc rcx 0x1400012bd	80	mov r11, rbp
0x1400012c0	80	xor r14d, r14d 0x1400012c3	80	cs nop word ptr [rax+rax1]
0x1400012d0	0	Block 8: 0x1400012d0	83	lea rsi, ptr [r11+0x40] 0x1400012d4	83	cmp
rsi, r9 0x1400012d7	83	jnbe 0x140001459 <Block 15> 0x1400012dd	0	Block 9:
0x1400012dd	85	vbroadcastss ymm0, dword ptr [r15+r141]	0.1%	0.015s
0x1400012e3	85	add r14, 0x4	2.1%	0.501s 0x1400012e7	85	vmulps ymm1, ymm0,
ymmword ptr [rax+r114] 0x1400012ed	85	vmulps ymm2, ymm0, ymmword ptr
[rax+r114+0x20]	5.9%	1.410s 0x1400012f4	85	vmulps ymm3, ymm0, ymmword ptr
[rax+r114+0x40]	0.9%	0.227s 0x1400012fb	85	vmulps ymm4, ymm0, ymmword ptr
[rax+r114+0x60]	3.7%	0.894s 0x140001302	85	vaddps ymm1, ymm1, ymmword ptr
[rdi+r104]	0.9%	0.227s 0x140001308	85	vaddps ymm2, ymm2, ymmword ptr
[rdi+r104+0x20]	0.9%	0.211s 0x14000130f	85	vaddps ymm3, ymm3, ymmword ptr
[rdi+r104+0x40]	0.6%	0.136s 0x140001316	85	vaddps ymm4, ymm4, ymmword ptr
[rdi+r104+0x60]	0.6%	0.151s 0x14000131d	85	vmovups ymmword ptr [rdi+r104],
ymm1	0.7%	0.166s 0x140001323	85	vmovups ymmword ptr [rdi+r104+0x20],
ymm2	0.6%	0.136s 0x14000132a	85	vmovups ymmword ptr [rdi+r104+0x40], ymm3
0x140001331	85	vmovups ymmword ptr [rdi+r104+0x60], ymm4	0.3%	0.060s
0x140001338	85	vmulps ymm1, ymm0, ymmword ptr [rax+r114+0x80]
0x140001342	85	vmulps ymm2, ymm0, ymmword ptr [rax+r114+0xa0]	3.7%	0.880s
0x14000134c	85	vmulps ymm3, ymm0, ymmword ptr [rax+r114+0xc0]	0.9%	0.210s
0x140001356	85	vmulps ymm0, ymm0, ymmword ptr [rax+r114+0xe0]	2.5%	0.605s
0x140001360	85	vaddps ymm1, ymm1, ymmword ptr [rdi+r104+0x80]	0.9%	0.211s
0x14000136a	85	vaddps ymm2, ymm2, ymmword ptr [rdi+r104+0xa0]	0.6%	0.150s
0x140001374	85	vaddps ymm3, ymm3, ymmword ptr [rdi+r104+0xc0]	0.6%	0.152s
0x14000137e	85	vaddps ymm0, ymm0, ymmword ptr [rdi+r104+0xe0]	1.1%	0.254s
0x140001388	85	vmovups ymmword ptr [rdi+r104+0x80], ymm1	0.6%	0.150s
0x140001392	85	vmovups ymmword ptr [rdi+r104+0xa0], ymm2	0.1%	0.029s
0x14000139c	85	vmovups ymmword ptr [rdi+r104+0xc0], ymm3 0x1400013a6	85	vmovups
ymmword ptr [rdi+r10*4+0xe0], ymm0	0.7%	0.165s 0x1400013b0	81	add r11, 0x400
0x1400013b7	81	cmp r14, 0x100 0x1400013be	81	jnz 0x1400012d0 <Block 8>
0x1400013c4	0	Block 10: 0x1400013c4	78	add r15, 0x1000 0x1400013cb	78	cmp rcx,
r8 0x1400013ce	78	jnz 0x140001290 <Block 5> 0x1400013d4	0	Block 11:
0x1400013d4	76	add rbp, 0x10000 0x1400013db	76	mov r15, qword ptr [rsp+0x58]
0x1400013e0	76	add r15, 0x100 0x1400013e7	76	mov r10, qword ptr [rsp+0x60]
0x1400013ec	76	test r10, r10 0x1400013ef	76	mov rcx, qword ptr [rsp+0x48]
0x1400013f4	76	jnz 0x140001277 <Block 4> 0x1400013fa	0	Block 12:
0x1400013fa	74	mov rbx, r13 0x1400013fd	74	mov r10, qword ptr [rsp+0x40]
0x140001402	74	test r10, r10 0x140001405	74	mov r15, qword ptr [rsp+0x38]
0x14000140a	74	jnz 0x14000125f <Block 3> 0x140001410	0	Block 13:
0x140001410	72	add r8, 0x40 0x140001414	72	add r15, 0x40000 0x14000141b	72	mov
r10, qword ptr [rsp+0x30] 0x140001420	72	test r10, r10 0x140001423	72	mov rcx,
qword ptr [rsp+0x28] 0x140001428	72	jnz 0x14000123c <Block 2>
0x14000142e	0	Block 14: 0x14000142e	92	mov qword ptr [rsp+0x68], rdi
0x140001433	92	mov rax, qword ptr [rsp+0xe8] 0x14000143b	92	mov qword ptr
[rsp+0x70], rax 0x140001440	92	lea rax, ptr [rsp+0x68] 0x140001445	93	add
rsp, 0x78 0x140001449	93	pop rbx 0x14000144a	93	pop rbp 0x14000144b	93	pop rdi
0x14000144c	93	pop rsi 0x14000144d	93	pop r12 0x14000144f	93	pop r13
0x140001451	93	pop r14 0x140001453	93	pop r15 0x140001455	93	vzeroupper
0x140001458	93	ret 0x140001459	0	Block 15: 0x140001459	83	lea rax, ptr
[rip+0x17028] 0x140001460	83	mov rcx, r11 0x140001463	83	mov rdx, rsi
0x140001466	83	mov r8, r9 0x140001469	83	mov r9, rax 0x14000146c	83	vzeroupper
0x14000146f	83	call 0x140017700 core::slice::index::slice_index_fail
0x140001474	0	Block 16: 0x140001474	83	ud2 0x140001476	0	Block 17:
0x140001476	79	lea r9, ptr [rip+0x1703b] 0x14000147d	79	mov rcx, r10
0x140001480	79	mov rdx, rsi 0x140001483	79	mov r8, qword ptr [rsp+0xe8]
0x14000148b	79	vzeroupper 0x14000148e	79	call 0x140017700
core::slice::index::slice_index_fail 0x140001493	0	Block 18: 0x140001493	79	ud2
0x140001495	0	Block 19: 0x140001495	80	add r11, qword ptr [rsp+0x50]
0x14000149a	80	lea r9, ptr [rip+0x16fff] 0x1400014a1	80	mov rcx, r11
0x1400014a4	80	mov r8, rdx 0x1400014a7	80	mov rdx, rsi 0x1400014aa	80	vzeroupper
0x1400014ad	80	call 0x140017700 core::slice::index::slice_index_fail
0x1400014b2	0	Block 20: 0x1400014b2	80	ud2


Address	Source Line	Assembly	CPU Time: Total	CPU Time: Self
0x1400014c0	0	Block 1: 0x1400014c0	96	push r15 0x1400014c2	96	push r14
0x1400014c4	96	push r13 0x1400014c6	96	push r12 0x1400014c8	96	push rsi
0x1400014c9	96	push rdi 0x1400014ca	96	push rbp 0x1400014cb	96	push rbx
0x1400014cc	96	sub rsp, 0x78 0x1400014d0	96	mov rax, r8 0x1400014d3	96	mov r15,
rcx 0x1400014d6	96	mov rdi, qword ptr [rsp+0xe0] 0x1400014de	96	mov r10d, 0x8
0x1400014e4	96	mov r8d, 0x80 0x1400014ea	96	xor ecx, ecx 0x1400014ec	0	Block 2:
0x1400014ec	98	lea r11, ptr [rcx+0x80] 0x1400014f3	98	mov qword ptr [rsp+0x28],
r11 0x1400014f8	98	dec r10 0x1400014fb	98	mov qword ptr [rsp+0x30], r10
0x140001500	98	xor ebx, ebx 0x140001502	98	mov r10d, 0x8 0x140001508	98	mov
qword ptr [rsp+0x38], r15 0x14000150d	98	mov qword ptr [rsp+0x48], rcx
0x140001512	0	Block 3: 0x140001512	100	lea r13, ptr [rbx+0x80]
0x140001519	100	dec r10 0x14000151c	100	mov qword ptr [rsp+0x40], r10
0x140001521	100	mov r10d, 0x8 0x140001527	100	mov rbp, rbx 0x14000152a	100	xor
r12d, r12d 0x14000152d	0	Block 4: 0x14000152d	102	mov qword ptr [rsp+0x50], r12
0x140001532	102	add r12, 0x80 0x140001539	102	dec r10 0x14000153c	102	mov qword
ptr [rsp+0x60], r10 0x140001541	102	mov qword ptr [rsp+0x58], r15
0x140001546	102	cs nop word ptr [rax+rax1] 0x140001550	0	Block 5:
0x140001550	105	mov r11, rcx 0x140001553	105	shl r11, 0xa 0x140001557	105	lea
r10, ptr [r11+rbx1] 0x14000155b	105	lea rsi, ptr [r11+r131] 0x14000155f	105	cmp
rsi, qword ptr [rsp+0xe8] 0x140001567	105	jnbe 0x140001829 <Block 17>
0x14000156d	0	Block 6: 0x14000156d	106	lea rsi, ptr [r11+r121]
0x140001571	106	cmp rsi, rdx 0x140001574	106	jnbe 0x140001848 <Block 19>
0x14000157a	0	Block 7: 0x14000157a	106	inc rcx 0x14000157d	106	mov r11, rbp
0x140001580	106	xor r14d, r14d 0x140001583	106	cs nop word ptr [rax+rax1]
0x140001590	0	Block 8: 0x140001590	109	lea rsi, ptr [r11+0x80]
0x140001597	109	cmp rsi, r9 0x14000159a	109	jnbe 0x14000180c <Block 15>
0x1400015a0	0	Block 9: 0x1400015a0	111	vbroadcastss ymm0, dword ptr [r15+r141]
0x1400015a6	111	add r14, 0x4	0.5%	121.450ms 0x1400015aa	111	vmulps ymm1, ymm0,
ymmword ptr [rax+r114] 0x1400015b0	111	vmulps ymm2, ymm0, ymmword ptr
[rax+r114+0x20]	3.9%	927.582ms 0x1400015b7	111	vmulps ymm3, ymm0, ymmword ptr
[rax+r114+0x40]	1.0%	228.310ms 0x1400015be	111	vmulps ymm4, ymm0, ymmword ptr
[rax+r114+0x60]	1.2%	289.255ms 0x1400015c5	111	vaddps ymm1, ymm1, ymmword ptr
[rdi+r104]	0.7%	166.206ms 0x1400015cb	111	vaddps ymm2, ymm2, ymmword ptr
[rdi+r104+0x20]	0.6%	136.206ms 0x1400015d2	111	vaddps ymm3, ymm3, ymmword ptr
[rdi+r104+0x40]	0.1%	30.641ms 0x1400015d9	111	vaddps ymm4, ymm4, ymmword ptr
[rdi+r104+0x60]	0.1%	30.383ms 0x1400015e0	111	vmovups ymmword ptr [rdi+r104],
ymm1	0.2%	45.118ms 0x1400015e6	111	vmovups ymmword ptr [rdi+r104+0x20],
ymm2	0.3%	60.449ms 0x1400015ed	111	vmovups ymmword ptr [rdi+r104+0x40], ymm3
0x1400015f4	111	vmovups ymmword ptr [rdi+r104+0x60], ymm4	0.1%	14.428ms
0x1400015fb	111	vmulps ymm1, ymm0, ymmword ptr [rax+r114+0x80]
0x140001605	111	vmulps ymm2, ymm0, ymmword ptr [rax+r114+0xa0]	1.5%	366.399ms
0x14000160f	111	vmulps ymm3, ymm0, ymmword ptr [rax+r114+0xc0]	0.2%	45.773ms
0x140001619	111	vmulps ymm4, ymm0, ymmword ptr [rax+r114+0xe0]	0.9%	212.421ms
0x140001623	111	vaddps ymm1, ymm1, ymmword ptr [rdi+r104+0x80]	0.4%	91.501ms
0x14000162d	111	vaddps ymm2, ymm2, ymmword ptr [rdi+r104+0xa0]	0.2%	44.816ms
0x140001637	111	vaddps ymm3, ymm3, ymmword ptr [rdi+r104+0xc0]	0.4%	106.555ms
0x140001641	111	vaddps ymm4, ymm4, ymmword ptr [rdi+r104+0xe0]	0.3%	60.290ms
0x14000164b	111	vmovups ymmword ptr [rdi+r104+0x80], ymm1	0.4%	91.631ms
0x140001655	111	vmovups ymmword ptr [rdi+r104+0xa0], ymm2	0.1%	15.264ms
0x14000165f	111	vmovups ymmword ptr [rdi+r104+0xc0], ymm3
0x140001669	111	vmovups ymmword ptr [rdi+r104+0xe0], ymm4	0.2%	45.553ms
0x140001673	111	vmulps ymm1, ymm0, ymmword ptr [rax+r114+0x100]
0x14000167d	111	vmulps ymm2, ymm0, ymmword ptr [rax+r114+0x120]	1.6%	380.156ms
0x140001687	111	vmulps ymm3, ymm0, ymmword ptr [rax+r114+0x140]	0.3%	60.100ms
0x140001691	111	vmulps ymm4, ymm0, ymmword ptr [rax+r114+0x160]	1.0%	242.685ms
0x14000169b	111	vaddps ymm1, ymm1, ymmword ptr [rdi+r104+0x100]	0.5%	120.958ms
0x1400016a5	111	vaddps ymm2, ymm2, ymmword ptr [rdi+r104+0x120]	0.2%	44.912ms
0x1400016af	111	vaddps ymm3, ymm3, ymmword ptr [rdi+r104+0x140]	0.3%	60.454ms
0x1400016b9	111	vaddps ymm4, ymm4, ymmword ptr [rdi+r104+0x160]	0.2%	45.362ms
0x1400016c3	111	vmovups ymmword ptr [rdi+r104+0x100], ymm1	0.1%	30.126ms
0x1400016cd	111	vmovups ymmword ptr [rdi+r104+0x120], ymm2	0.1%	30.459ms
0x1400016d7	111	vmovups ymmword ptr [rdi+r104+0x140], ymm3
0x1400016e1	111	vmovups ymmword ptr [rdi+r104+0x160], ymm4	0.1%	30.454ms
0x1400016eb	111	vmulps ymm1, ymm0, ymmword ptr [rax+r114+0x180]
0x1400016f5	111	vmulps ymm2, ymm0, ymmword ptr [rax+r114+0x1a0]	1.1%	258.836ms
0x1400016ff	111	vmulps ymm3, ymm0, ymmword ptr [rax+r114+0x1c0]	0.3%	75.400ms
0x140001709	111	vmulps ymm0, ymm0, ymmword ptr [rax+r114+0x1e0]	0.6%	152.703ms
0x140001713	111	vaddps ymm1, ymm1, ymmword ptr [rdi+r104+0x180]	0.4%	104.681ms
0x14000171d	111	vaddps ymm2, ymm2, ymmword ptr [rdi+r104+0x1a0]	0.3%	75.946ms
0x140001727	111	vaddps ymm3, ymm3, ymmword ptr [rdi+r104+0x1c0]	0.3%	75.964ms
0x140001731	111	vaddps ymm0, ymm0, ymmword ptr [rdi+r104+0x1e0]	0.4%	106.330ms
0x14000173b	111	vmovups ymmword ptr [rdi+r104+0x180], ymm1	0.3%	75.265ms
0x140001745	111	vmovups ymmword ptr [rdi+r104+0x1a0], ymm2	0.2%	45.934ms
0x14000174f	111	vmovups ymmword ptr [rdi+r104+0x1c0], ymm3
0x140001759	111	vmovups ymmword ptr [rdi+r104+0x1e0], ymm0	0.3%	60.686ms
0x140001763	107	add r11, 0x400 0x14000176a	107	cmp r14, 0x200
0x140001771	107	jnz 0x140001590 <Block 8> 0x140001777	0	Block 10:
0x140001777	104	add r15, 0x1000 0x14000177e	104	cmp rcx, r8
0x140001781	104	jnz 0x140001550 <Block 5> 0x140001787	0	Block 11:
0x140001787	102	add rbp, 0x20000 0x14000178e	102	mov r15, qword ptr [rsp+0x58]
0x140001793	102	add r15, 0x200 0x14000179a	102	mov r10, qword ptr [rsp+0x60]
0x14000179f	102	test r10, r10 0x1400017a2	102	mov rcx, qword ptr [rsp+0x48]
0x1400017a7	102	jnz 0x14000152d <Block 4> 0x1400017ad	0	Block 12:
0x1400017ad	100	mov rbx, r13 0x1400017b0	100	mov r10, qword ptr [rsp+0x40]
0x1400017b5	100	test r10, r10 0x1400017b8	100	mov r15, qword ptr [rsp+0x38]
0x1400017bd	100	jnz 0x140001512 <Block 3> 0x1400017c3	0	Block 13:
0x1400017c3	98	sub r8, 0xffffffffffffff80 0x1400017c7	98	add r15, 0x80000
0x1400017ce	98	mov r10, qword ptr [rsp+0x30] 0x1400017d3	98	test r10, r10
0x1400017d6	98	mov rcx, qword ptr [rsp+0x28] 0x1400017db	98	jnz 0x1400014ec
<Block 2> 0x1400017e1	0	Block 14: 0x1400017e1	118	mov qword ptr [rsp+0x68], rdi
0x1400017e6	118	mov rax, qword ptr [rsp+0xe8] 0x1400017ee	118	mov qword ptr
[rsp+0x70], rax 0x1400017f3	118	lea rax, ptr [rsp+0x68] 0x1400017f8	119	add
rsp, 0x78 0x1400017fc	119	pop rbx 0x1400017fd	119	pop rbp 0x1400017fe	119	pop
rdi 0x1400017ff	119	pop rsi 0x140001800	119	pop r12 0x140001802	119	pop r13
0x140001804	119	pop r14 0x140001806	119	pop r15 0x140001808	119	vzeroupper
0x14000180b	119	ret 0x14000180c	0	Block 15: 0x14000180c	109	lea rax, ptr
[rip+0x16cbd] 0x140001813	109	mov rcx, r11 0x140001816	109	mov rdx, rsi
0x140001819	109	mov r8, r9 0x14000181c	109	mov r9, rax
0x14000181f	109	vzeroupper 0x140001822	109	call 0x140017700
core::slice::index::slice_index_fail 0x140001827	0	Block 16: 0x140001827	109	ud2
0x140001829	0	Block 17: 0x140001829	105	lea r9, ptr [rip+0x16cd0]
0x140001830	105	mov rcx, r10 0x140001833	105	mov rdx, rsi 0x140001836	105	mov
r8, qword ptr [rsp+0xe8] 0x14000183e	105	vzeroupper
0x140001841	105	call 0x140017700 core::slice::index::slice_index_fail
0x140001846	0	Block 18: 0x140001846	105	ud2 0x140001848	0	Block 19:
0x140001848	106	add r11, qword ptr [rsp+0x50] 0x14000184d	106	lea r9, ptr
[rip+0x16c94] 0x140001854	106	mov rcx, r11 0x140001857	106	mov r8, rdx
0x14000185a	106	mov rdx, rsi 0x14000185d	106	vzeroupper
0x140001860	106	call 0x140017700 core::slice::index::slice_index_fail
0x140001865	0	Block 20: 0x140001865	106	ud2

