Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179290;
	b=cpbFUOaBWE9PW1LiSJhdffgSpp56lsxhgfvdIRHZTn3cmjEwTlI6ypL69OkBJ7v5NEKu
	 SSocK18lmvMH8aUzzunHRydUZJ9XPx+cqa59n+BGtf35X5d0b87nxOc2Pq47M/Ebnv7rn
	 f75YNzB5HDXs4sdJmVQ8hvLdDWj1CTFbWjWqrXRgNw1oJ/I74Y7Rj96xmFo9OUX5M1xVu
	 IYBX9GPB9jDWiETqTORYy5Z+fr7kdLsjtp2Xcd71OjZzu5pMQiVdni4UigEK31H6wfmxH
	 6NbNuftWJspNx7Bbu0AbeEI+BTuJP2UmG5rZbOfVzh2bjPumxcTE5thyaTtheWJ/vHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PyJN1Fr2KJDLpRlajb+gFi5bMI/VDjWODZsaj+BCOJo=;
	b=FCS6ytn5tSv0B8yJfhbDWLpT1zUj+lh9h3DHF80q8ANMkcQsdaRQjaQWvpzfIJULNF/p
	 j4KTYktqUBE3fp2SeCDgsMlFE9Wa4rXFYsM1xw/+65te5pVO8nZscdNc7pIEU51ypUC7a
	 mRbUiWw4gqxXpLkQkdby3kRwqNxJHe+pPUORmV4eKUJAXTvTG9HYHTUSfHTBTLnjEp5pr
	 8HTaybqZ4fwEQLFLqFKK72XGPbuJZelVQurP6ztSITG8WBFdsWQIiGQt8Ec/uIw1Zb8/h
	 DL19K6IHZYaE5AOLVpwnzN3aevGQbizOAWuj2RFMpQpY0EeMQg2g7inr86ALCPgscSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BcTe4T/H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C066606A329;
	Sun, 13 Dec 2026 16:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcTe4T/H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C5761F01562;
	Sun, 13 Dec 2026 16:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179289;
	bh=PyJN1Fr2KJDLpRlajb+gFi5bMI/VDjWODZsaj+BCOJo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BcTe4T/Hzt92NUGD+MfssAjpSD/eeE2KLeYDDBYBohXnWf7t/QrpfIBLyvwFHh7IC
	 ItRrRRnFlI+DM4pBg9WAuVH+ymhS+M3SSmDq8koJNLjl/wIfb8XdA9X5Sh3fUi75pX
	 sme+gveRrbjWlF2OxZhZGk6mD9c0U2+abW4wQoS6sw6GAveubFtu5gWRjL8glI7SlF
	 EiqqL3rHMRYUJFkrkoKvGRXdtkkNSqPFRlrS+CiooxvFAQRfJABJnKe7ZZw/SPu2i6
	 9fHXXFOtgNtcr4YTEZftmOg6oD2iZtFNf3Hmrqu/waJRXQ89tFYPEI7n6qSbqdtuau
	 9izDV1fUMrEjQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Honghui Zhang <honghui.zhang@mediatek.com>,
	linux-pci@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 10/11] PCI: mediatek: Tear down port IRQs and domains on probe failure
Date: Sun, 13 Dec 2026 16:25:06 +0000
Message-ID: <20261213162627.3282537-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213162627.3282537-1-lee@kernel.org>
References: <20261213162627.3282537-1-lee@kernel.org>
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

mtk_pcie_setup_irq() creates the INTx and MSI IRQ domains before
calling platform_get_irq(), leaking those domains if IRQ lookup fails,
and mtk_pcie_probe() omits mtk_pcie_irq_teardown() on the
put_resources error path, leaving chained handlers and IRQ domains
pointing to devm-freed port structures.

Fetch port->irq before creating the IRQ domains, guard port->irq > 0
with synchronize_rcu() between clearing the chained handler and handler
data in mtk_pcie_irq_teardown_port(), and invoke
mtk_pcie_irq_teardown() on the probe error path.

Fixes: b099631df160 ("PCI: mediatek: Add controller support for MT2712 and MT7622")
Closes: https://sashiko.dev/#/bug/linux-883b688b-ee6e-4096-8297-7bb6fe1df17b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/pci/controller/pcie-mediatek.c | 41 +++++++++++++++++---------
 1 file changed, 27 insertions(+), 14 deletions(-)

