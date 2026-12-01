
# System Profile

## Hardware and Operating System

| Component | Specification |
|---|---|
| CPU Model | 13th Gen Intel Core i5-1334U |
| Number of Cores | 6 cores, 12 logical CPUs |
| Total RAM | 7.6 GiB |
| Available RAM | 7.1 GiB |
| Storage | 1 TB WSL virtual disk (physical type not verified) |
| Operating System | Ubuntu 26.04.1 LTS |
| Kernel Version | Linux 6.18.33.2-microsoft-standard-WSL2 |
| Architecture | x86_64 |

## Binary Number Representation

### Decimal 75 to Binary

75 ÷ 2 = 37 remainder 1  
37 ÷ 2 = 18 remainder 1  
18 ÷ 2 = 9 remainder 0  
9 ÷ 2 = 4 remainder 1  
4 ÷ 2 = 2 remainder 0  
2 ÷ 2 = 1 remainder 0  
1 ÷ 2 = 0 remainder 1  

Reading the remainders from bottom to top:

75 = 1001011₂

### Binary 110101 to Decimal

110101₂

= 1 × 2⁵ + 1 × 2⁴ + 0 × 2³ + 1 × 2² + 0 × 2¹ + 1 × 2⁰

= 32 + 16 + 0 + 4 + 0 + 1

= 53₁₀

### Why Computers Use Binary

Computers use binary because electronic circuits can reliably represent two states, ON (1) and OFF (0), making data processing and storage efficient and reliable.

# System Profile

## Hardware and Operating System

| Component | Specification |
|---|---|
| CPU Model | [Enter CPU model from lscpu] |
| Number of Cores | [Enter core count] |
| Total RAM | [Enter total RAM] |
| Available RAM | [Enter available RAM] |
| Primary Storage | [Enter disk size and SSD/HDD type] |
| Operating System | [Enter OS name] |
| Kernel Version | [Enter kernel version] |

## Binary Number Representation

### Decimal 75 to Binary

75 ÷ 2 = 37 remainder 1  
37 ÷ 2 = 18 remainder 1  
18 ÷ 2 = 9 remainder 0  
9 ÷ 2 = 4 remainder 1  
4 ÷ 2 = 2 remainder 0  
2 ÷ 2 = 1 remainder 0  
1 ÷ 2 = 0 remainder 1  

Reading the remainders from bottom to top:

75 = 1001011₂

### Binary 110101 to Decimal

110101₂

= 1 × 2⁵ + 1 × 2⁴ + 0 × 2³ + 1 × 2² + 0 × 2¹ + 1 × 2⁰

= 32 + 16 + 0 + 4 + 0 + 1

= 53₁₀

### Why Computers Use Binary

Computers use binary because electronic circuits can reliably represent two states, ON (1) and OFF (0), making data processing and storage efficient and reliable.
# System Profile & Binary Representation

## Workstation Hardware & OS Specifications

| Component | Specification |
| :--- | :--- |
| **CPU Model Name & Cores** | Intel(R) Core(TM) i5-12450H (8 Cores) *(Apna `lscpu` output daalein)* |
| **Total & Available RAM** | 16Gi Total / 9.4Gi Available *(Apna `free -h` output daalein)* |
| **Primary Storage** | 512GB NVMe SSD *(Apna `lsblk` output daalein)* |
| **OS & Kernel Version** | Ubuntu 24.04 LTS — Linux 6.8.0-45-generic x86_64 *(Apna `uname -a` output daalein)* |

---

## Binary Number Representation

### 1. Decimal to Binary Conversion: $75_{10}$
Repeatedly divide 75 by 2 and record the remainders:

* $75 \div 2 = 37$ remainder **1** (LSB)
* $37 \div 2 = 18$ remainder **1**
* $18 \div 2 = 9$ remainder **0**
* $9 \div 2 = 4$ remainder **1**
* $4 \div 2 = 2$ remainder **0**
* $2 \div 2 = 1$ remainder **0**
* $1 \div 2 = 0$ remainder **1** (MSB)

Reading the remainders from bottom (MSB) to top (LSB):
$$75_{10} = 1001011_2$$

### 2. Binary to Decimal Conversion: $110101_2$
Using the positional weight method (powers of 2 from right to left):

$$110101_2 = (1 \times 2^5) + (1 \times 2^4) + (0 \times 2^3) + (1 \times 2^2) + (0 \times 2^1) + (1 \times 2^0)$$
$$= (1 \times 32) + (1 \times 16) + (0 \times 8) + (1 \times 4) + (0 \times 2) + (1 \times 1)$$
$$= 32 + 16 + 0 + 4 + 0 + 1 = 53_{10}$$

### Why Computers Use Binary
Computers use the binary number system internally because digital hardware relies on billions of microscopic transistors that cleanly and reliably represent two stable voltage states: ON (1) and OFF (0).
