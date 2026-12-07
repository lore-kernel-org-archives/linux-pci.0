Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643619;
	b=Gj/FCoOtW207eJKmJ1X2AkAFvVVLIMDTYjGL/Wm9TGODpfnQwc1ACQVu86hciV/fZgXU
	 xY/Upn7wsdIfzlwTn6zaAOQnmPP2uL9g3qzSGcmB80lyx/T2/IgBCrVlwr/P1fv+ma8FU
	 TVqVR5JwJ3tK18pV1TIr6tl3RUKD+OjAIIu+vKKgxZYre6uU61epDEHWLAzy4ftbKlf3e
	 jqiYKMOccl4OBSL0pUHEutcEMISJglLqwjL2AdZKergv6HxYg6fRrA+JMc46g9a9IlJHl
	 6Ru27Q3fiSgs90Pip6sXjFuIu081DZ/11kWSNrF6UCmzgFVkX86OxzW80M+Xab8zwJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643619;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WdZvSwK80uJyRN0YN4oxDWOphiovGEUj1FGvbwuf2+I=;
	b=IfN14FpGAnc2LC5VRQx/1MLrJ4FXbQwM5FJOU8aewq/sQo/pSwcZCb3hznBbZPuumpVM
	 buGC4C0ydd3gJpOO2zsVWBms9IPOEJD2YwPUVdh/hI3EJNZvXv+r4utcopgJAU2+N9E+l
	 fdTrZdceFuNIkYZSv4BzANZtTdbTWuxQKOZr5is4ObfZNRUBAxLcmMntqMY1AGR8ukfh+
	 o/wPtv/C+2ShiaLBugVfT3AxsVZejQyK3XykkEoy1KHEk1ORz8aMXO3/Tp7EqT33alvrW
	 GDk+cgsbNBCcv7b0/bd8ivZ6yI/TLaJoMlQcmDQ4Ont67vD2lqj3tVx+qbvX95CcVcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYux8PEf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B980A606A690;
	Mon,  7 Dec 2026 11:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYux8PEf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E2D61F00A11;
	Mon,  7 Dec 2026 11:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643619;
	bh=WdZvSwK80uJyRN0YN4oxDWOphiovGEUj1FGvbwuf2+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hYux8PEfhOM6Lk0vn2kuNPLrZuHV2LE3xnTOdGFhm63nFtMDbb6OHk6Myc4zakTIC
	 HEcos2Q1jRiB1fbHOjC/68DxvgK+zl8cBdohE+4ctRDTfhbsN/7bcEHJPuBkN61i8I
	 m8r9pEbevc/8cQZpMQ1AYWamSO+xotj+pZsZV7WSz4dEGk7SAKi5ZC6WhtvHiorq6c
	 42wxY5spKsihs1V/t6c7O1FvrSbrutxdnBN+sUjD0UQU2xv6icuvyDI7gaoS9YmO4s
	 m2WVS4Hf7RJPKh8AQjAumxq9XavSqUYOn/RC8kdOOQlDs2VVXMn6VM3j79GC9Zj6ls
	 8oTgu64vFF98g==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Subject: [PATCH v3 14/30] MIPS: SGI-IP27: pick the bridge DMA address form by mask
Date: Mon,  7 Dec 2026 12:39:28 +0100
Message-ID: <0382ee824325dddf051cdd3b7e413903f3ebd37b.1796598827.git.kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796598827.git.kaloz@kernel.org>
References: <cover.1796598827.git.kaloz@kernel.org>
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

A device with a 64-bit mask gets the 64-bit direct-mapped DMA form,
which on XBridge and PIC needs bit 55; without it DMA buffers keep
stale data. Only ip27-xtalk.c flags XBridge and PIC. Outside PCI-X
mode, narrower devices behind any bridge use the 2GB 32-bit window,
with SWIOTLB bouncing buffers above it and ZONE_DMA32 serving coherent
ones.

