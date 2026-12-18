Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578930;
	b=xhGzH3c7dowbO8fkxG0HGvwoPnf4rUqZdN0R0I2pvjRfgHg7nHedkDAyFUeVud4gaQld
	 z5Q62o/hQdbEulVhzJboXbYBh/iqM7+rbyAYf4NliwY5y8KnkEotSkyyiQ/XeNYM7QL/N
	 lryV/YbpBSnWQRa+9uKMpVo2gNDgaCeDN5JeGAg383w60F8fdqHE5TTnGkntfVmIGkc9T
	 Lu2/aMqDwCFxRcnG8BUPkds7MvEk/Ft1LGFTLPsSMMnjZyuuVShbnTX9tt5WIe9kXuj0+
	 P9OhRifH6jc4absyUPIf0CJ7iLUK1IThubr7Vs+PgUiHaX9o1pbU+5sEbr53L8O/1Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=axyCQJl8C7eokn+DKnBWRUtAwypsaJsjYQ09A4m1TK4=;
	b=2LJh/PuB6vIYjW6Sv7cY/Hpo9PSEv/xJad7NJ8+Fpexxuwugx5oThfdMkTO7O3ffrR1/
	 hLOpVmt9tJb5++/ybFAW4rEm1bpUuf+9Clpv59DRL4m/Ak7GYsTxlKMx36GFa3gVvaigV
	 Q2QOWfx0WAl3bbJcIzBmzjyLA7vJovX6YEid34fUEXkWErM2XByq/IE61TZi2OTomff+9
	 cMdnfjCRlNR0BtJdjJ5AEPpuO9FkowMkEaaRJeXrCjY2kAbXiHSiZ6vgd4Zv2zGz3oiTc
	 vVDrmGT0LxDRWFQSSq/d8ixrztHTjdVqKQWD0RFXNl9/gYvzAogBPBRd64DMExMMvMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lPKc0C8A;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146B1606A32E
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 07:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 146B1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lPKc0C8A
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so1635106a91.3
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 23:28:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797578928; x=1798183728; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=axyCQJl8C7eokn+DKnBWRUtAwypsaJsjYQ09A4m1TK4=;
        b=lPKc0C8AHhRXYb8CqVuc2B5d+Sx5R/11okgpUMJ6GLuDa0jSr2aAFimmWZoVygZwkp
         wXWxOcyQK6XTuBoA0gB+sQQE3UtAsFFCePMCaTz4DHElTfp6zhJZz0hacpjKg8TIswnV
         t+4sC1oU3NvliZDC6xmovTuJRLtVR5OVvlhdOzz7jGFTzQKUktoZblrCtAQB9AZQohMU
         Y0MElVdnl+VYEM3W3J7NwKivFQ6wAjD7ieaMi3+Kl9C6+VmD0uKdOZcufBgB2oUPXW1L
         jwI+jbZxJSXDjJAZ6bLcznyD9G6GC741oL/1TAiTLbQ8/uOorhQkaLIx48fAXVXnOE1L
         7lwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578928; x=1798183728;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=axyCQJl8C7eokn+DKnBWRUtAwypsaJsjYQ09A4m1TK4=;
        b=ONLmuUIAPMd0KAOB4coS6DswpZCl5vs12th8mn/0SZcIiQofAnjyQERMseCnKjyPN4
         NU2r68rZlB2O0SdCepeR/6U79Sc+M0kuf/z0nBfT7YUWkY7NvT1vL7G5jLZW5T7cEY34
         39VBycw3nmwQxksbLa+7WcCL4HP8aZ5JpARC5aUxVRHpBftNV1aBol+Gb4HqqemoxTJ9
         CM4jdixo6hSlsCTIL6/1SXKbDEEvdCUInz5pdBCIbt+/X+C+lYC5yNZ/8PoTxY4cwiQA
         FRGB/wyEikl5X8h7RVM2VJcPypSqJ14tdqgLK/mRbMPfbgtLSRB4fxaRsy/8vYGHkNpy
         uYlA==
