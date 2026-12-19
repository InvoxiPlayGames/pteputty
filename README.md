# pteputty

Really basic Xbox 360 hypervisor-mode shellcode to map the image page table
entries as read-writable to kernel space. This allows patching the hypervisor
from userspace as well as mapping any physical memory with arbitrary memory
protection flags.

Compatible with devkit (< 13110)*, testkit (<= 17489) and retail (<= 17559).

After running this payload (and calling KeFlushEntireTb), the pagetable will be
mapped at 0x8F040000 as read/write.

(\* 13110 and later on devkits already maps the page table to the kernel: see
https://github.com/InvoxiPlayGames/x360-research/blob/master/exploits/devkit_pte_modification.md)

