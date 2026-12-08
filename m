Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701911;
	b=P8E41RxTTDvZ5XicJatczUP3GXTBEBHLT11rnXCIMfE1pSGD1lIY9XTAKXXgDjDycF7u
	 vxzARGaAklhLcpGRA+N+3LQ1T3jxebwuYUjeJ92frm/yu38WTWRwoE4rct0dDqQg4Yd7o
	 vyZ7vH18qtmbSVceYsbhLW5SNDlZGzDthI/IIIRnq2ndbFy0XrVbGUhFIuNGxn5w4dDEn
	 v6ssN8CSsVEJ5+yc7786lSGWBK094/12UCyHVoAHWs/Y8rILbsaWNe/ZN5expctB6DqVl
	 Eh7KhQC2DygJTTWBL3/BKyJUOOhISr4pjajxBQ/bHBUd3trT81K1hxm4xXgFaBxUT/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701911;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=oRt87Zd3M8+fvZFcNPJcea94O7k6IhhmthHadcUJchs=;
	b=IsTUK2dygeMJYJ7KJDw53wk4YiIdHmy1jqOH/OeDwxNH2ZHk0PC/wb3mw1W2AU137eL9
	 Q/HCFPkSWouOmWnic4MazawdxAblY75GTEBULrVtzFBVjO03+KwOOtef47Ge7mqPRTb1s
	 257B0vwh5ij+F7UFe51jXpYdSVISb6SilWQFaCvSa80/3vTt+xjU+DWZFUiQHQLoV6kBt
	 dyRKn4csoyT3TxsZFFl7guOCChPMffTrOZoU0esJyP+ZuY+Dh4/6ujmhEbo+tB++gYZm/
	 CjkNxlc7UiEn5Hi4H7Ab2B3+Yt3esMyAb1jMLvUd92QP5fWrbqovfQH62O3ATXWZDaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UpKVoJfL;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B0E606A339;
	Tue,  8 Dec 2026 03:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B0E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UpKVoJfL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=oRt87Zd3M8+fvZFcNPJcea94O7k6IhhmthHadcUJchs=;
	b=UpKVoJfLrXT57HOqEnaElnpiCws8Cm+PsRdEorOhVUGo+qmW1K1vOGQYTxgpjJ
	DfT2oMrTLQ7l6rDyGk/NFdGXzgfKA62WeOlJz4IuWCwCg43c407NkmNb+LnWg6T4
	u0JH+TKNGQL7SemcGNoo1eKj10hdG3V01REhZRBxqR0dk=
Received: from SYPC (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCnB4WzfhdrgbdVKg--.34383S2;
	Tue, 08 Dec 2026 11:51:16 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: linux-pci@vger.kernel.org
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	x86@kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 00/13] x86/PCI: Keep ECAM out of the MMIO allocator
Date: Tue,  8 Dec 2026 11:50:41 +0800
Message-ID: <20261208035054.2801415-1-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgCnB4WzfhdrgbdVKg--.34383S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Xr1DGF4rAryDCFW3urW5GFg_yoWfJr15pF
	WSkw4UCr4kWryI9rsIy3W0kFyrua929FW5tw4fKwn3Ca13uFy2qrn0ya4Yq3s8Cw40qr4j
	qrWUA34kGFZ8AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UqYLPUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hRtoWsXfrTalgAA3M

pci_assign_unassigned_resources() can assign device MMIO inside the ECAM
aperture.  Linux accepts an ECAM region even when firmware did not
reserve it in E820 (199f968f1484), the E820 clipping is disabled by
default on machines with a 2023+ BIOS (0ae084d5a674), and the "PCI ECAM"
resource is only inserted into iomem_resource at late_initcall, after the
addresses have already been assigned.

On an AMD platform this placed a 32-bit device BAR inside the ECAM
window.  The overlapping BAR aliased configuration space accesses and
made the device unusable.

Patch 1 fixes a pre-existing underflow in pci_clip_resource_to_region()
that can turn a non-intersecting resource into [0, U64_MAX].

Patch 2 adds a pcibios_alloc_resource() hook to the generic PCI
allocation path.  Patch 3 keeps cfg->res in sync with the bus range that
pci_mmcfg_check_end_bus_number() corrected; it does this after the early
reservation check so the sizes tried by is_mmconf_reserved() do not
change.

