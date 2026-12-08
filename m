Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701917;
	b=lWC/xccDOrBEiSYrp9rosFRCrh30WDKG/gTaGw4+rHoibXzVsXWNLhvjbP6heOH5g61B
	 n380wJdrsbgzT7TEzeOu6T8CKYLian3P02GboVqm0WSRWHEJ4JhXww/3X64FcSknjbF39
	 bNaVm3YJUh1OBmkYoWm0M1p6qFK8bvUsiBzRIqsEQI03VZT46BnueQnZxfZmtXyrpe+gt
	 P1yf9DW3P30uJST6zBIWrQgDFBjTNE8SSWoPGwwN/ov1IIKHTjtXVmTEreMDLz4J1NEv7
	 kt7nazMQlmCx7GvWgbNbvnLVyx7A6Vlex+E3vQ/Ooy6yvRXoUA1mXg8N4VVAMktysRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701917;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=VuWXF1cv4GKxeFhaMlZdCdobL1S/QG9otgU1quJrrxw=;
	b=q8Hd9am6gjbYokoDHpjEbQ+BjLhzX+J87IipxB6x7BecJdDS/fyOg0NEMH4JrYxn/mHf
	 XeO3uw8KbtUUlWiG5mpuU4Qvg5reRJvteKs4E+E2VeYOcTTg7qX+O8eU33HdCilSM8p45
	 s5UzSrKrAGw1JW7Ld69UdfbZB8GPJkpciP5NUKqgSVrhNDi+WvSCTT0BdN5oLEr1MpSF/
	 O1NXkDmAcIG0fVQFnB5sBvguMXU31KTDSW0OJNrXha6Z2B5yqG4703Dc9iX0YU4t/IxYD
	 1xyTP/hyxjI5bfBr/N/F/BgWbp58l5WKmKGJlKzOBspkOkCtzaSm35XJ/OF7GVFtjuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q8aDo0mv;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0364E606A691;
	Tue,  8 Dec 2026 03:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0364E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q8aDo0mv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Vu
	WXF1cv4GKxeFhaMlZdCdobL1S/QG9otgU1quJrrxw=; b=Q8aDo0mvuy5Pw13Vt1
	lfNmJp2C+reTpGgV7ONPHbrSln5GI/6+uZiWz6f77jvYsX+OTtvWuLdScdFUgezc
	c0cNQ1L0jf4WTlzxVpXKIgB62PVuElkzDJwXBYfIgRZkmfebDaJBN7Xoy5eotjIw
	gxfX3pvXli42Zf7w4qYeLbAFg=
Received: from SYPC (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCnB4WzfhdrgbdVKg--.34383S10;
	Tue, 08 Dec 2026 11:51:21 +0800 (CST)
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
Subject: [PATCH v3 08/13] x86/PCI: Warn when BARs overlap ECAM
Date: Tue,  8 Dec 2026 11:50:49 +0800
Message-ID: <20261208035054.2801415-9-hsyysy@163.com>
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
X-CM-TRANSID:PygvCgCnB4WzfhdrgbdVKg--.34383S10
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF1kCrWrJrW8Gr13CrWkCrg_yoWrZF1kpF
	ya9a98Krs5Wr1fWFsxJ3W8Ar4ru3WvvFW5Jry3G3Za9ay5A34UXr17ta4UGr15WrZrZFy5
	KFZ09rW8WFWDAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UlfO7UUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7RluomsXfrnNdAAA36

insert_resource() nests a resource that is completely contained in ECAM
under cfg->res and returns success, so checking the result of
insert_resource_conflict() misses the most interesting case: a BAR that
firmware programmed inside ECAM.  It also reports empty bridge windows
that merely contain ECAM.

Walk the PCI device list at late_initcall and report standard, ROM and
SR-IOV VF BARs whose ranges overlap an ECAM region.  A single device
walk compares each BAR against all snapshotted ECAM ranges, and uses
pci_resource_n()/pci_resource_name() for the resource and its name.

Take pci_rescan_remove_lock() before pci_mmcfg_lock(), matching host
bridge removal, and keep it through the walk so hotplug cannot reassign
the range between the snapshot and the walk.  Use device_trylock() so a
slow asynchronous probe does not stall boot.

Clear IORESOURCE_UNSET in a copy before printing, so %pR includes the
conflicting range.  Clamp an ECAM range that straddles 4GB on 32-bit
instead of dropping it entirely.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 104 +++++++++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index c76564a06..8a8b1509c 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -1061,6 +1061,110 @@ static bool pcibios_bar_overlaps(const struct resource *ecam)
 	return false;
 }
 