The 64MB bounce pool comes from node 0 whenever DRAM passes 2GB. A
later patch flags PIC.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/Kconfig                          |  3 +
 arch/mips/include/asm/pci/bridge.h         |  7 ++
 arch/mips/pci/pci-xtalk-bridge.c           | 96 +++++++++++++++++++++-
 arch/mips/sgi-ip27/ip27-memory.c           | 18 ++++
 arch/mips/sgi-ip27/ip27-xtalk.c            | 15 +++-
 include/linux/pci_ids.h                    |  1 +
 include/linux/platform_data/xtalk-bridge.h |  2 +
 7 files changed, 137 insertions(+), 5 deletions(-)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index 226c971d14be..818910b84705 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -768,6 +768,7 @@ config SGI_IP27
 	select NR_CPUS_DEFAULT_64
 	select PCI_DRIVERS_GENERIC
 	select PCI_XTALK_BRIDGE
+	select SWIOTLB
 	select SYS_HAS_CPU_R10000
 	select SYS_SUPPORTS_64BIT_KERNEL
 	select SYS_SUPPORTS_BIG_ENDIAN
@@ -776,6 +777,7 @@ config SGI_IP27
 	select WAR_R10000_LLSC
 	select MIPS_L1_CACHE_SHIFT_7
 	select NUMA
+	select ZONE_DMA32
 	help
 	  These are the SGI Origin 200, Origin 2000 and Onyx 2 Graphics
 	  workstations, and the IP35 machines built around the Bedrock hub
@@ -1251,6 +1253,7 @@ config PCI_GT64XXX_PCI0
 
 config PCI_XTALK_BRIDGE
 	bool
+	select ARCH_HAS_DMA_SET_MASK
 
 config NO_EXCEPT_FILL
 	bool
