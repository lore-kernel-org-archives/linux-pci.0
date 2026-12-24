Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097471;
	b=Al9gAPPn8nK8l/uOWC6yJYaepDz1l9x/urJs2jNjLZIklUhx8T9skwAWdCqBW1nKdI3r
	 5584ENnkWR3JlExxhMkfQPcKHTTLxOtm2rLjdFf1TpOCXJTwUfRVlf0BHOtDnF3ss7d5w
	 K/IdArh+0CNHlUw6+ecHRAZ3UMaO8jy6pcxzYLuJjCRMX4SLikXN9AkAiFPPPOI7h++vV
	 7DiLy4TOBrGyBlDILHYyX823JR3pL6xppyEpouyne7MaxSsuTPaDJdiNCvIYa68O4dkb3
	 135dy/VHZkGjyuy0Fsc7pRWltPUb8y4zHn0zBVsN6Se92v8A1j99MCsyWOe/Tq233vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ztbtA1QL0xCYgxPpWE0dZeFWEKwvV/EC6Le/LM9LkM4=;
	b=3OtUod1z+IeOMxAdYWHwjTic9qVUBHG+z27vq7BAyX0gsQ03b03JUoFmUvvWoLZ/Gd4l
	 UeB7igZXs0ABB0qK0L3+rE41YKjxKEnzvYw7MBQW4hNWh2p3xPAVpAfW5h4i5zmtXgNdD
	 kKNeKAriTE4G1ettbNcUPhx75AfULviLrPgPN7ENuSESsTYzsxDM419aw/I9/p4Krg+ug
	 mmVjLUcQMeCaSGkkZos5DEL/pQ4vw8gUJuxMYXAcwpGAyxFaKKqWsECJSDllQgtXHIhHi
	 p5JqbaUAwU2ezdiRYfXg6HObd2toPU5/JvkAGGj+fkX+3+w5DJbiSzLXEXRdfMzoyjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="MRM/Lrbt";
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CDE0606A33C
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 07:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CDE0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MRM/Lrbt
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f4d184de76so23588775ad.3
        for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 23:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798097470; x=1798702270; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ztbtA1QL0xCYgxPpWE0dZeFWEKwvV/EC6Le/LM9LkM4=;
        b=MRM/LrbtHNPpmm3wzoecVC80ldSD9NM5UrhgH7LvRHfGC5wc1aXm9AhIYxED4Ct5he
         FLeqWt1sOccASkb2Iy/4Zjd4hBZ83hPKDwTB8yaPIAH9lX661Zhrs8nbVrvIBuJVsD3M
         W7stks3px+PS9+QiVd4/VS3BgeywQnFIXyAsJ259nZ1ZJLRZaxPvxX1OgQ4uDulT1R7v
         7ZN5F1SVhUk3A8YG6YHsnJmHNKpY0itQOEkuWtu9RQJ5nvNMXWkniJymL3j/q1c3kcyp
         QMuV1MysoqqYP3CJeH3oCHB7sFZKRuvAu3gLqvAuQnXNg3jFtPx9nt5iffFvHzFCbP2D
         d3eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097470; x=1798702270;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ztbtA1QL0xCYgxPpWE0dZeFWEKwvV/EC6Le/LM9LkM4=;
        b=HcvzmB+fVOuWUt/FF0MLZiBwjR7+YXfCRqiIzVhizPJPEDOPVkOK4TaIxe7thHIFGf
         wHBiI0McoW4ycLDgtPeut8VZs51szs1iVtlAq7y1QL0MKHj3Cit+yXCT73v8LVrrfY1o
         xUJnuYmmz/+v5vwNV09M5k6wMDhZfWOlV3OKNRY+KYOEZMkbNn1SXfZ929ZiwPC7tJTP
         f8aqm1vpiuE8L05NWL17WhVluJSifLpkZv7sALLHWrMCJPUkU2GV+m+SzaBFKc9S4Y9G
         ztbSlsxy5hE6zf0r8rBS4T8bCi6KnsS1zBJumHLEWr4UVp4t427Yr3fpI0qCWsTyBiC6
         LGbw==