X-Forwarded-Encrypted: i=1; AL+hErFw8AUwfEkh6/f9jGtcUkC2Wsrc2of0Dlzqp8jgeKb03zk4LoLOXL806UDwU0ErqMbesKbwr9p+VRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9R8jbwQsfRGNbY4e/3OKl1Gyy+cYNYZmHJ/frpyYPqm35Pseu
	sV/lithfAH2AcKuJqaqR+C0w6Iyf9+YJgWZP4kTquVfIVHy7edHrezKwxG378agBhNidLcdINH3
	DQI4XJ0054gy01u0eL+TcMg==
X-Received: from pjbfr14.prod.google.com ([2002:a17:90a:e2ce:b0:3b4:9ef0:3954])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5805:b0:3b8:a6a8:e89a with SMTP id 98e67ed59e1d1-3b97025f819mr2855179a91.36.1797578928152;
 Thu, 17 Dec 2026 23:28:48 -0800 (PST)
Date: Fri, 18 Dec 2026 07:28:27 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218072840.122022-1-cchihchien@google.com>
Subject: [PATCH 0/9] PCI: Enable 10-Bit Tag support for PCIe Endpoints and VFs
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>, Logan Gunthorpe <logang@deltatee.com>, 
	Dongdong Liu <liudongdong3@huawei.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Jacob Moroni <jmoroni@google.com>, 
	Logan Odell <loganodell@google.com>, linux-kernel@vger.kernel.org, 
	"Chih-Chien(CC) Chien" <cchihchien@google.com>
Content-Type: text/plain; charset="UTF-8"

PCIe 4.0 introduced 10-Bit Tags (expanding non-posted request tags from
256 to 768) to keep high-bandwidth, high-latency links saturated with
outstanding non-posted read requests.  This series builds on Dongdong
Liu's 2021 v11 series [1] -- retaining its three preparatory patches
(Patches 1-3) rebased onto pci/next -- while starting a fresh version
count because the rest of the series has been redesigned after the
five-year gap: it drops the sysfs ABI in favor of kernel-managed
configuration with enumeration-time Tag caching, reworks P2PDMA
compatibility enforcement, and adds Root Port 10-Bit Tag Requester
cleanup on hot-remove.

Measured benefit
----------------

On an ARM64 host with an Intel IPU E2000-class NIC VF performing
cross-Root-Port P2PDMA reads of accelerator memory, enabling 10-Bit Tags
on Endpoints and SR-IOV VFs (via pci=pcie_tag_bits=10) increased
measured throughput from 337.5 to 372.4 Gbps (+10.3%) with zero PCIe AER
errors.

Relationship to prior series (2021 v11 [1], 2023 v4 [5])
--------------------------------------------------------

This series directly addresses feedback from Bjorn Helgaas [2][3][4],
Lukas Wunner [5][6][7], and subsequent upstream PCIe work:

- Dropped all sysfs interfaces (2021 v11 patches 4/8 and 5/8: "tags",
  "sriov_vf_tags", "sriov_vf_tags_ctl") per Lukas Wunner's feedback [6].
  Tag width management is now strictly kernel-controlled.
- Kept 10-Bit Tags opt-in by default per the 2021 discussion [2][3][4]
  to avoid exposing platform/BIOS bugs on existing machines.  Replaced
  the earlier "pci=pcie_tag_peer2peer" with "pci=pcie_tag_bits=N"
  (8 or 10; default 8 without override):
  * No parameter: leaves firmware 10-Bit Tag settings untouched while
    continuing to enable 8-bit Extended Tags where supported.
  * pci=pcie_tag_bits=10: enables 10-Bit Tag Requester on capable
    Endpoints and SR-IOV VFs below a 10-Bit Tag Completer Root Port.
  * pci=pcie_tag_bits=8: clears 10-Bit Tag Requester Enable on all
    non-VF devices and VFs so P2PDMA works between any pair of devices.
