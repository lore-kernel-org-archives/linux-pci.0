Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760993;
	b=zfFDQkUVSL6rh/cssg3ZdIKwgx/5u0XpfoJnnZDfswMNRvsrfANiJ1GGt0+81y8IHLcw
	 lhSrVoWh6/KDAWE93LbzwKl8bzucummvK/uD7Hgm5RjJBi9SgtEz/0YpUiNzX0VR+/bSB
	 z4q9WRuIau7EHQrtZ+U07vhSuXGXJbMXl3R3pVh5Rgdr+P7dGZRCbz6KivvZiZr3gmP2P
	 lNIAJIro8m+DVXPp+xF/VC8KwKDyQ8SMJEcgoV4gQMNwKfVfXxBJ92fhlAnC3TunuPHJ9
	 1ToEZt8ZJ9z1tgwNlj3AYcoCM+yHlQRs6JvKXFkBqrM9fhkgCFMk4ArXmji4SZrlAXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760993;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=g3dZ7Av8+U9jGZFsdFktyH/9fheYjR0joeQURgMM+rE=;
	b=sSOkJRSILAg6S47uGy+4yv4xYmZmRSdW7LWJvlm3I8Y263VkaM5QXXUiQoQ+0qTMwIR2
	 tdNURF9Ml3tB0tm3hHc7O7gfZ0ZHHhRnXp7sRN04lSQBE5KLnVCEG5O105u7c7j7y2sAn
	 Qm3VQvDxhHTLjABDmdwo3CU2sfwpH6eBvUxCuQpPrVwZoQGv0zNy1ZbedLFVnI2dZ4dD9
	 sv62HtcUajRZiCMeMMtQzSV4U0hx/bUt9poT/pCN0R9VjBGDUP9BzdqUJa4pwk4XjjGZZ
	 k6KDYkkBKL7aF+frUzW20udEdPLrt4yVT4xi7JybzyQjN9ikgDQhQestVn2SEOWZxxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhGlvOUw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E454606A32D;
	Tue,  8 Dec 2026 20:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhGlvOUw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BDD51F00A04;
	Tue,  8 Dec 2026 20:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760993;
	bh=g3dZ7Av8+U9jGZFsdFktyH/9fheYjR0joeQURgMM+rE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NhGlvOUw9htaPwjgiHVpij+o2JOfKI3ONqG5HTZH4RmW5Li/49ZF7Zfd9ouPLUVyL
	 5CzY+4CIPmZptLnpDgqiwoWISHMpARVktDJZqJY09EBe9DkUl1li9p1rpzz4CkfFVU
	 3GiWSs1yH0uzNj0TQmYGUP2dgG2+ldHNERZ3T3zw5NL+hUOHjWtV0abdk/6EFyEtEZ
	 KBW5ZRLfjBlFftCibZq+whwFriAgqSfnwE5l2QrHlbsymujJE6Vbdds9pOKmrjVxI7
	 AIE+xzMkA11xSM8QsY5mq2bKRI5tehgAuZY0btMNsrKSQdJ/9kHR+M/XVF7gONOrYp
	 ZYfsdQQi/0RkQ==
From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	robh@kernel.org,
	bhelgaas@google.com,
	p.zabel@pengutronix.de
Cc: claudiu.beznea@tuxon.dev,
	linux-pci@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	stable@vger.kernel.org,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: [PATCH v2 4/7] PCI: rzg3s-host: Create the INTx IRQ domain before setting the chained handlers
Date: Tue,  8 Dec 2026 22:16:02 +0200
Message-ID: <20261208201605.4099948-5-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208201605.4099948-1-claudiu.beznea@kernel.org>
References: <20261208201605.4099948-1-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

rzg3s_pcie_init_irqdomain() installs the chained INTx handlers before
creating the INTx IRQ domain. Since irq_set_chained_handler_and_data()
also enables the interrupt, an INTx interrupt arriving in between is
handled by rzg3s_pcie_intx_irq_handler() while host->intx_domain is
still NULL, which could incorrectly map the hardware IRQ to an unrelated
interrupt. This was identified by Sashiko review.

Move the IRQ domain creation before the loop that installs the chained
handlers.

Fixes: 7ef502fb35b2 ("PCI: Add Renesas RZ/G3S host controller driver")
Cc: stable@vger.kernel.org
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---

Changes in v2:
- adjusted the patch description

Changes since [1]:
- collected tags
- adjusted the patch description as suggested in the review process

[1] https://lore.kernel.org/all/20261019065025.2146539-1-claudiu.beznea@kernel.org

 drivers/pci/controller/pcie-rzg3s-host.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index f6f9b46937fe..22db863677aa 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -1026,6 +1026,16 @@ static int rzg3s_pcie_init_irqdomain(struct rzg3s_pcie_host *host)
 	struct platform_device *pdev = to_platform_device(dev);
 	int i, ret;
 
+	host->intx_domain = irq_domain_create_linear(dev_fwnode(dev),
+						     PCI_NUM_INTX,
+						     &rzg3s_pcie_intx_domain_ops,
+						     host);
+	if (!host->intx_domain) {
+		return dev_err_probe(dev, -EINVAL,
+				     "Failed to add irq domain for INTx IRQs\n");
+	}
+	irq_domain_update_bus_token(host->intx_domain, DOMAIN_BUS_WIRED);
+
 	for (i = 0; i < PCI_NUM_INTX; i++) {
 		char irq_name[5] = {0};
 		int irq;
@@ -1047,18 +1057,6 @@ static int rzg3s_pcie_init_irqdomain(struct rzg3s_pcie_host *host)
 						 host);
 	}
 
-	host->intx_domain = irq_domain_create_linear(dev_fwnode(dev),
-						     PCI_NUM_INTX,
-						     &rzg3s_pcie_intx_domain_ops,
-						     host);
-	if (!host->intx_domain) {
-		ret = -EINVAL;
-		dev_err_probe(dev, ret,
-			      "Failed to add irq domain for INTx IRQs\n");
-		goto teardown_intx;
-	}
-	irq_domain_update_bus_token(host->intx_domain, DOMAIN_BUS_WIRED);
-
 	if (IS_ENABLED(CONFIG_PCI_MSI)) {
 		ret = rzg3s_pcie_init_msi(host);
 
-- 
2.43.0

