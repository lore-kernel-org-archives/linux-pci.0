Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097468;
	b=IEoG+57DZIiZrYzN1P9ERuIyfQczQNM6Hnxh5rfJHJvjnabnFqaN3Juh649SnLZ8dQvw
	 aGHCf7UC+0H5khI4Yi3SnKzR6eMfq7GGalui6Hb1rRkZHdvrVi7GKomCnriNd5r4nyrSS
	 rm8Trq2hCPTj3JqJYrkQHrnW4eBZcm+QkUp4skfHF+2OfZ2QhjB3nKS6bjNI4BmvC0NJ4
	 FAmmxg1QLvV6+73kWQlwuIb7ABMji10hhKwPAH7xFSi3YaW+smVqzB1Jk4Tcn9z0bZ3hz
	 djOdV/DWdQlxXNHAsUCUfK7/kh5RonzznFPhracj1iccdGZCLmFLECY61vWSzJUbHqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wHOKS81I9u4ia1owI/c08cH6gErhmmXJeA3VrZeWiK4=;
	b=W3kR9qTks71JaNC2U6CB6rDJRt6yaoOWdDoJvwIrsCG8TlaHFnky1Ed4YczStkrHf6Vm
	 rHrEgxN+liSW+PlBOAw2XUijKQTXtvnI2WbL2Ge5VOeqBEoJWtJNkEj22L/mVxrFk1rVU
	 l7+uofRgjEL2acTkyswjqEkeTVPe7ReBckhQg8KzBQGvjYuW6mw8FfJxDEGF0c8dgb5y+
	 fsFEksGvtA+OEF6yNuLOmL+mrQYVPT8SXvVRAeHu1jcJE76ZBMY1mm+3r2FeE2fXO/jYP
	 yPMAHbTvU1Y2/DZYyrGbgFhQ1/WHlre+9daDDWh2tAs4ipnnAj9m4P7C7te55Xzn25Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OFyxeK8r;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0152606A31A
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 07:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0152606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OFyxeK8r
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce13e2bc8efso1418202a12.3
        for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 23:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798097467; x=1798702267; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wHOKS81I9u4ia1owI/c08cH6gErhmmXJeA3VrZeWiK4=;
        b=OFyxeK8rwgKktPlXANwI9wMMQ8b3s6PRB2VQJ87jiqm++6QktDo9Y0DGFG96cg76iM
         y9ASsZzO5h5Ju+oT5kR9ysEZgwh09nxVKc6qsicb6D46ivuJ+nuGAVGmIBlo6MybZ0US
         1GXs6sJGNiU7jGVns3FsYOn5S7es/HJuhKKFGehF6GtBTb49J7S2cuqS8uarOctQse2L
         9HtgBBSe6jubIjgagPs2qmA9/1qisGPI7MLb5KZsK0/tB+LGggHq40gkuuim07VuWPnH
         +VjEMl7NJWEPn487BaO9+NnD7L6yBr9WSyAMccELPlkHR5epsEbXk9vE7Y9P6NTGiU0w
         ILIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097467; x=1798702267;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wHOKS81I9u4ia1owI/c08cH6gErhmmXJeA3VrZeWiK4=;
        b=xyWk7mMY85LVMDhpgBxwpXCLvaIBOkKEhQyv7ooxTzwqutkxCBpRloFVrL+3wah8OA
         egosiqFdXBigZwn7zZHlUJSBcX1pEUMsU1qPxMVg5mBoex+QaoEWmTY0qPM0R2x4hB+J
         BiOhfIZarPDIHtDe8VGCDraCMzPQw/gnEcMDAWQEMXh834YJABwCFZui1bKeMF3FRdh+
         kPQyaOovUlXfdBpVTTcT67UpcJG5SLLdz4vS0Sr4wpw2JBxqESMd2foYi9tzxmKFUV40
         Q8obvtaCAE1JB5ZWnSuKPMGri6ZkMv3xWS7clZNnFaFecLsTgHRqR0vcWfY22qL1yYeO
         Iqkw==