- Split integer bit-width Tag helpers (pcie_cmpl_tag_cap(),
  pcie_req_tag_enabled()) into a dedicated commit (Patch 4), capturing
  each device's supported Completer width (cmpl_tag_bits) and enabled
  Requester width (req_tag_bits) into struct pci_dev at enumeration time
  in D0 so later callers never perform config reads on peers that may be
  in D3hot/D3cold, avoiding negative-logic booleans and keeping the API
  extensible for 14-Bit Tags (PCIe 6.0 Flit Mode) [5].
- Reworked P2PDMA Tag checking (Patch 5) on top of pci/next's per-TLP
  class map_type[] array and whole-device ATS path:
  * Compares cached pcie_req_tag_enabled(client) against
    pcie_cmpl_tag_cap(provider) across all TLP classes with zero runtime
    PCI config reads, failing closed with dev_warn_ratelimited() when
    Tag configuration is unknown.
  * Adds u8 max_tag_bits (0 defaults to 8-bit) to
    struct pci_p2pdma_allowlist_entry and checks host_bridge_p2p_tag_cap()
    for PCI_P2PDMA_MAP_THRU_HOST_BRIDGE routes, keeping unannotated Root
    Complexes fail-closed at 8-bit while leaving same-switch BUS_ADDR
    paths unaffected.
  * Caches the whole-device ATS host-bridge fallback result in
    p2pdma->map_types alongside the TLP classes so per-I/O lookups in
    pci_p2pdma_map_type_tlp() perform zero config reads or allowlist
    scans, and reports exact refusal causes in pci_p2pdma_distance_many().
- Refactored pci_configure_extended_tags() to pci_configure_tags()
  (Patch 6), reading back hardware state via pcie_read_req_tag_bits()
  after writes to refresh the cached width and emitting one uniform
  "%d-bit tags" log per >5-bit capable device (including VFs).  Patch 7
  re-reads PCI_SRIOV_CTRL after enabling VFs so iov->ctrl stays accurate
  when hardware ignores writes.
- Added Patch 8 to protect PCI_EXP_DEVCTL2 with dev->pcie_cap_lock in
  pcie_capability_clear_and_set_word() (matching commit 04af8a399fa4),
  and Patch 9 (pciehp) to atomically clear
  PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN in both hardware and saved PCIe state
  (and update cached rp->req_tag_bits) on the upstream Root Port during
  pciehp_unconfigure_device(), preventing 10-bit-tagged Config Requests
  to a subsequently hot-added 8-bit-only device [5][7].
- Rebased Patches 1-3 onto pci/next: populated devcap/devcap2 in
  quirk_intel_qat_vf_cap(), converted additional PCI_EXP_DEVCAP2 readers
  (pci_configure_ari(), pci_configure_eetlp_prefix(),
  get_rp_completer_type()), used pcie_capability_read_dword() for PCIe
  v1 safety, and updated spec citations to PCIe r7.0.

Testing
-------

- ARM64 hardware boot matrix (server with 252 PCIe functions, 8 Root
  Ports advertising 10-Bit Tag Completer, 2 SR-IOV PFs with 76 VFs
  each): verified default (no param: 0 config diffs vs. unpatched
  baseline, firmware PFs preserved, VFs 8-bit), pci=pcie_tag_bits=8
  (all firmware-enabled 10-bit PFs cleared), pci=pcie_tag_bits=10
  (capable Endpoints and all 152 VFs enabled via PCI_SRIOV_CTRL with
  readback), and ATS + pci=pcie_tag_bits=10.  Also verified endpoints
  with hardwired-0 DevCtl/DevCtl2 accurately log "5-bit tags" on
  readback.  Zero AER errors across all boots.
