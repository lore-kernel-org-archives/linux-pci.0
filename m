Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701911;
	b=T31J3Ddvu/xixCRtfkshn1l0DTUuPJC7UvBRJV4ifvDA3xMfUmVb4W6ha802AlF1jWow
	 pq+OQXEsvFAD/0RveOGC7zJsXsKtpL/pnWElmnwvEsqdIH/0I/E2ELpWDceVr6BRupGEQ
	 J6TG3Y5xOrz2i/c6dG1FNYEQKJYZb5/K0eQrsxowgbrsQThV+kdeSEK/do5Jce8goBOW7
	 pZL1cuKb1yOpovp+CQejdCoCROde7mzOcoegQQioRThXMQ7jqzVb4/HaPmT+x1EtBGlaM
	 zAiKmD/+di5lUe0SQDs2JP2oChrda39GlhfGg/Q/j1fTHY2MZmcxE6q57bk390bbs2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701911;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=j1V433WfpK0DyAqFbUfzoUc9IhP29sXS5ONAeA81Mes=;
	b=Sbmmid4b/mZ2O+xiwm9G+PxQgQNoWIq2pP4W6lKusWMhLeK6DdSBfPj3qFDEtk5GMp0p
	 UnI6ptVAD6u+FD16TTVI8UVuM8qQxdsSr+8NOzl67zbcUbC4F+qWriayVmOulzxIbF31f
	 TdAdqNpjPZ1IKkX9Z72bFJX9rd6sgbGt4tCCYh8iRrj0mMWtpxe/Dxp/tzuBLL2Ziu+8y
	 LhtGiNXpl9RT11enAc+1Pelx7a0hRd5YrLLNMQ6I/sUCqxiHuAv+CjyOwuI88TeaV+Zto
	 Jo5gbqqrgwkbgKdriQQRgjIXbvHjAulrEy7SjWbZvQJ69QznzKHoaoHVj3hbrnGCV2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="QSE/LnEF";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4414A606A33F;
	Tue,  8 Dec 2026 03:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4414A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QSE/LnEF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=j1
	V433WfpK0DyAqFbUfzoUc9IhP29sXS5ONAeA81Mes=; b=QSE/LnEFkbwjJ7aDCm
	Q/RQh4xY+VziKZM3uJiVdyTFIMN3hnr4COA+dz3V59Du7AvlrMT6xmHhYzqWGwaJ
	9X5lfLLo3TzLF/SPPN3THM5zma2kZ2fyatjk2k6RgbK2jyhnMfQ/CiQ/gVY39axj
	fFC8L5fhj+ue5iz2S+rQs9csQ=
