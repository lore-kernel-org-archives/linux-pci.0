Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644111;
	b=QghG3SgO9PUKnvs6gAQb/a3mRPzS40dE9TBKDCnkw0Bg2DPv/omspMSB6FIv0SZVj3UX
	 9jGEq4syjg/H4p1TNTbEJ4dgANs2vIkUZgDdXatiMKJXAUbF8emGs9fmmXt7PG85MwZjO
	 lI8lNounA6Jc2bpvzNGG3JU8SF/ZL3IRPIx7tO4oDx1qJCfTN7C5/dU9j2RKw+JJKjbiq
	 YKEjM6MMJE5OFaiSmadGVbKH90B3dZsVBdkQyYFuUtEElJmBRG77XQhbkQr1L5cK0PIPq
	 V9XFMFLPj3dS7wXnGTNPcu9HO5TGpid3TprZcrK3SNWyF8iRLZ+opdhfxjiQmOrk9mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644111;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=ZMpeQi8kIACyDPkay/l4gZmzaeJZr/rC7vh5fAlnBBs=;
	b=3XZ+BDtoE4BnFmeX/hYoVvZTffwxqpHtVbLidmc846sMOKbmk0fehfnYhDNWimrrINUS
	 20H8a8TgJ6XUN0xFjwk381DeHhBCGCWcSQIuJdej2wL5BHR3UWBduYUIEnMLWf0b9qD8a
	 vAL5RVSFSiAzUUjQRBUFnur+XWO7SDtwtIUqsvOfHaL2qZSUK/zn93yOiLQ+q1cZSLiao
	 Vk/NxnLlnrkyxoHXb0ydbRSObEgghELOo9vMBdDIBrXMDXDyAUyBtxHvJfvfHnbiLcKj+
	 LYzmskLl66TbVXgractNCCLyvEw+Rj8Ow3hvf9QTQigbGpz4x8YuEQR0udW1QIMgV5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Lnbb2ero;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F85E606A332;
	Mon,  7 Dec 2026 11:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F85E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Lnbb2ero
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ZMpeQi8kIACyDPkay/l4gZmzaeJZr/rC7vh5fAlnBBs=;
	b=Lnbb2eroHFw97xRS0LaHXHi+9bzU44eNnLvrHopQD4kfH4m9F45NXBireQobUnzrm5eIwr45O
	TIadj5RcGK9ldsU4h5zqr7BJHFoX5w3pXAQo55aJsA8G8d3Su/c30LSuiB/WywtnvYM/QB/pcbG
	X16mFodDKAGWH+i+uxHlrmc=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jjgLQ6G1tzLlTG;
	Mon,  7 Dec 2026 19:46:54 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
	by mail.maildlp.com (Postfix) with ESMTPS id 3046240578;
	Mon,  7 Dec 2026 19:48:28 +0800 (CST)
Received: from localhost.localdomain (10.50.163.32) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 19:48:27 +0800
From: Chengwen Feng <fengchengwen@huawei.com>
To: <alex@shazbot.org>, <jgg@ziepe.ca>, <helgaas@kernel.org>
CC: <wathsala.vithanage@arm.com>, <wei.huang2@amd.com>, <zhipingz@meta.com>,
	<wangzhou1@hisilicon.com>, <wangyushan12@huawei.com>,
	<liuyonglong@huawei.com>, <kvm@vger.kernel.org>, <linux-pci@vger.kernel.org>
Subject: [PATCH v23 09/14] PCI/TPH: Add pcie_tph_get_enabled_mode() helper
Date: Mon, 7 Dec 2026 19:48:13 +0800
Message-ID: <20261207114818.44003-10-fengchengwen@huawei.com>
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

Add pcie_tph_get_enabled_mode() to query the active Steering Tag (ST)
mode when TPH is enabled on a PCI device, returning the enabled mode
(e.g., PCI_TPH_ST_NS_MODE or PCI_TPH_ST_IV_MODE) or -ENXIO if TPH is
disabled. Provide a fallback stub returning -ENXIO when
CONFIG_PCIE_TPH is disabled.

This allows callers such as VFIO to safely verify whether TPH is
enabled in an architected ST mode without directly accessing fields
guarded by CONFIG_PCIE_TPH.

Signed-off-by: Chengwen Feng <fengchengwen@huawei.com>
---
 include/linux/pci-tph.h | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/include/linux/pci-tph.h b/include/linux/pci-tph.h
index ace65be00bc8..823f95ce8442 100644
--- a/include/linux/pci-tph.h
+++ b/include/linux/pci-tph.h
@@ -41,6 +41,18 @@ static inline bool pcie_ext_tph_supported(struct pci_dev *pdev)
 	return pdev->tph_max_type == PCI_TPH_REQ_EXT_TPH;
 }
 
+/**
+ * pcie_tph_get_enabled_mode - get the current enabled TPH ST mode
+ * @pdev: PCI device
+ *
+ * Return: the enabled ST mode (e.g., PCI_TPH_ST_NS_MODE or
+ * PCI_TPH_ST_IV_MODE) if TPH is enabled, or negative errno if disabled
+ */
+static inline int pcie_tph_get_enabled_mode(struct pci_dev *pdev)
+{
+	return pdev->tph_enabled ? pdev->tph_mode : -ENXIO;
+}
+
 int pcie_tph_set_st_entry(struct pci_dev *pdev,
 			  unsigned int index, u16 tag);
 int pcie_tph_set_st_entries(struct pci_dev *pdev, unsigned int start,
@@ -60,6 +72,8 @@ static inline bool pcie_std_tph_supported(struct pci_dev *pdev)
 { return false; }
 static inline bool pcie_ext_tph_supported(struct pci_dev *pdev)
 { return false; }
+static inline int pcie_tph_get_enabled_mode(struct pci_dev *pdev)
+{ return -ENXIO; }
 static inline int pcie_tph_set_st_entry(struct pci_dev *pdev,
 					unsigned int index, u16 tag)
 { return -EINVAL; }
-- 
2.17.1

