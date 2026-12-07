Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677156;
	b=q1IklDKMinMtM5hEWTkt0z77Qki3Sv+zGJfRZDlB81Jz32m9fwZ86ExUMwxm/dvRLmrC
	 P6mmO9f9dC+/qpaa1BvMbLVK5i1bjcP8GsUWviZ6HXk2OxH4ut5a26sJMiKSIGRjAgqKN
	 AL6+OUczd6ehzDtqQC28ZfQ8RgiFfAx73jxDT1tDvHss6Zg4HDznQ6sd/GCyNej7w54am
	 eOo0Ej+fFS+5FN35a5ENbtNLzE15nLmCyxAQ7pTq4wU1/EAWhcGzKuvztRxNmBsBH3/wW
	 HP4AFebxnEj1Nhe1AzfCcEXPRPPCzrx5R+cWK3z8+AmvUDNAYhdYLcM5urlFN4rGJHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TUK9AcVCxHZi8OgfC2P4cq/RoarWqkb9M+UeH0mSb4A=;
	b=nFtWn5CEUZTgnS8nQXTPIhcETbw9VqCUq/2KaU3YwhRFr4pt11WATgqSCPa8wrnMva5j
	 u3xpnt0yIq7NviAn4piWqkLCwfORpO3cBY5ddKsB8yqPsE5/sJo9feAhUVGvHscafbzdV
	 jj9sv9x9XD832Ffuu+LDNUCrIBwZXGlZiTQyq2QyxzR0Pc1Q2XfU47B36Ovr5qSuAjUOU
	 dPWVWrTNNqHgYP1z93G5+WDWBp61js6AjMD5VS/i7GJXvCIx8N1tVva+ENIZ/Ez2i1+Kk
	 VPyH9fApIKO6gid/g06xsnE2s8SPhzYXepBIDHsvynbohC4+ddiPBj9xUd82rAkkPRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tWhNcGvD;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC2C2606A682
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 20:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC2C2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tWhNcGvD
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so1080386b3a.0
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 12:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677155; x=1797281955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TUK9AcVCxHZi8OgfC2P4cq/RoarWqkb9M+UeH0mSb4A=;
        b=tWhNcGvDtK0UF3FRs0O2j9QaS9ZxI5zi6xoGcycAdI8laMLMqPAKqyLs0cifivqjVV
         XaSGjMjd7tXvUqmUbYNbcq2B7SGdwHZwkrpEiQneGIgzPAc7eRn/v7PF43EmEjCOILd9
         xelr/UFMH9cw0uDelxMt7VwBU9yLluiEr19y1efHhbPw99TgoCFueb6luHP7jI5GT7sR
         iPiQ6wZ5Iub3s9PQkP5uKJsMu79Zg6ZF9mS6qShFFB0vSBiNhejvGmCN+FFUFv+lK+Ah
         axhwEkg4VHfput1CRiLwAK9ywE+fQbsf5sJkYuP084OiFC/2wzf4kgoAu3qqtbnoZPSr
         s4Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677155; x=1797281955;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TUK9AcVCxHZi8OgfC2P4cq/RoarWqkb9M+UeH0mSb4A=;
        b=lnW6WOVnZiXz+XuLoni79KcLAcRTl/V6DMgI5w0xF0H3zXgC0OZxdI9HQBBJ58mHAF
         SCMMl6few0z80YABzDSyN4UrrbVkBU87Jdmqa5nD0cogqvdQrHJTdp6cNClFcrtwrIze
         IRvB7s/getAAuN9mH6GR0D2vgHRK+EOJj2bHOdXd0EKh5FrFW18dO6alekpZKNs3F+NB
         iBaYcSs9d82PXfonnTlI6B/nDExzemh+PtgLITzVgpHF9tk93wOONaDmcWWvT6IG/2vg
         r9ON2pOWjw5px8eHXgxjUmfRRuGClq1rY62LPTK+nBR1o6p2MtQ7uyAsv4dcBQEI3i9x
         nD9A==
X-Forwarded-Encrypted: i=1; AL+hErFOM9VB6QZEtZ37K0Nwpr9VXFYkNIxN2P+E3qXrWa4em+5rHwoyNbkNOSKdZJtLMzsUgYUaHK2J1O8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CS6ylKryohHR3OiW2KbXqoO+J5PwH8bqWcOkYXM5FCcKxIBLM
	lvzjBmsyNXEoG5eCIb+DA0Dpf61A5GN2BlbkN/VrNFtVHxKz+L0A6vaw