Patch 4 adds a pcibios_request_resource() hook so architecture code can
serialize a reservation check with the resource insertion.  Patch 5
implements it on x86 and splits MMIO allocation around ECAM and the other
reservations the allocator would clip.  BAR allocation, BAR claims,
firmware fallback and ECAM registration share pci_mmcfg_lock.  Device
BARs that overlap ECAM are rejected; bridge windows still take the lock
but rely on the resource tree, because a firmware window may legitimately
span ECAM.  A hot-added aperture is rejected if any valid BAR or
downstream bridge window overlaps it.  Only unlinked
IORESOURCE_STARTALIGN windows are treated as sizing placeholders.

Patch 6 keeps E820 clipping within resource_size_t on 32-bit non-PAE,
uses the same helper in the new splitter, and makes the old allocator
skip a fully covered candidate without moving its search cursor.

Patch 7 moves the pci_resource_name() declaration to linux/pci.h.
Patch 8 reports BARs that still overlap ECAM.

Patches 9-11 fix hot-remove: match the bus range recorded by ACPI even
when is_mmconf_reserved() reduced end_bus; use remove_resource() so
bridge windows nested under ECAM are reparented instead of left
dangling, including when pci_free_resources() tears down a downstream
bridge; and protect the APEI list walk with pci_mmcfg_lock while
reporting the actual mapped range.

Patch 12 fixes the ACPI host bridge lifetime: give the bus range window
its own storage, detach the windows and unmap I/O space synchronously on
root removal, keep the generic ECAM cfg and mapping alive until release
but mark it invalid under the PCI config lock so old bus/AER accesses
fail, make ACPI raw access and all MCFG quirk mappings honor that
invalidation, keep bus, SR-IOV parent-bus and VF PF references alive,
release all quirk mappings and Thunder PEM reservations at remove and on
early failure, coalesce windows under resource_lock, validate the full
logical-PIO range against the same fwnode, roll back only established
PIO pages, and use remove_resource() when tearing down host bridge
windows and ECAM.  It also removes the LoongArch caller's double free.

Patch 13 serializes ECAM registration and removal with the complete BAR
resize/rollback transaction.  This covers sysfs, xe, i915 and amdgpu,
which all enter through the public pci_resize_resource().

Changes since v2:
- Make pci_clip_resource_to_region() return bool instead of writing a
  {1, 0} sentinel, and add Fixes: f75b99d5a77d.  (Ilpo Järvinen,
  sashiko)
- Use resource_set_size() when syncing cfg->res.  (Ilpo Järvinen)
- Use pci_resource_n()/pci_resource_name() in the diagnostic and move
  the pci_resource_name() declaration to linux/pci.h.  (Ilpo Järvinen)
- Use guard(mutex) in the APEI walk.  (Ilpo Järvinen)
- Include downstream P2P/CardBus bridge windows in the registration
  overlap check.
- In the diagnostic, take pci_rescan_remove_lock() before
  pci_mmcfg_lock(), use device_trylock(), clear IORESOURCE_UNSET in the
  printed copy, and clamp 4GB-straddling ECAM on 32-bit.
- Add pcibios_request_resource() and use it for BARs and bridge
  windows.  Bridge windows take pci_mmcfg_lock but keep their own
  resource-tree conflict check; device BARs are rejected if they overlap
  ECAM.
- Only reject unlinked IORESOURCE_STARTALIGN bridge-sizing placeholders.
- Share E820 clamping through e820__range_clip_resource_size_t() on
  32-bit non-PAE.  Return whether space remains from
  arch_remove_reservations() so a fully covered candidate is skipped
  without moving full_avail.start.
- Fix ACPI host bridge removal lifetime: copy the bus range window,
  detach windows and unmap I/O space synchronously, keep the generic
  ECAM cfg alive but invalidate it under the PCI config lock, cover ACPI
  raw access and MCFG quirk map_bus implementations, release all quirk
  mappings and Thunder PEM reservations, hold bus, SR-IOV parent-bus and
  VF PF references, coalesce windows under resource_lock, validate the
  full logical-PIO range against the same fwnode, and remove the
  LoongArch double free.
