# System Profile

This document records the workstation used for the DeveloperPortfolio capstone. The hardware values below were collected from the laptop. Linux-specific OS and memory values must be refreshed after Ubuntu/WSL is installed by running the commands in the verification section.

## Hardware and operating system

| Component | Specification |
|---|---|
| CPU | AMD Ryzen 5 5625U with Radeon Graphics |
| CPU cores | 6 physical cores, 12 logical processors |
| Memory | 7.35 GiB installed; available memory changes at runtime |
| Primary storage | 476.94 GiB Micron MTFDKBA512QFM-1BD1AABHA SSD |
| Host operating system | Microsoft Windows 11 Pro, version 10.0.26300 |
| Linux distribution | **To be updated after Ubuntu/WSL installation** |
| Linux kernel | **To be updated after Ubuntu/WSL installation** |

## Linux verification commands

Run these commands in an Ubuntu/Linux terminal before final submission and update the Linux distribution, kernel, and runtime memory values above.

```bash
lscpu
free -h
lsblk -d -o NAME,SIZE,ROTA,MODEL
cat /etc/os-release
uname -a
```

For `lsblk`, a `ROTA` value of `0` indicates solid-state storage and `1` indicates a rotating hard disk.

## Binary Number Representation

### Decimal 75 to binary

Repeatedly divide the decimal number by 2 and record each remainder.

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 / 2 | 37 | 1 |
| 37 / 2 | 18 | 1 |
| 18 / 2 | 9 | 0 |
| 9 / 2 | 4 | 1 |
| 4 / 2 | 2 | 0 |
| 2 / 2 | 1 | 0 |
| 1 / 2 | 0 | 1 |

Reading the remainders from bottom to top gives:

```text
75 (decimal) = 1001011 (binary)
```

### Binary 110101 to decimal

Using positional weights:

```text
110101 (binary)
= 1 x 2^5 + 1 x 2^4 + 0 x 2^3 + 1 x 2^2 + 0 x 2^1 + 1 x 2^0
= 32 + 16 + 0 + 4 + 0 + 1
= 53 (decimal)
```

Computers use binary internally because electronic circuits can reliably represent two states, such as high/low voltage or on/off.