X-Gm-Gg: AZFdTZc/nnjl1oCwQizrGSuNmTzmkXisFh28QABims7s4VZYDu02Ha0+9rZRD4t3blc
	9xhkleE3dNs0srA7kLCw/yJp0plgj4EsqFYaXXJA8P2Wh75GtnALl03rWPxzG96asfZ/8On8ptc
	SdiK3PUrvqHfa7T9vOWojoP9ERZ7+TILIZklfqXo/vfe3PcPJ1eiUkK6ExQsDXMajC7DNqUnvcF
	744z2gWBT5qtYY+O7ING74ROpHkDE3SllNUBUawjh/CYSK8B8zMzjDK8Ee4dC1L63LFJbrq8dxl
	9RCd8Cki/W0r5cFnCkdixKmdVCJr/5+JjvAEjaiZTpfC8iYWcdBEkxmXWxiLSOk59MDEPkHgkDt
	CXf/2heW8QCdcTJFLwRgsPlPbzLQidli6BjCcPDufFKivkByTlrbT/HoQmf4iwpVmW1YIV+YQaA
	EMAkQ4zt+zVdc3bp81bANsWgpbH0SwybaQDe889SRv8A1SLOiqp1tbni4BzzsqQrPTlkftxwuZ9
	uEm35N56jR5cijmacEBBgT2Kpv60xiD9McWZcNaKgvW4SqY2Sz9ZGGfMLSWBkG34tQOuu08qTMK
	94RSEqsDDMksJPBHdS44EZvAOxpfgDIpWeQAgYrNH/nebwgnjM7NHDD0oEFnoK/Tqh+OST/Cuta
	2huxp6ZDzjuBDMcyScVkevTqerpHgk93nMCq2udO38U6Sg5su4MjX0I93Pvxn+Sg6wQLPVNGvxQ
	==
X-Received: by 2002:a05:6a00:90a8:b0:8e1:f4ea:1d7c with SMTP id d2e1a72fcca58-8e1f4ea2c96mr3212295b3a.42.1796677154698;
        Mon, 07 Dec 2026 12:59:14 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12abdcbdsm6602528b3a.31.2026.12.07.12.59.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:59:14 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,
	linux-pci@vger.kernel.org,
	iommu@lists.linux.dev,
	torvalds@linux-foundation.org,
	gregkh@linuxfoundation.org,
	kuba@kernel.org,
	bhelgaas@google.com,
	robin.murphy@arm.com,
	saeedm@nvidia.com,
	leonro@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com
Subject: [PATCH bpf-next 00/12] net: NIC drivers in BPF
Date: Mon,  7 Dec 2026 20:58:46 +0000
Message-ID: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

The goal is a more secure kernel. Most bugs in a NIC driver should no
longer crash the kernel or corrupt its memory.

bpf_nic is sched_ext for NIC drivers. It is less than 2000 lines of C, it
is off by default, and it does not change the stack.

A NIC driver handles input from the network and from the card. A driver in
C can write to all kernel memory. One wrong pointer in it is a crash or a
security hole. A BPF program cannot write to kernel memory. It keeps its
rings and buffers in a BPF arena. So make the driver a BPF program:

  bug in the driver        driver in C              driver in BPF
  -----------------        -----------              -------------
  NULL pointer             kernel crash             driver is restarted
  write past a ring        memory corruption        stays in the arena
  use after free           memory corruption        stays in the arena
  frame length too big     memory corruption        frame is dropped
  wrong DMA address        card can overwrite       IOMMU blocks the card
                           kernel memory
  DMA to a buffer that     card can overwrite       IOMMU blocks the card,
  the kernel has freed     kernel memory            or it hits the arena
  wrong page refcount      memory corruption        driver has no refcounts
  endless loop             CPU lockup               driver is restarted
  ----------------------------------------------------------------------
  after the bug            reboot                   load the fixed driver,
                                                    sockets stay open

