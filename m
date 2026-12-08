Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744057;
	b=rpGCT3lDTW6ocqSj5tzaIU+jC4EB3g54dfc0jK3sFhdRxhUzvuZ1AQfY2o05i4f0NE9Y
	 Ubvsap1sSurjlLZo/nGIS9c8uAF3KrEEc1zJurNFlVoHOaD+mEU0eftRiGtU5Iqa0RJbl
	 OfNSg5mM9cXtXdpMy75RPe2xQBN7R03f/rb1Mo+PeVQnOhp6q0bHeQSP8t8d/ZHuUyHnX
	 KxubT5xS15mL/JjxZLFhJDzEO15y+ilGvSVYnDUceSsCDNkOrkBLY8oNeZvnJPkYOtc6i
	 yCL/GDa/REvgz133PAKyEMKQ1IaoVgXd5mea7aGJJTZ3yT7IJ5H/6GXxn/zvPuSlyxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744057;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=kF+iDI191T/LR3JNa9uVtvu5FSZZ+yRQR1g8uHCsX1I=;
	b=v/9CmEcu2Ce5TalWQN5lBxWegVt18tSvnZkQjq1n7x6YigbqojVQYt/4FrFvGMAytMgF
	 8hoicQdtOrM0B9RwXU0Gb3cLFc36UQza1reKj38PyFyh9/upyqSBNCuFmfH6susYKlsC7
	 5+sz49hDPxFoscnF8CbIIrQ6Lj4h7dcALytziW3uQV8ru0aOoXz012G2Qr2+O3LFSai9A
	 b8d3O9Ff6Sz5bB0mkRMxVxUmm8GrDxukR7Jy6XcCtFzv819lXUjCJd9ToYz3fPkhyMgxA
	 5Lz1bA/5aJJcJBBlihurfUGPMOlyWt8hZaetwEGTvQ8YLiy14G+Fd1hWBWcpf2UWobQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=d3X6y3Gi;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58212606A33B;
	Tue,  8 Dec 2026 15:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58212606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=d3X6y3Gi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=kF
	+iDI191T/LR3JNa9uVtvu5FSZZ+yRQR1g8uHCsX1I=; b=d3X6y3GiAadAohTYvY
	xZL/Erez2mcagNMTdSvo48nbFY3DIcYfT5k+kYDwfCZIbvmKzKP6fx/oWlLaUj0C
	YAP4jHn37wEcK59g7JH/dKGGhOLxMverdvzFeD0cn4Z5QtCQvdB6GwWFlcF0Xw4K
	DU7iCDzmoQV1jFNhQUeKkB0yI=
Received: from SYPC (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC3D0NMIxhrWJcdKw--.55975S12;
	Tue, 08 Dec 2026 23:33:39 +0800 (CST)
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
Subject: [PATCH v4 10/13] x86/PCI: Reparent ECAM children on remove
Date: Tue,  8 Dec 2026 23:33:07 +0800
Message-ID: <20261208153307.3326815-11-hsyysy@163.com>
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
X-CM-TRANSID:PigvCgC3D0NMIxhrWJcdKw--.55975S12
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr15ZryrAr4UCryUGFy3Arb_yoW8tr4xpr
	ySya1UGr48Ww13Jw4DXFy8uF1rZFs2gFW5Aw1fGas3u3W7AFy0vr90yFy0gr9xWrWvqFWY
	vrWYkr4UXFWDJFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UlAp5UUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7RO98WsYI1MGOgAA3N

pci_mmconfig_delete() and the init-time pci_mmconfig_remove() used
release_resource(), which unlinks ECAM without reparenting its children.
A bridge window that was nested under ECAM during insertion is left with
a parent pointer to the freed cfg.

pci_free_resources() has the same problem when a downstream bridge is
hot-removed while ECAM is nested under one of its windows: the bridge
window is unlinked without reparenting cfg->res.

Use remove_resource() in all three paths so nested resources are moved
back to the removed resource's parent instead of keeping a dangling
parent pointer.

Fixes: 9c95111b330d ("x86/PCI: add pci_mmconfig_insert()/delete() for PCI root bridge hotplug")
Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 9 +++++++--
 drivers/pci/remove.c           | 2 +-
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index 4c785c47e..4b8ad26e4 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -38,7 +38,7 @@ LIST_HEAD(pci_mmcfg_list);
 static void __init pci_mmconfig_remove(struct pci_mmcfg_region *cfg)
 {
 	if (cfg->res.parent)
-		release_resource(&cfg->res);
+		remove_resource(&cfg->res);
 	list_del(&cfg->list);
 	kfree(cfg);
 }
@@ -1389,8 +1389,13 @@ int pci_mmconfig_delete(u16 seg, u8 start, u8 end)
 			list_del_rcu(&cfg->list);
 			synchronize_rcu();
 			pci_mmcfg_arch_unmap(cfg);
+			/*
+			 * Reparent any bridge window that was nested under
+			 * ECAM during insertion; release_resource() would
+			 * leave its parent pointing at freed cfg.
+			 */
 			if (cfg->res.parent)
-				release_resource(&cfg->res);
+				remove_resource(&cfg->res);
 			mutex_unlock(&pci_mmcfg_lock);
 			kfree(cfg);
 			return 0;
diff --git a/drivers/pci/remove.c b/drivers/pci/remove.c
index e711ac1d4..af980b879 100644
--- a/drivers/pci/remove.c
+++ b/drivers/pci/remove.c
@@ -13,7 +13,7 @@ static void pci_free_resources(struct pci_dev *dev)
 
 	pci_dev_for_each_resource(dev, res) {
 		if (res->parent)
-			release_resource(res);
+			remove_resource(res);
 	}
 }
 
-- 
2.56.1