X-Forwarded-Encrypted: i=1; AL+hErEKIPyHtczPXk6Nt0aMbR/P3vHtWyGReORRNs28PAClya1/PJKNDA3bj2o7VFyQ17i/N4Zhq/LVZng=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9uYC/3+S6px8SGV92ixfposXiLlRijcxeTCUbkTsZDZpXcGBL
	b2G/HYFHT6t0LBiE/VqluAKEb/Vud7fPVly6v9ZZl1zsjp9uhMpj5sXfCMbRnIYbvPiOcbQd+06
	8yi1/ZuHgjoMzxsTtLMpWiQ==
X-Received: from pgby18-n1.prod.google.com ([2002:a05:6a02:6512:10b0:ce1:7808:f30c])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:e110:b0:429:7523:e521 with SMTP id adf61e73a8af0-430ddd07e15mr8016693637.65.1798097466997;
 Wed, 23 Dec 2026 23:31:06 -0800 (PST)
Date: Thu, 24 Dec 2026 07:30:48 +0000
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
Message-ID: <20261224073101.757570-2-cchihchien@google.com>
Subject: [PATCH v2 1/9] PCI: Use cached devcap in more places
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>, Logan Gunthorpe <logang@deltatee.com>, 
	Dongdong Liu <liudongdong3@huawei.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Jacob Moroni <jmoroni@google.com>, 
	Logan Odell <loganodell@google.com>, linux-kernel@vger.kernel.org, 
	Hans Verkuil <hverkuil-cisco@xs4all.nl>, "Chih-Chien(CC) Chien" <cchihchien@google.com>, 
	Hans Verkuil <hverkuil@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Dongdong Liu <liudongdong3@huawei.com>

Since commit 691392448065 ("PCI: Cache PCIe Device Capabilities register")
has already added a new member called devcap in struct pci_dev for
caching the PCIe Device Capabilities register to avoid reading
PCI_EXP_DEVCAP multiple times, use devcap in more places.

Also populate pdev->devcap in quirk_intel_qat_vf_cap() so callers using
the cached devcap do not read 0 on Intel 8086:0443 QAT VFs where
set_pcie_port_type() did not find the PCIe capability.

Acked-by: Hans Verkuil <hverkuil-cisco@xs4all.nl>
Signed-off-by: Dongdong Liu <liudongdong3@huawei.com>
[cchihchien: dropped pcie_aspm_cap_init() hunk already upstream, populated
 pdev->devcap in quirk_intel_qat_vf_cap(), cleared devcap to 0 on
 PCI_POSSIBLE_ERROR in set_pcie_port_type()/quirk_intel_qat_vf_cap(),
 dropped v11 Reviewed-by due to the quirk hunk]
Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 drivers/media/pci/cobalt/cobalt-driver.c |  4 ++--
 drivers/pci/pcie/aspm.c                  |  4 +---
 drivers/pci/probe.c                      | 11 ++++-------
 drivers/pci/quirks.c                     |  7 +++++--
 4 files changed, 12 insertions(+), 14 deletions(-)

diff --git a/drivers/media/pci/cobalt/cobalt-driver.c b/drivers/media/pci/cobalt/cobalt-driver.c
index ca96cbe4f194..96021b6407e2 100644
--- a/drivers/media/pci/cobalt/cobalt-driver.c
+++ b/drivers/media/pci/cobalt/cobalt-driver.c
@@ -193,11 +193,11 @@ void cobalt_pcie_status_show(struct cobalt *cobalt)
 		return;
 
 	/* Device */