Received: from SYPC (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCnB4WzfhdrgbdVKg--.34383S7;
	Tue, 08 Dec 2026 11:51:19 +0800 (CST)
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
Subject: [PATCH v3 05/13] x86/PCI: Avoid ECAM when allocating MMIO
Date: Tue,  8 Dec 2026 11:50:46 +0800
Message-ID: <20261208035054.2801415-6-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208035054.2801415-1-hsyysy@163.com>
References: <20261208035054.2801415-1-hsyysy@163.com>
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
X-CM-TRANSID:PygvCgCnB4WzfhdrgbdVKg--.34383S7
X-Coremail-Antispam: 1Uf129KBjvAXoW3KF4kCFy5CF17AF43AFyxKrg_yoW8Gr1rAo
	WfuFZ3Xr48XryUZrZ2gr9rGF4xWFZa9a4fXr1fZr1q9F97ZF43uw1UJwnxJay3AF4rK3y5
	X34Sqa4rAr4ftr1fn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUoVbkUUUUU
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7RdtoWsXfrfM6gAA3l

ECAM space is accessed with MMIO loads and stores, so it must never be
assigned to a device as a BAR: a BAR that overlaps ECAM aliases
configuration space accesses and corrupts both.

Firmware is expected to reserve ECAM in E820 or in an ACPI PNP0C01/
PNP0C02 motherboard resource, and Linux additionally inserts a "PCI
ECAM" resource into iomem_resource.  None of that is reliable:

  - Since commit 199f968f1484 ("x86/pci: Skip early E820 check for
    ECAM region"), Linux deliberately accepts ECAM regions that
    firmware did not describe in E820.

  - Since commit 0ae084d5a674 ("x86/PCI: Disable E820 reserved region
    clipping starting in 2023"), the clipping (added by 4dc2287c1805,
    "x86: avoid E820 regions when allocating address space") is skipped
    entirely on machines with a 2023+ BIOS.

  - pci_mmcfg_late_insert_resources() inserts the ECAM resource at
    late_initcall level, after pci_assign_unassigned_resources()
    (fs_initcall) has already assigned addresses to BARs that firmware
    left unassigned.

On an AMD platform, this let pci_assign_unassigned_resources() place a
32-bit device BAR inside the ECAM window, where it overlaps the
configuration space aperture.  The overlap corrupted configuration
space accesses and made the device unusable.

Implement pcibios_alloc_resource() to split the requested allocation
range around ECAM and the other reservations that the allocator would
clip (E820 entries when pci_use_e820 is set, and the BIOS ROM area),
then try every free subrange.  Splitting everything at once is
important: letting allocate_resource() apply its one-sided E820 clip to
each ECAM-free subrange separately can discard space that overlaps
neither E820 nor ECAM.  The allocator can now use the space on both
sides of an aperture and checks alignment separately for each side.
Splitting the [min, max] range also covers a root window that is itself
partly or completely inside ECAM.

Derive the ECAM range from address, start_bus and end_bus instead of
cfg->res.  mcfg_ioremap() uses those fields to size the mapping;
cfg->res.end can be left larger by pci_mmcfg_check_end_bus_number(), and
release_child_resources() can reset cfg->res during a hotplug
reallocation round.

Hold pci_mmcfg_lock while allocating, and in
pci_mmcfg_late_insert_resources() as well, so allocation cannot race
with a region being published by pci_mmconfig_insert().

When a host bridge hot-add wants to enable a new aperture, reject it if
any valid BAR or downstream bridge window overlaps it.  This includes a
resource that contains the new aperture as well as fixed BARs that remain
active without being claimed; both directions would otherwise be accepted
by insert_resource_conflict().  Unlinked zero-based, unset, or disabled
resources are ignored so an unprogrammed BAR does not block a valid
aperture.

Implement pcibios_request_resource() so pci_claim_resource() and
pci_revert_fw_address() take pci_mmcfg_lock for BARs and bridge windows,
the same lock that pci_mmconfig_insert() holds from its overlap scan
through insertion.  Device BARs that overlap ECAM are rejected; bridge
windows still rely on the resource tree, because a window may
legitimately contain ECAM.  This closes the race where a resource
released during the scan could be restored after the scan but before
ECAM was inserted.

Ignore unlinked bridge-sizing placeholders whose start field is an
alignment (IORESOURCE_STARTALIGN); reassign_resources_sorted() can set
the same flag on a linked window that still has a real address.

This only constrains new allocations and claims.  The decision whether
ECAM is usable at all is unchanged, so platforms that rely on accepting
an unreserved ECAM region keep working.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 273 ++++++++++++++++++++++++++++++++-
 1 file changed, 270 insertions(+), 3 deletions(-)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index 6c635c6b9..0f797345b 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -654,6 +654,25 @@ static int __init pci_parse_mcfg(struct acpi_table_header *header)
 	return 0;
 }
 
+/*
+ * Return the address range covered by @cfg.  Do not use cfg->res here:
+ * pci_mmcfg_check_end_bus_number() can leave res.end larger than the
+ * range Linux actually maps, and release_child_resources() can reset
+ * res.start/end after a hotplug reallocation.  mcfg_ioremap() derives
+ * the mapped range from address, start_bus and end_bus, so use those.
+ */
+static bool pcibios_ecam_range(struct pci_mmcfg_region *cfg,
+			       u64 *start, u64 *end)
+{
+	if (cfg->end_bus < cfg->start_bus)
+		return false;
+
+	*start = cfg->address + PCI_MMCFG_BUS_OFFSET(cfg->start_bus);
+	*end = *start +
+	       PCI_MMCFG_BUS_OFFSET(cfg->end_bus - cfg->start_bus + 1) - 1;
+	return true;
+}
+
 #ifdef CONFIG_ACPI_APEI
 extern int (*arch_apei_filter_addr)(int (*func)(__u64 start, __u64 size,
 				     void *data), void *data);
@@ -781,14 +800,17 @@ static int __init pci_mmcfg_late_insert_resources(void)
 	/*
 	 * Attempt to insert the mmcfg resources but not with the busy flag
 	 * marked so it won't cause request errors when __request_region is
-	 * called.
+	 * called.  Serialize with BAR allocation so the allocator cannot
+	 * scan the list and then miss a resource that is being inserted.
 	 */
+	mutex_lock(&pci_mmcfg_lock);
 	list_for_each_entry(cfg, &pci_mmcfg_list, list) {
 		if (!cfg->res.parent) {
 			pr_debug("%s() insert %pR\n", __func__, &cfg->res);
 			insert_resource(&iomem_resource, &cfg->res);
 		}
 	}
+	mutex_unlock(&pci_mmcfg_lock);
 
 	return 0;
 }
@@ -800,6 +822,243 @@ static int __init pci_mmcfg_late_insert_resources(void)
  */
 late_initcall(pci_mmcfg_late_insert_resources);
 
