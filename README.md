# Cuda Matrix Sums
A row & column summation program utilizing the CUDA parallel computing platform.

## Requirements
* a C++ compiler
* CUDA developer environment
* GNU make
* Cmake

## How to use
```bash
git clone git@github.com:sz3kz/Cuda-Matrix-Sums.git
cd Cuda-Matrix-Sums
nix-shell # for NixOS, other linux distros should have the necessary software be available for the repository
mkdir build && cd build/
cmake ..
make
./compute
```
## Profiling
The program was then profiled as `constexpr unsigned int VECTOR_DIMENSION = 16384;`.
The profiler used is [Nsight Compute CLI](https://docs.nvidia.com/nsight-compute/NsightComputeCli/index.html).

<details>
  <summary>
    Full profile
  </summary>

  ```bash
  sumRows(const int *, int *, unsigned int) (1639, 1, 1)x(10, 1, 1), Context 1, Stream 7, Device 0, CC 7.5
    Section: GPU Speed Of Light Throughput
    ----------------------- ----------- -------------
    Metric Name             Metric Unit  Metric Value
    ----------------------- ----------- -------------
    DRAM Frequency                  Ghz          6.01
    SM Frequency                    Ghz          1.36
    Elapsed Cycles                cycle    34,237,318
    Memory Throughput                 %         49.14
    DRAM Throughput                   %         22.28
    Duration                         ms         25.08
    L1/TEX Cache Throughput           %         98.28
    L2 Cache Throughput               %         13.04
    SM Active Cycles              cycle 33,659,196.38
    Compute (SM) Throughput           %          9.83
    ----------------------- ----------- -------------

    OPT   This workload exhibits low compute throughput and memory bandwidth utilization relative to the peak           
          performance of this device. Achieved compute throughput and/or memory bandwidth below 60.0% of peak           
          typically indicate latency issues. Look at Scheduler Statistics and Warp State Statistics for potential       
          reasons.                                                                                                      

    Section: Launch Statistics
    -------------------------------- --------------- ---------------
    Metric Name                          Metric Unit    Metric Value
    -------------------------------- --------------- ---------------
    Block Size                                                    10
    Function Cache Configuration                     CachePreferNone
    Grid Size                                                  1,639
    Registers Per Thread             register/thread              26
    Shared Memory Configuration Size           Kbyte           32.77
    Driver Shared Memory Per Block        byte/block               0
    Dynamic Shared Memory Per Block       byte/block               0
    Static Shared Memory Per Block        byte/block               0
    # SMs                                         SM              16
    Stack Size                                                 1,024
    Threads                                   thread          16,390
    # TPCs                                                         8
    Enabled TPC IDs                                              all
    Uses Green Context                                             0
    Waves Per SM                                                6.40
    -------------------------------- --------------- ---------------

    OPT   Est. Speedup: 68.75%                                                                                          
          Threads are executed in groups of 32 threads called warps. This kernel launch is configured to execute 10     
          threads per block. Consequently, some threads in a warp are masked off and those hardware resources are       
          unused. Try changing the number of threads per block to be a multiple of 32 threads. Between 128 and 256      
          threads per block is a good initial range for experimentation. Use smaller thread blocks rather than one      
          large thread block per multiprocessor if latency affects performance.  This is particularly beneficial to     
          kernels that frequently call __syncthreads(). See the Hardware Model                                          
          (https://docs.nvidia.com/nsight-compute/ProfilingGuide/index.html#metrics-hw-model) description for more      
          details on launch configurations.                                                                             

    Section: Occupancy
    ------------------------------- ----------- ------------
    Metric Name                     Metric Unit Metric Value
    ------------------------------- ----------- ------------
    Block Limit SM                        block           16
    Block Limit Registers                 block           64
    Block Limit Shared Mem                block           16
    Block Limit Warps                     block           32
    Theoretical Active Warps per SM        warp           16
    Theoretical Occupancy                     %           50
    Achieved Occupancy                        %        48.55
    Achieved Active Warps Per SM           warp        15.54
    ------------------------------- ----------- ------------

    OPT   Est. Local Speedup: 50%                                                                                       
          The 4.00 theoretical warps per scheduler this kernel can issue according to its occupancy are below the       
          hardware maximum of 8. This kernel's theoretical occupancy (50.0%) is limited by the number of blocks that    
          can fit on the SM, and the required amount of shared memory.                                                  

    Section: GPU and Memory Workload Distribution
    -------------------------- ----------- -------------
    Metric Name                Metric Unit  Metric Value
    -------------------------- ----------- -------------
    Average DRAM Active Cycles       cycle    33,594,828
    Total DRAM Elapsed Cycles        cycle   603,191,296
    Average L1 Active Cycles         cycle 33,659,196.38
    Total L1 Elapsed Cycles          cycle   546,642,656
    Average L2 Active Cycles         cycle 32,301,384.50
    Total L2 Elapsed Cycles          cycle   258,829,696
    Average SM Active Cycles         cycle 33,659,196.38
    Total SM Elapsed Cycles          cycle   546,642,656
    Average SMSP Active Cycles       cycle 33,644,008.86
    Total SMSP Elapsed Cycles        cycle 2,186,570,624
    -------------------------- ----------- -------------

  sumColumns(const int *, int *, unsigned int) (1639, 1, 1)x(10, 1, 1), Context 1, Stream 7, Device 0, CC 7.5
    Section: GPU Speed Of Light Throughput
    ----------------------- ----------- -------------
    Metric Name             Metric Unit  Metric Value
    ----------------------- ----------- -------------
    DRAM Frequency                  Ghz          5.95
    SM Frequency                    Ghz          1.34
    Elapsed Cycles                cycle    19,682,798
    Memory Throughput                 %         41.37
    DRAM Throughput                   %         41.37
    Duration                         ms         14.58
    L1/TEX Cache Throughput           %         17.51
    L2 Cache Throughput               %         34.66
    SM Active Cycles              cycle 19,266,361.44
    Compute (SM) Throughput           %         16.89
    ----------------------- ----------- -------------

    OPT   This workload exhibits low compute throughput and memory bandwidth utilization relative to the peak           
          performance of this device. Achieved compute throughput and/or memory bandwidth below 60.0% of peak           
          typically indicate latency issues. Look at Scheduler Statistics and Warp State Statistics for potential       
          reasons.                                                                                                      

    Section: Launch Statistics
    -------------------------------- --------------- ---------------
    Metric Name                          Metric Unit    Metric Value
    -------------------------------- --------------- ---------------
    Block Size                                                    10
    Function Cache Configuration                     CachePreferNone
    Grid Size                                                  1,639
    Registers Per Thread             register/thread              21
    Shared Memory Configuration Size           Kbyte           32.77
    Driver Shared Memory Per Block        byte/block               0
    Dynamic Shared Memory Per Block       byte/block               0
    Static Shared Memory Per Block        byte/block               0
    # SMs                                         SM              16
    Stack Size                                                 1,024
    Threads                                   thread          16,390
    # TPCs                                                         8
    Enabled TPC IDs                                              all
    Uses Green Context                                             0
    Waves Per SM                                                6.40
    -------------------------------- --------------- ---------------

    OPT   Est. Speedup: 68.75%                                                                                          
          Threads are executed in groups of 32 threads called warps. This kernel launch is configured to execute 10     
          threads per block. Consequently, some threads in a warp are masked off and those hardware resources are       
          unused. Try changing the number of threads per block to be a multiple of 32 threads. Between 128 and 256      
          threads per block is a good initial range for experimentation. Use smaller thread blocks rather than one      
          large thread block per multiprocessor if latency affects performance.  This is particularly beneficial to     
          kernels that frequently call __syncthreads(). See the Hardware Model                                          
          (https://docs.nvidia.com/nsight-compute/ProfilingGuide/index.html#metrics-hw-model) description for more      
          details on launch configurations.                                                                             

    Section: Occupancy
    ------------------------------- ----------- ------------
    Metric Name                     Metric Unit Metric Value
    ------------------------------- ----------- ------------
    Block Limit SM                        block           16
    Block Limit Registers                 block           84
    Block Limit Shared Mem                block           16
    Block Limit Warps                     block           32
    Theoretical Active Warps per SM        warp           16
    Theoretical Occupancy                     %           50
    Achieved Occupancy                        %        48.02
    Achieved Active Warps Per SM           warp        15.37
    ------------------------------- ----------- ------------

    OPT   Est. Local Speedup: 50%                                                                                       
          The 4.00 theoretical warps per scheduler this kernel can issue according to its occupancy are below the       
          hardware maximum of 8. This kernel's theoretical occupancy (50.0%) is limited by the number of blocks that    
          can fit on the SM, and the required amount of shared memory.                                                  

    Section: GPU and Memory Workload Distribution
    -------------------------- ----------- -------------
    Metric Name                Metric Unit  Metric Value
    -------------------------- ----------- -------------
    Average DRAM Active Cycles       cycle    35,880,823
    Total DRAM Elapsed Cycles        cycle   346,966,016
    Average L1 Active Cycles         cycle 19,266,361.44
    Total L1 Elapsed Cycles          cycle   317,933,456
    Average L2 Active Cycles         cycle 18,684,123.25
    Total L2 Elapsed Cycles          cycle   147,634,296
    Average SM Active Cycles         cycle 19,266,361.44
    Total SM Elapsed Cycles          cycle   317,933,456
    Average SMSP Active Cycles       cycle 19,165,763.97
    Total SMSP Elapsed Cycles        cycle 1,271,733,824
    -------------------------- ----------- -------------

  ```

</details>

<details>
  <summary>
    Specific section profile
  </summary>

  ```bash
  sumRows(const int *, int *, unsigned int) (1639, 1, 1)x(10, 1, 1), Context 1, Stream 7, Device 0, CC 7.5
    Section: Command line profiler metrics
    ----------------------------------------------- ----------- ------------
    Metric Name                                     Metric Unit Metric Value
    ----------------------------------------------- ----------- ------------
    l1tex__t_requests_pipe_lsu_mem_global_op_ld.sum               26,853,376
    l1tex__t_sectors_pipe_lsu_mem_global_op_ld.sum       sector  268,354,743
    ----------------------------------------------- ----------- ------------

  sumColumns(const int *, int *, unsigned int) (1639, 1, 1)x(10, 1, 1), Context 1, Stream 7, Device 0, CC 7.5
    Section: Command line profiler metrics
    ----------------------------------------------- ----------- ------------
    Metric Name                                     Metric Unit Metric Value
    ----------------------------------------------- ----------- ------------
    l1tex__t_requests_pipe_lsu_mem_global_op_ld.sum               26,853,376
    l1tex__t_sectors_pipe_lsu_mem_global_op_ld.sum       sector   53,301,065
    ----------------------------------------------- ----------- ------------
  ```
</details>

## Analysis
As we can measure thanks to the profiler, the `sumColumns` kernel is much faster than `sumRows`, despite the minimal mathematical difference in their function.
This is because the real difference is connected to the way the matrix is stored in (global) memory and how the device loads the data for computing.

### General Theory
Simply put, a matrix:
```
1 2 3
4 5 6
7 8 9
```

Is (in memory) actually a vector:

`1 2 3 4 5 6 7 8 9`

Also, when the device (GPU) loads data from global memory, it does so by loading whole segments(which are also vectors). Just like a CPU can't directly fetch a bit (must fetch a byte), a GPU can't directly fetch a byte (must fetch a segment of bytes). In order not to waste data throughput, we must try to request data that is very close together (coalescing), so that multiple instances of data of interest to different threads can be transported on segments together.

Therefore, in `sumColumns`, the algorithm makes it so that all threads request data from a single row (e.g. `1 2 3`). Since the data is very close together, the device can query it in fewer segments, allowing for increased performance.

In contrary, in `sumRows`, the threads request data far away from each other (e.g. `1 4 7`), which if separated enough might force the device to query for more segments, requesting data it will not use at the moment. This makes it less performant.

### Profiler findings
It is plain to see the `Duration` difference between the kernels.

The real meat and potatoes are in the specific parameters profile. The values basically tell us, that while both kernels create the same amount of data fetch requests, `sumColumns` queried for much fewer segments - in contrast to `sumRows`

## Conclusion
Column sigma, Row loserboy, try matrix transposition next time!
