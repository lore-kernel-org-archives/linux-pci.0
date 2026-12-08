Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744091;
	b=Rn6ashX1GxBEopi8AXoi4PCZ1ekHrakm7V7Zdv2Ppn+xfydJLyiYJGiPVy1HMELiGMBU
	 0AdCykjvuRgv8FL519y2zju1CoiAsMVFGc7xKUzC+zsjp1cuQa4r7wddY/GYfetv/p3nk
	 ifo4x3EgAGhKbPYeuuUgjx/wtw0D332b7mfopRaQ+sW3Yky/X5Fmz5waVbqbQhpdSlNE3
	 HQZrOwtcilsNcPAkY2v0h/5EzZhhfx1zIvwPyt+6I6XpsPsb4uUHNvr0+m9X7awZ43CCy
	 F/f6QGiq/DJOQT5F8yQMiUKVQbki+k+ChIZRn5vz6HPtMdMpbknzUjOQ6VCGssRjRMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744091;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=5b/TwxriVYY2T+3JcfqwBAQzoUXK1C60YtZV11qDDqA=;
	b=vAaJqkOFHuzCXZ7mM6U52VHlawpG2sZJJMPoVHj/QCIX4I6g43MIyXMUQ/iG3sl9nBA7
	 0ace6WsZM7DSsTFpt+22yRuExbwX6t3caYX8WNNIz72nhYTIVJhlXnKBkIJRkzvPiosy5
	 tWJTQCy+hB1Nu/s2GnvoXTbOsBCo+JARMNxjhZ7VN3fyOhsW7wcK6jaVjbZ355oN1QpD2
	 NMiuzBusCMxH6mNZWGHxyxpl+ONVCoXoaWkNnurS/Toqlrexh9K1mVYCQbY006sNnFv/H
	 W/R7PnPStXdjXkBAyEaSPgFPFx3ezxsET98qBrn4LHtHOpTMqqooFmDuGQmTFr35pcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RHmWIyFJ;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B04606A6A2;
	Tue,  8 Dec 2026 15:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B04606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RHmWIyFJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5b
	/TwxriVYY2T+3JcfqwBAQzoUXK1C60YtZV11qDDqA=; b=RHmWIyFJuuQV637DQ2
	YDSz44CH+11qBV2OOmzIlrUzZu9sDKGwXrNDUOm0d+kkCt83wv0MeNeK/M07aheK
	julwx1Ae6k27RTu5TdsZQc6CauwCsVX7XT0YZJ/3zvIzy8442Kv4GniST8GUdgbQ
	9KctbhQYUrISPWrZHX+B9rThA=
Received: from SYPC (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgCnH55wIxhrpnZ8Kg--.24172S3;
	Tue, 08 Dec 2026 23:34:09 +0800 (CST)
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
Subject: [PATCH v4 12/13] PCI/ACPI: Fix host bridge removal lifetime and ECAM teardown
Date: Tue,  8 Dec 2026 23:33:42 +0800
Message-ID: <20261208153343.3327713-2-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208153343.3327713-1-hsyysy@163.com>
References: <20261208153307.3326815-1-hsyysy@163.com>
 <20261208153343.3327713-1-hsyysy@163.com>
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
X-CM-TRANSID:QCgvCgCnH55wIxhrpnZ8Kg--.24172S3
X-Coremail-Antispam: 1Uf129KBjvAXoWDWw1fWr4fXw15GryrAF1DWrg_yoW7Aw1DCo
	Wfuwn7Jw18Gr1UXrW8K3Z7GFy7ua4Uta95ZFn5urs09as7Za45J343tFy3Ja15Zr4kKr4x
	Za4IqwnrGF4xtF1fn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUxw0eDUUUU
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7RHF+WsYI3EKYQAA3K

acpi_pci_root_remove() calls pci_remove_root_bus(), which only does
device_del() and does not drop the initial reference from
pci_create_root_bus().  The host bridge release callback therefore never
runs, leaving the bridge and its windows around, and ECAM teardown is not
called.  Re-adding the same bus with a different _CBA address or the same
range then hits the stale state.

Drop the reference after removing the bus, but do not rely on the
release callback for correctness:

  - The bridge window list contains &root->secondary.  If an old bus
    user still holds a reference, the callback can run after root is
    freed.  Give the bus range entry its own storage.

  - Detach the windows synchronously but keep their storage until the
    release callback.  Otherwise a re-add using the same range would nest
    its window under the stale one and have no space left for BARs.
    Unmap I/O space here as well, so a same-range re-add cannot remap a
    virtual address whose page tables are still present.

  - Keep the initial host bridge reference when bus device registration
    fails, and move windows that pci_register_host_bridge() took off
    bridge->windows back before returning.  pci_create_root_bus() can
    then hand the windows to its caller instead of touching a freed
    bridge or losing the I/O mapping.

  - Tear down ECAM synchronously with a new acpi_pci_root_ops.remove_info
    callback.  x86 unregisters _CBA; generic ACPI and LoongArch call
    pci_ecam_remove_resource().  It sets cfg->invalid under
    pci_config_access_lock() so new accesses fail and in-flight accesses
    finish, calls the ECAM ops' optional remove callback, then detaches
    cfg->res from iomem_resource.  cfg and its mapping stay alive until
    the release callback because they are the root and child bus sysdata;
    old bus references can outlive pci_remove_root_bus().

  - arm64/RISC-V/LoongArch raw_pci_read/write() now get the bus with
    pci_get_bus() and hold that reference until the access completes.
    They also take the config lock, so an old bus or async AER recovery
    cannot reach a new device at a reused ECAM address.

  - Keep an explicit parent bus reference on SR-IOV virtual buses and
    leave child->bridge NULL.  This keeps the parent chain (and thus the
    host bridge and ECAM cfg) alive for old VF buses, without making
    ACPI hotplug treat the virtual bus as the physical bridge's bus.
    Also move the PF reference held by a VF from pci_iov_remove_virtfn()
    to pci_iov_release(), which runs from the VF's final release, so an
    AER work item still holding the VF cannot see a freed PF through
    pci_upstream_bridge().  This keeps the put under CONFIG_PCI_IOV.

  - MCFG quirks whose map_bus bypasses pci_ecam_map_bus() (X-Gene, AL,
    HiSilicon, Thunder PEM, Loongson, Tegra194) check cfg->invalid
    themselves.  X-Gene and AL implement the new ECAM remove callback to
    release their devm CSR/DBI regions before a same-range re-add.

  - Unmap I/O space in __acpi_pci_root_release_info() too.  The bus
    range entry allocation can fail after the _CRS I/O mapping was
    established, and that failure path does not go through
    acpi_pci_root_remove_windows().  Also unmap an I/O window before
    discarding it after an insert_resource_conflict() failure and before
    dropping entries without IORESOURCE_WINDOW.  ACPI uses
    logic_pio_trans_cpuaddr_size() to check, in one RCU lookup, that the
    entire requested range fits the logical-PIO range registered for the
    same fwnode before mapping.  This cannot match another host bridge's
    overlapping registration.
    pci_remap_iospace() rejects unaligned ranges and maps the whole range
    in one call.  logic_pio_register_range() rejects overlapping ranges
    from the same host bridge, so a failed remap cannot unmap another
    window's mapping.  ACPI I/O windows are deduplicated before remapping,
    keeping the first entry's flags and offset, so the same virtual range
    is never mapped twice.

  - Add resource_merge_adjacent() to check adjacency, parent and children
    under resource_lock, then remove the first window and extend the
    second.  This preserves coalescing for inserted ACPI windows without
    racing request_mem_region().  Cleanup only calls remove_resource()
    when the merged window still has a parent.

  - In the generic ACPI and LoongArch release callbacks, run
    pci_ecam_remove_resource() if remove_info() was never reached (root
    creation failed).  This runs the quirk remove callback and releases
    X-Gene/Graviton CSR/DBI regions, and HiSilicon and Thunder PEM
    register mappings, before freeing cfg.  Thunder PEM also releases
    the legacy-firmware range reservations it created, including on the
    thunder_pem_init() failure path.

  - Use remove_resource() instead of release_resource() when tearing
    down host bridge windows and when pci_ecam_free() releases ECAM.
    IOAPIC _CRS resources, another host bridge's windows, and other
    resources nested under the removed node are reparented instead of
    left with a dangling parent.

  - Remove the LoongArch caller's extra kfree() after
    acpi_pci_root_create() failure.  __acpi_pci_root_release_info()
    already calls release_info(), which frees info and root_ops.

  - Annotate pci_config_access_lock()/unlock() for sparse and Clang
    context analysis only when CONFIG_PCI_LOCKLESS_CONFIG is disabled, so
    the header declarations match the real locking.

Then drop the host bridge reference with pci_free_host_bridge() so the
release callback unmaps and frees the remaining objects.

Fixes: 9885440b16b8 ("PCI: Fix pci_host_bridge struct device release/free handling")
Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/arm64/kernel/pci.c                       |  24 +++-
 arch/loongarch/pci/acpi.c                     |  20 ++-
 arch/loongarch/pci/pci.c                      |  32 +++--
 arch/riscv/kernel/acpi.c                      |  24 +++-
 arch/s390/pci/pci_bus.c                       |   9 +-
 arch/x86/pci/acpi.c                           |   6 +
 arch/x86/pci/mmconfig-shared.c                |   7 +-
 drivers/acpi/pci_root.c                       | 128 +++++++++++++++++-
 drivers/pci/access.c                          |  13 ++
 drivers/pci/controller/dwc/pcie-al.c          |  28 +++-
 drivers/pci/controller/dwc/pcie-hisi.c        |  11 ++
 .../pci/controller/dwc/pcie-tegra194-acpi.c   |   2 +
 drivers/pci/controller/pci-loongson.c         |   7 +
 drivers/pci/controller/pci-thunder-pem.c      |  70 ++++++++--
 drivers/pci/controller/pci-xgene.c            |  20 +++
 drivers/pci/ecam.c                            |  33 ++++-
 drivers/pci/iov.c                             |  12 +-
 drivers/pci/pci-acpi.c                        |  20 ++-
 drivers/pci/pci.c                             |  23 +++-
 drivers/pci/probe.c                           |  38 +++++-
 drivers/pci/search.c                          |  28 ++++
 include/linux/ioport.h                        |   1 +
 include/linux/logic_pio.h                     |   3 +
 include/linux/pci-acpi.h                      |   1 +
 include/linux/pci-ecam.h                      |   3 +
 include/linux/pci.h                           |  18 +++
 kernel/resource.c                             |  43 +++++-
 lib/logic_pio.c                               |  65 ++++++++-
 28 files changed, 625 insertions(+), 64 deletions(-)

diff --git a/arch/arm64/kernel/pci.c b/arch/arm64/kernel/pci.c
index fd9a7bed8..94389747a 100644
--- a/arch/arm64/kernel/pci.c
+++ b/arch/arm64/kernel/pci.c
@@ -14,21 +14,37 @@
 int raw_pci_read(unsigned int domain, unsigned int bus,
 		  unsigned int devfn, int reg, int len, u32 *val)
 {
-	struct pci_bus *b = pci_find_bus(domain, bus);
+	struct pci_bus *b = pci_get_bus(domain, bus);
+	unsigned long flags;
+	int ret;
 
 	if (!b)
 		return PCIBIOS_DEVICE_NOT_FOUND;
-	return b->ops->read(b, devfn, reg, len, val);
+
+	flags = pci_config_access_lock();
+	ret = b->ops->read(b, devfn, reg, len, val);
+	pci_config_access_unlock(flags);
+	put_device(&b->dev);
+
+	return ret;
 }
 
 int raw_pci_write(unsigned int domain, unsigned int bus,
 		unsigned int devfn, int reg, int len, u32 val)
 {
-	struct pci_bus *b = pci_find_bus(domain, bus);
+	struct pci_bus *b = pci_get_bus(domain, bus);
+	unsigned long flags;
+	int ret;
 
 	if (!b)
 		return PCIBIOS_DEVICE_NOT_FOUND;
-	return b->ops->write(b, devfn, reg, len, val);
+
+	flags = pci_config_access_lock();
+	ret = b->ops->write(b, devfn, reg, len, val);
+	pci_config_access_unlock(flags);
+	put_device(&b->dev);
+
+	return ret;
 }
 
 #ifdef CONFIG_NUMA
diff --git a/arch/loongarch/pci/acpi.c b/arch/loongarch/pci/acpi.c
index ccbcea61f..c16cb06ae 100644
--- a/arch/loongarch/pci/acpi.c
+++ b/arch/loongarch/pci/acpi.c
@@ -48,12 +48,24 @@ int acpi_pci_bus_find_domain_nr(struct pci_bus *bus)
 	return root->segment;
 }
 
