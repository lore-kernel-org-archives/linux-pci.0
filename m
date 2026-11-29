Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969837;
	b=t0Ru4RA/Z4jvEY8HQovW7h40qszjyPdPq8rtS5Go0dCLN2Z6kyKVJRJBgbqp2P2OfAXU
	 ttc9QqppkBUX3CWOCgpqswP+t7tg2VH+tOaZa+smaF1ybPjKqQmFGXuXRc+tWe2Z717xb
	 qSk3EF0/Z+BMaSVflCDOHIK4X1HmDY8rF3DsLlSloQaOj+YnT8uheCw5EpP/053oBh81C
	 lQqM7/u3g3MWxkc9sLNmNupTWu8xo2hNwfQfrZoxB4m3/jNzj3sUGmGefp+/6227ZDPGB
	 fhnqXO2r/hcWnizDqL2BsfsxlvQLas+GVFITb4ZCPtRdxGJxJUlW8Wmf0a1LPx2sfbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969837;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=E8uthYSQva/zAUJEBtSYokTg5N45cQ4XcmsT8KI9zls=;
	b=YAtXoZHsaiQpisPu6JyA02QYo51Nr79reEW86q9Vi6rUJMJ2d5ceRlN6YYGY4jneW3dG
	 8s27fyL/fhAZpohHCDZgxjngwCxHv7PcDQRKbuFA9d1Hdmf8cTVKzmANvoDZKyDTWxkXm
	 kPkK2IuXPI6J2u18ATHlTdZrk5yIe0haXyebe42gQwg6IVPILeBooDw0q2/secz4txx6X
	 Jy5GibhZ9FfrTlXggM3mEYVsn19doeu+eOk2pYDsOei9MhGWwtH3mwb15lJ3vxEsf9+fV
	 i5w/bU7ubTcVZzMDTfUJ2QbH8vwuNL26Gli4jy5FCLQACtsBXN6B5K9q4fzQS139lsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="VR/arimF";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2724D606A31C
	for <linux-pci@vger.kernel.org>; Sun, 29 Nov 2026 16:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2724D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=VR/arimF
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56645607a;
	Mon, 30 Nov 2026 00:30:32 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: hayashi.kunihiko@socionext.com,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	bhelgaas@google.com,
	mhiramat@kernel.org,
	p.zabel@pengutronix.de
Cc: robh@kernel.org,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] PCI: uniphier: Tear down legacy interrupts on host removal
Date: Mon, 30 Nov 2026 00:30:31 +0800
Message-ID: <20261130-7242f82796-u44-0@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa22824d46e03a1kunm7f3d9b654a2d59
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQhkZVh0aTElKHR8aShoeTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=VR/arimF3kmHvtGa0vq+uzpGsdtCdGSiow3KvUlxMA16n2AbT0Rc6EpseqBYhAcEtf1JNS2cbimZs3ySsRIQ3Ij0qcQa7g2M7HFBZIkPGBCMj4eU+3nCx0+LxKaw0zN2HzHk00/XOXItXq4OEzAsZRPPPh3YuCjo1MR4a/sVvz0=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=E8uthYSQva/zAUJEBtSYokTg5N45cQ4XcmsT8KI9zls=;
	h=date:mime-version:subject:message-id:from;

The host driver leaves its chained handler and INTx domain installed
when host initialization fails or the driver is removed. Detach the
handler and release the interrupt mappings in the host deinit callback.
On removal, stop the root bus before releasing the controller resources.

This issue was found by our static analysis tool under development.

Fixes: 7e6d5cd88a6f ("PCI: uniphier: Add UniPhier PCIe host controller support")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/pci/controller/dwc/pcie-uniphier.c | 38 +++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-uniphier.c b/drivers/pci/controller/dwc/pcie-uniphier.c
index 1c8d7694543f..4c9e75fbd8e3 100644
--- a/drivers/pci/controller/dwc/pcie-uniphier.c
+++ b/drivers/pci/controller/dwc/pcie-uniphier.c
@@ -282,6 +282,7 @@ static int uniphier_pcie_config_intx_irq(struct dw_pcie_rp *pp)
 	pcie->intx_irq_domain = irq_domain_create_linear(of_fwnode_handle(np_intc), PCI_NUM_INTX,
 						&uniphier_intx_domain_ops, pp);
 	if (!pcie->intx_irq_domain) {
+		irq_dispose_mapping(pp->irq);
 		dev_err(pci->dev, "Failed to get INTx domain\n");
 		ret = -ENODEV;
 		goto out_put_node;
@@ -310,8 +311,23 @@ static int uniphier_pcie_host_init(struct dw_pcie_rp *pp)
 	return 0;
 }
 
+static void uniphier_pcie_host_deinit(struct dw_pcie_rp *pp)
+{
+	struct uniphier_pcie *pcie = to_uniphier_pcie(to_dw_pcie_from_pp(pp));
+	unsigned int i;
+
+	writel(0, pcie->base + PCL_RCV_INT);
+	writel(0, pcie->base + PCL_RCV_INTX);
+	irq_set_chained_handler_and_data(pp->irq, NULL, NULL);
+	for (i = 0; i < PCI_NUM_INTX; i++)
+		irq_dispose_mapping(irq_find_mapping(pcie->intx_irq_domain, i));
+	irq_domain_remove(pcie->intx_irq_domain);
+	irq_dispose_mapping(pp->irq);
+}
+
 static const struct dw_pcie_host_ops uniphier_pcie_host_ops = {
 	.init = uniphier_pcie_host_init,
+	.deinit = uniphier_pcie_host_deinit,
 };
 
 static int uniphier_pcie_host_enable(struct uniphier_pcie *pcie)
@@ -348,6 +364,13 @@ static int uniphier_pcie_host_enable(struct uniphier_pcie *pcie)
 	return ret;
 }
 
+static void uniphier_pcie_host_disable(struct uniphier_pcie *pcie)
+{
+	phy_exit(pcie->phy);
+	reset_control_assert(pcie->rst);
+	clk_disable_unprepare(pcie->clk);
+}
+
 static const struct dw_pcie_ops dw_pcie_ops = {
 	.start_link = uniphier_pcie_start_link,
 	.stop_link = uniphier_pcie_stop_link,
@@ -391,7 +414,19 @@ static int uniphier_pcie_probe(struct platform_device *pdev)
 
 	pcie->pci.pp.ops = &uniphier_pcie_host_ops;
 
-	return dw_pcie_host_init(&pcie->pci.pp);
+	ret = dw_pcie_host_init(&pcie->pci.pp);
+	if (ret)
+		uniphier_pcie_host_disable(pcie);
+
+	return ret;
+}
+
+static void uniphier_pcie_remove(struct platform_device *pdev)
+{
+	struct uniphier_pcie *pcie = platform_get_drvdata(pdev);
+
+	dw_pcie_host_deinit(&pcie->pci.pp);
+	uniphier_pcie_host_disable(pcie);
 }
 
 static const struct of_device_id uniphier_pcie_match[] = {
@@ -401,6 +436,7 @@ static const struct of_device_id uniphier_pcie_match[] = {
 
 static struct platform_driver uniphier_pcie_driver = {
 	.probe  = uniphier_pcie_probe,
+	.remove = uniphier_pcie_remove,
 	.driver = {
 		.name = "uniphier-pcie",
 		.of_match_table = uniphier_pcie_match,

base-commit: 647e1e846730c6aad27e9b858df292f5d4377f63
-- 
2.43.0