X-Forwarded-Encrypted: i=1; AL+hErEoZgYhWo2DmTgsxbqypz/IiKMLLL4LIFg433V0siPDYG8XI/E9cYWXiT7B7focH0X3RsaTLP7DmbE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhNwz5RM9BVkkYkr60hOZTJtUYTcaN3r+hIdM/SjJt01sl4mVC
	yQpLb6EelbC2xstycyk95Xf1EnnH9zs9QLkZu8TJ1Szp/HKZgX5JtqGjTJEVqT+sfEh45rNVyZC
	M0GQykeYaUcvY6mJrzfa7hg==
X-Received: from pfux13.prod.google.com ([2002:a05:6a00:bcd:b0:8dc:c8f6:c5b4])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:da87:b0:2f7:5d3d:43af with SMTP id d9443c01a7336-2f77237aeb4mr74001725ad.12.1798097470236;
 Wed, 23 Dec 2026 23:31:10 -0800 (PST)
Date: Thu, 24 Dec 2026 07:30:49 +0000
In-Reply-To: <20261224073101.757570-1-cchihchien@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224073101.757570-1-cchihchien@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261224073101.757570-3-cchihchien@google.com>
Subject: [PATCH v2 2/9] PCI: Cache Device Capabilities 2 Register
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>, Logan Gunthorpe <logang@deltatee.com>, 
	Dongdong Liu <liudongdong3@huawei.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Jacob Moroni <jmoroni@google.com>, 
	Logan Odell <loganodell@google.com>, linux-kernel@vger.kernel.org, 
	"Chih-Chien(CC) Chien" <cchihchien@google.com>, Potnuri Bharat Teja <bharat@chelsio.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Dongdong Liu <liudongdong3@huawei.com>

Add a new member called devcap2 in struct pci_dev for caching the PCIe
Device Capabilities 2 register to avoid reading PCI_EXP_DEVCAP2 multiple
times.

Use pcie_capability_read_dword() when populating devcap2 (clearing it to
0 on PCI_POSSIBLE_ERROR) so pre-v2 PCIe devices and error completions
cleanly cache 0, and also populate pdev->devcap2 in
quirk_intel_qat_vf_cap() for Intel 8086:0443 QAT VFs. Convert existing
PCI_EXP_DEVCAP2 readers in drivers/pci/ (including pci_configure_ltr(),
pci_enable_atomic_ops_to_root(), pci_configure_eetlp_prefix(),
pci_configure_ari(), and get_rp_completer_type()) and cxgb4 to use the
cached value.