diff --git a/arch/mips/include/asm/pci/bridge.h b/arch/mips/include/asm/pci/bridge.h
index 02c348d34867..12ba51606fcc 100644
--- a/arch/mips/include/asm/pci/bridge.h
+++ b/arch/mips/include/asm/pci/bridge.h
@@ -413,6 +413,9 @@ struct bridge_err_cmdword {
 #define BRIDGE_STAT_PCI_GIO_N		(0x1 << 5)
 #define BRIDGE_STAT_PENDING		(0x1F << 0)
 
+/* PIC-only widget status bit, upper 32 bits of the register. */
+#define PIC_STAT_PCIX_ACTIVE		(0x1ull << 33)
+
 /* Bridge widget control register bits definition */
 #define BRIDGE_CTRL_FLASH_WR_EN		(0x1ul << 31)
 #define BRIDGE_CTRL_EN_CLK50		(0x1 << 30)
@@ -797,6 +800,7 @@ struct bridge_err_cmdword {
 #define PCI64_ATTR_PREC		0x0400000000000000
 #define PCI64_ATTR_VIRTUAL	0x0200000000000000
 #define PCI64_ATTR_BAR		0x0100000000000000
+#define PCI64_ATTR_SWAP		0x0080000000000000	/* XBridge, PIC */
 #define PCI64_ATTR_RMF_MASK	0x00ff000000000000
 #define PCI64_ATTR_RMF_SHFT	48
 
@@ -811,6 +815,9 @@ struct bridge_controller {
 	unsigned int		int_mapping[8][2];
 	u32			ioc3_sid[8];
 	nasid_t			nasid;
+	bool			is_xbridge;
+	bool			is_pic;
+	bool			is_pcix;
 };
 
 #define BRIDGE_CONTROLLER(bus) \
diff --git a/arch/mips/pci/pci-xtalk-bridge.c b/arch/mips/pci/pci-xtalk-bridge.c
index 5ad4ae659d0d..b0be8858849a 100644
--- a/arch/mips/pci/pci-xtalk-bridge.c
+++ b/arch/mips/pci/pci-xtalk-bridge.c
@@ -23,22 +23,104 @@
 #define CRC16_INIT	0
 #define CRC16_VALID	0xb001
 
+/* An IOC3/IOC4 MFD cell DMAs through its PCI parent's bridge. */
+static struct pci_dev *bridge_dma_pdev(struct device *dev)
+{
+	while (dev && !dev_is_pci(dev))
+		dev = dev->parent;
+
+	return dev ? to_pci_dev(dev) : NULL;
+}
+
 /*
  * Common phys<->dma mapping for platforms using pci xtalk bridge
  */
 dma_addr_t phys_to_dma(struct device *dev, phys_addr_t paddr)
 {
-	struct pci_dev *pdev = to_pci_dev(dev);
-	struct bridge_controller *bc = BRIDGE_CONTROLLER(pdev->bus);
+	struct pci_dev *pdev = bridge_dma_pdev(dev);
+	struct bridge_controller *bc;
+
+	/* A crosstalk widget addresses memory by physical address. */
+	if (!pdev)
+		return paddr;
+
+	bc = BRIDGE_CONTROLLER(pdev->bus);
+
+	/*
+	 * Outside PCI-X mode, a device with a mask narrower than 64 bits uses
+	 * the 2GB 32-bit window; its bus_dma_limit stays at the window's top,
+	 * so SWIOTLB bounces any buffer above it.  XBridge and PIC need bit 55
+	 * set in a 64-bit direct-mapped address.
+	 */
+	if (pdev->dev.bus_dma_limit)
+		return BRIDGE_DMA_DIRECT_BASE + paddr;
+	if (bc->is_xbridge || bc->is_pic)
+		return bc->baddr | PCI64_ATTR_SWAP | paddr;
 
 	return bc->baddr + paddr;
 }
 
 phys_addr_t dma_to_phys(struct device *dev, dma_addr_t dma_addr)
 {
+	struct pci_dev *pdev = bridge_dma_pdev(dev);
+	struct bridge_controller *bc;
+
+	if (!pdev)
+		return dma_addr;
+
+	bc = BRIDGE_CONTROLLER(pdev->bus);
+
+	if (!(dma_addr & PCI64_ATTR_BAR))
+		return dma_addr - BRIDGE_DMA_DIRECT_BASE;
+	if (bc->is_xbridge || bc->is_pic)
+		return dma_addr & ~(0x1ffUL << 55);
+
 	return dma_addr & ~(0xffUL << 56);
 }
 
+void pcibios_bus_add_device(struct pci_dev *pdev)
+{
+	struct bridge_controller *bc = BRIDGE_CONTROLLER(pdev->bus);
+
+	if (!bc->is_pcix)
+		pdev->dev.bus_dma_limit = DMA_BIT_MASK(32);
+}
+
+/*
+ * Only a 64-bit mask covers the target widget bits 63:60 of a direct address.
+ * Behind an XBridge or PIC, the IOC3 and IOC4 stay on the 32-bit window: they
+ * take DMA unswapped, and bit 55 byte-swaps the 64-bit direct form. A PIC bus
+ * in PCI-X mode keeps the 64-bit direct form, so its devices never use the
+ * window.
+ */
+void arch_dma_set_mask(struct device *dev, u64 mask)
+{
+	struct pci_dev *pdev;
+	struct bridge_controller *bc;
+
+	if (!dev_is_pci(dev))
+		return;
+
+	pdev = to_pci_dev(dev);
+	bc = BRIDGE_CONTROLLER(pdev->bus);
+
+	if (bc->is_pcix) {
+		if (mask != DMA_BIT_MASK(64))
+			dev_warn(dev, "DMA mask %#llx unusable, PIC bus is in PCI-X mode\n",
+				 mask);
+		return;
+	}
+
+	if (mask == DMA_BIT_MASK(64) &&
+	    !((bc->is_xbridge || bc->is_pic) &&
+	      pdev->vendor == PCI_VENDOR_ID_SGI &&
+	      (pdev->device == PCI_DEVICE_ID_SGI_IOC3 ||
+	       pdev->device == PCI_DEVICE_ID_SGI_IOC4)))
+		dev->bus_dma_limit = 0;
+	else
+		dev->bus_dma_limit = DMA_BIT_MASK(32);
+}
+
 /*
  * Most of the IOC3 PCI config register aren't present
  * we emulate what is needed for a normal PCI enumeration
@@ -109,6 +191,8 @@ static void bridge_disable_swapping(struct pci_dev *dev)
 
 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_SGI, PCI_DEVICE_ID_SGI_IOC3,
 	bridge_disable_swapping);
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_SGI, PCI_DEVICE_ID_SGI_IOC4,
+			 bridge_disable_swapping);
 
 /* The RAD1 audio DMA engine transfers its sample words big-endian. */
 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_SGI, 0x0005, bridge_disable_swapping);
@@ -946,6 +1030,14 @@ static int bridge_probe(struct platform_device *pdev)
 	bc->base = (struct bridge_regs *)bd->bridge_addr;
 	bc->intr_addr = bd->intr_addr;
 	bc->cpu_intr_offset = bd->cpu_intr_offset;
+	bc->is_xbridge = bd->is_xbridge;
+	bc->is_pic = bd->is_pic;
+	if (bc->is_pic) {
+		unsigned long stat = (unsigned long)&bc->base->b_wid_stat;
+
+		bc->is_pcix = __raw_readq((void *)(stat & ~7UL)) &
+			      PIC_STAT_PCIX_ACTIVE;
+	}
 
 	/*
 	 * Clear all pending interrupts.
diff --git a/arch/mips/sgi-ip27/ip27-memory.c b/arch/mips/sgi-ip27/ip27-memory.c
index 98184dfcd8c5..a30248faefa2 100644
--- a/arch/mips/sgi-ip27/ip27-memory.c
+++ b/arch/mips/sgi-ip27/ip27-memory.c
@@ -19,8 +19,10 @@
 #include <linux/nodemask.h>
 #include <linux/sizes.h>
 #include <linux/swap.h>
+#include <linux/swiotlb.h>
 #include <linux/pfn.h>
 #include <linux/highmem.h>
+#include <asm/bootinfo.h>
 #include <asm/page.h>
 #include <asm/pgalloc.h>
 #include <asm/sections.h>
@@ -435,5 +437,21 @@ void __init prom_meminit(void)
 
 void __init arch_zone_limits_init(unsigned long *max_zone_pfns)
 {
+	/* A bridge's 32-bit DMA window reaches only the first 2GB. */
+	max_zone_pfns[ZONE_DMA32] = min(max_low_pfn, PFN_DOWN(SZ_2G));
 	max_zone_pfns[ZONE_NORMAL] = max_low_pfn;
 }