- Reparent children in pci_free_resources() when a downstream bridge is
  removed.
- Serialize ECAM registration/removal with the complete BAR
  resize/rollback transaction.
- Use pci_mmcfg_lock_held() as the RCU list condition in
  pci_mmconfig_delete().

Changes since v1:
- Add patch 1 for the pci_clip_resource_to_region() underflow.
- Fix the hostbridge-probed wording and add Fixes: 56ddf4d3cf04 to
  the cfg->res sync patch.
- Rework the registration check: scan all valid BARs, including a BAR
  that contains the aperture and fixed BARs that were not claimed.
  Drop the cfg->res.child check so a same-range PNP0C02 reservation is
  not rejected, and remove the unreachable allocation rollback/retry.
- Use pci_rescan_remove_lock() and device_lock() in the diagnostic
  walk, and snapshot ECAM ranges under pci_mmcfg_lock.
- Split the hot-remove fix into three patches, add Fixes tags, and protect
  the APEI walk with pci_mmcfg_lock while reporting the mapped range.
- v1: <20261207100335.1563974-1-hsyysy@163.com>
- v2: <20261207115504.1682865-1-hsyysy@163.com>

The reported platform has an ECAM region that is not described in E820,
and the host bridge _CRS window covers it; the accompanying report
includes the relevant dmesg and /proc/iomem data.

Yang Siyuan (13):
  PCI: Avoid underflow when clipping a resource to a region
  PCI: Add pcibios_alloc_resource() hook
  x86/PCI: Sync ECAM resource after bus number fixup
  PCI: Add pcibios_request_resource() hook
  x86/PCI: Avoid ECAM when allocating MMIO
  x86/PCI: Keep E820 clipping within resource_size_t
  PCI: Move pci_resource_name() declaration to linux/pci.h
  x86/PCI: Warn when BARs overlap ECAM
  x86/PCI: Match trimmed ECAM range on hot-remove
  x86/PCI: Reparent ECAM children on remove
  x86/PCI: Protect APEI ECAM walk with pci_mmcfg_lock
  PCI/ACPI: Fix host bridge removal lifetime and ECAM teardown
  PCI: Serialize ECAM registration with BAR resize

 arch/arm64/kernel/pci.c                       |  24 +-
 arch/loongarch/pci/acpi.c                     |  20 +-
 arch/loongarch/pci/pci.c                      |  32 +-
 arch/riscv/kernel/acpi.c                      |  24 +-
 arch/x86/include/asm/e820/api.h               |  20 +
 arch/x86/kernel/resource.c                    |  43 +-
 arch/x86/pci/acpi.c                           |   6 +
 arch/x86/pci/mmconfig-shared.c                | 443 +++++++++++++++++-
 drivers/acpi/pci_root.c                       |  86 +++-
 drivers/pci/access.c                          |  13 +
 drivers/pci/bus.c                             |  25 +-
 drivers/pci/controller/dwc/pcie-al.c          |  17 +
 drivers/pci/controller/dwc/pcie-hisi.c        |  11 +
 .../pci/controller/dwc/pcie-tegra194-acpi.c   |   2 +
 drivers/pci/controller/pci-loongson.c         |   7 +
 drivers/pci/controller/pci-thunder-pem.c      |  70 ++-
 drivers/pci/controller/pci-xgene.c            |  20 +
 drivers/pci/ecam.c                            |  33 +-
 drivers/pci/iov.c                             |  12 +-
 drivers/pci/pci-acpi.c                        |  20 +-
 drivers/pci/pci.c                             |  36 +-
 drivers/pci/pci.h                             |   1 -
 drivers/pci/probe.c                           |  38 +-
 drivers/pci/rebar.c                           |   2 +
 drivers/pci/remove.c                          |   2 +-
 drivers/pci/search.c                          |  28 ++
 drivers/pci/setup-res.c                       |  40 +-
 include/linux/ioport.h                        |   3 +-
 include/linux/logic_pio.h                     |   3 +
 include/linux/pci-acpi.h                      |   1 +
 include/linux/pci-ecam.h                      |   3 +
 include/linux/pci.h                           |  33 ++
 kernel/resource.c                             |  41 +-
 lib/logic_pio.c                               |  47 ++
 34 files changed, 1110 insertions(+), 96 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1

