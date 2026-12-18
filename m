Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578932;
	b=1J0p50B9oiI8G203AXXjnepFIzio+Eqf9lK99FbZLCo2ct70QEOfGVRUcAWwpgoXG0Rz
	 bxL/XyqXhGLYqTtUII+Gkl7vgDcHewB0hHjxlkI7+s0Y0l2CCYPwoHnqR7BjfPvbLizCX
	 SYLne2noE/FjlRxhAUATbFLUy8lDdbRHIdT/0jx2fJJ1+0VV7z+cOrJLLIcqnnSyg9LD3
	 OZy1dA5X8eEwHbRLlTwh4hAewRK3p9AF9K5IrmWwxndIvWZMvPJ+I9RwL7txUialtgkp2
	 9TOGF6MenROwz89ERMaVLXqwoaWs4rJhqjhKpkRVIkQunDcTCBxprfrNb5hV62vqxWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=y/2lmMwfxV8mAoxW0fx6fgGNkWPiIFNXT/ujroj9XG0=;
	b=j4DioC+aFHJHtH5bKPJExDS44Hu9OqIZzGunB1xAy9St3x6BvL6Ud/T/iEaM24YmkV8D
	 V6l+irPbQl19F2kg7rXz5VLxpeRK64ikKZHu9o4wzV2vSYMjy7/zTv8I+7H7bNukKNiuj
	 UirS8tAsLB2ufBFHy/b6mY5ldygSmRWhyQ18UYmkRpGLHr4/zaQgWC4yAlh779c9hmedk
	 rOl/QRVP965SHX+fsJeYwa+5eS/sv4Td9M+l9XnTg0YCgEER4FheZDyCUrK+jbPUC8X/O
	 MdGGN7piNhQPLTzJNpoIzMO0xQ1hUzhr2+bCxO+kBFtVNLfUL/HQszU//9zkFP5Hl1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HvATUYgm;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A488606A689
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 07:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A488606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HvATUYgm
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd652c0385bso1226580a12.2
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 23:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797578931; x=1798183731; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y/2lmMwfxV8mAoxW0fx6fgGNkWPiIFNXT/ujroj9XG0=;
        b=HvATUYgm5gzFtDD/3g6AbgLaa/d9Veydfu9NHLewDHhxFMW2wnTOuEhffrdFmVyRe8
         qgMGBwqVqtlABLJ3fbH1BVWndD1Th585prRT/W6Vc/puFKggmED7Djw03tRuCn/fxLjk
         NlhCI61FJjdwn5P+IAQ/adviF/rybEXv2AxlD8AMeiy1ZYLb8caXT5BklUf7RTYaJW6a
         TnHxOilGyxxcQdlRZwQbDxl2deu0crbOPi3XTy/6flCxVhzrDoKrQ+lrbogRb2BxxnZA
         NGbPPUbS25Jsbm9O3vGiSjlb5dXChTJnuFO+/edDKoBTWJsv9Z+u/ZlMUVI/HrIXpJY4
         uUgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578931; x=1798183731;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y/2lmMwfxV8mAoxW0fx6fgGNkWPiIFNXT/ujroj9XG0=;
        b=N/D2qFEsnH5L8i0j5Q91qq1caqNHylghUfq1oZAtLlc1kcGvs0YQl3KMS/RHhWdsrG
         vVgVLZ7ZdepyIttXrMy3MA6h0AZgxXWRe2Dmmp76XyELTSou6hsoNxTs6lRUBJYSlaNZ
         sjt70poOs9r3vrNBmSObMHz+XrsYdbPx2zRUAKdUZUFdRepjulBHZDfmsOgDZfiOltfC
         0n0TZXeEmTsyQwfKAb7I6nLeSpSsmYW4ia7uBstkRiwZUBO6XCmdCo5U1+q+ZalP4BEW
         rM8woMvdIzzaNbas1EvUvpTsSKIw7Jko65MNK/eELctnIEzTk65uhgIzavucmbYvYtwn
         UcFA==
X-Forwarded-Encrypted: i=1; AL+hErHqOg1HqV6YkZmUpzDqbROsDK9LR6SXmBe8tfcCtDGvMKrWHfxAw0mQDghxf9L3eAv4W9gvWo2dIkg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdXOpJ7i5ej2pxQCSQz1csxRRVDCB7hUmvS/LNlrvWaTda4IT5
	SW7Y4lT+sGucJSq8VndwtsmNE5b9lOikVmgWzoA3gJAVQh1Tk97dn6OglfPNXIIrM1geeB7a675
	DpqSvGrPYRuSHcXwYiFWeHA==
X-Received: from pgbbc8.prod.google.com ([2002:a65:6d88:0:b0:ce1:67de:bde1])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:7d99:b0:423:16f:7548 with SMTP id adf61e73a8af0-429e89a713fmr4220560637.53.1797578931217;
 Thu, 17 Dec 2026 23:28:51 -0800 (PST)
Date: Fri, 18 Dec 2026 07:28:28 +0000
In-Reply-To: <20261218072840.122022-1-cchihchien@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218072840.122022-1-cchihchien@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218072840.122022-2-cchihchien@google.com>
Subject: [PATCH 1/9] PCI: Use cached devcap in more places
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
 pdev->devcap in quirk_intel_qat_vf_cap(), dropped v11 Reviewed-by due to
 the quirk hunk]
Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 drivers/media/pci/cobalt/cobalt-driver.c | 4 ++--
 drivers/pci/pcie/aspm.c                  | 4 +---
 drivers/pci/probe.c                      | 7 +------
 drivers/pci/quirks.c                     | 5 +++--
 4 files changed, 7 insertions(+), 13 deletions(-)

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
index 8133c67b8632..dfe89479d7d3 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2383,7 +2383,6 @@ static void pci_configure_mrrs(struct pci_dev *dev)
 int pci_configure_extended_tags(struct pci_dev *dev, void *ign)
 {
 	struct pci_host_bridge *host;
-	u32 cap;
 	u16 ctl;
 	int ret;
 
@@ -2391,11 +2390,7 @@ int pci_configure_extended_tags(struct pci_dev *dev, void *ign)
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
index 2fae23f65691..39d42fdca4f2 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -5743,8 +5743,9 @@ static void quirk_intel_qat_vf_cap(struct pci_dev *pdev)
 		pdev->pcie_cap = pos;
 		pci_read_config_word(pdev, pos + PCI_EXP_FLAGS, &reg16);
 		pdev->pcie_flags_reg = reg16;
-		pci_read_config_word(pdev, pos + PCI_EXP_DEVCAP, &reg16);
-		pdev->pcie_mpss = reg16 & PCI_EXP_DEVCAP_PAYLOAD;
+		/* Set pdev->devcap here since set_pcie_port_type() failed to find it */
+		pci_read_config_dword(pdev, pos + PCI_EXP_DEVCAP, &pdev->devcap);
+		pdev->pcie_mpss = pdev->devcap & PCI_EXP_DEVCAP_PAYLOAD;
 
 		pdev->cfg_size = PCI_CFG_SPACE_EXP_SIZE;
 		ret = pci_read_config_dword(pdev, PCI_CFG_SPACE_SIZE, &status);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