+static bool pcibios_ecam_in_range(resource_size_t min, resource_size_t max)
+{
+	struct pci_mmcfg_region *cfg;
+	bool found = false;
+
+	rcu_read_lock();
+	list_for_each_entry_rcu(cfg, &pci_mmcfg_list, list) {
+		u64 start, end;
+
+		if (!pcibios_ecam_range(cfg, &start, &end))
+			continue;
+		if (end >= min && start <= max) {
+			found = true;
+			break;
+		}
+	}
+	rcu_read_unlock();
+
+	return found;
+}
+
+int pcibios_request_resource(int resno, struct resource *root,
+			     struct resource *res, struct resource **conflict)
+{
+	guard(mutex)(&pci_mmcfg_lock);
+
+	/*
+	 * A bridge window may legitimately contain ECAM.  It still takes
+	 * the lock so registration cannot run between its overlap scan and
+	 * insertion, but only device BARs are rejected by the ECAM range
+	 * check.
+	 */
+	if (resno < PCI_BRIDGE_RESOURCES && (res->flags & IORESOURCE_MEM) &&
+	    pcibios_ecam_in_range(res->start, res->end)) {
+		*conflict = NULL;
+		return -EBUSY;
+	}
+
+	*conflict = request_resource_conflict(root, res);
+	return *conflict ? -EBUSY : 0;
+}
+
+/*
+ * Find the lowest address >= start that must not be used for MMIO.
+ * Besides ECAM, mirror what arch_remove_reservations() would clip from
+ * the candidate range: E820 entries (when pci_use_e820 is set) and the
+ * BIOS ROM area.  Splitting around all of them at once avoids applying
+ * the one-sided E820 clip again to each ECAM-free subrange, which would
+ * otherwise throw away space that overlaps neither E820 nor ECAM.
+ */
+static bool pcibios_next_reserved(u64 start, u64 max, u64 *res_start,
+				  u64 *res_end)
+{
+	struct pci_mmcfg_region *cfg;
+	bool found = false;
+	u64 s, e;
+	int i;
+
+	rcu_read_lock();
+	list_for_each_entry_rcu(cfg, &pci_mmcfg_list, list) {
+		if (!pcibios_ecam_range(cfg, &s, &e))
+			continue;
+		if (e < start || s > max)
+			continue;
+		if (!found || s < *res_start) {
+			*res_start = s;
+			*res_end = e;
+			found = true;
+		}
+	}
+	rcu_read_unlock();
+
+	if (pci_use_e820) {
+		for (i = 0; i < e820_table->nr_entries; i++) {
+			struct e820_entry *entry = &e820_table->entries[i];
+
+			if (!entry->size)
+				continue;
+			s = entry->addr;
+			e = entry->addr + entry->size - 1;
+			if (e < start || s > max)
+				continue;
+			if (!found || s < *res_start) {
+				*res_start = s;
+				*res_end = e;
+				found = true;
+			}
+		}
+	}
+
+	if (BIOS_ROM_END >= start && BIOS_ROM_BASE <= max &&
+	    (!found || BIOS_ROM_BASE < *res_start)) {
+		*res_start = BIOS_ROM_BASE;
+		*res_end = BIOS_ROM_END;
+		found = true;
+	}
+
+	return found;
+}
+
+/*
+ * ECAM space is accessed with MMIO loads and stores, so it must never be
+ * assigned to a device as a BAR.  Split the requested range around ECAM
+ * and every other reservation that the allocator would clip, and try
+ * each free subrange.  The allocator still gets to use the space on both
+ * sides of an aperture, and alignment is checked separately per side.
+ *
+ * This also covers a root window that is itself (partly) inside ECAM:
+ * splitting the requested [min, max] range does not depend on where
+ * ECAM sits in the resource tree.
+ */
+static int pcibios_alloc_resource_locked(struct resource *root,
+					 struct resource *res,
+					 resource_size_t size,
+					 resource_size_t min,
+					 resource_size_t max,
+					 resource_size_t align,
+					 resource_alignf alignf,
+					 void *alignf_data)
+{
+	resource_size_t start = min;
+
+	if (!(res->flags & IORESOURCE_MEM) ||
+	    !pcibios_ecam_in_range(min, max))
+		goto fallback;
+
+	for (;;) {
+		u64 hit_start = 0, hit_end = 0;
+		int ret;
+
+		if (start > max)
+			return -ENOMEM;
+
+		if (!pcibios_next_reserved(start, max, &hit_start, &hit_end))
+			goto fallback;
+
+		/* Try the space before this reservation first */
+		if (hit_start > start) {
+			ret = allocate_resource(root, res, size, start,
+						min_t(u64, hit_start - 1, max),
+						align, alignf, alignf_data);
+			if (!ret)
+				return 0;
+		}
+
+		/* Skip this reservation and try the space after it */
+		if (hit_end >= max)
+			return -ENOMEM;
+		start = hit_end + 1;
+	}
+
+fallback:
+	return allocate_resource(root, res, size, start, max,
+				 align, alignf, alignf_data);
+}
+
+int pcibios_alloc_resource(struct resource *root, struct resource *res,
+			   resource_size_t size, resource_size_t min,
+			   resource_size_t max, resource_size_t align,
+			   resource_alignf alignf, void *alignf_data)
+{
+	int ret;
+
+	if (!(res->flags & IORESOURCE_MEM))
+		return allocate_resource(root, res, size, min, max, align,
+					 alignf, alignf_data);
+
+	/*
+	 * Serialize with pci_mmconfig_insert()/delete(): the former
+	 * inserts the ECAM resource into the tree before it publishes the
+	 * region on pci_mmcfg_list, so allocating without the lock could
+	 * race with a newly published region.
+	 */
+	mutex_lock(&pci_mmcfg_lock);
+	ret = pcibios_alloc_resource_locked(root, res, size, min, max,
+					    align, alignf, alignf_data);
+	mutex_unlock(&pci_mmcfg_lock);
+
+	return ret;
+}
+
+static bool pcibios_bar_valid(const struct resource *res)
+{
+	if (!(res->flags & IORESOURCE_MEM) || res->end < res->start)
+		return false;
+
+	/*
+	 * An unlinked window can be a sizing placeholder whose start field
+	 * is an alignment, not an address.  reassign_resources_sorted() can
+	 * set the same flag on a linked window that still has a real
+	 * address, so only reject the unlinked case.
+	 */
+	if (!res->parent && (res->flags & IORESOURCE_STARTALIGN))
+		return false;
+
+	if (!res->start)
+		return false;
+
+	/*
+	 * An unlinked fixed BAR can remain active after pci_claim_resource()
+	 * failed; keep it even though it has IORESOURCE_UNSET set.  Other
+	 * unlinked resources are either unprogrammed or not in use yet.
+	 */
+	if (!res->parent && !(res->flags & IORESOURCE_PCI_FIXED) &&
+	    (res->flags & (IORESOURCE_UNSET | IORESOURCE_DISABLED)))
+		return false;
+
+	return true;
+}
+
+/*
+ * Check whether any valid BAR or downstream bridge window overlaps the
+ * new aperture.  This catches both a resource inside ECAM and ECAM inside
+ * a larger resource; the latter would otherwise be nested below it by
+ * insert_resource_conflict().
+ */
+static bool pcibios_bar_overlaps(const struct resource *ecam)
+{
+	struct pci_dev *dev = NULL;
+	int i;
+
+	for_each_pci_dev(dev) {
+		for (i = 0; i <= PCI_BRIDGE_RESOURCE_END; i++) {
+			const struct resource *res = pci_resource_n(dev, i);
+
+			if (!pcibios_bar_valid(res))
+				continue;
+			if (resource_overlaps(res, ecam)) {
+				pci_dev_put(dev);
+				return true;
+			}
+		}
+	}
+
+	return false;
+}
+
 /* Add ECAM information for host bridges */
 int pci_mmconfig_insert(struct device *dev, u16 seg, u8 start, u8 end,
 			phys_addr_t addr)