Signed-off-by: Dongdong Liu <liudongdong3@huawei.com>
[cchihchien: rebased onto pci/next, used pcie_capability_read_dword()
 for v1 safety, populated devcap2 in quirk_intel_qat_vf_cap(), converted
 additional callers (eetlp_prefix, ari, tph), dropped v11 Reviewed-by]
Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c |  4 +---
 drivers/pci/pci.c                               | 13 ++++---------
 drivers/pci/pcie/aspm.c                         |  5 ++---
 drivers/pci/probe.c                             |  9 +++++----
 drivers/pci/quirks.c                            |  3 +++
 drivers/pci/tph.c                               |  8 +-------
 include/linux/pci.h                             |  1 +
 7 files changed, 17 insertions(+), 26 deletions(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
index 1ced6df6eac8..a267e83393fc 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
@@ -6287,7 +6287,6 @@ static int cxgb4_iov_configure(struct pci_dev *pdev, int num_vfs)
 		struct pci_dev *pbridge;
 		struct port_info *pi;
 		char name[IFNAMSIZ];
-		u32 devcap2;
 		u16 flags;
 
 		/* If we want to instantiate Virtual Functions, then our
@@ -6297,10 +6296,9 @@ static int cxgb4_iov_configure(struct pci_dev *pdev, int num_vfs)
 		 */
 		pbridge = pdev->bus->self;
 		pcie_capability_read_word(pbridge, PCI_EXP_FLAGS, &flags);
-		pcie_capability_read_dword(pbridge, PCI_EXP_DEVCAP2, &devcap2);
 
 		if ((flags & PCI_EXP_FLAGS_VERS) < 2 ||
-		    !(devcap2 & PCI_EXP_DEVCAP2_ARI)) {
+		    !(pbridge->devcap2 & PCI_EXP_DEVCAP2_ARI)) {
 			/* Our parent bridge does not support ARI so issue a
 			 * warning and skip instantiating the VFs.  They
 			 * won't be reachable.
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index d12a793ea856..14bd26a2827a 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -3567,7 +3567,6 @@ void pci_free_cap_save_buffers(struct pci_dev *dev)
  */
 void pci_configure_ari(struct pci_dev *dev)
 {
-	u32 cap;
 	struct pci_dev *bridge;
 
 	if (pcie_ari_disabled || !pci_is_pcie(dev) || dev->devfn)
@@ -3577,8 +3576,7 @@ void pci_configure_ari(struct pci_dev *dev)
 	if (!bridge)
 		return;
 
-	pcie_capability_read_dword(bridge, PCI_EXP_DEVCAP2, &cap);
-	if (!(cap & PCI_EXP_DEVCAP2_ARI))
+	if (!(bridge->devcap2 & PCI_EXP_DEVCAP2_ARI))
 		return;
 
 	if (pci_find_ext_capability(dev, PCI_EXT_CAP_ID_ARI)) {
@@ -3758,7 +3756,7 @@ void pci_acs_init(struct pci_dev *dev)
 int pci_enable_atomic_ops_to_root(struct pci_dev *dev, u32 cap_mask)
 {
 	struct pci_dev *root, *bridge;
-	u32 cap, ctl2;
+	u32 ctl2;
 
 	/*
 	 * Per PCIe r7.0, sec 7.5.3.16, the AtomicOp Requester Enable bit
@@ -3803,8 +3801,7 @@ int pci_enable_atomic_ops_to_root(struct pci_dev *dev, u32 cap_mask)
 		return -EINVAL;
 	}
 
-	pcie_capability_read_dword(root, PCI_EXP_DEVCAP2, &cap);
-	if ((cap & cap_mask) != cap_mask)
+	if ((root->devcap2 & cap_mask) != cap_mask)
 		return -EINVAL;
 
 	bridge = pci_upstream_bridge(dev);
@@ -3820,9 +3817,7 @@ int pci_enable_atomic_ops_to_root(struct pci_dev *dev, u32 cap_mask)
 
 		/* All switch ports need to route AtomicOps */
 		case PCI_EXP_TYPE_DOWNSTREAM:
-			pcie_capability_read_dword(bridge, PCI_EXP_DEVCAP2,
-						   &cap);
-			if (!(cap & PCI_EXP_DEVCAP2_ATOMIC_ROUTE))
+			if (!(bridge->devcap2 & PCI_EXP_DEVCAP2_ATOMIC_ROUTE))
 				return -EINVAL;
 			break;
 		}
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index 0f7fb1f22771..f9896c0d4ec2 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -1297,13 +1297,12 @@ void pci_configure_ltr(struct pci_dev *pdev)
 {
 	struct pci_host_bridge *host = pci_find_host_bridge(pdev->bus);
 	struct pci_dev *bridge;
-	u32 cap, ctl;
+	u32 ctl;
 
 	if (!pci_is_pcie(pdev))
 		return;
 
-	pcie_capability_read_dword(pdev, PCI_EXP_DEVCAP2, &cap);
-	if (!(cap & PCI_EXP_DEVCAP2_LTR))
+	if (!(pdev->devcap2 & PCI_EXP_DEVCAP2_LTR))
 		return;
 
 	pcie_capability_read_dword(pdev, PCI_EXP_DEVCTL2, &ctl);
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index f1c4621ee969..7b13d8599b76 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -1641,6 +1641,9 @@ void set_pcie_port_type(struct pci_dev *pdev)
 	if (PCI_POSSIBLE_ERROR(pdev->devcap))
 		pdev->devcap = 0;
 	pdev->pcie_mpss = FIELD_GET(PCI_EXP_DEVCAP_PAYLOAD, pdev->devcap);
+	pcie_capability_read_dword(pdev, PCI_EXP_DEVCAP2, &pdev->devcap2);
+	if (PCI_POSSIBLE_ERROR(pdev->devcap2))
+		pdev->devcap2 = 0;
 
 	pcie_capability_read_dword(pdev, PCI_EXP_LNKCAP, &reg32);
 	if (reg32 & PCI_EXP_LNKCAP_DLLLARC)
@@ -2482,18 +2485,16 @@ static void pci_configure_eetlp_prefix(struct pci_dev *dev)
 	struct pci_dev *bridge;
 	unsigned int eetlp_max;
 	int pcie_type;
-	u32 cap;
 
 	if (!pci_is_pcie(dev))
 		return;
 
-	pcie_capability_read_dword(dev, PCI_EXP_DEVCAP2, &cap);
-	if (!(cap & PCI_EXP_DEVCAP2_EE_PREFIX))
+	if (!(dev->devcap2 & PCI_EXP_DEVCAP2_EE_PREFIX))
 		return;
 
 	pcie_type = pci_pcie_type(dev);
 
-	eetlp_max = FIELD_GET(PCI_EXP_DEVCAP2_EE_PREFIX_MAX, cap);
+	eetlp_max = FIELD_GET(PCI_EXP_DEVCAP2_EE_PREFIX_MAX, dev->devcap2);
 	/* 00b means 4 */
 	eetlp_max = eetlp_max ?: 4;
 
diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index c5b2d775aac2..bd9dcd89301e 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -5748,6 +5748,9 @@ static void quirk_intel_qat_vf_cap(struct pci_dev *pdev)
 		if (PCI_POSSIBLE_ERROR(pdev->devcap))
 			pdev->devcap = 0;
 		pdev->pcie_mpss = pdev->devcap & PCI_EXP_DEVCAP_PAYLOAD;
+		pcie_capability_read_dword(pdev, PCI_EXP_DEVCAP2, &pdev->devcap2);
+		if (PCI_POSSIBLE_ERROR(pdev->devcap2))
+			pdev->devcap2 = 0;
 
 		pdev->cfg_size = PCI_CFG_SPACE_EXP_SIZE;
 		ret = pci_read_config_dword(pdev, PCI_CFG_SPACE_SIZE, &status);
diff --git a/drivers/pci/tph.c b/drivers/pci/tph.c
index 4d064b86befc..8c5dec99f856 100644
--- a/drivers/pci/tph.c
+++ b/drivers/pci/tph.c
@@ -202,18 +202,12 @@ EXPORT_SYMBOL(pcie_tph_get_st_table_size);
 static u8 get_rp_completer_type(struct pci_dev *pdev)
 {
 	struct pci_dev *rp;
-	u32 reg;
-	int ret;
 
 	rp = pcie_find_root_port(pdev);
 	if (!rp)
 		return 0;
 
-	ret = pcie_capability_read_dword(rp, PCI_EXP_DEVCAP2, &reg);
-	if (ret)
-		return 0;
-
-	return FIELD_GET(PCI_EXP_DEVCAP2_TPH_COMP_MASK, reg);
+	return FIELD_GET(PCI_EXP_DEVCAP2_TPH_COMP_MASK, rp->devcap2);
 }
 
 /* Write tag to ST table - Return 0 if OK, otherwise -errno */
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 84056ae02885..c6a5fa85b40a 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -382,6 +382,7 @@ struct pci_dev {
 	struct pci_dev  *rcec;          /* Associated RCEC device */
 #endif
 	u32		devcap;		/* PCIe Device Capabilities */
+	u32		devcap2;	/* PCIe Device Capabilities 2 */
 	u16		rebar_cap;	/* Resizable BAR capability offset */
 	u8		pcie_cap;	/* PCIe capability offset */
 	u8		msi_cap;	/* MSI capability offset */
-- 
2.98.0.rc2.307.g244b56dba8-goog