The kernel keeps the netdev, the skbs, PCI and the IOMMU. The driver
programs the card:

        sockets, TCP/IP
              ^
              | skbs
              v
  +-----------------------+  ops: xmit, poll, ..  +-----------------------+
  | bpf_nic, in C         | --------------------> | NIC driver, in BPF    |
  |                       |                       |                       |
  | netdev, NAPI, skbs    | <-------------------- | descriptors, doorbells|
  | PCI, interrupts, IOMMU|  kfuncs: rx, tx_copy  | setup of the card     |
  +-----------------------+                       +-----------------------+
              ^                                               ^
              | copy or lend frames                           | load, store
              v                                               v
  +-----------------------------------------------------------------------+
  | arena: rings, buffers, state of the driver                            |
  +-----------------------------------------------------------------------+
              ^
              | DMA. The IOMMU maps pages of the arena and nothing else.
              v
            card

What each side can reach:

            kernel memory    arena              registers (BAR 0)
  driver    read only        read and write     with kfuncs
  card      nothing          mapped pages       -

Send a frame:

  bpf_nic (C)                driver (BPF)               card
  -----------                ------------               ----
  check the headers
  xmit()          ------->   find room in the arena
  copy the frame  <-------   bpf_nic_tx_copy()
                             write descriptors
  tx_flush()      ------->   ring the doorbell  ----->  read the frame
                                                        from the arena,
                                                        send it
  NAPI            <-----------------------------------  interrupt
  poll()          ------->   read the completion
                  <-------   bpf_nic_tx_done()
  free the skb

Receive a frame:

  bpf_nic (C)                driver (BPF)               card
  -----------                ------------               ----
                                                        write the frame
                                                        to the arena
  NAPI            <-----------------------------------  interrupt
  poll()          ------->   read the descriptor
  check the length,  <----   bpf_nic_rx()
  copy or lend the frame
                             post a free buffer  ---->  can use the buffer
  pass the skb to GRO

The kernel copies a small frame into an skb. It lends a large one: the skb
has a copy of the headers, and its frags point into the arena. The driver
posts a spare buffer in place of a lent one. If the spare is still lent,
the kernel copies the frame. So a slow reader never stops a queue.

There is no page_pool, because it assumes a driver without bugs. Such a
driver has to return each page exactly once. One put too many is a use
after free, and one too few is a leak. In bpf_nic only the kernel takes and
drops references to pages. So the whole class of bugs with a wrong refcount
is gone.

The IOMMU solves another class of bugs: the driver gives a buffer back to
the kernel, but the card writes to it later. With a driver in C the buffer
can have a new owner by then, and the kernel crashes. bpf_nic holds a page
as long as the card can reach it. Late DMA lands in the arena, or is a
fault in the IOMMU.

The kernel cancels an op that loops for too long, or that touches a page of
the arena that is not allocated. When an op is cancelled or returns an
error:

  carrier off -> stop the driver -> reset the card -> start the driver

An update of the bpf_link takes the same path with a new driver. On a 400G
card under load, traffic stops for 0.8 seconds when the mlx5 driver is
updated. TCP connections survive, and there is nothing to configure again.

This is the difference to rmmod and insmod of mlx5_core. For the networking
stack the netdev never goes away:

                           rmmod + insmod       update of a driver in BPF
                           --------------       -------------------------
  netdev                   removed, new one     stays, bpf_nic owns it
  addresses, routes        gone                 stay
  qdiscs, tc, bond ports   gone                 stay
  cached routes of TCP     dead                 stay valid
  driver                   replaced             replaced, with its arena
  card                     reset                reset

The state of a TCP connection is in the socket: sequence numbers, timers and
all data that the peer has not acknowledged. The driver has none of it. The
socket finds its way out by a cached route, and that points to the netdev,
not to the driver. So for TCP an update is a short loss of packets:

  carrier off -> frames are lost -> carrier on -> TCP retransmits

Frames that were received, but not read yet, stay valid too. The skb holds
the pages of the old arena.

rmmod does not wait for the users of a netdev. It unregisters the netdev
while sockets still send through it. They have no route until user space
has configured the new netdev.

The verifier checks the new driver while the old one still runs. If the new
one does not start, the old one runs again.

Each driver is built into a binary of its own:

  bpf_nic_igb 0000:01:00.0        # take the card from the driver in C
  bpf_nic_igb.fixed 0000:01:00.0  # load the fixed driver
  bpf_nic_igb 0000:01:00.0 off    # give the card back

The driver is trusted not to be malicious. Loading one takes CAP_BPF,
CAP_PERFMON and CAP_SYS_RAWIO. Some bugs are not contained:

- A driver that drops or damages frames. The kernel does not notice.
- A driver that posts a buffer while it is lent. The card then overwrites
  payload that the stack has already checked or authenticated, and a user
  can read frames of other sockets.