+static void acpi_remove_root_info(struct acpi_pci_root_info *ci)
+{
+	struct pci_root_info *info;
+
+	info = container_of(ci, struct pci_root_info, common);
+	pci_ecam_remove_resource(info->cfg);
+}
+
 static void acpi_release_root_info(struct acpi_pci_root_info *ci)
 {
 	struct pci_root_info *info;
 
 	info = container_of(ci, struct pci_root_info, common);
-	pci_ecam_free(info->cfg);
+	if (info->cfg) {
+		if (!info->cfg->invalid)
+			pci_ecam_remove_resource(info->cfg);
+		pci_ecam_free(info->cfg);
+	}
 	kfree(ci->ops);
 	kfree(info);
 }
@@ -225,6 +237,7 @@ struct pci_bus *pci_acpi_scan_root(struct acpi_pci_root *root)
 		return NULL;
 	}
 
+	root_ops->remove_info = acpi_remove_root_info;
 	root_ops->release_info = acpi_release_root_info;
 	root_ops->prepare_resources = acpi_prepare_root_resources;
 	root_ops->pci_ops = (struct pci_ops *)&info->cfg->ops->pci_ops;
@@ -239,11 +252,8 @@ struct pci_bus *pci_acpi_scan_root(struct acpi_pci_root *root)
 
 		bus = acpi_pci_root_create(root, root_ops,
 					   &info->common, info->cfg);
-		if (!bus) {
-			kfree(info);
-			kfree(root_ops);
+		if (!bus)
 			return NULL;
-		}
 
 		/* If we must preserve the resource configuration, claim now */
 		host = pci_find_host_bridge(bus);
diff --git a/arch/loongarch/pci/pci.c b/arch/loongarch/pci/pci.c
index 0b99b3211..804c6d679 100644
--- a/arch/loongarch/pci/pci.c
+++ b/arch/loongarch/pci/pci.c
@@ -25,21 +25,37 @@
 int raw_pci_read(unsigned int domain, unsigned int bus, unsigned int devfn,
 						int reg, int len, u32 *val)
 {
-	struct pci_bus *bus_tmp = pci_find_bus(domain, bus);
+	struct pci_bus *bus_tmp = pci_get_bus(domain, bus);
+	unsigned long flags;
+	int ret;
 
-	if (bus_tmp)
-		return bus_tmp->ops->read(bus_tmp, devfn, reg, len, val);
-	return -EINVAL;
+	if (!bus_tmp)
+		return -EINVAL;
+
+	flags = pci_config_access_lock();
+	ret = bus_tmp->ops->read(bus_tmp, devfn, reg, len, val);
+	pci_config_access_unlock(flags);
+	put_device(&bus_tmp->dev);
+
+	return ret;
 }
 
 int raw_pci_write(unsigned int domain, unsigned int bus, unsigned int devfn,
 						int reg, int len, u32 val)
 {
-	struct pci_bus *bus_tmp = pci_find_bus(domain, bus);
+	struct pci_bus *bus_tmp = pci_get_bus(domain, bus);
+	unsigned long flags;
+	int ret;
+
+	if (!bus_tmp)
+		return -EINVAL;
+
+	flags = pci_config_access_lock();
+	ret = bus_tmp->ops->write(bus_tmp, devfn, reg, len, val);
+	pci_config_access_unlock(flags);
+	put_device(&bus_tmp->dev);
 
-	if (bus_tmp)
-		return bus_tmp->ops->write(bus_tmp, devfn, reg, len, val);
-	return -EINVAL;
+	return ret;
 }
 
 phys_addr_t mcfg_addr_init(int node)
diff --git a/arch/riscv/kernel/acpi.c b/arch/riscv/kernel/acpi.c
index efd52a5d0..5e200cc31 100644
--- a/arch/riscv/kernel/acpi.c
+++ b/arch/riscv/kernel/acpi.c
@@ -319,21 +319,37 @@ void __iomem *acpi_os_ioremap(acpi_physical_address phys, acpi_size size)
 int raw_pci_read(unsigned int domain, unsigned int bus,
 		 unsigned int devfn, int reg, int len, u32 *val)
 {
-	struct pci_bus *b = pci_find_bus(domain, bus);
+	struct pci_bus *b = pci_get_bus(domain, bus);
+	unsigned long flags;
+	int ret;
 
 	if (!b)
 		return PCIBIOS_DEVICE_NOT_FOUND;
-	return b->ops->read(b, devfn, reg, len, val);
+
+	flags = pci_config_access_lock();
+	ret = b->ops->read(b, devfn, reg, len, val);
+	pci_config_access_unlock(flags);
+	put_device(&b->dev);
+
+	return ret;
 }
 
 int raw_pci_write(unsigned int domain, unsigned int bus,
 		  unsigned int devfn, int reg, int len, u32 val)
 {
-	struct pci_bus *b = pci_find_bus(domain, bus);
+	struct pci_bus *b = pci_get_bus(domain, bus);
+	unsigned long flags;
+	int ret;
 
 	if (!b)
 		return PCIBIOS_DEVICE_NOT_FOUND;
-	return b->ops->write(b, devfn, reg, len, val);
+
+	flags = pci_config_access_lock();
+	ret = b->ops->write(b, devfn, reg, len, val);
+	pci_config_access_unlock(flags);
+	put_device(&b->dev);
+
+	return ret;
 }
 
 #endif	/* CONFIG_PCI */