+
+/*
+ * Devices on a bridge's 2GB 32-bit DMA window bounce through SWIOTLB, so
+ * cap the pool there; which devices exist isn't known this early, so
+ * reserve it whenever node memory reaches past the window.
+ */
+void __init plat_swiotlb_setup(void)
+{
+	phys_addr_t old_limit = memblock_get_current_limit();
+
+	memblock_set_current_limit(min_t(phys_addr_t, old_limit, SZ_2G));
+	swiotlb_init(max_low_pfn > PFN_DOWN(SZ_2G), SWIOTLB_VERBOSE);
+	memblock_set_current_limit(old_limit);
+}
diff --git a/arch/mips/sgi-ip27/ip27-xtalk.c b/arch/mips/sgi-ip27/ip27-xtalk.c
index 0d47e361d943..13e83f2d85d8 100644
--- a/arch/mips/sgi-ip27/ip27-xtalk.c
+++ b/arch/mips/sgi-ip27/ip27-xtalk.c
@@ -23,13 +23,19 @@
 #define XXBOW_WIDGET_PART_NUM	0xd000	/* Xbow in Xbridge */
 #define BASE_XBOW_PORT		8     /* Lowest external port */
 
+enum xtalk_bridge_type {
+	XTALK_BRIDGE,
+	XTALK_XBRIDGE,
+};
+
 /* A CPU takes interrupts through INT_PEND_MOD in its own PI block. */
 static unsigned long ip27_cpu_intr_offset(int cpu)
 {
 	return cputosubnode(cpu) ? HUBPI_OFFSET : 0;
 }
 
