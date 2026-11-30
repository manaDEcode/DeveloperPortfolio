cat > Linux/system_profile.md << 'EOF'
# System Profile

| Component | Specification |
|-----------|---------------|
| CPU Model | Intel(R) Core(TM) 5 120U |
| CPU Cores | 12 (logical CPUs reported by lscpu) |
| Total RAM | 7.6 GiB |
| Available RAM | 7.1 GiB |
| Storage | 1 TB (virtual disk), SSD |
| Operating System | Ubuntu 26.04.1 LTS (WSL2) |
| Kernel Version | 6.18.58.1-microsoft-standard-WSL2 |

## Binary Number Representation

### Decimal 75 to binary (repeated division by 2)

| Step | Division | Quotient | Remainder |
|------|----------|----------|-----------|
| 1 | 75 / 2 | 37 | 1 |
| 2 | 37 / 2 | 18 | 1 |
| 3 | 18 / 2 | 9 | 0 |
| 4 | 9 / 2 | 4 | 1 |
| 5 | 4 / 2 | 2 | 0 |
| 6 | 2 / 2 | 1 | 0 |
| 7 | 1 / 2 | 0 | 1 |

Reading the remainders from bottom to top gives **75 = 1001011** in binary.

Check: 64 + 8 + 2 + 1 = 75.

### Binary 110101 to decimal (positional weight method)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Weight | 2^5 = 32 | 2^4 = 16 | 2^3 = 8 | 2^2 = 4 | 2^1 = 2 | 2^0 = 1 |
| Value | 32 | 16 | 0 | 4 | 0 | 1 |

32 + 16 + 0 + 4 + 0 + 1 = **53**

### Why computers use binary

Computers use binary because digital circuits have only two reliable states (on and off), which makes the hardware simple, fast and less prone to errors.
EOF
