Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097465;
	b=Vo+fwkgit/iEibX/H2d8tE83v0ckDeM/UTNZsP52oj4f6m82xzbvQ3O3exTFXn9N/QRm
	 3gId+Xm+941xH2PvIiS6WcXO1QZF2sPZevj1qYstAMCqgyo8QcJRMc7t9s/cJRqLEDzjo
	 kVv0sgPp+i0BRVWnQp3XXMM2ZFa6k0fUDVAddZFFJttaF14UW7+rcTrBacGslsuTafSHx
	 7MEInrhM7dgoeK3fh2ZOuHxJ3mQfSJIGvPECwkDDI+J75FuW7OwiAOTKagq15bF81uRUo
	 yfAZrkj5jV5ICTcZyx8kP9cKbcuGboouBe2K2fL1EeGRpZccOewiUt+JRgJVnALMNEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gZC6xosb1KElg3uC7WJ+0SKhOrSgNGxUfXp2x8zVsKo=;
	b=LBQJt5K4KLyln6n1QgzeKxj2ZXNSLe/aNiD2wBc1dXhNXt/bUzTepGZ6X/kQyptitykg
	 cfkiZl0NUlRE56zj6dljNqFszPD8R9cC/M1ndlm4O6M/xsjYD31f41/PTu0XNC/URKDqM
	 dhL918qSWfyZYZsTGa5ZIi9OwO6bt5CYl71FNOV+IfUi5Rn/sA3+tFc3UTsrKIeycyQod
	 Kre8Y/pB2/8o5nite5FDSjcqM/Kc0+vZ+dZNx16no54vI/uYKm2qRpr35Idj5bqGRQ5Hk
	 oUdwIj6usjWRew0u04S5qxvBhwU4cR/cQyTqcR8pd4nqr8YZx6DVScIuyCCP/87iB0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MU070LsU;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060D0606A31F
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 07:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 060D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MU070LsU
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f13f7adbaeso2461659b3a.0
        for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 23:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798097464; x=1798702264; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gZC6xosb1KElg3uC7WJ+0SKhOrSgNGxUfXp2x8zVsKo=;
        b=MU070LsUy7gu/GDxze7+dWVxZJBwd6L1BAp6GtykPOwDab5uvwDjOkV7mlulk9bmMX
         1f4rWyngJ8CJ5b48/VFdAIpCPcCDME29QFxdjYHFTW14/S33bhHffpFaze2wKH4OVYW9
         jlk/Av2f2NmaCVyvOp0ibRXS/YdHYXsWVGUgdsubo8eVJiZgYfZhGUbOVTrwaK6O2Kp1
         vuDR1o9dR1UEObFgWp88H+p3oP5Dz0AwSh1ElkxR3IYqblv4G9SFcPBRBjy2DPQzFif4
         TWQwGM+eMgAnv+mI8rdKONelRRzACvP6EOBc0UW08X3IqinoXL2CvYd9ftDTIsNpRNi2
         KKNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097464; x=1798702264;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gZC6xosb1KElg3uC7WJ+0SKhOrSgNGxUfXp2x8zVsKo=;
        b=vLhHiHUjH1LhGQcYBtws/KBMk2OZhdliv7BwIWACkZth3A1CDBd1VHnikTD0cwUpmW
         3/qxqWlaTjLhv28lHd41pyyGMcggbZdbAiKFocrWdu2Fgax1Ydr9VTlodhuSNNxMT2W+
         2plAAeouRrIRAHGU2z005j3pkOtF4MJLpTdGiJNqNly9bgXkIhBv9zvB6E3bhDeqszkV
         PVDKNm+Bwl7hWu7WIKzOHxzpKWAwcQ01r2GGGBItncdGxzIuthnhLWzzvBU9IMUttW8K
         vVIzxmBUlu5gf7o1mGSD7H2pBkuiPinaXcQWikmywPSu3UahdxsoBY6srzY5ZIGCR2WQ
         b/HA==
X-Forwarded-Encrypted: i=1; AL+hErEQmY/0kQKb/jJ8VRSxRznRnOXaxvGlbkhBzFPw8p3p+AB2uML5WHufHYP+Q/SnocV3cT3v0OqSnMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uENjh5oF/luwUqGp8lavi/55X9dkVhqfMS4XH1J2SwwoQU+GPMM
	YKLcBT6W/gIjSQTJ91g2QHBPnc/OaoA0ZFduOjF71HSvulIs822ARA0zIlSmkUwTjGp9kPqW8i4
	+UjmjWsgLOQmvJ76KQWq7/A==
