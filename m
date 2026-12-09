Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822477;
	b=GQ/5DZZl5f2WNmsLurZMK1nrcqu2TOcgHpMjsLyhOM0BcGwzPZbyTnKDvvoN28avbzaw
	 WPESk2j+noG5iOBfexbFCRjvgKeFKHdF//uYZ6SyeMm9+GJBvK+GIbkZvliyoBrHHTP3E
	 fTtl68Uf7s6aRhBBIi6PwohwzK84I1ghovjFEJFMFInUtAabJhrUAJf0Ei71nqIEYkAuF
	 XAWB4HvfQXLX9525aa8drXd57RXckjbosgwgtyx+L3PQpT0DfwcrAA7G0axniKX14m4Im
	 EEem12ZTS3/HYvqkQ1cbQTjfYsSEKvwM5r3BuTJHz+ShrfFNM9cUAEq6x4g+RgvIuWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822477;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=kehFIXF6gH8KtavWi6wMZycpidM3cBnSq4udLJjco8g=;
	b=aZezIvCdBwpCe5k2+Eb8qn66gCQ/Y7ayx7+EPUVR2/9t+nbJnax95dza/EUx9IU2XQKN
	 yZkkrOVOIVCNmOidWKmXlEJOWOfaYi6wvqTNhu8qWHRVz6yiP//REaJwLwxViBnHCkFcP
	 n93Xm47DhgcLNvajyqia3DOt4970m3QOxw1s6w+6+xsPdltQiIqxRFj/Uj7FBbwxYpnMF
	 I6uZuzWuUVOjGhbyh0yxXaH/dxiO+cJIMij3jvUVHJblWjnB7ITJQ1+Wa5j42MUHHxlDm
	 zh6nDbClM4juZBtLK9gezjzz90APU58jQvyhJ8w8BzmA5yfV6KI2OwTZYnRfK8/+ocA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="e6UEQ/Fc";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B20606A31D
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 13:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=e6UEQ/Fc
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 705179102;
	Wed, 9 Dec 2026 21:21:11 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: srikanth.thokala@intel.com
Cc: lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	robh@kernel.org,
	bhelgaas@google.com,
	linux-pci@vger.kernel.org
Subject: [PATCH] PCI: keembay: Fix potential stale MSI handler on probe failure
Date: Wed,  9 Dec 2026 21:21:10 +0800
Message-ID: <20261209132110.8016-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa25af713b503a1kunmb4a86b364a164
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHxpJVkwZHU1MTh1JT09OTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=e6UEQ/FcxC4Icx+bEOfIcV9jaMT2efKcPpqUXCWZj2XFibm+nB1IWAhfvA/7iStThdiFyQx/t18tMHnB7UygomTnSBHF5twxyBsUSByQPShRhkg/yfNNzcYXgIxnm3udUXcIwc8fBgn7gpo9cboXcwAji6mIPIKQd60wLGCUERU=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=kehFIXF6gH8KtavWi6wMZycpidM3cBnSq4udLJjco8g=;
	h=date:mime-version:subject:message-id:from;

If probe fails after installing the chained MSI handler, the parent
IRQ retains a pointer to the freed controller data.

Keep the IRQ lookup early, but install the handler just before host
initialization and clear it if that last step fails.

This issue was found by our static analysis tool under development.

Fixes: 0c87f90b4c13 ("PCI: keembay: Add support for Intel Keem Bay")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/pci/controller/dwc/pcie-keembay.c | 28 ++++++-----------------
 1 file changed, 7 insertions(+), 21 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-keembay.c b/drivers/pci/controller/dwc/pcie-keembay.c
index 7cb149803ae2..abe9fc3accf9 100644
--- a/drivers/pci/controller/dwc/pcie-keembay.c
+++ b/drivers/pci/controller/dwc/pcie-keembay.c
@@ -261,23 +261,6 @@ static void keembay_pcie_msi_irq_handler(struct irq_desc *desc)
 	chained_irq_exit(chip, desc);
 }
 
-static int keembay_pcie_setup_msi_irq(struct keembay_pcie *pcie)
-{
-	struct dw_pcie *pci = &pcie->pci;
-	struct device *dev = pci->dev;
-	struct platform_device *pdev = to_platform_device(dev);
-	int irq;
-
-	irq = platform_get_irq_byname(pdev, "pcie");
-	if (irq < 0)
-		return irq;
-
-	irq_set_chained_handler_and_data(irq, keembay_pcie_msi_irq_handler,
-					 pcie);
-
-	return 0;
-}
-
 static int keembay_pcie_ep_init(struct dw_pcie_ep *ep)
 {
 	struct dw_pcie *pci = to_dw_pcie_from_ep(ep);
@@ -340,14 +323,14 @@ static int keembay_pcie_add_pcie_port(struct keembay_pcie *pcie,
 	struct dw_pcie_rp *pp = &pci->pp;
 	struct device *dev = &pdev->dev;
 	u32 val;
-	int ret;
+	int irq, ret;
 
 	pp->ops = &keembay_pcie_host_ops;
 	pp->msi_irq[0] = -ENODEV;
 
-	ret = keembay_pcie_setup_msi_irq(pcie);
-	if (ret)
-		return ret;
+	irq = platform_get_irq_byname(pdev, "pcie");
+	if (irq < 0)
+		return irq;
 
 	pcie->reset = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
 	if (IS_ERR(pcie->reset))
@@ -371,8 +354,11 @@ static int keembay_pcie_add_pcie_port(struct keembay_pcie *pcie,
 	writel(val | PCIE_RSTN, pcie->apb_base + PCIE_REGS_PCIE_CFG);
 	keembay_ep_reset_deassert(pcie);
 
+	irq_set_chained_handler_and_data(irq, keembay_pcie_msi_irq_handler,
+					 pcie);
 	ret = dw_pcie_host_init(pp);
 	if (ret) {
+		irq_set_chained_handler_and_data(irq, NULL, NULL);
 		keembay_ep_reset_assert(pcie);
 		dev_err(dev, "Failed to initialize host: %d\n", ret);
 		return ret;

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
