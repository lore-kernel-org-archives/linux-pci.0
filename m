Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637867;
	b=EyOEsMNVGHA89Qn03M57Ztp2J6QrtJ0CL9NBab7sUHNGXlVwepKQGrE9GUwH0KDeHXQ4
	 2UEIW1ioFMQXdJBcrqbNhv/b7GAw6m9vIaPGKrwsjFMsbg/lzQUuPwIOaQ9Ml8MKENQH2
	 m+M3jT8mo5IZENBn818/ewsvFGPrxyRxNwrU6Q3sP2M0puFixOZV+wyykOnuBo41eAnaL
	 a1T1IeIHDWC522E/xkunqjIE+Mv/RzwiDqqbIEyOQtWeMM0Ucw9qglmC64Lu2kBYvhpyR
	 /08tBzpPAIGjIBGoWp7kn06NB5LAvtEe7ZwzRtN+b0zqMKJnO6xiFG6YlbfQAM64npw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637867;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=g+bo2viNdeVY17M2GWmmKGf0v6/i7gBvAtr7WBBkWWE=;
	b=ebPJPYXtdTOajK1J6WX4ej4iyj6Pe2U63waa4mCLaPiodPbvyLH8AZWnDApDKNC21dRz
	 Sp4gdgWOhYdoVGRtEONljur6u0CSPeGplg47S7vPmnXNqiAfXiEgrYNHmKSFGTLcvZ+lP
	 tzi9V+1lSQoSun37NbRU2E97bvroOCipfKOmSx/E6Z5VzLB5GDGVlt+aDkG69aX8UI7Q2
	 NW99Lqonpt/drU5d1v8ffLUHwYmz8o1xm96UVV5XIrgJwaMueoNMJd+Meaoto7bNJ6E0K
	 tKJbhWCYeLaJ71YhkBlmI5XWAnbsTrsASLo9UhoFrsVO/9G1+/oRZa9dwvr+dTSLKkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cqvSqaPu;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B12606A326;
	Mon,  7 Dec 2026 10:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B12606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cqvSqaPu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=g+
	bo2viNdeVY17M2GWmmKGf0v6/i7gBvAtr7WBBkWWE=; b=cqvSqaPuXWeyMMPUPn
	d5Gpm+CyYXF4Lgp/kOhhfqGY6xdK3Xi4J0EkM+h/kfKMICZ1aVUYFTPjK4ELz6g2
	2jGlRUIzukmZOj1AO1uducXDqkKzgh7e3IyMbfmPeZbAOq4udnPzPK5rhB6Bt30y
	a5FOSR+ZggcX8UK9iSYDqyobM=
Received: from SYPC (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDnN0OGhBZrs4YhKg--.23559S2;
	Mon, 07 Dec 2026 18:03:50 +0800 (CST)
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
Subject: [PATCH 0/5] x86/PCI: Keep ECAM out of the MMIO allocator
Date: Mon,  7 Dec 2026 18:03:30 +0800
Message-ID: <20261207100335.1563974-1-hsyysy@163.com>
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
X-CM-TRANSID:PigvCgDnN0OGhBZrs4YhKg--.23559S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWryDKFyDur1fXry7tw1rXrb_yoW5Cr18pF
	WfJws8Kw4DGrySyFsIvr18JryruayFqrW3JF43K3Z3ZanxCFyIqr4jyas0qr98Zrs7XF1j
	qFW3K3y8WFs8AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UDEfwUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7Qei1msWhIcfngAA3h

pci_assign_unassigned_resources() can assign device MMIO inside the ECAM
aperture.  Linux accepts an ECAM region even when firmware did not
reserve it in E820 (199f968f1484), the E820 clipping is disabled by
default on machines with a 2023+ BIOS (0ae084d5a674), and the "PCI ECAM"
resource is only inserted into iomem_resource at late_initcall, after the
addresses have already been assigned.

On an AMD platform this placed a 32-bit device BAR inside the ECAM
window.  The overlapping BAR aliased configuration space accesses and
made the device unusable.

Patch 1 adds a pcibios_alloc_resource() hook to the generic PCI
allocation path.  Patch 2 keeps cfg->res in sync with the bus range that
pci_mmcfg_check_end_bus_number() corrected; it does this after the early
reservation check so the sizes tried by is_mmconf_reserved() do not
change.

Patch 3 implements the hook on x86.  It splits the requested range around
ECAM and the other reservations the allocator would clip (E820 entries
when pci_use_e820 is set, and the BIOS ROM area), then tries every free
subrange.  This keeps the space on both sides usable, checks alignment
per side, and also covers a root window that is itself inside ECAM.  BAR
allocation and ECAM registration share pci_mmcfg_lock;
pci_mmconfig_insert() checks the reduced aperture after
pci_mmcfg_reserved(), includes linked BARs that have not cleared
IORESOURCE_UNSET and SR-IOV VF BARs, and refuses an aperture that
overlaps them.  If allocate_resource() had to modify an existing resource
and the result overlaps ECAM, the old range and parent are restored.

Patch 4 reports BARs that still overlap ECAM, including BARs that
insert_resource() silently nests under the ECAM resource, so firmware
overlaps are visible in dmesg.  The ECAM ranges are snapshotted under RCU
so a concurrent host bridge hot-remove cannot free them during the scan.

Patch 5 fixes hot-remove: match the bus range recorded by ACPI even when
is_mmconf_reserved() reduced end_bus, use remove_resource() so bridge
windows nested under ECAM are reparented instead of left dangling, and
protect the APEI list walk with pci_mmcfg_lock.  The APEI callback also
uses pcibios_ecam_range(), so it reports the mapped range even after
cfg->res has been reset by a hotplug reallocation.

The reported platform has an ECAM region that is not described in E820,
and the host bridge _CRS window covers it; the accompanying report
includes the relevant dmesg and /proc/iomem data.

Yang Siyuan (5):
  PCI: Add pcibios_alloc_resource() hook
  x86/PCI: Sync ECAM resource after bus number fixup
  x86/PCI: Avoid ECAM when allocating MMIO
  x86/PCI: Warn when BARs overlap ECAM
  x86/PCI: Fix ECAM hot-remove after range trimming

 arch/x86/pci/mmconfig-shared.c | 440 ++++++++++++++++++++++++++++++++-
 drivers/pci/bus.c              |  13 +-
 include/linux/pci.h            |  11 +
 3 files changed, 454 insertions(+), 10 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1