-	pcie_capability_read_dword(pci_dev, PCI_EXP_DEVCAP, &capa);
 	pcie_capability_read_word(pci_dev, PCI_EXP_DEVCTL, &ctrl);
 	pcie_capability_read_word(pci_dev, PCI_EXP_DEVSTA, &stat);
 	cobalt_info("PCIe device capability 0x%08x: Max payload %d\n",
-		    capa, get_payload_size(capa & PCI_EXP_DEVCAP_PAYLOAD));
+		    pci_dev->devcap,
+		    get_payload_size(pci_dev->devcap & PCI_EXP_DEVCAP_PAYLOAD));
 	cobalt_info("PCIe device control 0x%04x: Max payload %d. Max read request %d\n",
 		    ctrl,
 		    get_payload_size((ctrl & PCI_EXP_DEVCTL_PAYLOAD) >> 5),
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index e7988ab30932..0f7fb1f22771 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -1129,7 +1129,6 @@ static void free_link_state(struct pcie_link_state *link)
 static bool pcie_allow_aspm(struct pci_dev *pdev)
 {
 	struct pci_dev *child;
-	u32 reg32;
 
 	/*
 	 * Some functions in a slot might not all be PCIe functions,
@@ -1152,8 +1151,7 @@ static bool pcie_allow_aspm(struct pci_dev *pdev)
 		 * Disable ASPM for pre-1.1 PCIe device, we follow MS to use
 		 * RBER bit to determine if a function is 1.1 version device
 		 */
-		pcie_capability_read_dword(child, PCI_EXP_DEVCAP, &reg32);
-		if (!(reg32 & PCI_EXP_DEVCAP_RBER) && !aspm_force) {
+		if (!(child->devcap & PCI_EXP_DEVCAP_RBER) && !aspm_force) {
 			pci_info(child, "disabling ASPM on pre-1.1 PCIe device.  You can enable it with 'pcie_aspm=force'\n");
 			return false;
 		}
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 8133c67b8632..f1c4621ee969 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -1637,7 +1637,9 @@ void set_pcie_port_type(struct pci_dev *pdev)
 	if (type == PCI_EXP_TYPE_ROOT_PORT)
 		pci_enable_rrs_sv(pdev);
 
-	pci_read_config_dword(pdev, pos + PCI_EXP_DEVCAP, &pdev->devcap);
+	pcie_capability_read_dword(pdev, PCI_EXP_DEVCAP, &pdev->devcap);
+	if (PCI_POSSIBLE_ERROR(pdev->devcap))
+		pdev->devcap = 0;
 	pdev->pcie_mpss = FIELD_GET(PCI_EXP_DEVCAP_PAYLOAD, pdev->devcap);
 
 	pcie_capability_read_dword(pdev, PCI_EXP_LNKCAP, &reg32);
@@ -2383,7 +2385,6 @@ static void pci_configure_mrrs(struct pci_dev *dev)
 int pci_configure_extended_tags(struct pci_dev *dev, void *ign)
 {
 	struct pci_host_bridge *host;
-	u32 cap;
 	u16 ctl;
 	int ret;
 
@@ -2391,11 +2392,7 @@ int pci_configure_extended_tags(struct pci_dev *dev, void *ign)
 	if (!pci_is_pcie(dev) || dev->is_virtfn)
 		return 0;
 
-	ret = pcie_capability_read_dword(dev, PCI_EXP_DEVCAP, &cap);
-	if (ret)
-		return 0;
-
-	if (!(cap & PCI_EXP_DEVCAP_EXT_TAG))
+	if (!(dev->devcap & PCI_EXP_DEVCAP_EXT_TAG))
 		return 0;
 
 	ret = pcie_capability_read_word(dev, PCI_EXP_DEVCTL, &ctl);
diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 2fae23f65691..c5b2d775aac2 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -5743,8 +5743,11 @@ static void quirk_intel_qat_vf_cap(struct pci_dev *pdev)
 		pdev->pcie_cap = pos;
 		pci_read_config_word(pdev, pos + PCI_EXP_FLAGS, &reg16);
 		pdev->pcie_flags_reg = reg16;
-		pci_read_config_word(pdev, pos + PCI_EXP_DEVCAP, &reg16);
-		pdev->pcie_mpss = reg16 & PCI_EXP_DEVCAP_PAYLOAD;
+		/* Set pdev->devcap here since set_pcie_port_type() failed to find it */
+		pcie_capability_read_dword(pdev, PCI_EXP_DEVCAP, &pdev->devcap);
+		if (PCI_POSSIBLE_ERROR(pdev->devcap))
+			pdev->devcap = 0;
+		pdev->pcie_mpss = pdev->devcap & PCI_EXP_DEVCAP_PAYLOAD;
 
 		pdev->cfg_size = PCI_CFG_SPACE_EXP_SIZE;
 		ret = pci_read_config_dword(pdev, PCI_CFG_SPACE_SIZE, &status);
-- 
2.98.0.rc2.307.g244b56dba8-goog