- PCIe errors that the platform makes fatal.
- Bugs in bpf_nic itself, less than 2000 lines of C.

The goal is to have bpf_nic and the drivers in BPF in the tree. A driver in
the tree can also be built into vmlinux, as a light skeleton. Then no extra
tools or binaries are necessary to run it. That is a follow-up. bpf_nic
replaces no driver in C.

The series is for bpf-next, since it depends on the recent improvements of
the verifier. It will be a separate pull request in the merge window.

Questions and answers:

  Is the problem real?     In two years about 2100 fixes went into
                           drivers/net/ethernet. More than 400 of them
                           mention a crash, memory corruption or a hang.

  Does it get in the way   No. It has its own directory and its own
  of anyone?               option in Kconfig, and replaces nothing.

  Why not Rust?            It is not one or the other. Safe Rust prevents
                           most memory bugs, but a panic still takes the
                           kernel down, and Rust does not stop an endless
                           loop or a wrong DMA address. Soon Rust will
                           compile to BPF, that is work in progress. Then
                           a driver in Rust gets both.

  Why not VFIO?            It takes the card away from the stack. Here the
                           sockets, TCP and all tools stay.

  Why not reload a         After an oops a module cannot be reloaded. And
  module?                  a reload removes the netdev.

  Will vendors ship        A driver has to be GPL, the verifier refuses
  blobs?                   others.

  Will vendors leave       The ops are not UAPI. A driver out of the tree
  the tree?                can break in any release.

  Who maintains it?        I and my bots will maintain it.

  Why no page_pool?        It trusts the driver, see above.

There are two drivers. igb is the example, and runs in QEMU. mlx5 shows the
performance. Both have RSS, checksum offload, TSO and jumbo frames. bpf_nic
needs x86-64 or arm64, and an IOMMU that isolates the card and remaps
interrupts.

Native XDP, netpoll, SR-IOV, PTP, RDMA, devlink and PREEMPT_RT are not in
this series, to keep the driver minimal yet fully usable. XDP as it is now
is probably not optimal anymore. When the driver itself is BPF, we can do
better: XDP 2.0, that is integrated with the driver and has access to all
offloads of the hardware.

mlx5 has run on a VF of a BlueField-3, a 400G card on PCIe Gen5 x16. It ran
in an arm64 guest with 64K pages, with IPv6 and an MTU of 1500. Other
setups, a PF too, have run only on a software model. These numbers are from
a slightly older version, between two VFs of one card, in Gbit/s:

                                           mlx5_core    BPF
  TCP receive, 1 stream                           54     53
  TCP receive, 1 stream, hardware GRO            >70      -
  TCP receive, 1 stream, all frames copied         -     36
  TCP receive, 32 streams                        245    263
  TCP receive, 32 streams, all frames copied       -    235
  TCP send, 1 stream                              53     54
  TCP send, 32 streams                           291    290
  TCP send, 1 stream, writes of 500 bytes        8.2    6.9
  TCP both ways, writes of 3000 bytes            105     89
  UDP receive, 8 readers, UDP_GRO, 200 bytes      60     56
  UDP send, 1 flow, 200 bytes                   1.26   1.09

mlx5_core had the IOMMU in passthrough mode. Hardware GRO was off, except
in the row that names it, since the BPF driver has none. All frames are
copied when the readers are slow. To receive, the BPF driver uses no more
cycles than mlx5_core. To send bulk data, it uses 50% to 65% more, mostly
for the copy.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>

