Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637866;
	b=dD5hR7atiCEjzI/O8eAREn6Bkvf3GjaY8ifeKWgsHx7PBh2Tamcf5lZ/yS9Mp/9ZAmlJ
	 IAnOXpmPJwMgb/uAsod6hhnw+moWdBbRXLnWYZFmPcYRN5r+RjFDW0FoN1YgN02m2Ioaz
	 5M3nBruqhMTAMzy7VCIaVYMOzkjw4cptzG259Oqhf5tjSXf3lnrFuoN9YXLvwVC2WprOO
	 OXz5DAbyy57iBwGSCRXw2hhWBcWuJJrn0q8nQCsaGqwetUZM2iZ2hYvtnm7lPdebCF5u2
	 twsQxlzpcAgteVAdlzuu0m3sLv2NY03LZV54Y/s+psGr/sPlgHxZf2cxUHGGr+Z7FwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637866;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=O8j1qfpXg6ws9JKP+ftF+2/CQjDRnAmeVmgMKBuTKio=;
	b=ydtwgVQmTqSSHn4MQovDUP+8RmrosHKXBL3lsqZPppRCl8F/K3L/GiDleEid2Iq2ForH
	 kIg9zAIawMwPeP9FVeYiJqmI8kKM5kyeu53pQa6CkQeyHCewOG0YDsl9haUQq0uJuV0wp
	 c2t5SCSzK43VydU/lgWxYDqa3PTrb7DuDbVoSvaxKBO9Ag9bHk6utOY8KLnjKsjWSxwA8
	 t9n+FO49pmtZ2rjgvuqBmog/psZxtSdA6PMSmBki1ByiW+ZyUKU2AujiUAhGSVkqh/MQa
	 doz//JALVXWFN9RLAZq7rLB2uzVkiVLeZ6EFUg6mPHHEqxTHsn7yBu8h+5dHbPHl+tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=b4T2h88x;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3EC606A322;
	Mon,  7 Dec 2026 10:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C3EC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=b4T2h88x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=O8
	j1qfpXg6ws9JKP+ftF+2/CQjDRnAmeVmgMKBuTKio=; b=b4T2h88xLss1MRR6PO
	lTA83QDbF0gn6oOzhyTpNvswtk8qtMgSrxSosl5Ewy0J7CbFKiB21K4937DFTwwB
	1K2g1naXtT3GIl207h8eesdt4dJ31QV8DfAuVStzOS9PWDDDD9tVQVHJtbUALFcR
	Mqkz0jEKjYuSOtjzh+qzh2bRY=
Received: from SYPC (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDnN0OGhBZrs4YhKg--.23559S6;
	Mon, 07 Dec 2026 18:03:53 +0800 (CST)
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
Subject: [PATCH 4/5] x86/PCI: Warn when BARs overlap ECAM
Date: Mon,  7 Dec 2026 18:03:34 +0800
Message-ID: <20261207100335.1563974-5-hsyysy@163.com>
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
X-CM-TRANSID:PigvCgDnN0OGhBZrs4YhKg--.23559S6
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF1kCrW3ZFyDAFyUCFykZrb_yoWrAF4fpF
	Wakan8Kr4Yqr1fWanxJa409r4fua9YvFW3tw43G3s3Zw45Ary5XrW7tasIgr98XrWDZFyY
	qFZ8urWDGF4DAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UlJmUUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7gmj12sWhIkuzgAA3D

insert_resource() nests a resource that is completely contained in ECAM
under cfg->res and returns success, so checking the result of
insert_resource_conflict() misses the most interesting case: a BAR that
firmware programmed inside ECAM.  It also reports empty bridge windows
that merely contain ECAM.

Walk the PCI device list at late_initcall and report standard and ROM
BARs whose ranges overlap an ECAM region.  This runs after
pci_assign_unassigned_resources(), so it covers both firmware-assigned
and kernel-assigned BARs, and it does not dereference a resource after
insert_resource_conflict() has dropped resource_lock.

Snapshot the ECAM ranges under RCU and walk the devices without it:
ACPI host bridge hot-remove can delete a region and free it after an RCU
grace period, and walking the device list may sleep.  Derive the range
from address, start_bus and end_bus like the allocator does, so a stale
cfg->res.end or a cfg->res reset by release_child_resources() does not
change what is reported.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 90 ++++++++++++++++++++++++++++++++++
 1 file changed, 90 insertions(+)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index 4ce652f50..f4136b046 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -1082,6 +1082,96 @@ static bool pcibios_bar_overlaps(const struct resource *ecam)
 	return false;
 }
 
+static void __init pcibios_check_bar_overlaps(const struct resource *ecam)
+{
+	struct pci_dev *dev = NULL;
+	int i, last = PCI_ROM_RESOURCE;
+
+#ifdef CONFIG_PCI_IOV
+	last = PCI_IOV_RESOURCE_END;
+#endif
+
+	for_each_pci_dev(dev) {
+		/*
+		 * Check the standard BARs, the ROM BAR and the SR-IOV VF
+		 * BAR resources.  Bridge windows are not reported: they
+		 * legitimately cover ECAM, and a BAR is what aliases
+		 * configuration space accesses.
+		 */
+		for (i = 0; i <= last; i++) {
+			const struct resource *res = &dev->resource[i];
+
+			if (!(res->flags & IORESOURCE_MEM) ||
+			    res->end < res->start)
+				continue;
+			if ((res->flags & IORESOURCE_UNSET) && !res->parent)
+				continue;
+			if (!resource_overlaps(res, ecam))
+				continue;
+
+			pci_warn(dev, "resource %d %pR overlaps ECAM %pR; configuration space access may be corrupted\n",
+				 i, res, ecam);
+		}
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
+ * Snapshot the ECAM ranges under RCU and walk the device list without
+ * it, since ACPI host bridge hot-remove can delete a region and free it
+ * after an RCU grace period, and walking devices may sleep.  Use the
+ * same address/start_bus/end_bus range as the allocator: cfg->res can
+ * be stale or reset by a hotplug reallocation round.
+ */
+static int __init pcibios_check_ecam_overlaps(void)
+{
+	struct pci_mmcfg_region *cfg;
+	struct resource *ecam;
+	int n = 0, i = 0;
+	u64 start, end;
+
+	rcu_read_lock();
+	list_for_each_entry_rcu(cfg, &pci_mmcfg_list, list)
+		n++;
+	rcu_read_unlock();
+
+	if (!n)
+		return 0;
+
+	ecam = kcalloc(n, sizeof(*ecam), GFP_KERNEL);
+	if (!ecam)
+		return 0;
+
+	rcu_read_lock();
+	list_for_each_entry_rcu(cfg, &pci_mmcfg_list, list) {
+		if (i == n)
+			break;
+		if (!pcibios_ecam_range(cfg, &start, &end))
+			continue;
+		if ((u64)(resource_size_t)start != start ||
+		    (u64)(resource_size_t)end != end)
+			continue;
+		ecam[i].start = (resource_size_t)start;
+		ecam[i].end = (resource_size_t)end;
+		ecam[i].flags = IORESOURCE_MEM;
+		i++;
+	}
+	rcu_read_unlock();
+
+	for (n = 0; n < i; n++)
+		pcibios_check_bar_overlaps(&ecam[n]);
+
+	kfree(ecam);
+	return 0;
+}
+late_initcall(pcibios_check_ecam_overlaps);
+
 /* Add ECAM information for host bridges */
 int pci_mmconfig_insert(struct device *dev, u16 seg, u8 start, u8 end,
 			phys_addr_t addr)
-- 
2.56.1