X-Received: from pfux13.prod.google.com ([2002:a05:6a00:bcd:b0:8dc:c8f6:c5b4])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:10c7:b0:8e3:a9c5:4877 with SMTP id d2e1a72fcca58-8f274dbf306mr7217404b3a.51.1798097464055;
 Wed, 23 Dec 2026 23:31:04 -0800 (PST)
Date: Thu, 24 Dec 2026 07:30:47 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261224073101.757570-1-cchihchien@google.com>
Subject: [PATCH v2 0/9] PCI: Enable 10-Bit Tag support for PCIe Endpoints and VFs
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
(Patches 1-3) rebased onto pci/next -- while using a fresh version count
because the rest of the series has been redesigned after the five-year
gap: it drops the sysfs ABI in favor of kernel-managed configuration with
enumeration-time Tag caching, reworks P2PDMA compatibility enforcement,
and adds Root Port 10-Bit Tag Requester cleanup on hot-remove.

Measured benefit
----------------

On an ARM64 host with an Intel IPU E2000-class NIC VF performing
cross-Root-Port P2PDMA reads of accelerator memory, enabling 10-Bit Tags
on Endpoints and SR-IOV VFs (via pci=pcie_tag_bits=10) increased
measured throughput from 337.5 to 372.4 Gbps (+10.3%) with zero PCIe AER
errors.

Changes since v1 [8]
--------------------

Addressed findings from the sashiko-bot@kernel.org review of v1 [8] and
subsequent review/verification passes, and rebased onto pci/next
(071015ee3d5a, tag pci-v7.5-changes):

- Patch 1: Use pcie_capability_read_dword() and clear pdev->devcap to 0
  on PCI_POSSIBLE_ERROR in set_pcie_port_type() and
  quirk_intel_qat_vf_cap().  Kept the QAT VF quirk inside Patch 1 rather
  than splitting the series (still 9 patches).
- Patch 2: Clear pdev->devcap2 to 0 on PCI_POSSIBLE_ERROR in
  set_pcie_port_type() and quirk_intel_qat_vf_cap().
- Patch 3: Added PCIe r7.0 sec 9.3.3.3 citation for PCI_SRIOV_CTRL
  alongside sec 9.3.3.2 (code unchanged).
- Patch 4:
  * Check 10-Bit Tag Requester Enable (DEVCTL2 bit 12 / SR-IOV Control
    bit 5) before PCI_EXP_DEVCTL_EXT_TAG in pcie_read_req_tag_bits() per
    PCIe r7.0 sec 2.2.6.2, 7.5.3.16, and 9.3.3.3, so a device with
    EXT_TAG=0 and 10BIT_TAG_REQ_EN=1 accurately reports 10 rather than 5.
  * Guard the live PCI_SRIOV_CTRL read with
    (pf->sriov->cap & PCI_SRIOV_CAP_VF_10BIT_TAG_REQ).
  * Move pci_cache_tag_bits() after pci_acpi_program_hp_params() so ACPI
    _HPX Type 3 settings are captured accurately.
  * Refresh cached Tag widths in pci_bus_add_device() when arch code
    links a VF to its PF during pcibios_bus_add_device() (e.g. s390).
