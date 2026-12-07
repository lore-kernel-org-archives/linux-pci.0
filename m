Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644563;
	b=K8eu0F9GPaCaZbKJbFATWBUecG/5Bsx+Vz66YqIIXCi4VuONb3hHbqeFvAienXPW04e9
	 7PH1UiH1aM2kBbqwx51pdlB3XGRHlD5fX31ZF9M/1o8IqNlEqhsN+r9L1iaXhDCkvl3eD
	 0b1Mf59DJIglBcreW/wvewXeymnuPGQ1kXpU3nA1RMm7shHa57oSzEvUsCYE0PF1xhUsF
	 4PmX1J82MW5BjK76Nwud4cqRKXJbg7s1WrY4slJDVZyL+OamJN2+ViJy/mBIu0I2+MKxf
	 IWgOU43uE/AjbRXwbT1wNwG7uZwKd/XoiSmZu1yxV5283w5FdkEZLIIHzmLeRfTiE5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644563;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=y7/JOhMBkpeB1qsdTck8E34AVJfBdyMPfIbYkwAAr8c=;
	b=Iznpiw4rNLfdgyFh0PJiDSmEp9v35FCxFoYeBZodDkNG89BuZEzTjo3GrHV02znpzE1x
	 uI6Vgmz8GZ/fVsRPNvgpEfqX08VSLsHzhiKh00ZdPRcvvKOVreeoW4oMoj73iUfKgaPBL
	 mQWQhS2FBN51eUIHctDc3ly2TIhN4G993EYH8/mPynlzpXsrqTlTBXyXwhoZE7TE7CJUN
	 WEpQSeIjDhUJO9rhSj0g/dl2A+FTtNQQE4mEqO8Tw51p744IyI4VIt53yNxeQCYAhQ/l4
	 vHwd7q3MZNjCNXUNyQxXUdsbI7cW/FMMCNBTJco0AqvGhN2HXn4jd2OpkJLHHWMKIMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fgn1vHOS;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E05606A326;
	Mon,  7 Dec 2026 11:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0E05606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fgn1vHOS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=y7
	/JOhMBkpeB1qsdTck8E34AVJfBdyMPfIbYkwAAr8c=; b=fgn1vHOSGy9I5xkm2w
	ogImqkNbXLPgKPybGAO21ITzp4khhobs4417I2Y4TDZHso/JrcreoO2bjRuG0i0X
	xgYUTZYtL7gCq0R91JTGUrcrDeCid143Zm7lefePqLrQ+xvcjfOjCueFiChZdlq5
	hco0PYsZSo2HiqX3JhYcWF+NI=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD354aonhZrDhbdNA--.39806S7;
	Mon, 07 Dec 2026 19:55:25 +0800 (CST)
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
Subject: [PATCH v2 5/8] x86/PCI: Warn when BARs overlap ECAM
Date: Mon,  7 Dec 2026 19:55:01 +0800
Message-ID: <20261207115504.1682865-6-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207115504.1682865-1-hsyysy@163.com>
References: <20261207115504.1682865-1-hsyysy@163.com>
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
X-CM-TRANSID:_____wD354aonhZrDhbdNA--.39806S7
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF1kCrW7tw47Zw47KFyrXrb_yoWrZFy7pF
	ySkan8Kr45Xr1fWrsxJ3W8Zrs5uayv9FW5Jw13Gwn3ZwsxAry7Xr1Uta4jgry3XrWqqFyY
	qFZ0vrWUGF4DAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UlLvNUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7g4zZ2sWnq7LTwAA39

insert_resource() nests a resource that is completely contained in ECAM
under cfg->res and returns success, so checking the result of
insert_resource_conflict() misses the most interesting case: a BAR that
firmware programmed inside ECAM.  It also reports empty bridge windows
that merely contain ECAM.

Walk the PCI device list at late_initcall and report standard, ROM and
SR-IOV VF BARs whose ranges overlap an ECAM region.  A single device
walk compares each BAR against all snapshotted ECAM ranges.

Treat a BAR that is already linked as valid even if PCI core has not
cleared IORESOURCE_UNSET yet, and keep an unlinked fixed BAR that
pci_claim_resource() failed to claim.  Skip unlinked zero-based, unset,
or disabled resources.  Read dev->resource[] under
pci_rescan_remove_lock() and device_lock(), so PCIe hotplug reallocation
and sysfs BAR resize cannot expose a transient range.

Snapshot the ECAM ranges under pci_mmcfg_lock, so a concurrent host
bridge hot-add cannot push an existing region out of the array.  Derive
the range from address, start_bus and end_bus like the allocator does,
so a stale cfg->res.end or a cfg->res reset by
release_child_resources() does not change what is reported.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 93 ++++++++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index 115a1e5ca..c693ccb9b 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -1028,6 +1028,99 @@ static bool pcibios_bar_overlaps(const struct resource *ecam)
 	return false;
 }
 
+static void __init pcibios_check_bar_overlaps(const struct resource *ecam,
+					      int n)
+{
+	struct pci_dev *dev = NULL;
+	int i, j;
+
+	/*
+	 * PCIe hotplug reallocates resources under pci_rescan_remove_lock
+	 * without taking device_lock() for every BAR write.
+	 */
+	pci_lock_rescan_remove();
+	for_each_pci_dev(dev) {
+		device_lock(&dev->dev);
+		/*
+		 * Check the standard BARs, the ROM BAR and the SR-IOV VF
+		 * BAR resources.  Bridge windows are not reported: they
+		 * legitimately cover ECAM, and a BAR is what aliases
+		 * configuration space accesses.
+		 */
+		for (i = 0; i < PCI_BRIDGE_RESOURCES; i++) {
+			const struct resource *res = &dev->resource[i];
+
+			if (!pcibios_bar_valid(res))
+				continue;
+
+			for (j = 0; j < n; j++) {
+				if (!resource_overlaps(res, &ecam[j]))
+					continue;
+
+				pci_warn(dev, "resource %d %pR overlaps ECAM %pR; configuration space access may be corrupted\n",
+					 i, res, &ecam[j]);
+			}
+		}
+		device_unlock(&dev->dev);
+	}
+	pci_unlock_rescan_remove();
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
+ * Snapshot the ECAM ranges while holding pci_mmcfg_lock, then walk the
+ * devices under device_lock.  Use the same address/start_bus/end_bus
+ * range as the allocator: cfg->res can be stale or reset by a hotplug
+ * reallocation round.
+ */
+static int __init pcibios_check_ecam_overlaps(void)
+{
+	struct pci_mmcfg_region *cfg;
+	struct resource *ecam;
+	int n = 0, i = 0;
+	u64 start, end;
+
+	mutex_lock(&pci_mmcfg_lock);
+	list_for_each_entry(cfg, &pci_mmcfg_list, list)
+		n++;
+	if (!n) {
+		mutex_unlock(&pci_mmcfg_lock);
+		return 0;
+	}
+
+	ecam = kcalloc(n, sizeof(*ecam), GFP_KERNEL);
+	if (!ecam) {
+		mutex_unlock(&pci_mmcfg_lock);
+		return 0;
+	}
+
+	list_for_each_entry(cfg, &pci_mmcfg_list, list) {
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
+	mutex_unlock(&pci_mmcfg_lock);
+
+	if (i)
+		pcibios_check_bar_overlaps(ecam, i);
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