diff --git a/arch/s390/pci/pci_bus.c b/arch/s390/pci/pci_bus.c
index 36a480728..a774996e2 100644
--- a/arch/s390/pci/pci_bus.c
+++ b/arch/s390/pci/pci_bus.c
@@ -233,12 +233,17 @@ static inline void zpci_bus_release(struct kref *kref)
 		pci_stop_root_bus(zbus->bus);
 
 		zpci_free_domain(zbus->domain_nr);
-		pci_free_resource_list(&zbus->resources);
-
 		pci_remove_root_bus(zbus->bus);
 		pci_unlock_rescan_remove();
 	}
 
+	/*
+	 * pci_create_root_bus() hands the windows back to the caller when
+	 * it fails, so zbus->resources may still be populated even when
+	 * zbus->bus was never set.
+	 */
+	pci_free_resource_list(&zbus->resources);
+
 	zpci_remove_parent_msi_domain(zbus);
 	kfree(zbus);
 }
diff --git a/arch/x86/pci/acpi.c b/arch/x86/pci/acpi.c
index 7cd5388ed..271fce3dc 100644
--- a/arch/x86/pci/acpi.c
+++ b/arch/x86/pci/acpi.c
@@ -471,6 +471,11 @@ static int pci_acpi_root_init_info(struct acpi_pci_root_info *ci)
 	return setup_mcfg_map(ci);
 }
 