- Patch 5:
  * Enforce Tag compatibility (including self-DMA) on the whole-device
    ATS THRU_HOST_BRIDGE fallback path while keeping direct BUS_ADDR
    self-DMA exempt, factoring out shared pci_p2pdma_ats_host_map_type().
  * Clarified the stale comment/commit message on avoiding host-bridge
    walks and allowlist scans (since Tag widths are already cached).
  * Kept host_bridge_p2p_tag_cap() fail-closed at 8-bit by default (see
    Open Question #1 below).
- Patch 6:
  * Add pcie_10bit_tag_path_supported() rejecting reverse
    (PCI_EXP_TYPE_PCIE_BRIDGE) and non-PCIe bridges while allowing PCIe
    Switch Ports regardless of their own Completer capability (PCIe r7.0,
    sec 2.2.6.2.1).
  * Run pci_configure_tags() after pci_acpi_program_hp_params() and call
    it from pci_bus_add_device() when a VF is newly linked.
  * Guard PCI_EXP_DEVCTL_EXT_TAG writes consistently with
    PCI_EXP_DEVCAP_EXT_TAG (and avoid requesting 8-bit when EXT_TAG is
    unsupported), add a dev->sriov NULL check in pcie_req_tag_cap(), and
    backfill EXT_TAG when preserving firmware 10-Bit Tag Requester with
    EXT_TAG=0 (zero writes when already set).
  * Parse pci=pcie_tag_bits= with decimal base 10 in kstrtoint().
- Patch 7:
  * Reuse pcie_10bit_tag_path_supported() in sriov_enable().
  * Move the PCI_SRIOV_CTRL read-back and iov->ctrl update inside the
    existing pci_cfg_access_lock(dev) section.
  * Clarified kernel-parameters.txt that VF 10-Bit Tag Requester Enable
    is cleared when pci=pcie_tag_bits=10 is not specified, fixed the
    PCIe r7.0 sec 9.3.3.3 citation, and aligned the commit message
    (iov->ctrl keeps sriov_restore_state() accurate).
- Patch 8: Unchanged (rebased onto 071015ee3d5a).
- Patch 9:
  * Serialize all dev->saved_cap_space readers/writers under
    dev->pcie_cap_lock (_pci_find_saved_cap(),
    __pci_find_saved_cap_locked(), pci_add_saved_cap(),
    pci_store_saved_state() with a retry-on-growth loop,
    pci_load_saved_state(), and pcie_clear_devctl2_and_saved()).
  * Return int (1/0/<0) from pcie_clear_devctl2_and_saved() so
    pciehp_unconfigure_device() only logs on a successful clear, records
    -EIO on config failure, and refreshes rp->req_tag_bits from hardware
    via pcie_read_req_tag_bits() otherwise (fixing 5-bit fallback when
    EXT_TAG is clear and recovery from prior -EIO).
  * Documented intentional permanent Root Port demotion until reboot in
    the commit message.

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
  * No parameter: leaves firmware 10-Bit Tag settings untouched on non-VF
    devices while continuing to enable 8-bit Extended Tags where
    supported (and clearing VF 10-Bit Tag Requester Enable).
  * pci=pcie_tag_bits=10: enables 10-Bit Tag Requester on capable
    Endpoints and SR-IOV VFs below a 10-Bit Tag Completer Root Port with
    only PCIe Switch Ports on the path.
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
    pci_p2pdma_map_type_tlp() avoid host-bridge walks and allowlist
    scans, and reports exact refusal causes in pci_p2pdma_distance_many().
- Refactored pci_configure_extended_tags() to pci_configure_tags()
  (Patch 6), reading back hardware state via pcie_read_req_tag_bits()
  after writes to refresh the cached width and emitting one uniform
  "%d-bit tags" log per >5-bit capable device (including VFs).  Patch 7
  re-reads PCI_SRIOV_CTRL under pci_cfg_access_lock() after enabling VFs
  so iov->ctrl stays accurate when hardware ignores writes.
- Added Patch 8 to protect PCI_EXP_DEVCTL2 with dev->pcie_cap_lock in
  pcie_capability_clear_and_set_word() (matching commit 04af8a399fa4),
  and Patch 9 (pciehp) to atomically clear
  PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN in both hardware and saved PCIe state
  (and refresh cached rp->req_tag_bits) on the upstream Root Port during
  pciehp_unconfigure_device(), preventing 10-bit-tagged Config Requests
  to a subsequently hot-added 8-bit-only device [5][7].

Testing
-------

Verified on v2 (pci/next 071015ee3d5a..b0161d09e7a7):

- Per-commit build verification across all 10 bisection points (baseline
  + 9 commits, 40 builds) with CONFIG_WERROR=y on x86_64 (GCC,
  PCI_IOV={y,n}, PCIE_TPH=y, VIDEO_COBALT=m, CHELSIO_T4=m) and arm64
  (Clang/LLVM, PCI_IOV={y,n}, PCIE_TPH=y), plus PCI_P2PDMA=n at tip on
  both architectures; W=1, sparse (C=1), scripts/kernel-doc -none, and
  scripts/checkpatch.pl --strict produced zero new code warnings.
- Lockdep-enabled KUnit verification on arm64 QEMU
  (CONFIG_PROVE_LOCKING=y, CONFIG_DEBUG_SPINLOCK=y,
  CONFIG_DEBUG_ATOMIC_SLEEP=y): 103/103 PASS (all 87 upstream pci_acs
  tests plus 16 local verification tests covering Patches 4, 5, 6, 8,
  and 9, including SR-IOV cap/NULL guards, whole-device ATS self-DMA,
  reverse/non-PCIe bridge rejection, EXT_TAG=0 + 10BIT_TAG_REQ_EN=1 on
  PF/VF/no_ext_tags/DEVCAP.EXT_TAG=0, EXT_TAG backfill on preserved
  10-bit, pci_store_saved_state()/pci_load_saved_state() lockdep
  ordering, and pciehp EXT_TAG=0 5-bit fallback + -EIO recovery), zero
  lockdep warnings.
- Live arm64 QEMU pciehp hot-remove verification (pcie-root-port with
  hotplug=on, CONFIG_PROVE_LOCKING=y): Pass 2A unmodified kernel and
  Pass 2B local 10-bit Root Port emulation hook passed
  (saved_devctl2: 0x1000 -> 0x0000, post_restore=0x0000, cached_req:
  10 -> 5 matching QEMU's 5-bit Root Port), zero pcie_cap_lock/BUG/panic.

Physical hardware verification (completed on v1; not yet re-run on v2,
as v2 changes only error/edge-case handling, caching order, locking, and
path validation):

- ARM64 hardware boot matrix (server with 252 PCIe functions, 8 Root
  Ports advertising 10-Bit Tag Completer, 2 SR-IOV PFs with 76 VFs
  each): verified default (0 config diffs vs. unpatched baseline,
  firmware PFs preserved, VFs 8-bit), pci=pcie_tag_bits=8 (all
  firmware-enabled 10-bit PFs cleared), pci=pcie_tag_bits=10 (capable
  Endpoints and all 152 VFs enabled via PCI_SRIOV_CTRL with readback),
  and ATS + pci=pcie_tag_bits=10.  Zero AER errors across all boots.
- x86_64 hardware boot matrix (2-socket AMD EPYC Zen 5 server with 838
  PCIe functions, 3 BIOS-enabled 10-Bit Tag Root Ports, 3 capable Root
  Ports above 8-bit devices, 2 CXL endpoints, and 2 SR-IOV PFs with 787
  VFs [531 + 256]): verified default (0 config diffs vs. unpatched
  baseline, 17 BIOS-enabled 10-bit functions preserved, all 787 VFs at
  8-bit), pci=pcie_tag_bits=8 (all 17 cleared to 8-bit, including all 3
  Root Ports and both CXL endpoints), and pci=pcie_tag_bits=10 (all 787
  VFs enabled via PCI_SRIOV_CTRL, 804 10-bit / 25 8-bit / 8 5-bit logged
  functions, 3 Root Ports above 8-bit devices kept at 8-bit).  Zero AER
  errors and zero SR-IOV failures across all boots.
- Live CONFIG_PCI_P2PDMA=y verification across 7 cases (with the local
  Root Complex annotated 10-bit): verified 10-bit VF/PF -> 10-bit
  Completer allowed, 10-bit VF/PF -> real 8-bit-only Completers (NVMe
  and Ethernet) refused with distance=-1 and mismatch warning, self-P2P
  allowed (distance=0), and pci=pcie_tag_bits=8 flipped refused pairs
  back to allowed (distance=8).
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

AI coding assistants (internal Gemini/Claude-based coding agents) and
Sashiko automated kernel patch review (including sashiko-bot@kernel.org
on v1 and local Sashiko 0.9.9 verification on v2) were used to assist
with rebasing this series onto pci/next, iterating on the Tag helpers,
P2PDMA compatibility checks, and pciehp cleanup, drafting commit
messages and this cover letter, and automating local build/KUnit/static
checks.  Every patch, PCIe specification citation, test result, and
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
[8] https://lore.kernel.org/linux-pci/20261218072840.122022-1-cchihchien@google.com/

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
 .../admin-guide/kernel-parameters.txt         |  11 +
 drivers/media/pci/cobalt/cobalt-driver.c      |   4 +-
 .../net/ethernet/chelsio/cxgb4/cxgb4_main.c   |   4 +-
 drivers/pci/bus.c                             |   4 +
 drivers/pci/hotplug/pciehp_pci.c              |  25 +-
 drivers/pci/iov.c                             |  26 +-
 drivers/pci/p2pdma.c                          | 255 +++++++++++++---
 drivers/pci/pci.c                             | 132 +++++++--
 drivers/pci/pci.h                             |  15 +-
 drivers/pci/pcie/aspm.c                       |   9 +-
 drivers/pci/probe.c                           | 272 ++++++++++++++++--
 drivers/pci/quirks.c                          |  12 +-
 drivers/pci/tph.c                             |   8 +-
 include/linux/pci.h                           |   4 +
 include/uapi/linux/pci_regs.h                 |   5 +
 16 files changed, 680 insertions(+), 107 deletions(-)


base-commit: 071015ee3d5a98e7b89bbce76b6c5fc854d38f43
-- 
2.98.0.rc2.307.g244b56dba8-goog
