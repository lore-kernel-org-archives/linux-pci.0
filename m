Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637871;
	b=YAfwl9XwNbacalPn8PLT0kF0WCbchgvO72Jl9S0FW+KWB5Gg6bTvFxaAztmAd7AczQAb
	 YSLDIh8YMl3gHN2nHjuJKodrMaVMDmCEs9w2Vk0b299jLh7RacrJUzExeQsjhOI7eGuo5
	 wHwK8MuPI8JOMRF6k2g96LVH6Xy/xQVI0+xJPZHDNXCq1sxOBzTc7FuHNp9HB+kbMu0Mq
	 jVB7gVhDCHsGcEW8vNF/182RNcB9KoF9Stxoa80WtCWcNqPEiRMYeU6UvfEx4JwJpNgX2
	 X5U06S+RSOjv4XZl1cIp+tGnmgq3Y/r+bO14wxoWwj/wYOkqibdoe1fK7DSpFEmUbzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637871;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=If4vOHpYcCn4jbgBTqv4ye2SQ65gN1pO4nkLxsjZrsU=;
	b=06c9EFVcp9/AbverlcOVfRj8f7C2ccXerkK2AYse2nrbs4cEBOtFUkn8qbFPR0fctYHk
	 zg0vF3VnXWg4Kag61mKO5GRFtlRV5V3Yf/E5wcAbb2ZDYKHqy3wAVlFtAmdzdlHWRyEe4
	 jiiQKLdZ5w/tyYyhrEd0uDaeuW/4bo4iamH2F1veSow6lhF/BmWwcpTKQc4rV6dJ7qMlo
	 WOS5GAAr7OgcX63IQpyNE3aHAnLnUDRlAGyfu3yVrNrKIJ1cwdN4fnSalszMOnpKL+bYx
	 VmIrGt71LPuYm+oChD/MoFbzU6xOH3bXNSsskoWN246O4u7BOA7a3Oxn3LqE7PbydgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XqCyZoqQ;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25282606A321;
	Mon,  7 Dec 2026 10:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25282606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XqCyZoqQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=If
	4vOHpYcCn4jbgBTqv4ye2SQ65gN1pO4nkLxsjZrsU=; b=XqCyZoqQQbY/rTeR3T
	FFbDgFoF5xi1/y9eWBdTuLNESMynkRsxYj3x3IPjU1IXDvNxCa7ctlZD7vqsv0KR
	MMgpLQ/MPpqDm2TPDv8QXtyXD54fZ9GkLfeDln9Wj584iMp8Y9QG5pvUdoK3/leY
	KbypRHcR+zC7cKOiMfNpbCDPk=