- x86_64 hardware boot matrix (2-socket AMD EPYC Zen 5 server with 838
  PCIe functions, 3 BIOS-enabled 10-Bit Tag Root Ports, 3 capable Root
  Ports above 8-bit devices, 2 CXL endpoints, and 2 SR-IOV PFs with 787
  VFs [531 + 256]): verified default (no param: 0 config diffs vs.
  unpatched baseline, 17 BIOS-enabled 10-bit functions preserved, all
  787 VFs at 8-bit), pci=pcie_tag_bits=8 (all 17 BIOS-enabled 10-bit
  functions cleared to 8-bit, including all 3 Root Ports and both CXL
  endpoints), and pci=pcie_tag_bits=10 (all 787 VFs enabled via
  PCI_SRIOV_CTRL with readback across both PFs, 804 10-bit / 25 8-bit /
  8 5-bit logged functions, 3 Root Ports above 8-bit devices kept at
  8-bit).  Zero AER errors and zero SR-IOV failures across all boots.
- Live CONFIG_PCI_P2PDMA=y verification across 7 cases (with the local
  Root Complex annotated 10-bit): verified 10-bit VF/PF -> 10-bit
  Completer allowed (including VF completer via pci_physfn()), 10-bit
  VF/PF -> real 8-bit-only Completers (NVMe and Ethernet) refused with
  distance=-1 and mismatch warning, self-P2P allowed (distance=0), and
  booting with pci=pcie_tag_bits=8 flipped refused pairs back to
  allowed (distance=8).
- Lockdep-enabled KUnit verification on arm64 QEMU
  (CONFIG_PROVE_LOCKING=y, CONFIG_DEBUG_SPINLOCK=y,
  CONFIG_DEBUG_ATOMIC_SLEEP=y): all 87 upstream pci_acs tests
  (drivers/pci/pci_acs_test.c) plus 13 local verification tests covering
  Patches 4, 5, 6, 8, and 9 (enumeration-time PF/VF Tag caching with
  zero runtime config reads, per-TLP-class filtering, unannotated RC
  rejection, fail-closed on unknown Tag configuration, zero hot-path
  config reads under whole-device ATS, pci_configure_tags() modes and
  quirks, and pciehp_unconfigure_device() hardware + saved DEVCTL2 +
  cached req_tag_bits cleanup and pci_save_state()/pci_restore_state()
  lockdep ordering) passed (100/100) with zero lockdep warnings.
- Live arm64 QEMU pciehp hot-remove verification (pcie-root-port with
  hotplug=on, CONFIG_PROVE_LOCKING=y): drove pciehp_unconfigure_device()
  via /sys/bus/pci/slots/1/power on the unmodified series, and verified
  with a local QEMU 10-bit Root Port emulation hook that
  pcie_clear_devctl2_and_saved() atomically clears saved PCI_EXP_DEVCTL2
  and updates cached req_tag_bits (10 -> 8) before pci_restore_state()
  with zero pcie_cap_lock lockdep warnings.
- Per-commit build verification across all 9 commits with
  CONFIG_WERROR=y on x86_64 (GCC 15.2, PCI_IOV={y,n}, PCI_P2PDMA={y,n},
  PCIE_TPH=y, HOTPLUG_PCI_PCIE=y, VIDEO_COBALT=m, CHELSIO_T4=m) and
  arm64 (Clang/LLVM, PCI_IOV={y,n}, PCI_P2PDMA={y,n}, PCIE_TPH=y,
  HOTPLUG_PCI_PCIE=y); W=1, sparse (C=1 CF=-D__CHECK_ENDIAN__),
  scripts/kernel-doc -none, and scripts/checkpatch.pl --strict produced
  zero new warnings.
- Caveat: Patch 9 (pciehp_unconfigure_device()) was verified via
  lockdep-enabled KUnit and live QEMU pciehp hot-remove, as no physical
  PCIe hotplug hardware with 10-Bit Tag support was available.

Open questions for reviewers
----------------------------

1. Host bridge max_tag_bits annotations (Patch 5): All existing
   pci_p2pdma_allowlist[] entries and cpu_supports_p2pdma() currently
   default to 8-bit (fail-closed) for cross-RP THRU_HOST_BRIDGE paths.
   Should silicon/platform vendors annotate validated Root Complexes
   with max_tag_bits = 10 in follow-up patches, and should
   cpu_supports_p2pdma() (e.g., AMD Zen generations) grow a companion
   tag-width helper?