+static void __init pcibios_check_bar_overlaps(const struct resource *ecam,
+					      int n)
+{
+	struct pci_dev *dev = NULL;
+	int i, j;
+
+	for_each_pci_dev(dev) {
+		/*
+		 * Skip a device that is being probed or resized.  This is
+		 * a best-effort diagnostic; blocking PID 1 on a slow async
+		 * probe is worse than missing a warning.
+		 */
+		if (!device_trylock(&dev->dev))
+			continue;
+
+		for (i = 0; i < PCI_BRIDGE_RESOURCES; i++) {
+			const struct resource *res = pci_resource_n(dev, i);
+			struct resource display;
+
+			if (!pcibios_bar_valid(res))
+				continue;
+
+			/*
+			 * %pR prints only the size for IORESOURCE_UNSET;
+			 * clear it in a copy so the warning includes the
+			 * conflicting range.
+			 */
+			display = *res;
+			display.flags &= ~IORESOURCE_UNSET;
+
+			for (j = 0; j < n; j++) {
+				if (!resource_overlaps(res, &ecam[j]))
+					continue;
+
+				pci_warn(dev, "%s %pR overlaps ECAM %pR; configuration space access may be corrupted\n",
+					 pci_resource_name(dev, i), &display,
+					 &ecam[j]);
+			}
+		}
+		device_unlock(&dev->dev);
+	}
+}
+
+/*
+ * Report BARs that ended up inside ECAM.  insert_resource() nests a
+ * resource that is completely contained in ECAM under cfg->res and
+ * returns success, so looking at the insertion result alone misses the
+ * most interesting case.  Walk the device list instead and report the
+ * actual BARs; this also avoids reporting empty bridge windows that
+ * merely contain ECAM.
+ *
+ * Take pci_rescan_remove_lock() before pci_mmcfg_lock() (the order used
+ * by host bridge removal), keep it through the device walk so hotplug
+ * cannot reassign the range between snapshot and walk, and skip devices
+ * whose device_lock is busy instead of blocking boot on an async probe.
+ */
+static int __init pcibios_check_ecam_overlaps(void)
+{
+	struct pci_mmcfg_region *cfg;
+	struct resource *ecam;
+	int n = 0, i = 0;
+	u64 start, end;
+
+	pci_lock_rescan_remove();
+	mutex_lock(&pci_mmcfg_lock);
+	list_for_each_entry(cfg, &pci_mmcfg_list, list)
+		n++;
+
+	if (!n)
+		goto out;
+
+	ecam = kcalloc(n, sizeof(*ecam), GFP_KERNEL);
+	if (!ecam)
+		goto out;
+
+	list_for_each_entry(cfg, &pci_mmcfg_list, list) {
+		if (!pcibios_ecam_range(cfg, &start, &end))
+			continue;
+		if (start > (u64)(resource_size_t)-1)
+			continue;
+		if (end > (u64)(resource_size_t)-1)
+			end = (resource_size_t)-1;
+
+		ecam[i].start = (resource_size_t)start;
+		ecam[i].end = (resource_size_t)end;
+		ecam[i].flags = IORESOURCE_MEM;
+		i++;
+	}
+	mutex_unlock(&pci_mmcfg_lock);
+
+	if (i)
+		pcibios_check_bar_overlaps(ecam, i);
+
+	kfree(ecam);
+	pci_unlock_rescan_remove();
+	return 0;
+
+out:
+	mutex_unlock(&pci_mmcfg_lock);
+	pci_unlock_rescan_remove();
+	return 0;
+}
+late_initcall(pcibios_check_ecam_overlaps);
+
 /* Add ECAM information for host bridges */
 int pci_mmconfig_insert(struct device *dev, u16 seg, u8 start, u8 end,
 			phys_addr_t addr)
-- 
2.56.1