Alexei Starovoitov (12):
  net: bpf_nic: Define the interface of NIC drivers in BPF
  net: bpf_nic: Let a device reach the arena and nothing else
  net: bpf_nic: Add the netdev and the data path
  net: bpf_nic: Add the PCI driver
  net: bpf_nic: Register the struct_ops
  net: bpf_nic: Add the loader and what drivers share
  net: bpf_nic: Add a driver for igb
  selftests/bpf: Load the NIC drivers
  selftests: drv-net: Test bugs in a NIC driver in BPF
  net: bpf_nic: mlx5: Bring up the firmware
  net: bpf_nic: mlx5: Add the queues
  net: bpf_nic: mlx5: Add steering, RSS and the port

 Documentation/networking/bpf_nic.rst          |  240 ++
 Documentation/networking/index.rst            |    1 +
 MAINTAINERS                                   |   10 +
 drivers/net/Kconfig                           |    2 +
 drivers/net/Makefile                          |    1 +
 drivers/net/bpf_nic/Kconfig                   |   15 +
 drivers/net/bpf_nic/Makefile                  |    6 +
 drivers/net/bpf_nic/dma.c                     |  170 ++
 drivers/net/bpf_nic/netdev.c                  |  352 +++
 drivers/net/bpf_nic/nic.h                     |  113 +
 drivers/net/bpf_nic/ops.h                     |  154 +
 drivers/net/bpf_nic/pci.c                     |  336 +++
 drivers/net/bpf_nic/progs/Makefile            |   42 +
 drivers/net/bpf_nic/progs/driver.h            |  239 ++
 drivers/net/bpf_nic/progs/igb.bpf.c           |  564 ++++
 drivers/net/bpf_nic/progs/load.c              |  181 ++
 drivers/net/bpf_nic/progs/mlx5.bpf.c          | 2527 +++++++++++++++++
 drivers/net/bpf_nic/progs/mlx5.h              |  585 ++++
 drivers/net/bpf_nic/struct_ops.c              |  331 +++
 drivers/net/bpf_nic/txrx.c                    |  483 ++++
 tools/testing/selftests/Makefile              |    3 +-
 tools/testing/selftests/bpf/Makefile.skel     |    9 +-
 tools/testing/selftests/bpf/config.x86_64     |    2 +
 .../selftests/bpf/prog_tests/bpf_nic.c        |  100 +
 .../selftests/bpf/progs/bpf_nic_fail.c        |   46 +
 .../testing/selftests/bpf/progs/bpf_nic_igb.c |    5 +
 .../selftests/bpf/progs/bpf_nic_mlx5.c        |    5 +
 .../selftests/drivers/net/bpf_nic/Makefile    |   27 +
 .../drivers/net/bpf_nic/bad_probe.bpf.c       |    4 +
 .../selftests/drivers/net/bpf_nic/bpf_nic.sh  |  355 +++
 .../selftests/drivers/net/bpf_nic/buggy.bpf.c |  144 +
 .../selftests/drivers/net/bpf_nic/config      |   15 +
 .../selftests/drivers/net/bpf_nic/settings    |    1 +
 33 files changed, 7066 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/networking/bpf_nic.rst
 create mode 100644 drivers/net/bpf_nic/Kconfig
 create mode 100644 drivers/net/bpf_nic/Makefile
 create mode 100644 drivers/net/bpf_nic/dma.c
 create mode 100644 drivers/net/bpf_nic/netdev.c
 create mode 100644 drivers/net/bpf_nic/nic.h
 create mode 100644 drivers/net/bpf_nic/ops.h
 create mode 100644 drivers/net/bpf_nic/pci.c
 create mode 100644 drivers/net/bpf_nic/progs/Makefile
 create mode 100644 drivers/net/bpf_nic/progs/driver.h
 create mode 100644 drivers/net/bpf_nic/progs/igb.bpf.c
 create mode 100644 drivers/net/bpf_nic/progs/load.c
 create mode 100644 drivers/net/bpf_nic/progs/mlx5.bpf.c
 create mode 100644 drivers/net/bpf_nic/progs/mlx5.h
 create mode 100644 drivers/net/bpf_nic/struct_ops.c
 create mode 100644 drivers/net/bpf_nic/txrx.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/bpf_nic.c
 create mode 100644 tools/testing/selftests/bpf/progs/bpf_nic_fail.c
 create mode 100644 tools/testing/selftests/bpf/progs/bpf_nic_igb.c
 create mode 100644 tools/testing/selftests/bpf/progs/bpf_nic_mlx5.c
 create mode 100644 tools/testing/selftests/drivers/net/bpf_nic/Makefile
 create mode 100644 tools/testing/selftests/drivers/net/bpf_nic/bad_probe.bpf.c
 create mode 100755 tools/testing/selftests/drivers/net/bpf_nic/bpf_nic.sh
 create mode 100644 tools/testing/selftests/drivers/net/bpf_nic/buggy.bpf.c
 create mode 100644 tools/testing/selftests/drivers/net/bpf_nic/config
 create mode 100644 tools/testing/selftests/drivers/net/bpf_nic/settings


base-commit: a1cee05b9e57ac871fbc20ff7dfc093b22b9923f
