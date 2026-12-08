Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744059;
	b=xRYcLW/2kXmIb7Z22Kc0lqRwHOPpXHDLRujKHg9HQqV/qyrsK9PFbs8S4u2F6GvnRz6e
	 rzMRTiHTEUZKJR0N/QrYSc9UIBqoyGBDX48UkwbqEebmkR6CJrPwuRNJphvHres9crnJO
	 yRM+rEw+Kz8VflCh3caHFfJDw9g7Xd+GXHeTZteAgHM13iRVl5dlazSbKmFPMokafBhca
	 AWXC94L2B525PAA+SAQsMYj5Lw1HPvNNaLPgcCJxV2OZ/fq15LIrPAaH8WRJ8CkzRYlJO
	 7jtcCpSpVzYWOxZhC8vXPq+e26DNRcIlwPmdYaiemT2HAP+YYLTg6uQ+d9Rqfnacp+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744059;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=0O6UbJPog9jUI4OoUdHCH5OdMyq6SwvyD+/dz5iEzMw=;
	b=Tf7Az7NC57pRzAOzJKxhkrxuY4dlR7l+6dJ2OuUFUZ6idwQ/PmXL98vBEJICgLJpDHof
	 W8s+YeGitYw0SVP1iee8fVHgHFwGeDZpQP9IgIzKFkdVK429MWZ+uDZApuyXKX79pEaFc
	 US3SOX6gv67ljw5qzyBMyQUb/2iu+HTgPwdcELrQTxxF9CkQ47z4Ny4NsQikpv2sxFxt3
	 nZWPn4UDrlTO37H794+KOqbZQSrjwSTaraaoSBfRR4yXl7yqh2ipT7HoM8cYSG0NQ8q4p
	 BeZqNNI5xabiGLuuCEwvj/qfmf8CeXnBKgwm2CrgPeqa64LJg3CV5S7le8tVnUW5Tdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HUTGDYuh;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD7BC606A6BE;
	Tue,  8 Dec 2026 15:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD7BC606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HUTGDYuh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=0O
	6UbJPog9jUI4OoUdHCH5OdMyq6SwvyD+/dz5iEzMw=; b=HUTGDYuho/wO5bP9Jg
	hPldhvx6G0ntJC6c4sJe3jzQklP//T8Oyoqfv74qalOrEUBVbfdB1sALmX8c4cDO
	QLi42KmZkRTnrvvgl8ZFZwSnFNl+MhVNUPbedgFam1DSay6oD1CtNtoj9Ayc7iwm
	69l3VJhdkjTHQePt4HFYip34I=
Received: from SYPC (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC3D0NMIxhrWJcdKw--.55975S10;
	Tue, 08 Dec 2026 23:33:37 +0800 (CST)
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
Subject: [PATCH v4 08/13] x86/PCI: Warn when BARs overlap ECAM
Date: Tue,  8 Dec 2026 23:33:05 +0800
Message-ID: <20261208153307.3326815-9-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208153307.3326815-1-hsyysy@163.com>
References: <20261208153307.3326815-1-hsyysy@163.com>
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
X-CM-TRANSID:PigvCgC3D0NMIxhrWJcdKw--.55975S10
X-Coremail-Antispam: 1Uf129KBjvJXoW3XF1Dtw1Utr4xZr1xZrW5Jrb_yoW7KrykpF
	y3Cay5Krs5Wr1Sgrs3J3W8Zrs5uw4v9FW3Jry3Gwn3Zay3A347Xr13tFyUAr98WrZFvF90
	qF4qkrW5WFWDAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UlJPiUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hK98WsYI1IUPwAA3Z

insert_resource() nests a resource that is completely contained in ECAM
under cfg->res and returns success, so checking the result of
insert_resource_conflict() misses the most interesting case: a BAR that
firmware programmed inside ECAM.  It also reports empty bridge windows
that merely contain ECAM.

Walk the PCI device list at late_initcall and report standard, ROM and
SR-IOV VF BARs whose ranges overlap an ECAM region.  A single device
walk compares each BAR against all snapshotted ECAM ranges, and uses
pci_resource_n()/pci_resource_name() for the resource and its name.

Try to take pci_rescan_remove_lock() before pci_mmcfg_lock(), matching
host bridge removal, and keep it through the walk so hotplug cannot
reassign the range between the snapshot and the walk.  Skip the lock and
the walk entirely when MMCONFIG is not in use, and skip the diagnostic
if the rescan lock is busy: this is best-effort and must not stall boot
behind a slow driver bind.  Use device_trylock() for the same reason.

Clear IORESOURCE_UNSET in a copy before printing, so %pR includes the
conflicting range.  Clamp an ECAM range that straddles 4GB on 32-bit
instead of dropping it entirely.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 114 +++++++++++++++++++++++++++++++++
 drivers/pci/probe.c            |   6 ++
 include/linux/pci.h            |   1 +
 3 files changed, 121 insertions(+)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index acd2e4849..6e1e7b5c2 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -1143,6 +1143,120 @@ static bool pcibios_bar_overlaps(const struct resource *ecam)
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
+	/*
+	 * Taking pci_rescan_remove_lock() would block PID 1 behind a slow
+	 * async probe even on systems that never use MMCONFIG.  This is a
+	 * best-effort diagnostic, so skip it if the lock is busy.
+	 */
+	if (!(pci_probe & PCI_PROBE_MMCONF) || pci_mmcfg_arch_init_failed)
+		return 0;
+
+	if (!pci_trylock_rescan_remove())
+		return 0;
+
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
 static int __pci_mmconfig_insert(struct device *dev, u16 seg, u8 start, u8 end,
 				 phys_addr_t addr)
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 89a7c52ac..a7670e5b5 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -3525,6 +3525,12 @@ void pci_lock_rescan_remove(void)
 }
 EXPORT_SYMBOL_GPL(pci_lock_rescan_remove);
 
+int pci_trylock_rescan_remove(void)
+{
+	return mutex_trylock(&pci_rescan_remove_lock);
+}
+EXPORT_SYMBOL_GPL(pci_trylock_rescan_remove);
+
 void pci_unlock_rescan_remove(void)
 {
 	mutex_unlock(&pci_rescan_remove_lock);
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 09546ac36..0bd9ce010 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1581,6 +1581,7 @@ void set_pcie_hotplug_bridge(struct pci_dev *pdev);
 /* Functions for PCI Hotplug drivers to use */
 unsigned int pci_rescan_bus(struct pci_bus *bus);
 void pci_lock_rescan_remove(void);
+int pci_trylock_rescan_remove(void);
 void pci_unlock_rescan_remove(void);
 
 /* Vital Product Data routines */
-- 
2.56.1

