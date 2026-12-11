Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006561;
	b=eslJkhEQK3bLAOK/pWMQHHjzVqyW01mIP02H+KaxmMjgnzhsE6kfSIOf78W41qzm+p7c
	 xsxUn/BwDSb6WHiD/4YyV9wl0bIcRIgEnn0Z1MqcCDGHgXCyhi4XwOY5zr2FS4OMR2YEY
	 CzoTpjBU29jhkIvhMJp3GmoY76vQejjo6i7C8HN6US75o1TFbfAeVc0Jz3w+pVCc3vLI5
	 CslTSJnkiOZ3UYss7QpnvPznalcFJyptzXNf8654TlBonGCm+xGJ2i7du1wKoe0EWnEOM
	 hEmDKqNQMRBR+36dcUvNv5QkwOwhyuq4hbpQeYttv/O9vIG978O3zut2at/OX21wXdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WR4UM7fV3X3CCUylkhf/Wty9Rwv+zJXcts1C2cg0fCY=;
	b=SSne6vx4sJ/l/dI7mPJv92ZyoKu6rIVcCD+Nu5ULr30L+G8lLkoG5p3LzbFjlKMN6mvb
	 vKQaOvkxg3/hKKJ/LyGgdqbzzsq9cVauc3Bv5Q6SHxuQH/R7nJjLTJREfahdR9BtDjX7k
	 oQHEtc6b9m9dLDgsKdpaADg0/nn2d2symlDSDZmMC8cuEYPvymjzjXEUazWTPn9yokO/0
	 32sXn2cgr76lfb8HyUUwkPFOWBGRYPu2E4mVQGGujV/7hZ2xLLhH5QFsRVetRPIAwn9Zv
	 nab3eZMa/AHoczU6ufn01PWQwruQ1HVrLGqwB61EgPuctj+aecmki8i26kvI1ugSxvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMk92yAg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A12606A6AC;
	Fri, 11 Dec 2026 16:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMk92yAg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E98021F01563;
	Fri, 11 Dec 2026 16:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006561;
	bh=WR4UM7fV3X3CCUylkhf/Wty9Rwv+zJXcts1C2cg0fCY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QMk92yAgN9T1mqWtehouTSvNbeIfy4fGs4BFpNeu6n5cFYMzk+YCNdht2h/VN/LOP
	 CBCnoUS6pAJfVVVUo5wdVjivCtMQHVFSsuaA9UMeUJEXzCmatLXtl8q0+dAGCDX4X9
	 8jpn3Z+WBubdO3bN3qEda1xZwgSX0mGUnWfxmr++JkvhZPKEBqxsKA0ScI+9EaZ7D8
	 8l87+eF16c/4kLnM3DI8ImGnl1wIyF4y+C7NL58bQFTu7/6Oqj6pj4VbZMewT8lVwF
	 DVqcCVpfm18ANsdSYLW4JCsg0xDt4HHdCxDSl9JlLJyFRjcZxmPDR4xVkq0eBTPXKW
	 IqH0n6qRkLCcw==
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
Subject: [PATCH 11/12] PCI: mediatek: Tear down port IRQs and domains on probe failure
Date: Fri, 11 Dec 2026 16:26:20 +0000
Message-ID: <20261211162734.32596-12-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211162734.32596-1-lee@kernel.org>
References: <20261211162734.32596-1-lee@kernel.org>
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

