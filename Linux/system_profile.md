# System Profile

The Linux readings were captured on 6 December 2026 in Ubuntu running under WSL 2 on the workstation. The host and guest have different storage and memory readings because Linux runs in a virtualized environment.

## Hardware and operating system

| Component | Specification |
|---|---|
| CPU | AMD Ryzen 5 5625U with Radeon Graphics |
| CPU cores | 6 physical cores, 12 logical processors |
| Host memory | 7.35 GiB reported by Windows |
| Ubuntu memory | 3.5 GiB total, 3.0 GiB available at the time of capture |
| Primary physical storage | 476.94 GiB Micron MTFDKBA512QFM-1BD1AABHA SSD |
| Ubuntu root storage | 1 TiB virtual disk reported by `lsblk`, backed by the host filesystem |
| Host operating system | Microsoft Windows 11 Pro, version 10.0.26300 |
| Linux distribution | Ubuntu 26.04.1 LTS on WSL 2 |
| Linux kernel | `6.18.58.1-microsoft-standard-WSL2` |

## Linux verification commands

These commands were used to verify the Linux environment. The sampled command outputs are in [`commands_output.txt`](commands_output.txt).

```bash
lscpu
free -h
lsblk -d -o NAME,SIZE,ROTA,MODEL
cat /etc/os-release
uname -a
```

In WSL 2, `lsblk` describes the virtual disks. The physical SSD model and capacity were verified on the Windows host.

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