diff --git a/drivers/pci/controller/pcie-mediatek.c b/drivers/pci/controller/pcie-mediatek.c
index 788396fe9c43..c205737fe419 100644
--- a/drivers/pci/controller/pcie-mediatek.c
+++ b/drivers/pci/controller/pcie-mediatek.c
@@ -542,7 +542,11 @@ static void mtk_pcie_enable_msi(struct mtk_pcie_port *port)
 
 static void mtk_pcie_irq_teardown_port(struct mtk_pcie_port *port)
 {
-	irq_set_chained_handler_and_data(port->irq, NULL, NULL);
+	if (port->irq > 0) {
+		irq_set_chained_handler(port->irq, NULL);
+		synchronize_rcu();
+		irq_set_handler_data(port->irq, NULL);
+	}
 
 	if (port->irq_domain)
 		irq_domain_remove(port->irq_domain);
@@ -552,7 +556,8 @@ static void mtk_pcie_irq_teardown_port(struct mtk_pcie_port *port)
 			irq_domain_remove(port->inner_domain);
 	}
 
-	irq_dispose_mapping(port->irq);
+	if (port->irq > 0)
+		irq_dispose_mapping(port->irq);
 }
 
 static void mtk_pcie_irq_teardown(struct mtk_pcie *pcie)
@@ -658,12 +663,6 @@ static int mtk_pcie_setup_irq(struct mtk_pcie_port *port,
 	struct platform_device *pdev = to_platform_device(dev);
 	int err;
 
-	err = mtk_pcie_init_irq_domain(port, node);
-	if (err) {
-		dev_err(dev, "failed to init PCIe IRQ domain\n");
-		return err;
-	}
-
 	if (of_property_present(dev->of_node, "interrupt-names"))
 		port->irq = platform_get_irq_byname(pdev, "pcie_irq");
 	else
@@ -672,6 +671,12 @@ static int mtk_pcie_setup_irq(struct mtk_pcie_port *port,
 	if (port->irq < 0)
 		return port->irq;
 
+	err = mtk_pcie_init_irq_domain(port, node);
+	if (err) {
+		dev_err(dev, "failed to init PCIe IRQ domain\n");
+		return err;
+	}
+
 	irq_set_chained_handler_and_data(port->irq,
 					 mtk_pcie_intr_handler, port);
 
@@ -1262,24 +1267,26 @@ static int mtk_pcie_setup(struct mtk_pcie *pcie)
 	if (slot < 0) {
 		for_each_available_child_of_node_scoped(node, child) {
 			err = of_pci_get_devfn(child);
-			if (err < 0)
-				return dev_err_probe(dev, err, "failed to get devfn\n");
+			if (err < 0) {
+				err = dev_err_probe(dev, err, "failed to get devfn\n");
+				goto err_irq_teardown;
+			}
 
 			slot = PCI_SLOT(err);
 
 			err = mtk_pcie_parse_port(pcie, child, slot);
 			if (err)
-				return err;
+				goto err_irq_teardown;
 		}
 	} else {
 		err = mtk_pcie_parse_port(pcie, node, slot);
 		if (err)
-			return err;
+			goto err_irq_teardown;
 	}
 
 	err = mtk_pcie_subsys_powerup(pcie);
 	if (err)
-		return err;
+		goto err_irq_teardown;
 
 	/* enable each port, and then check link status */
 	list_for_each_entry_safe(port, tmp, &pcie->ports, list) {
@@ -1295,6 +1302,10 @@ static int mtk_pcie_setup(struct mtk_pcie *pcie)
 		mtk_pcie_subsys_powerdown(pcie);
 
 	return 0;
+
+err_irq_teardown:
+	mtk_pcie_irq_teardown(pcie);
+	return err;
 }
 
 static int mtk_pcie_probe(struct platform_device *pdev)
@@ -1337,8 +1348,10 @@ static int mtk_pcie_probe(struct platform_device *pdev)
 	return 0;
 
 put_resources:
-	if (!list_empty(&pcie->ports))
+	if (!list_empty(&pcie->ports)) {
+		mtk_pcie_irq_teardown(pcie);
 		mtk_pcie_put_resources(pcie);
+	}
 
 	return err;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