-static void bridge_platform_create(nasid_t nasid, int widget, int masterwid)
+static void bridge_platform_create(nasid_t nasid, int widget, int masterwid,
+				   enum xtalk_bridge_type type)
 {
 	struct xtalk_bridge_platform_data *bd;
 	struct sgi_w1_platform_data *wd;
@@ -92,6 +98,7 @@ static void bridge_platform_create(nasid_t nasid, int widget, int masterwid)
 	bd->cpu_intr_offset = ip27_cpu_intr_offset;
 	bd->nasid	= nasid;
 	bd->masterwid	= masterwid;
+	bd->is_xbridge	= type == XTALK_XBRIDGE;
 
 	bd->mem.name	= "Bridge PCI MEM";
 	bd->mem.start	= offset + (widget << SWIN_SIZE_BITS) + BRIDGE_DEVIO0;
@@ -143,8 +150,10 @@ static int probe_one_port(nasid_t nasid, int widget, int masterwid)
 
 	switch (partnum) {
 	case BRIDGE_WIDGET_PART_NUM:
+		bridge_platform_create(nasid, widget, masterwid, XTALK_BRIDGE);
+		break;
 	case XBRIDGE_WIDGET_PART_NUM:
-		bridge_platform_create(nasid, widget, masterwid);
+		bridge_platform_create(nasid, widget, masterwid, XTALK_XBRIDGE);
 		break;
 	default:
 		pr_info("xtalk:n%d/%d unknown widget (0x%x)\n",
@@ -235,7 +244,7 @@ static void xtalk_probe_node(nasid_t nasid)
 
 	switch (partnum) {
 	case BRIDGE_WIDGET_PART_NUM:
-		bridge_platform_create(nasid, 0x8, 0xa);
+		bridge_platform_create(nasid, 0x8, 0xa, XTALK_BRIDGE);
 		break;
 	case XBOW_WIDGET_PART_NUM:
 	case XXBOW_WIDGET_PART_NUM:
diff --git a/include/linux/pci_ids.h b/include/linux/pci_ids.h
index 030c86dd6d67..0d02251843e3 100644
--- a/include/linux/pci_ids.h
+++ b/include/linux/pci_ids.h
@@ -1114,6 +1114,7 @@
 #define PCI_VENDOR_ID_SGI		0x10a9
 #define PCI_DEVICE_ID_SGI_IOC3		0x0003
 #define PCI_DEVICE_ID_SGI_LITHIUM	0x1002
+#define PCI_DEVICE_ID_SGI_IOC4		0x100a
 
 #define PCI_VENDOR_ID_WINBOND		0x10ad
 #define PCI_DEVICE_ID_WINBOND_82C105	0x0105
diff --git a/include/linux/platform_data/xtalk-bridge.h b/include/linux/platform_data/xtalk-bridge.h
index b01333e4a745..1d0a19721bce 100644
--- a/include/linux/platform_data/xtalk-bridge.h
+++ b/include/linux/platform_data/xtalk-bridge.h
@@ -19,6 +19,8 @@ struct xtalk_bridge_platform_data {
 	unsigned long io_offset;
 	nasid_t	nasid;
 	int	masterwid;
+	bool	is_xbridge;
+	bool	is_pic;
 };
 
 #endif /* PLATFORM_DATA_XTALK_BRIDGE_H */
-- 
2.47.3

