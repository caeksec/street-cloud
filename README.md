# Vast.ai Hashcat Dockers

[Docker Hub](https://hub.docker.com/r/justcake/street-cloud/tags)

![CUDA](https://img.shields.io/docker/image-size/justcake/street-cloud/cuda?label=cuda)
![CUDA New](https://img.shields.io/docker/image-size/justcake/street-cloud/cuda-new?label=cuda%20new)
![5090](https://img.shields.io/docker/image-size/justcake/street-cloud/5090?label=5090)

Pre-configured Hashcat Docker images for Vast.ai

## 🚀 Quick Start (Vast.ai)

For RTX 5090 and latest GPUs, use:

```
justcake/street-cloud:5090
```


## 📋 Tag Selection Guide

| GPU Generation | Recommended Tag | CUDA Version |
|---------------|----------------|--------------|
| RTX 50-series | `5090` | 12.8 |
| RTX 40-series | `cuda-new` | 12.2 |
| RTX 30/20-series | `cuda` | 11.2 |

### Setup Instructions

1. **Select your instance** on Vast.ai
   
   <img src="https://i.imgur.com/piKwIeg.png" alt="Vast.ai instance selection" width="800">

2. **Enter the Docker image**
   
   <img src="https://i.imgur.com/dhK3hV9.png" alt="Docker image configuration" width="800">

## 📦 Available Tags

Choose the appropriate tag based on the **CUDA VERSION** 


   <img src="https://i.imgur.com/Mli5VuI.png" alt="Docker image configuration" width="800">

### `5090` - CUDA 12.8 (Latest) ⭐

**Best for:** RTX 5090, RTX 5080, and newest GPUs

```bash
docker pull justcake/street-cloud:5090
```

**Changelog:**
- Updated to Hashcat 8.1.0 (adds attack modes `-a 4` PCFG, `-a 5` Table, `-a 8` Generic, `-a 10` PRINCE, `-a 12` Hybrid and `-a 13` Token Mask)
- Added OpenSSH 10.6p2 client with post-quantum key exchange (`mlkem768x25519-sha256`); the `5090-ssh` tag is merged into `5090`
- Updated to Hashcat 7.1.2
- Updated to Hashcat 7.0.0
- CUDA 12.8 support

---

### `cuda-new` - CUDA 12.2

**Best for:** RTX 4090, RTX 4080, and 40-series GPUs

```bash
docker pull justcake/street-cloud:cuda-new
```

---

### `cuda` - CUDA 11.2

**Best for:** RTX 3090 Ti, RTX 2080 Ti, and 30/20-series GPUs

```bash
docker pull justcake/street-cloud:cuda
```

## 🛠️ Advanced Configuration

### Building Hashcat from Source

If you need to build Hashcat with a different base image, add this to your On-start Script:

```bash
git clone https://github.com/hashcat/hashcat
cd hashcat
make install
```

### Installing Latest Rule Sets

Run this in your hashcat root directory to get the most current rules:

```bash
rm -rf rules
git clone https://github.com/caeksec/rules
```

For additional rules and wordlists, check out [penguinkeeper's performance sheet](https://docs.google.com/spreadsheets/d/1qQNwggWIWtL-m0EYrRg_vdwHOrZCY-SnWcYTwQN0fMk/edit#gid=1952927995).

## ❓ FAQ

**Q: I'm getting "Device #1: Unstable OpenCL driver detected!" warning**

A: This is a common warning that can be safely suppressed by adding the `--force` flag to your hashcat command:

```bash
hashcat -m 2500 -b --force
```



