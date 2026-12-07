Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644117;
	b=RsRe241kpqbE5w9FjUVFvnamTgAkUw/HOAiCDn+nGKcMxsSwlLvJSMQ1PiiwjgFp0IRV
	 cEri34pQ3+vmwQkvJcKjPKZwi19s2yaFZqTM91iVHmzwECEGu6kEK1ORxQ1273p3bQpbd
	 ggvftH2em0ODe2LqNgDpoHZzOmCbnV3UgBnWm5yOpoHwh2QjcWM/me0UUvWdUG1kTZB2V
	 egMpOpy8E6lgDjqnsYOJgshCgBjMzje6dOrdAmOJQhu6xxyEsu1hSeFp2x866C9hhduoC
	 pXuiNRWcTWIn1uJPx3CGDbGAn3xrINHzmnVXkMfRSsllxIZj88xZH6H4j1AnfEJ/4XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644117;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=c1ILTsC/pkNNediG0Jw6kwp9w6iv2q28b/hkvZhbxZ8=;
	b=LCfShaooDZR0gkmkdu+uekW08wpvYPGIYzG2P2S3G/6OmSUV9poyi6ldUITdx6rCvcTe
	 LZCW+UiGTflgC6WV1CDaITGXVROgGmU9M4N3sF/NofWMNStbae7v6Rtl1LTAZ0Kf8e7NS
	 eDqH+3wZwOz/PIM713ySIFex/1x9nkDGknZn4nksMN063K1pYw9BcVJHz6tKQwhFPrE/2
	 /KJHKqANA3rKRxDs8bBUpoArHtkcDHQfGPrw+3L9EiKtax5C11w0MHOix0g38tUwGCf7x
	 1sXEtdBYAN34G4LVkIcw8peIlZeaOYor1fELUAe8ZEh04SzfgA2AHHWk/CrjtDz+Hqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=UgYnci6P;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B3F606A336;
	Mon,  7 Dec 2026 11:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B3F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=UgYnci6P
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=c1ILTsC/pkNNediG0Jw6kwp9w6iv2q28b/hkvZhbxZ8=;
	b=UgYnci6PzFOD3SlMl0eN4Ir/bgC1bT2bEzpmRAe12tY1yvJtHcNiR2FlxBE1Q1J1CsHw/WtHo
	yyLFyzUZ3U6cd/cDnsCUIYJyrZGf8nUYOicVf9WEj4STY9qMozLkgPF72pWTVfiNDZkH9zTLMS6
	tABpxgxd2C7kpOIEqPUqqjM=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jjgLY02qDz1K9VW;
	Mon,  7 Dec 2026 19:47:01 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
	by mail.maildlp.com (Postfix) with ESMTPS id C2D6940563;
	Mon,  7 Dec 2026 19:48:27 +0800 (CST)
Received: from localhost.localdomain (10.50.163.32) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 19:48:27 +0800
From: Chengwen Feng <fengchengwen@huawei.com>
To: <alex@shazbot.org>, <jgg@ziepe.ca>, <helgaas@kernel.org>
CC: <wathsala.vithanage@arm.com>, <wei.huang2@amd.com>, <zhipingz@meta.com>,
	<wangzhou1@hisilicon.com>, <wangyushan12@huawei.com>,
	<liuyonglong@huawei.com>, <kvm@vger.kernel.org>, <linux-pci@vger.kernel.org>
Subject: [PATCH v23 08/14] PCI/TPH: Add pcie_tph_dsm_supported() helper to detect device TPH ST _DSM
Date: Mon, 7 Dec 2026 19:48:12 +0800
Message-ID: <20261207114818.44003-9-fengchengwen@huawei.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261207114818.44003-1-fengchengwen@huawei.com>
References: <20261207114818.44003-1-fengchengwen@huawei.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemo500009.china.huawei.com (7.202.194.199)

Add new helper pcie_tph_dsm_supported() to check whether the root port
of a given PCI device exposes the TPH ST ACPI _DSM method.

Wrap all ACPI logic under CONFIG_ACPI guard, return false directly
when ACPI is disabled.

This helper is prepared for follow-up VFIO TPH virtualization patches
to uniformly judge platform CPU TPH resolving support.

Signed-off-by: Chengwen Feng <fengchengwen@huawei.com>
---
 drivers/pci/tph.c       | 28 ++++++++++++++++++++++++++++
 include/linux/pci-tph.h |  3 +++
 2 files changed, 31 insertions(+)

diff --git a/drivers/pci/tph.c b/drivers/pci/tph.c
index da5459a50478..5bb2333ab7ee 100644
--- a/drivers/pci/tph.c
+++ b/drivers/pci/tph.c
@@ -591,3 +591,31 @@ void pci_tph_init(struct pci_dev *pdev)
 	save_size = sizeof(u32) + num_entries * sizeof(u16);
 	pci_add_ext_cap_save_buffer(pdev, PCI_EXT_CAP_ID_TPH, save_size);
 }
+
+/**
+ * pcie_tph_dsm_supported - Check if root port exposes TPH ST _DSM
+ * @pdev: target PCI device
+ *
+ * Return: true if root port of @pdev provides TPH ST DSM function,
+ *	   false otherwise (ACPI disabled or DSM missing).
+ */
+bool pcie_tph_dsm_supported(struct pci_dev *pdev)
+{
+#ifdef CONFIG_ACPI
+	struct pci_dev *rp = pcie_find_root_port(pdev);
+	acpi_handle handle;
+
+	if (!rp || !rp->bus || !rp->bus->bridge)
+		return false;
+
+	handle = ACPI_HANDLE(rp->bus->bridge);
+	if (!handle)
+		return false;
+
+	return acpi_check_dsm(handle, &pci_acpi_dsm_guid, 7,
+			      BIT(TPH_ST_DSM_FUNC_INDEX));
+#else
+	return false;
+#endif
+}
+EXPORT_SYMBOL(pcie_tph_dsm_supported);
diff --git a/include/linux/pci-tph.h b/include/linux/pci-tph.h
index 703876d35ebe..ace65be00bc8 100644
--- a/include/linux/pci-tph.h
+++ b/include/linux/pci-tph.h
@@ -54,6 +54,7 @@ int pcie_enable_tph_ext(struct pci_dev *pdev, u8 mode, u8 req_type);
 int pcie_enable_tph(struct pci_dev *pdev, u8 mode);
 u16 pcie_tph_get_st_table_size(struct pci_dev *pdev);
 u32 pcie_tph_get_st_table_loc(struct pci_dev *pdev);
+bool pcie_tph_dsm_supported(struct pci_dev *pdev);
 #else
 static inline bool pcie_std_tph_supported(struct pci_dev *pdev)
 { return false; }
@@ -85,6 +86,8 @@ static inline u16 pcie_tph_get_st_table_size(struct pci_dev *pdev)
 { return 0; }
 static inline u32 pcie_tph_get_st_table_loc(struct pci_dev *pdev)
 { return PCI_TPH_LOC_NONE; }
+static inline bool pcie_tph_dsm_supported(struct pci_dev *pdev)
+{ return false; }
 #endif
 
 #endif /* LINUX_PCI_TPH_H */
-- 
2.17.1