@@ -844,9 +1103,12 @@ int pci_mmconfig_insert(struct device *dev, u16 seg, u8 start, u8 end,
 	} else if (!pci_mmcfg_reserved(dev, cfg, 0)) {
 		dev_warn(dev, FW_BUG "ECAM %pR isn't reserved\n",
 			 &cfg->res);
+	} else if (pcibios_bar_overlaps(&cfg->res)) {
+		dev_warn(dev, "ECAM %pR overlaps an assigned BAR or bridge window; not using ECAM\n",
+			 &cfg->res);
 	} else {
 		/* Insert resource if it's not in boot stage */
-		if (pci_mmcfg_running_state)
+		if (pci_mmcfg_running_state && !cfg->res.parent)
 			tmp = insert_resource_conflict(&iomem_resource,
 						       &cfg->res);
 
@@ -865,8 +1127,13 @@ int pci_mmconfig_insert(struct device *dev, u16 seg, u8 start, u8 end,
 	}
 
 	if (cfg) {
+		/*
+		 * remove_resource() reparents any children back to cfg's
+		 * parent, unlike release_resource() which would leave them
+		 * pointing at freed cfg.
+		 */
 		if (cfg->res.parent)
-			release_resource(&cfg->res);
+			remove_resource(&cfg->res);
 		kfree(cfg);
 	}
 
-- 
2.56.1

