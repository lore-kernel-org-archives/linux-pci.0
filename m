Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644564;
	b=OSTPd8ZVnBqyF4yORcNijXxxdCresoV7kjRvZdTMAApLznFDAWUmtjFgX2lKmtdIqtiX
	 kqAq8FuQgI+Hu3dw7Oz1NXqBpAGKFuUvmSbMk1LxsPsILPspVuM7/f5kHyJngMaP4JOiw
	 ZIKm8ZLL1LFThWLkFar8tSt0lSWozgqUCxVaL04s8wXn64dcoOnwNqD8h4Fx8Roenu/9E
	 mStc2GILy7YHGFLua2NZGXlMsBBdJiYQn9hDtpe7pVCMoa/GEwXvvUoPvwTAKc2y2bYjd
	 6MwrOI3pGwIC+0QSI7W2MQhxlCS+an0j2KIp1rjpmqrSD1oNPHlRmE3l9kOCElss2YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644564;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ZO1fMLttIHkTCyszlbkrJnKKvnU7RL1WPeeLaLLTGWc=;
	b=eZc9gz4x0MblOAEWGR2XX8vhZRbJGCT87QYifjNUE3OmhRE9OGpD6p9B3VCZUBZP/ML+
	 97xOw3EYzZsJH9SqJ/kruIhqS/0nPiNJ6SYkWMoCbXGI6xvbOXxxvkCWtX0rVDyaZWuLZ
	 Wu1uCq6UYshlahH8EcEamZ0fy5+4LjIjmjDLvvzLaMw/5bjN2VR0BmWLfxomfVsHAJHWI
	 wT4YQTN3CcyqMIsx3OA5gnpjz6fFtOL4BcTL168NHESFkHvvSyL6e6z0CMfaFxeSk649t
	 Q9JJVMLFWHdnFGj/KpqinJ/dh3TEVFm+cz6GNNs3ZTgHwWD3nJQlrXuoeVhmghvaklw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QVUoNIrc;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E05606A32D;
	Mon,  7 Dec 2026 11:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E05606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QVUoNIrc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ZO
	1fMLttIHkTCyszlbkrJnKKvnU7RL1WPeeLaLLTGWc=; b=QVUoNIrcjIA2JJGVLY
	uIjmDEH0gmhiU/JhWi4u/taAPW5uxb7qWA1r+a+Yf/O50mq+IwBhq2MYnMlen3Qp
	DtOr0zK5WnQgiwZ172VnzYX0v9anhQH04/hu9rUJGbOLJyjZWlIptOmn/HwEOiNj
	9FcZCenqlOOYtzcWgD8bQrvm0=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD354aonhZrDhbdNA--.39806S2;
	Mon, 07 Dec 2026 19:55:21 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: linux-pci@vger.kernel.org
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	x86@kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/8] x86/PCI: Keep ECAM out of the MMIO allocator
Date: Mon,  7 Dec 2026 19:54:56 +0800
Message-ID: <20261207115504.1682865-1-hsyysy@163.com>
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
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD354aonhZrDhbdNA--.39806S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWryDKFyDur1fWrW8JF48Crg_yoWrGFy8pF
	Z3Xws8Kw4DWryIyFsIvr109ryrua9YgF45JF47Gw1xAanxGF12qr4jka45X34rCr4SgFWj
	vFW5G3y8Cr45AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UDKs8UUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7QsyZmsWnqu-jQAA3I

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
that can turn a non-intersecting resource into an all-ones range.

Patch 2 adds a pcibios_alloc_resource() hook to the generic PCI
allocation path.  Patch 3 keeps cfg->res in sync with the bus range that
pci_mmcfg_check_end_bus_number() corrected; it does this after the early
reservation check so the sizes tried by is_mmconf_reserved() do not
change.

Patch 4 implements the hook on x86.  It splits the requested range around
ECAM and the other reservations the allocator would clip (E820 entries
when pci_use_e820 is set, and the BIOS ROM area), then tries every free
subrange.  This keeps the space on both sides usable, checks alignment
per side, and also covers a root window that is itself inside ECAM.  BAR
allocation and ECAM registration share pci_mmcfg_lock; a hot-added
aperture is rejected if any valid BAR overlaps it, including a BAR that
contains the aperture and fixed BARs that were not claimed.

Patch 5 reports BARs that still overlap ECAM, including BARs that
insert_resource() silently nests under the ECAM resource.  It uses a
single device walk under pci_rescan_remove_lock() and device_lock(), and
snapshots ECAM ranges under pci_mmcfg_lock.

Patches 6-8 fix hot-remove: match the bus range recorded by ACPI even
when is_mmconf_reserved() reduced end_bus; use remove_resource() so
bridge windows nested under ECAM are reparented instead of left
dangling; and protect the APEI list walk with pci_mmcfg_lock while
reporting the actual mapped range.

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
- v1: https://lore.kernel.org/linux-pci/20261207100335.1563974-1-hsyysy@163.com/

The reported platform has an ECAM region that is not described in E820,
and the host bridge _CRS window covers it; the accompanying report
includes the relevant dmesg and /proc/iomem data.

Yang Siyuan (8):
  PCI: Avoid underflow when clipping a resource to a region
  PCI: Add pcibios_alloc_resource() hook
  x86/PCI: Sync ECAM resource after bus number fixup
  x86/PCI: Avoid ECAM when allocating MMIO
  x86/PCI: Warn when BARs overlap ECAM
  x86/PCI: Match trimmed ECAM range on hot-remove
  x86/PCI: Reparent ECAM children on remove
  x86/PCI: Protect APEI ECAM walk with pci_mmcfg_lock

 arch/x86/pci/mmconfig-shared.c | 397 ++++++++++++++++++++++++++++++++-
 drivers/pci/bus.c              |  28 ++-
 include/linux/pci.h            |  11 +
 3 files changed, 420 insertions(+), 16 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1