+static void pci_acpi_root_remove_info(struct acpi_pci_root_info *ci)
+{
+	teardown_mcfg_map(ci);
+}
+
 static void pci_acpi_root_release_info(struct acpi_pci_root_info *ci)
 {
 	teardown_mcfg_map(ci);
@@ -526,6 +531,7 @@ static int pci_acpi_root_prepare_resources(struct acpi_pci_root_info *ci)
 static struct acpi_pci_root_ops acpi_pci_root_ops = {
 	.pci_ops = &pci_root_ops,
 	.init_info = pci_acpi_root_init_info,
+	.remove_info = pci_acpi_root_remove_info,
 	.release_info = pci_acpi_root_release_info,
 	.prepare_resources = pci_acpi_root_prepare_resources,
 };
diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index 986488864..08ee50cd1 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -1397,11 +1397,10 @@ int pci_mmconfig_delete(u16 seg, u8 start, u8 end)
 			pci_mmcfg_arch_unmap(cfg);
 			/*
 			 * Reparent any bridge window that was nested under
-			 * ECAM during insertion; release_resource() would
-			 * leave its parent pointing at freed cfg.
+			 * ECAM during insertion; remove_resource() also
+			 * copes with a concurrent release_child_resources().
 			 */
-			if (cfg->res.parent)
-				remove_resource(&cfg->res);
+			remove_resource(&cfg->res);
 			mutex_unlock(&pci_mmcfg_lock);
 			kfree(cfg);
 			return 0;
diff --git a/drivers/acpi/pci_root.c b/drivers/acpi/pci_root.c
index a1a9c0601..1cca104a6 100644
--- a/drivers/acpi/pci_root.c
+++ b/drivers/acpi/pci_root.c
@@ -22,12 +22,14 @@
 #include <linux/acpi.h>
 #include <linux/slab.h>
 #include <linux/dmi.h>
+#include <linux/logic_pio.h>
 #include <linux/platform_data/x86/apple.h>
 #include "internal.h"
 
 static int acpi_pci_root_add(struct acpi_device *device,
 			     const struct acpi_device_id *not_used);
 static void acpi_pci_root_remove(struct acpi_device *device);
+static void acpi_pci_root_release_info(struct pci_host_bridge *bridge);
 
 static int acpi_pci_root_scan_dependent(struct acpi_device *adev)
 {
@@ -769,9 +771,30 @@ static int acpi_pci_root_add(struct acpi_device *device,
 	return result;
 }
 
+static void acpi_pci_root_remove_windows(struct pci_host_bridge *bridge)
+{
+	struct resource *res;
+	struct resource_entry *entry;
+
+	resource_list_for_each_entry(entry, &bridge->windows) {
+		res = entry->res;
+		/*
+		 * Unmap the I/O space now: a same-range re-add can remap the
+		 * same logical port range before the release callback runs.
+		 * ECAM mappings are kept alive until release because the old
+		 * buses may still use cfg as sysdata.
+		 */
+		if (res->flags & IORESOURCE_IO)
+			pci_unmap_iospace(res);
+		if (res->parent && (res->flags & (IORESOURCE_MEM | IORESOURCE_IO)))
+			remove_resource(res);
+	}
+}
+
 static void acpi_pci_root_remove(struct acpi_device *device)
 {
 	struct acpi_pci_root *root = acpi_driver_data(device);
+	struct pci_host_bridge *host_bridge;
 
 	pci_lock_rescan_remove();
 
@@ -781,7 +804,37 @@ static void acpi_pci_root_remove(struct acpi_device *device)
 	device_set_wakeup_capable(root->bus->bridge, false);
 	pci_acpi_remove_bus_pm_notifier(device);
 
+	host_bridge = to_pci_host_bridge(root->bus->bridge);
+
 	pci_remove_root_bus(root->bus);
+
+	/*
+	 * Unregister the ECAM mapping synchronously.  pci_free_host_bridge()
+	 * only drops the initial reference; if an old bus user still holds
+	 * one, the release callback (and teardown_mcfg_map()) may run after
+	 * root is freed, leaving the old _CBA mapping visible to a re-add.
+	 */
+	if (host_bridge->release_fn == acpi_pci_root_release_info) {
+		struct acpi_pci_root_info *info = host_bridge->release_data;
+
+		/*
+		 * Detach the windows synchronously, but keep their storage
+		 * until the release callback.  Otherwise a re-add using the
+		 * same range would nest its window under the stale one and
+		 * have no space left for BARs.
+		 */
+		acpi_pci_root_remove_windows(host_bridge);
+
+		if (info && info->ops->remove_info)
+			info->ops->remove_info(info);
+
+		/*
+		 * Drop the initial reference from pci_create_root_bus() so
+		 * the host bridge release callback runs and the bridge is
+		 * freed.
+		 */
+		pci_free_host_bridge(host_bridge);
+	}
 	WARN_ON(acpi_ioapic_remove(root));
 
 	dmar_device_remove(device->handle);
@@ -871,7 +924,7 @@ static void acpi_pci_root_remap_iospace(const struct fwnode_handle *fwnode,
 	if (pci_register_io_range(fwnode, cpu_addr, length))
 		goto err;
 
-	port = pci_address_to_pio(cpu_addr);
+	port = logic_pio_trans_cpuaddr_size(fwnode, cpu_addr, length);
 	if (port == (unsigned long)-1)
 		goto err;
 
@@ -889,6 +942,47 @@ static void acpi_pci_root_remap_iospace(const struct fwnode_handle *fwnode,
 #endif
 }
 
+#ifdef PCI_IOBASE
+/*
+ * ACPI may describe the same I/O window more than once.  Mapping the same
+ * virtual range twice makes vmap_page_range() hit an existing PTE and
+ * BUG().  Keep the first duplicate, matching
+ * acpi_pci_root_validate_resources(), so its flags and offset are
+ * preserved, and remap it only once.  Exact duplicates across separate
+ * enumerations still reuse the logical-PIO registration, which is what
+ * deferred probing and hot re-add need.
+ */
+static void acpi_pci_root_dedup_iospace(struct list_head *list)
+{
+	struct resource_entry *entry, *tmp, *other;
+
+	resource_list_for_each_entry_safe(entry, tmp, list) {
+		struct resource *res = entry->res;
+
+		if (!(res->flags & IORESOURCE_IO))
+			continue;
+
+		resource_list_for_each_entry(other, list) {
+			struct resource *other_res = other->res;
+
+			/* Only compare against entries we already kept. */
+			if (other == entry)
+				break;
+			if (!(other_res->flags & IORESOURCE_IO))
+				continue;
+			if (res->start != other_res->start ||
+			    resource_size(res) != resource_size(other_res))
+				continue;
+
+			resource_list_destroy_entry(entry);
+			break;
+		}
+	}
+}
+#else
+static inline void acpi_pci_root_dedup_iospace(struct list_head *list) { }
+#endif
+
 int acpi_pci_probe_root_resources(struct acpi_pci_root_info *info)
 {
 	int ret;
@@ -908,6 +1002,7 @@ int acpi_pci_probe_root_resources(struct acpi_pci_root_info *info)
 		dev_dbg(&device->dev,
 			"no IO and memory resources present in _CRS\n");
 	else {
+		acpi_pci_root_dedup_iospace(list);
 		resource_list_for_each_entry_safe(entry, tmp, list) {
 			if (entry->res->flags & IORESOURCE_IO)
 				acpi_pci_root_remap_iospace(&device->fwnode,
@@ -953,6 +1048,8 @@ static void pci_acpi_root_add_resources(struct acpi_pci_root_info *info)
 			dev_info(&info->bridge->dev,
 				 "ignoring host bridge window %pR (conflicts with %s %pR)\n",
 				 res, conflict->name, conflict);
+			if (res->flags & IORESOURCE_IO)
+				pci_unmap_iospace(res);
 			resource_list_destroy_entry(entry);
 		}
 	}
@@ -968,9 +1065,11 @@ static void __acpi_pci_root_release_info(struct acpi_pci_root_info *info)
 
 	resource_list_for_each_entry_safe(entry, tmp, &info->resources) {
 		res = entry->res;
+		if (res->flags & IORESOURCE_IO)
+			pci_unmap_iospace(res);
 		if (res->parent &&
 		    (res->flags & (IORESOURCE_MEM | IORESOURCE_IO)))
-			release_resource(res);
+			remove_resource(res);
 		resource_list_destroy_entry(entry);
 	}
 
@@ -984,11 +1083,13 @@ static void acpi_pci_root_release_info(struct pci_host_bridge *bridge)
 
 	resource_list_for_each_entry(entry, &bridge->windows) {
 		res = entry->res;
-		if (res->flags & IORESOURCE_IO)
-			pci_unmap_iospace(res);
+		/*
+		 * I/O space was already unmapped in
+		 * acpi_pci_root_remove_windows().
+		 */
 		if (res->parent &&
 		    (res->flags & (IORESOURCE_MEM | IORESOURCE_IO)))
-			release_resource(res);
+			remove_resource(res);
 	}
 	__acpi_pci_root_release_info(bridge->release_data);
 }
@@ -1022,6 +1123,7 @@ struct pci_bus *acpi_pci_root_create(struct acpi_pci_root *root,
 	int node = acpi_get_node(device->handle);
 	struct pci_bus *bus;
 	struct pci_host_bridge *host_bridge;
+	struct resource_entry *entry;
 	u32 ctrl, ext_ctrl, override = 0;
 
 	info->root = root;
@@ -1041,7 +1143,21 @@ struct pci_bus *acpi_pci_root_create(struct acpi_pci_root *root,
 		goto out_release_info;
 
 	pci_acpi_root_add_resources(info);
-	pci_add_resource(&info->resources, &root->secondary);
+
+	/*
+	 * The host bridge window list outlives root: the release callback may
+	 * run after root is freed if an old bus user still holds a reference.
+	 * Give the bus range entry its own storage instead of pointing at
+	 * root->secondary.
+	 */
+	entry = resource_list_create_entry(NULL, 0);
+	if (!entry) {
+		ret = -ENOMEM;
+		goto out_release_info;
+	}
+	*entry->res = root->secondary;
+	resource_list_add_tail(entry, &info->resources);
+
 	bus = pci_create_root_bus(NULL, busnum, ops->pci_ops,
 				  sysdata, &info->resources);
 	if (!bus)
diff --git a/drivers/pci/access.c b/drivers/pci/access.c
index b123da16b..9534b5071 100644
--- a/drivers/pci/access.c
+++ b/drivers/pci/access.c
@@ -32,6 +32,19 @@ DEFINE_RAW_SPINLOCK(pci_lock);
 # define pci_unlock_config(f)	raw_spin_unlock_irqrestore(&pci_lock, f)
 #endif
 
+unsigned long pci_config_access_lock(void)
+{
+	unsigned long flags = 0;
+
+	pci_lock_config(flags);
+	return flags;
+}
+
+void pci_config_access_unlock(unsigned long flags)
+{
+	pci_unlock_config(flags);
+}
+
 #define PCI_OP_READ(size, type, len) \
 int noinline pci_bus_read_config_##size \
 	(struct pci_bus *bus, unsigned int devfn, int pos, type *value)	\
diff --git a/drivers/pci/controller/dwc/pcie-al.c b/drivers/pci/controller/dwc/pcie-al.c
index 718c47d53..479f815a4 100644
--- a/drivers/pci/controller/dwc/pcie-al.c
+++ b/drivers/pci/controller/dwc/pcie-al.c
@@ -17,14 +17,26 @@
 
 struct al_pcie_acpi  {
 	void __iomem *dbi_base;
+	resource_size_t dbi_start;
+	resource_size_t dbi_size;
 };
 
 static void __iomem *al_pcie_map_bus(struct pci_bus *bus, unsigned int devfn,
 				     int where)
 {
 	struct pci_config_window *cfg = bus->sysdata;
-	struct al_pcie_acpi *pcie = cfg->priv;
-	void __iomem *dbi_base = pcie->dbi_base;
+	struct al_pcie_acpi *pcie;
+	void __iomem *dbi_base;
+
+	/*
+	 * cfg->priv is devres-managed and may already be freed while an old
+	 * bus is still reachable, so check cfg->invalid first.
+	 */
+	if (cfg->invalid)
+		return NULL;
+
+	pcie = cfg->priv;
+	dbi_base = pcie->dbi_base;
 
 	if (bus->number == cfg->busr.start) {
 		/*
@@ -70,13 +82,25 @@ static int al_pcie_init(struct pci_config_window *cfg)
 	if (IS_ERR(al_pcie->dbi_base))
 		return PTR_ERR(al_pcie->dbi_base);
 
+	al_pcie->dbi_start = res->start;
+	al_pcie->dbi_size = resource_size(res);
 	cfg->priv = al_pcie;
 
 	return 0;
 }
 
+static void al_pcie_remove(struct pci_config_window *cfg)
+{
+	struct al_pcie_acpi *al_pcie = cfg->priv;
+
+	devm_iounmap(cfg->parent, al_pcie->dbi_base);
+	devm_release_mem_region(cfg->parent, al_pcie->dbi_start,
+				al_pcie->dbi_size);
+}
+
 const struct pci_ecam_ops al_pcie_ops = {
 	.init         =  al_pcie_init,
+	.remove       =  al_pcie_remove,
 	.pci_ops      = {
 		.map_bus    = al_pcie_map_bus,
 		.read       = pci_generic_config_read,
diff --git a/drivers/pci/controller/dwc/pcie-hisi.c b/drivers/pci/controller/dwc/pcie-hisi.c
index a9d54aa99..61f97bb89 100644
--- a/drivers/pci/controller/dwc/pcie-hisi.c
+++ b/drivers/pci/controller/dwc/pcie-hisi.c
@@ -65,6 +65,9 @@ static void __iomem *hisi_pcie_map_bus(struct pci_bus *bus, unsigned int devfn,
 	struct pci_config_window *cfg = bus->sysdata;
 	struct hisi_pcie *pcie = cfg->priv;
 
+	if (cfg->invalid)
+		return NULL;
+
 	if (bus->number == cfg->busr.start)
 		return pcie->reg_base + where;
 	else
@@ -108,8 +111,16 @@ static int hisi_pcie_init(struct pci_config_window *cfg)
 	return 0;
 }
 
+static void hisi_pcie_remove(struct pci_config_window *cfg)
+{
+	struct hisi_pcie *pcie = cfg->priv;
+
+	devm_iounmap(cfg->parent, pcie->reg_base);
+}
+
 const struct pci_ecam_ops hisi_pcie_ops = {
 	.init         =  hisi_pcie_init,
+	.remove       =  hisi_pcie_remove,
 	.pci_ops      = {
 		.map_bus    = hisi_pcie_map_bus,
 		.read       = hisi_pcie_rd_conf,
diff --git a/drivers/pci/controller/dwc/pcie-tegra194-acpi.c b/drivers/pci/controller/dwc/pcie-tegra194-acpi.c
index d3d6ca921..7bd814961 100644
--- a/drivers/pci/controller/dwc/pcie-tegra194-acpi.c
+++ b/drivers/pci/controller/dwc/pcie-tegra194-acpi.c
@@ -71,6 +71,8 @@ static void __iomem *tegra194_map_bus(struct pci_bus *bus,
 	u32 busdev;
 	int type;
 
+	if (cfg->invalid)
+		return NULL;
 	if (bus->number < cfg->busr.start || bus->number > cfg->busr.end)
 		return NULL;
 
diff --git a/drivers/pci/controller/pci-loongson.c b/drivers/pci/controller/pci-loongson.c
index 6c0b7a3f4..87ceb16f7 100644
--- a/drivers/pci/controller/pci-loongson.c
+++ b/drivers/pci/controller/pci-loongson.c
@@ -266,6 +266,13 @@ static void __iomem *pci_loongson_map_bus(struct pci_bus *bus,
 	unsigned int function = PCI_FUNC(devfn);
 	struct loongson_pci *priv = pci_bus_to_loongson_pci(bus);
 
+	if (!acpi_disabled) {
+		struct pci_config_window *cfg = bus->sysdata;
+
+		if (cfg->invalid)
+			return NULL;
+	}
+
 	/*
 	 * Do not read more than one device on the internal bridges.
 	 */
diff --git a/drivers/pci/controller/pci-thunder-pem.c b/drivers/pci/controller/pci-thunder-pem.c
index c891cc87f..9f4e037b3 100644
--- a/drivers/pci/controller/pci-thunder-pem.c
+++ b/drivers/pci/controller/pci-thunder-pem.c
@@ -33,6 +33,7 @@
 struct thunder_pem_pci {
 	u32		ea_entry[3];
 	void __iomem	*pem_reg_base;
+	struct resource	*reserved[2];
 };
 
 static int thunder_pem_bridge_read(struct pci_bus *bus, unsigned int devfn,
@@ -140,6 +141,8 @@ static int thunder_pem_config_read(struct pci_bus *bus, unsigned int devfn,
 {
 	struct pci_config_window *cfg = bus->sysdata;
 
+	if (cfg->invalid)
+		return PCIBIOS_DEVICE_NOT_FOUND;
 	if (bus->number < cfg->busr.start ||
 	    bus->number > cfg->busr.end)
 		return PCIBIOS_DEVICE_NOT_FOUND;
@@ -289,6 +292,8 @@ static int thunder_pem_config_write(struct pci_bus *bus, unsigned int devfn,
 {
 	struct pci_config_window *cfg = bus->sysdata;
 
+	if (cfg->invalid)
+		return PCIBIOS_DEVICE_NOT_FOUND;
 	if (bus->number < cfg->busr.start ||
 	    bus->number > cfg->busr.end)
 		return PCIBIOS_DEVICE_NOT_FOUND;
@@ -306,12 +311,15 @@ static int thunder_pem_config_write(struct pci_bus *bus, unsigned int devfn,
 static int thunder_pem_init(struct device *dev, struct pci_config_window *cfg,
 			    struct resource *res_pem)
 {
-	struct thunder_pem_pci *pem_pci;
+	struct thunder_pem_pci *pem_pci = cfg->priv;
 	resource_size_t bar4_start;
 
-	pem_pci = devm_kzalloc_obj(dev, *pem_pci);
-	if (!pem_pci)
-		return -ENOMEM;
+	if (!pem_pci) {
+		pem_pci = devm_kzalloc_obj(dev, *pem_pci);
+		if (!pem_pci)
+			return -ENOMEM;
+		cfg->priv = pem_pci;
+	}
 
 	pem_pci->pem_reg_base = devm_ioremap(dev, res_pem->start, 0x10000);
 	if (!pem_pci->pem_reg_base)
@@ -332,6 +340,31 @@ static int thunder_pem_init(struct device *dev, struct pci_config_window *cfg,
 	return 0;
 }
 
+static void thunder_pem_release_reserved(struct thunder_pem_pci *pem_pci)
+{
+	struct resource *res;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(pem_pci->reserved); i++) {
+		res = pem_pci->reserved[i];
+		if (!res)
+			continue;
+		if (res->parent)
+			remove_resource(res);
+		kfree(res->name);
+		kfree(res);
+		pem_pci->reserved[i] = NULL;
+	}
+}
+
+static void thunder_pem_remove(struct pci_config_window *cfg)
+{
+	struct thunder_pem_pci *pem_pci = cfg->priv;
+
+	thunder_pem_release_reserved(pem_pci);
+	devm_iounmap(cfg->parent, pem_pci->pem_reg_base);
+}
+
 #if defined(CONFIG_ACPI) && defined(CONFIG_PCI_QUIRKS)
 
 #define PEM_RES_BASE		0x87e0c0000000ULL
@@ -340,8 +373,8 @@ static int thunder_pem_init(struct device *dev, struct pci_config_window *cfg,
 #define PEM_MIN_DOM_IN_NODE	4
 #define PEM_MAX_DOM_IN_NODE	10
 
-static void thunder_pem_reserve_range(struct device *dev, int seg,
-				      struct resource *r)
+static struct resource *thunder_pem_reserve_range(struct device *dev, int seg,
+						  struct resource *r)
 {
 	resource_size_t start = r->start, end = r->end;
 	struct resource *res;
@@ -349,7 +382,7 @@ static void thunder_pem_reserve_range(struct device *dev, int seg,
 
 	regionid = kasprintf(GFP_KERNEL, "PEM RC:%d", seg);
 	if (!regionid)
-		return;
+		return NULL;
 
 	res = request_mem_region(start, end - start + 1, regionid);
 	if (res)
@@ -359,6 +392,8 @@ static void thunder_pem_reserve_range(struct device *dev, int seg,
 
 	dev_info(dev, "%pR %s reserved\n", r,
 		 res ? "has been" : "could not be");
+
+	return res;
 }
 
 static void thunder_pem_legacy_fw(struct acpi_pci_root *root,
@@ -382,9 +417,15 @@ static int thunder_pem_acpi_init(struct pci_config_window *cfg)
 	struct device *dev = cfg->parent;
 	struct acpi_device *adev = to_acpi_device(dev);
 	struct acpi_pci_root *root = acpi_driver_data(adev);
+	struct thunder_pem_pci *pem_pci;
 	struct resource *res_pem;
 	int ret;
 
+	pem_pci = devm_kzalloc_obj(dev, *pem_pci);
+	if (!pem_pci)
+		return -ENOMEM;
+	cfg->priv = pem_pci;
+
 	res_pem = devm_kzalloc_obj(&adev->dev, *res_pem);
 	if (!res_pem)
 		return -ENOMEM;
@@ -402,19 +443,27 @@ static int thunder_pem_acpi_init(struct pci_config_window *cfg)
 		 * size is required for thunder_pem_init() call.
 		 */
 		resource_set_size(res_pem, SZ_64K);
-		thunder_pem_reserve_range(dev, root->segment, res_pem);
+		pem_pci->reserved[0] =
+			thunder_pem_reserve_range(dev, root->segment, res_pem);
 		resource_set_size(res_pem, SZ_16M);
 
 		/* Reserve PCI configuration space as well. */
-		thunder_pem_reserve_range(dev, root->segment, &cfg->res);
+		pem_pci->reserved[1] =
+			thunder_pem_reserve_range(dev, root->segment,
+						  &cfg->res);
 	}
 
-	return thunder_pem_init(dev, cfg, res_pem);
+	ret = thunder_pem_init(dev, cfg, res_pem);
+	if (ret)
+		thunder_pem_release_reserved(pem_pci);
+
+	return ret;
 }
 
 const struct pci_ecam_ops thunder_pem_ecam_ops = {
 	.bus_shift	= THUNDER_PCIE_ECAM_BUS_SHIFT,
 	.init		= thunder_pem_acpi_init,
+	.remove		= thunder_pem_remove,
 	.pci_ops	= {
 		.map_bus	= pci_ecam_map_bus,
 		.read		= thunder_pem_config_read,
@@ -452,6 +501,7 @@ static int thunder_pem_platform_init(struct pci_config_window *cfg)
 static const struct pci_ecam_ops pci_thunder_pem_ops = {
 	.bus_shift	= THUNDER_PCIE_ECAM_BUS_SHIFT,
 	.init		= thunder_pem_platform_init,
+	.remove		= thunder_pem_remove,
 	.pci_ops	= {
 		.map_bus	= pci_ecam_map_bus,
 		.read		= thunder_pem_config_read,
diff --git a/drivers/pci/controller/pci-xgene.c b/drivers/pci/controller/pci-xgene.c
index 6694a9438..43e62552f 100644
--- a/drivers/pci/controller/pci-xgene.c
+++ b/drivers/pci/controller/pci-xgene.c
@@ -62,6 +62,8 @@ struct xgene_pcie {
 	struct clk		*clk;
 	void __iomem		*csr_base;
 	void __iomem		*cfg_base;
+	resource_size_t		csr_start;
+	resource_size_t		csr_size;
 	unsigned long		cfg_addr;
 	bool			link_up;
 	u32			version;
@@ -149,6 +151,12 @@ static bool xgene_pcie_hide_rc_bars(struct pci_bus *bus, int offset)
 static void __iomem *xgene_pcie_map_bus(struct pci_bus *bus, unsigned int devfn,
 					int offset)
 {
+	if (!acpi_disabled) {
+		struct pci_config_window *cfg = bus->sysdata;
+
+		if (cfg->invalid)
+			return NULL;
+	}
 	if ((pci_is_root_bus(bus) && devfn != 0) ||
 	    xgene_pcie_hide_rc_bars(bus, offset))
 		return NULL;
@@ -240,6 +248,8 @@ static int xgene_pcie_ecam_init(struct pci_config_window *cfg, u32 ipversion)
 	if (IS_ERR(port->csr_base))
 		return PTR_ERR(port->csr_base);
 
+	port->csr_start = csr.start;
+	port->csr_size = resource_size(&csr);
 	port->cfg_base = cfg->win;
 	port->version = ipversion;
 
@@ -247,6 +257,14 @@ static int xgene_pcie_ecam_init(struct pci_config_window *cfg, u32 ipversion)
 	return 0;
 }
 
+static void xgene_pcie_ecam_remove(struct pci_config_window *cfg)
+{
+	struct xgene_pcie *port = cfg->priv;
+
+	devm_iounmap(cfg->parent, port->csr_base);
+	devm_release_mem_region(cfg->parent, port->csr_start, port->csr_size);
+}
+
 static int xgene_v1_pcie_ecam_init(struct pci_config_window *cfg)
 {
 	return xgene_pcie_ecam_init(cfg, XGENE_PCIE_IP_VER_1);
@@ -254,6 +272,7 @@ static int xgene_v1_pcie_ecam_init(struct pci_config_window *cfg)
 
 const struct pci_ecam_ops xgene_v1_pcie_ecam_ops = {
 	.init		= xgene_v1_pcie_ecam_init,
+	.remove		= xgene_pcie_ecam_remove,
 	.pci_ops	= {
 		.map_bus	= xgene_pcie_map_bus,
 		.read		= xgene_pcie_config_read32,
@@ -268,6 +287,7 @@ static int xgene_v2_pcie_ecam_init(struct pci_config_window *cfg)
 
 const struct pci_ecam_ops xgene_v2_pcie_ecam_ops = {
 	.init		= xgene_v2_pcie_ecam_init,
+	.remove		= xgene_pcie_ecam_remove,
 	.pci_ops	= {
 		.map_bus	= xgene_pcie_map_bus,
 		.read		= xgene_pcie_config_read32,
diff --git a/drivers/pci/ecam.c b/drivers/pci/ecam.c
index a9b3bce24..6546f9aea 100644
--- a/drivers/pci/ecam.c
+++ b/drivers/pci/ecam.c
@@ -102,6 +102,28 @@ struct pci_config_window *pci_ecam_create(struct device *dev,
 }
 EXPORT_SYMBOL_GPL(pci_ecam_create);
 
+void pci_ecam_remove_resource(struct pci_config_window *cfg)
+{
+	unsigned long flags;
+
+	if (!cfg)
+		return;
+
+	/*
+	 * Stop new config accesses and wait for in-flight ones before the
+	 * ECAM address range can be reused.  Keep cfg and its mapping until
+	 * the final release callback; old buses may still use cfg as sysdata.
+	 */
+	flags = pci_config_access_lock();
+	cfg->invalid = true;
+	pci_config_access_unlock(flags);
+
+	if (cfg->ops->remove)
+		cfg->ops->remove(cfg);
+	if (cfg->res.parent)
+		remove_resource(&cfg->res);
+}
+
 void pci_ecam_free(struct pci_config_window *cfg)
 {
 	int i;
@@ -118,7 +140,7 @@ void pci_ecam_free(struct pci_config_window *cfg)
 			iounmap(cfg->win);
 	}
 	if (cfg->res.parent)
-		release_resource(&cfg->res);
+		remove_resource(&cfg->res);
 	kfree(cfg);
 }
 EXPORT_SYMBOL_GPL(pci_ecam_free);
@@ -168,12 +190,17 @@ void __iomem *pci_ecam_map_bus(struct pci_bus *bus, unsigned int devfn,
 			       int where)
 {
 	struct pci_config_window *cfg = bus->sysdata;
-	unsigned int bus_shift = cfg->ops->bus_shift;
-	unsigned int devfn_shift = cfg->ops->bus_shift - 8;
+	unsigned int bus_shift, devfn_shift;
 	unsigned int busn = bus->number;
 	void __iomem *base;
 	u32 bus_offset, devfn_offset;
 
+	if (cfg->invalid)
+		return NULL;
+
+	bus_shift = cfg->ops->bus_shift;
+	devfn_shift = cfg->ops->bus_shift - 8;
+
 	if (busn < cfg->busr.start || busn > cfg->busr.end)
 		return NULL;
 
diff --git a/drivers/pci/iov.c b/drivers/pci/iov.c
index 9185934a9..749a9acb2 100644
--- a/drivers/pci/iov.c
+++ b/drivers/pci/iov.c
@@ -366,8 +366,11 @@ int pci_iov_add_virtfn(struct pci_dev *dev, int id)
 	return 0;
 
 failed1:
+	/*
+	 * The VF release drops the physfn reference.  Keep it alive while
+	 * the VF device can still be referenced (e.g. by AER recovery).
+	 */
 	pci_stop_and_remove_bus_device(virtfn);
-	pci_dev_put(dev);
 failed0:
 	virtfn_remove_bus(dev->bus, bus);
 failed:
@@ -401,7 +404,10 @@ void pci_iov_remove_virtfn(struct pci_dev *dev, int id)
 
 	/* balance pci_get_domain_bus_and_slot() */
 	pci_dev_put(virtfn);
-	pci_dev_put(dev);
+	/*
+	 * The VF release drops the physfn reference.  An AER work item may
+	 * still hold the VF after this removal, so do not drop the PF here.
+	 */
 }
 
 static ssize_t sriov_totalvfs_show(struct device *dev,
@@ -988,6 +994,8 @@ void pci_iov_release(struct pci_dev *dev)
 {
 	if (dev->is_physfn)
 		sriov_release(dev);
+	else if (dev->is_virtfn)
+		pci_dev_put(dev->physfn);
 }
 
 /**
diff --git a/drivers/pci/pci-acpi.c b/drivers/pci/pci-acpi.c
index 1150f2fba..7a3b54fb4 100644
--- a/drivers/pci/pci-acpi.c
+++ b/drivers/pci/pci-acpi.c
@@ -1595,8 +1595,11 @@ static int pci_acpi_root_prepare_resources(struct acpi_pci_root_info *ci)
 
 	status = acpi_pci_probe_root_resources(ci);
 	resource_list_for_each_entry_safe(entry, tmp, &ci->resources) {
-		if (!(entry->res->flags & IORESOURCE_WINDOW))
+		if (!(entry->res->flags & IORESOURCE_WINDOW)) {
+			if (entry->res->flags & IORESOURCE_IO)
+				pci_unmap_iospace(entry->res);
 			resource_list_destroy_entry(entry);
+		}
 	}
 	return status;
 }
@@ -1641,13 +1644,25 @@ pci_acpi_setup_ecam_mapping(struct acpi_pci_root *root)
 	return cfg;
 }
 
+static void pci_acpi_generic_remove_info(struct acpi_pci_root_info *ci)
+{
+	struct acpi_pci_generic_root_info *ri;
+
+	ri = container_of(ci, struct acpi_pci_generic_root_info, common);
+	pci_ecam_remove_resource(ri->cfg);
+}
+
 /* release_info: free resources allocated by init_info */
 static void pci_acpi_generic_release_info(struct acpi_pci_root_info *ci)
 {
 	struct acpi_pci_generic_root_info *ri;
 
 	ri = container_of(ci, struct acpi_pci_generic_root_info, common);
-	pci_ecam_free(ri->cfg);
+	if (ri->cfg) {
+		if (!ri->cfg->invalid)
+			pci_ecam_remove_resource(ri->cfg);
+		pci_ecam_free(ri->cfg);
+	}
 	kfree(ci->ops);
 	kfree(ri);
 }
@@ -1677,6 +1692,7 @@ struct pci_bus *pci_acpi_scan_root(struct acpi_pci_root *root)
 		return NULL;
 	}
 
+	root_ops->remove_info = pci_acpi_generic_remove_info;
 	root_ops->release_info = pci_acpi_generic_release_info;
 	root_ops->prepare_resources = pci_acpi_root_prepare_resources;
 	root_ops->pci_ops = (struct pci_ops *)&ri->cfg->ops->pci_ops;
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba8..a9d111c8e 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -4145,7 +4145,11 @@ unsigned long __weak pci_address_to_pio(phys_addr_t address)
 int pci_remap_iospace(const struct resource *res, phys_addr_t phys_addr)
 {
 #if defined(PCI_IOBASE)
+	resource_size_t size = resource_size(res);
 	unsigned long vaddr = (unsigned long)PCI_IOBASE + res->start;
+	unsigned long end = vaddr + size;
+	pgprot_t prot = pgprot_device(PAGE_KERNEL);
+	int ret;
 
 	if (!(res->flags & IORESOURCE_IO))
 		return -EINVAL;
@@ -4153,8 +4157,23 @@ int pci_remap_iospace(const struct resource *res, phys_addr_t phys_addr)
 	if (res->end > IO_SPACE_LIMIT)
 		return -EINVAL;
 
-	return vmap_page_range(vaddr, vaddr + resource_size(res), phys_addr,
-			       pgprot_device(PAGE_KERNEL));
+	/*
+	 * vmap_page_range() requires page-aligned bounds.  Reject other
+	 * ranges up front: unmapping a non-page-aligned failure range can
+	 * otherwise walk past its end.
+	 */
+	if (!IS_ALIGNED(vaddr, PAGE_SIZE) || !IS_ALIGNED(size, PAGE_SIZE))
+		return -EINVAL;
+
+	/*
+	 * Map the whole range in one call.  The bounds are page-aligned,
+	 * so a failure can be rolled back without walking past @end.
+	 */
+	ret = vmap_page_range(vaddr, end, phys_addr, prot);
+	if (ret)
+		vunmap_range(vaddr, end);
+
+	return ret;
 #else
 	/*
 	 * This architecture does not have memory mapped I/O space,
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index a7670e5b5..6bb8a654f 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -74,6 +74,7 @@ static void release_pcibus_dev(struct device *dev)
 {
 	struct pci_bus *pci_bus = to_pci_bus(dev);
 
+	pci_bus_put(pci_bus->parent_ref);
 	put_device(pci_bus->bridge);
 	pci_bus_remove_resources(pci_bus);
 	pci_release_bus_of_node(pci_bus);
@@ -1103,10 +1104,12 @@ static int pci_register_host_bridge(struct pci_host_bridge *bridge)
 		if (res->flags != next_res->flags || offset != next_offset)
 			continue;
 
-		if (res->end + 1 == next_res->start) {
-			next_res->start = res->start;
-			res->flags = res->start = res->end = 0;
-		}
+		/*
+		 * This checks res->child, parent and adjacency under
+		 * resource_lock, so request_mem_region() cannot insert a
+		 * child between the check and the merge.
+		 */
+		resource_merge_adjacent(res, next_res);
 	}
 
 	/* Add initial resources to the bus */
@@ -1114,7 +1117,8 @@ static int pci_register_host_bridge(struct pci_host_bridge *bridge)
 		offset = window->offset;
 		res = window->res;
 		if (!res->flags && !res->start && !res->end) {
-			release_resource(res);
+			if (res->parent)
+				remove_resource(res);
 			resource_list_destroy_entry(window);
 			continue;
 		}
@@ -1150,9 +1154,15 @@ static int pci_register_host_bridge(struct pci_host_bridge *bridge)
 	return 0;
 
 unregister:
-	put_device(&bridge->dev);
+	/*
+	 * Keep the initial host bridge reference for the caller.  The bus
+	 * release drops the bus->bridge reference, but pci_create_root_bus()
+	 * still needs the bridge to return its windows on failure.
+	 */
 	device_del(&bridge->dev);
 free:
+	/* Give windows moved off bridge->windows back to the caller. */
+	list_splice_tail_init(&resources, &bridge->windows);
 #ifdef CONFIG_PCI_DOMAINS_GENERIC
 	if (bridge->domain_nr == PCI_DOMAIN_NR_NOT_SET)
 		pci_bus_release_domain_nr(parent, bus->domain_nr);
@@ -1240,6 +1250,16 @@ static struct pci_bus *pci_alloc_child_bus(struct pci_bus *parent,
 	child->busn_res.end = 0xff;
 
 	if (!bridge) {
+		/*
+		 * Virtual functions get a bus without a PCI bridge device.
+		 * Keep the parent bus alive until this bus is finally freed:
+		 * old VF devices can outlive unregister, and both
+		 * pci_find_host_bridge() and config access through
+		 * bus->parent must remain valid.  Leave child->bridge NULL so
+		 * ACPI hotplug does not treat this virtual bus as the
+		 * physical bridge's bus.
+		 */
+		child->parent_ref = pci_bus_get(parent);
 		child->dev.parent = parent->bridge;
 		goto add_dev;
 	}
@@ -3262,6 +3282,12 @@ struct pci_bus *pci_create_root_bus(struct device *parent, int bus,
 	return bridge->bus;
 
 err_out:
+	/*
+	 * If pci_register_host_bridge() failed before moving the windows
+	 * back, return them to the caller.  The caller can then unmap and
+	 * free them together with the rest of its resources.
+	 */
+	list_splice_tail_init(&bridge->windows, resources);
 	put_device(&bridge->dev);
 	return NULL;
 }
diff --git a/drivers/pci/search.c b/drivers/pci/search.c
index 34f8de551..cc75f67c3 100644
--- a/drivers/pci/search.c
+++ b/drivers/pci/search.c
@@ -131,6 +131,34 @@ static struct pci_bus *pci_do_find_bus(struct pci_bus *bus, unsigned char busnr)
 	return NULL;
 }
 
+/**
+ * pci_get_bus - locate PCI bus and take a reference
+ * @domain: number of PCI domain to search
+ * @busnr: number of desired bus
+ *
+ * Like pci_find_bus(), but takes a device reference while @pci_bus_sem
+ * still protects the topology.  The caller must put_device(&bus->dev).
+ */
+struct pci_bus *pci_get_bus(int domain, int busnr)
+{
+	struct pci_bus *root, *bus;
+
+	down_read(&pci_bus_sem);
+	list_for_each_entry(root, &pci_root_buses, node) {
+		if (pci_domain_nr(root) != domain)
+			continue;
+		bus = pci_do_find_bus(root, busnr);
+		if (bus) {
+			get_device(&bus->dev);
+			up_read(&pci_bus_sem);
+			return bus;
+		}
+	}
+	up_read(&pci_bus_sem);
+	return NULL;
+}
+EXPORT_SYMBOL_GPL(pci_get_bus);
+
 /**
  * pci_find_bus - locate PCI bus from a given domain and bus number
  * @domain: number of PCI domain to search
diff --git a/include/linux/ioport.h b/include/linux/ioport.h
index 337bfd050..f49b141aa 100644
--- a/include/linux/ioport.h
+++ b/include/linux/ioport.h
@@ -252,6 +252,7 @@ extern struct resource *insert_resource_conflict(struct resource *parent, struct
 extern int insert_resource(struct resource *parent, struct resource *new);
 extern void insert_resource_expand_to_fit(struct resource *root, struct resource *new);
 extern int remove_resource(struct resource *old);
+bool resource_merge_adjacent(struct resource *res, struct resource *next);
 bool arch_remove_reservations(struct resource *avail);
 extern int allocate_resource(struct resource *root, struct resource *new,
 			     resource_size_t size, resource_size_t min,
diff --git a/include/linux/logic_pio.h b/include/linux/logic_pio.h
index 8f1a94083..a55553396 100644
--- a/include/linux/logic_pio.h
+++ b/include/linux/logic_pio.h
@@ -117,5 +117,8 @@ int logic_pio_register_range(struct logic_pio_hwaddr *newrange);
 void logic_pio_unregister_range(struct logic_pio_hwaddr *range);
 resource_size_t logic_pio_to_hwaddr(unsigned long pio);
 unsigned long logic_pio_trans_cpuaddr(resource_size_t hw_addr);
+unsigned long logic_pio_trans_cpuaddr_size(const struct fwnode_handle *fwnode,
+					   resource_size_t hw_addr,
+					   resource_size_t size);
 
 #endif /* __LINUX_LOGIC_PIO_H */
diff --git a/include/linux/pci-acpi.h b/include/linux/pci-acpi.h
index c0c54baad..aca5c84da 100644
--- a/include/linux/pci-acpi.h
+++ b/include/linux/pci-acpi.h
@@ -72,6 +72,7 @@ struct acpi_pci_root_info {
 struct acpi_pci_root_ops {
 	struct pci_ops *pci_ops;
 	int (*init_info)(struct acpi_pci_root_info *info);
+	void (*remove_info)(struct acpi_pci_root_info *info);
 	void (*release_info)(struct acpi_pci_root_info *info);
 	int (*prepare_resources)(struct acpi_pci_root_info *info);
 };
diff --git a/include/linux/pci-ecam.h b/include/linux/pci-ecam.h
index 044f67ced..1929e6dc3 100644
--- a/include/linux/pci-ecam.h
+++ b/include/linux/pci-ecam.h
@@ -45,6 +45,7 @@ struct pci_ecam_ops {
 	unsigned int			bus_shift;
 	struct pci_ops			pci_ops;
 	int				(*init)(struct pci_config_window *);
+	void				(*remove)(struct pci_config_window *cfg);
 	int				(*enable_device)(struct pci_host_bridge *,
 							 struct pci_dev *);
 	void				(*disable_device)(struct pci_host_bridge *,
@@ -60,6 +61,7 @@ struct pci_config_window {
 	struct resource			res;
 	struct resource			busr;
 	unsigned int			bus_shift;
+	bool				invalid;
 	void				*priv;
 	const struct pci_ecam_ops	*ops;
 	union {
@@ -74,6 +76,7 @@ struct pci_config_window *pci_ecam_create(struct device *dev,
 		struct resource *cfgres, struct resource *busr,
 		const struct pci_ecam_ops *ops);
 void pci_ecam_free(struct pci_config_window *cfg);
+void pci_ecam_remove_resource(struct pci_config_window *cfg);
 
 /* map_bus when ->sysdata is an instance of pci_config_window */
 void __iomem *pci_ecam_map_bus(struct pci_bus *bus, unsigned int devfn,
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 0bd9ce010..fdab350fe 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -715,6 +715,7 @@ int pcibios_root_bridge_prepare(struct pci_host_bridge *bridge);
 struct pci_bus {
 	struct list_head node;		/* Node in list of buses */
 	struct pci_bus	*parent;	/* Parent bus this bridge is on */
+	struct pci_bus	*parent_ref;	/* Held parent ref for virtual buses */
 	struct list_head children;	/* List of child buses */
 	struct list_head devices;	/* List of devices on this bus */
 	struct pci_dev	*self;		/* Bridge device as seen by parent */
@@ -1265,6 +1266,7 @@ void pcibios_bus_to_resource(struct pci_bus *bus, struct resource *res,
 			     struct pci_bus_region *region);
 void pcibios_scan_specific_bus(int busn);
 struct pci_bus *pci_find_bus(int domain, int busnr);
+struct pci_bus *pci_get_bus(int domain, int busnr);
 void pci_bus_add_devices(const struct pci_bus *bus);
 struct pci_bus *pci_scan_bus(int bus, struct pci_ops *ops, void *sysdata);
 struct pci_bus *pci_create_root_bus(struct device *parent, int bus,
@@ -1362,6 +1364,22 @@ int pci_bus_write_config_word(struct pci_bus *bus, unsigned int devfn,
 int pci_bus_write_config_dword(struct pci_bus *bus, unsigned int devfn,
 			       int where, u32 val);
 
+/* Serialize with config-space users that bypass pci_bus_read/write_config() */
+extern raw_spinlock_t pci_lock;
+
+#ifdef CONFIG_PCI_LOCKLESS_CONFIG
+#define pci_config_access_lock_acquires
+#define pci_config_access_lock_releases
+#else
+#define pci_config_access_lock_acquires __acquires(&pci_lock)
+#define pci_config_access_lock_releases __releases(&pci_lock)
+#endif
+
+unsigned long pci_config_access_lock(void)
+	pci_config_access_lock_acquires;
+void pci_config_access_unlock(unsigned long flags)
+	pci_config_access_lock_releases;
+
 int pci_generic_config_read(struct pci_bus *bus, unsigned int devfn,
 			    int where, int size, u32 *val);
 int pci_generic_config_write(struct pci_bus *bus, unsigned int devfn,
diff --git a/kernel/resource.c b/kernel/resource.c
index 3c987791c..9716e8773 100644
--- a/kernel/resource.c
+++ b/kernel/resource.c
@@ -1063,7 +1063,8 @@ EXPORT_SYMBOL_NS_GPL(insert_resource_expand_to_fit, "CXL");
  * remove_resource - Remove a resource in the resource tree
  * @old: resource to remove
  *
- * Returns 0 on success, -EINVAL if the resource is not valid.
+ * Returns 0 on success, 0 if @old is not currently in the resource tree,
+ * or -EINVAL if the resource is not valid.
  *
  * This function removes a resource previously inserted by insert_resource()
  * or insert_resource_conflict(), and moves the children (if any) up to
@@ -1079,12 +1080,50 @@ int remove_resource(struct resource *old)
 	int retval;
 
 	write_lock(&resource_lock);
-	retval = __release_resource(old, false);
+	if (old->parent)
+		retval = __release_resource(old, false);
+	else
+		retval = 0;
 	write_unlock(&resource_lock);
 	return retval;
 }
 EXPORT_SYMBOL_GPL(remove_resource);
 
+/**
+ * resource_merge_adjacent - merge two adjacent resources
+ * @res: resource to merge into @next
+ * @next: adjacent resource following @res
+ *
+ * If @res and @next are adjacent, have the same parent, and @res has no
+ * children, remove @res and extend @next down to @res->start.  The check
+ * and update are done under resource_lock so a concurrent request cannot
+ * add a child to @res in between.
+ *
+ * Return: true if merged, false otherwise.
+ */
+bool resource_merge_adjacent(struct resource *res, struct resource *next)
+{
+	bool merged = false;
+
+	write_lock(&resource_lock);
+	if (res->end < next->start && res->end + 1 == next->start &&
+	    res->parent == next->parent && !res->child) {
+		if (res->parent) {
+			if (__release_resource(res, true))
+				goto out;
+		}
+		next->start = res->start;
+		res->flags = 0;
+		res->start = 0;
+		res->end = 0;
+		merged = true;
+	}
+out:
+	write_unlock(&resource_lock);
+	return merged;
+}
+EXPORT_SYMBOL_GPL(resource_merge_adjacent);
+
 static int __adjust_resource(struct resource *res, resource_size_t start,
 				resource_size_t size)
 {
diff --git a/lib/logic_pio.c b/lib/logic_pio.c
index e29496a38..acb6d4149 100644
--- a/lib/logic_pio.c
+++ b/lib/logic_pio.c
@@ -49,8 +49,22 @@ int logic_pio_register_range(struct logic_pio_hwaddr *new_range)
 	mutex_lock(&io_range_mutex);
 	list_for_each_entry(range, &io_range_list, list) {
 		if (range->fwnode == new_range->fwnode) {
-			/* range already there */
-			ret = -EEXIST;
+			/*
+			 * Re-registering the exact same range happens during
+			 * deferred probing.  An overlapping but different
+			 * range from the same host bridge is a firmware bug:
+			 * mapping it twice could overwrite the first window,
+			 * and a failed remap would unmap it again.
+			 */
+			if (range->flags == LOGIC_PIO_CPU_MMIO &&
+			    new_range->flags == LOGIC_PIO_CPU_MMIO &&
+			    start < range->hw_start + range->size &&
+			    end > range->hw_start &&
+			    (start != range->hw_start ||
+			     new_range->size != range->size))
+				ret = -EFAULT;
+			else
+				ret = -EEXIST;
 			goto end_register;
 		}
 		if (range->flags == LOGIC_PIO_CPU_MMIO &&
@@ -228,6 +242,53 @@ unsigned long logic_pio_trans_cpuaddr(resource_size_t addr)
 	return ~0UL;
 }
 
+/**
+ * logic_pio_trans_cpuaddr_size - translate a CPU MMIO range to logical PIO
+ * @fwnode: firmware node of the host bridge
+ * @addr: start CPU address
+ * @size: size of the range
+ *
+ * Like logic_pio_trans_cpuaddr(), but verify in the same RCU lookup that
+ * the whole requested range fits the LOGIC_PIO_CPU_MMIO range registered
+ * for @fwnode.  Looking only at the address can match another host
+ * bridge's range.
+ */
+unsigned long logic_pio_trans_cpuaddr_size(const struct fwnode_handle *fwnode,
+					   resource_size_t addr,
+					   resource_size_t size)
+{
+	struct logic_pio_hwaddr *range;
+	unsigned long cpuaddr;
+
+	if (!size)
+		return ~0UL;
+
+	rcu_read_lock();
+	list_for_each_entry_rcu(range, &io_range_list, list) {
+		resource_size_t offset;
+
+		if (range->fwnode != fwnode)
+			continue;
+		if (range->flags != LOGIC_PIO_CPU_MMIO)
+			break;
+		if (addr < range->hw_start)
+			break;
+		offset = addr - range->hw_start;
+		if (offset > range->size || size > range->size - offset)
+			break;
+
+		cpuaddr = range->io_start + offset;
+		rcu_read_unlock();
+		return cpuaddr;
+	}
+	rcu_read_unlock();
+
+	pr_err("range %pa+%pa not registered for node in io_range_list\n",
+	       &addr, &size);
+
+	return ~0UL;
+}
+
 #if defined(CONFIG_INDIRECT_PIO) && defined(PCI_IOBASE)
 #define BUILD_LOGIC_IO(bwl, type)					\
 type logic_in##bwl(unsigned long addr)					\
-- 
2.56.1