Received: from SYPC (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDnN0OGhBZrs4YhKg--.23559S5;
	Mon, 07 Dec 2026 18:03:52 +0800 (CST)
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
Subject: [PATCH 3/5] x86/PCI: Avoid ECAM when allocating MMIO
Date: Mon,  7 Dec 2026 18:03:33 +0800
Message-ID: <20261207100335.1563974-4-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207100335.1563974-1-hsyysy@163.com>
References: <20261207100335.1563974-1-hsyysy@163.com>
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
X-CM-TRANSID:PigvCgDnN0OGhBZrs4YhKg--.23559S5
X-Coremail-Antispam: 1Uf129KBjvAXoW3KF4kWF47WryUJw4rZry3twb_yoW8Gr1kXo
	WfuF1kXr48XryUZr4vgwnrGF4xWFZ29ayfXr1rZr1j9F97ZF43u34UJwnxJayayF4rK3y3
	Xa4Sqa4rAr4xtrn3n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUx73kDUUUU
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7Qij12sWhIgf-gAA3B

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

BAR allocation and ECAM registration must agree on the same region.
Hold pci_mmcfg_lock while allocating, and take it in
pci_mmcfg_late_insert_resources() as well.  pci_mmconfig_insert() also
checks whether the new aperture overlaps an already assigned BAR and
refuses to enable ECAM in that case.  This closes the window where
pci_mmconfig_insert() had inserted the ECAM resource into the tree but
had not yet published it on pci_mmcfg_list.

Run the overlap check after pci_mmcfg_reserved(), so an MCFG entry that
firmware reserved only partially is checked against the reduced
aperture.  Treat a BAR that is already linked as committed even if PCI
core has not cleared IORESOURCE_UNSET yet, and include the SR-IOV VF BAR
resources of a physical function.

allocate_resource() may modify an existing resource when reallocating
it.  If the result overlaps ECAM, restore the old range and parent
instead of releasing the resource, because pci_reassign_resource() only
restores flags when assignment fails.

This only constrains new allocations.  Firmware-assigned BARs keep their
addresses, and the decision whether ECAM is usable at all is unchanged,
so platforms that rely on accepting an unreserved ECAM region keep
working.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 296 ++++++++++++++++++++++++++++++++-
 1 file changed, 293 insertions(+), 3 deletions(-)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index 41cf6ffbc..4ce652f50 100644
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
@@ -800,6 +822,266 @@ static int __init pci_mmcfg_late_insert_resources(void)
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
+ * Check an allocation result against a freshly read ECAM list.  A host
+ * bridge hot-add can publish a new ECAM region after the caller scanned
+ * the list; insert_resource() may then reparent the bus window below the
+ * new ECAM, so allocate_resource() itself cannot see the new ancestor.
+ * Release the allocation and retry if it overlaps the new region.
+ */
+static int pcibios_alloc_one(struct resource *root, struct resource *res,
+			     resource_size_t size, resource_size_t min,
+			     resource_size_t max, resource_size_t align,
+			     resource_alignf alignf, void *alignf_data)
+{
+	struct resource saved;
+	bool was_linked = !!res->parent;
+	int ret;
+
+	if (was_linked)
+		saved = *res;
+
+	ret = allocate_resource(root, res, size, min, max, align, alignf,
+				alignf_data);
+	if (ret || !(res->flags & IORESOURCE_MEM))
+		return ret;
+	if (!pcibios_ecam_in_range(res->start, res->end))
+		return 0;
+
+	if (!was_linked) {
+		release_resource(res);
+		return -EAGAIN;
+	}
+
+	/*
+	 * This was a reallocation of an already linked resource.  Do not
+	 * leave it unlinked: pci_reassign_resource() only restores flags
+	 * when assignment fails, so put the old range and parent back.
+	 */
+	if (!saved.child) {
+		if (res->parent)
+			release_resource(res);
+		res->parent = NULL;
+		res->sibling = NULL;
+	}
+	res->start = saved.start;
+	res->end = saved.end;
+	res->flags = saved.flags;
+	if (!saved.child && request_resource(saved.parent, res))
+		pr_warn("PCI: failed to restore resource %pR\n", res);
+
+	return -EBUSY;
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
+	int retries = 0;
+	int ret;
+
+restart:
+	if (retries++ > 8)
+		return -EBUSY;
+
+	start = min;
+
+	if (!(res->flags & IORESOURCE_MEM) ||
+	    !pcibios_ecam_in_range(min, max))
+		goto fallback;
+
+	for (;;) {
+		u64 hit_start = 0, hit_end = 0;
+
+		if (start > max)
+			return -ENOMEM;
+
+		if (!pcibios_next_reserved(start, max, &hit_start, &hit_end))
+			goto fallback;
+
+		/* Try the space before this reservation first */
+		if (hit_start > start) {
+			ret = pcibios_alloc_one(root, res, size, start,
+						min_t(u64, hit_start - 1, max),
+						align, alignf, alignf_data);
+			if (!ret)
+				return 0;
+			if (ret == -EAGAIN)
+				goto restart;
+		}
+
+		/* Skip this reservation and try the space after it */
+		if (hit_end >= max)
+			return -ENOMEM;
+		start = hit_end + 1;
+	}
+
+fallback:
+	ret = pcibios_alloc_one(root, res, size, start, max,
+				align, alignf, alignf_data);
+	if (ret == -EAGAIN)
+		goto restart;
+	return ret;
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
+	 * region on pci_mmcfg_list, so scanning the list alone can miss a
+	 * region that is already reparenting the bus window.
+	 */
+	mutex_lock(&pci_mmcfg_lock);
+	ret = pcibios_alloc_resource_locked(root, res, size, min, max,
+					    align, alignf, alignf_data);
+	mutex_unlock(&pci_mmcfg_lock);
+
+	return ret;
+}
+
+/*
+ * Check whether a region overlaps an assigned BAR (including a ROM BAR).
+ * Used when a host bridge hot-add wants to publish a new ECAM aperture.
+ */
+static bool pcibios_bar_overlaps(const struct resource *ecam)
+{
+	struct pci_dev *dev = NULL;
+	int i, last = PCI_ROM_RESOURCE;
+
+#ifdef CONFIG_PCI_IOV
+	last = PCI_IOV_RESOURCE_END;
+#endif
+
+	for_each_pci_dev(dev) {
+		for (i = 0; i <= last; i++) {
+			const struct resource *res = &dev->resource[i];
+
+			if (!(res->flags & IORESOURCE_MEM) ||
+			    res->end < res->start)
+				continue;
+			/*
+			 * A BAR that is already in the resource tree is
+			 * committed even if PCI core has not cleared
+			 * IORESOURCE_UNSET yet.
+			 */
+			if ((res->flags & IORESOURCE_UNSET) && !res->parent)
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
@@ -844,9 +1126,12 @@ int pci_mmconfig_insert(struct device *dev, u16 seg, u8 start, u8 end,
 	} else if (!pci_mmcfg_reserved(dev, cfg, 0)) {
 		dev_warn(dev, FW_BUG "ECAM %pR isn't reserved\n",
 			 &cfg->res);
+	} else if (pcibios_bar_overlaps(&cfg->res)) {
+		dev_warn(dev, "ECAM %pR overlaps an assigned BAR; not using ECAM\n",
+			 &cfg->res);
 	} else {
 		/* Insert resource if it's not in boot stage */
-		if (pci_mmcfg_running_state)
+		if (pci_mmcfg_running_state && !cfg->res.parent)
 			tmp = insert_resource_conflict(&iomem_resource,
 						       &cfg->res);
 
@@ -865,8 +1150,13 @@ int pci_mmconfig_insert(struct device *dev, u16 seg, u8 start, u8 end,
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