2. Default policy (Patch 6): Following the 2021 discussion, 10-Bit Tags
   remain opt-in via pci=pcie_tag_bits=10 (with =8 as an explicit
   disable switch).  Would maintainers prefer keeping opt-in for now, or
   enabling by default on newer platforms/BIOSes?
3. P2PDMA policy (Patch 5): Failing closed on Tag mismatch (with
   pci=pcie_tag_bits=8 as a system-wide mitigation) avoids dynamically
   quiescing active DMA to toggle 10-Bit Tag Requester Enable.  Is
   fail-closed acceptable as the initial behavior?
4. p2pdma->map_types eviction on client hot-remove: map_types is keyed
   by (domain, BDF) and is not currently evicted on client removal; if a
   hot-removed 10-bit client is replaced at the same BDF by an 8-bit
   client, stale entries could persist.  We plan to address client-removal
   cache eviction in a separate follow-up series if maintainers agree.

Tooling disclosure (Documentation/process/generated-content.rst)
----------------------------------------------------------------

AI coding assistants (internal Gemini/Claude-based coding agents) and an
automated internal kernel patch reviewer were used to assist with
rebasing this series onto pci/next, iterating on the Tag helpers, P2PDMA
compatibility checks, and pciehp cleanup, drafting commit messages and
this cover letter, and automating local build/KUnit/static checks.
Every patch, PCIe specification citation, hardware test result, and
commit message was reviewed, verified, and certified by the human
submitter (Signed-off-by).

References
----------

[1] https://lore.kernel.org/linux-pci/20211030135348.61364-1-liudongdong3@huawei.com/
[2] https://lore.kernel.org/linux-pci/20211101223314.GA557567@bhelgaas/
[3] https://lore.kernel.org/linux-pci/20211103160255.GA687132@bhelgaas/
[4] https://lore.kernel.org/linux-pci/20211105173949.GA932723@bhelgaas/
[5] https://lore.kernel.org/linux-pci/20230828095429.GA17864@wunner.de/
[6] https://lore.kernel.org/linux-pci/aXUT7Xg7V6Dusek8@wunner.de/
[7] https://lore.kernel.org/linux-pci/aoAUGPdr9nKj7OZm@wunner.de/

Chih-Chien(CC) Chien (6):
  PCI: Add helpers for PCIe Tag capabilities and enabled width
  PCI/P2PDMA: Check PCIe Tag compatibility
  PCI: Enable 10-Bit Tag support for PCIe Endpoints
  PCI/IOV: Enable 10-Bit Tag support for PCIe VFs
  PCI: Protect Device Control 2 Register with RMW locking
  PCI: pciehp: Clear 10-Bit Tag Requester Enable on removal

Dongdong Liu (3):
  PCI: Use cached devcap in more places
  PCI: Cache Device Capabilities 2 Register
  PCI: Add 10-Bit Tag register definitions

 Documentation/PCI/pciebus-howto.rst           |   1 +
 .../admin-guide/kernel-parameters.txt         |  10 +
 drivers/media/pci/cobalt/cobalt-driver.c      |   4 +-
 .../net/ethernet/chelsio/cxgb4/cxgb4_main.c   |   4 +-
 drivers/pci/hotplug/pciehp_pci.c              |  18 +-
 drivers/pci/iov.c                             |  30 ++-
 drivers/pci/p2pdma.c                          | 250 +++++++++++++++---
 drivers/pci/pci.c                             |  67 ++++-
 drivers/pci/pci.h                             |  13 +-
 drivers/pci/pcie/aspm.c                       |   9 +-
 drivers/pci/probe.c                           | 219 +++++++++++++--
 drivers/pci/quirks.c                          |   8 +-
 drivers/pci/tph.c                             |   8 +-
 include/linux/pci.h                           |   4 +
 include/uapi/linux/pci_regs.h                 |   5 +
 15 files changed, 554 insertions(+), 96 deletions(-)


base-commit: 42afe1f0e3020f9235be74e308c649a25470ac51
-- 
2.98.0.rc1.299.g237ac43ce3-goog

