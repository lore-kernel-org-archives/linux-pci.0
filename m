Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179274;
	b=1yj2czWWRLUSOhX/fH7B/zaS6lpX9R41oL7EcxtywncYBL0OFHXZ9zi2GruimlRl4Abp
	 t/5ALYJKpDNEDBThFjfj1GjHYPm2fZ74CBumb6+gGWkVQ2zy8JSqLtZuf73qAx3q2Q/gw
	 tRMVgtKsVxWQwiBJxA862BiTyjWNMIwUOaIHtJngEQFJytwZBMo1RcUaUlVWxehQxLf2V
	 MFtH+rgkK+GcQ+cs83/TuSifYOLbTsL/j0wWjhLU9BePsz33kQr8P8tSpXlNMgA/x3J6r
	 ucvcZN0tumUvK8q6xfVb3Mhi8v7I1kXquHngT9ElSIPEb3OFjXGLgUlZcEmKWgkXMQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179274;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rCqhC0On5N9sg+LoNRXPLKJn3s9CVlpEnaSDMrO8ksY=;
	b=BPALDL4Z1nyPcLJ5Lh/baklel6OoicYp9fxqxCE9kKysTrd5hsyzCS5bqZ6xq9ciMHYC
	 Jpr/kBIBtydUSjmCXXlvuzvmb5yPwUUPmWrCa+tKvxPtPy+X2aI/EFifrAyBvSz07YLqh
	 3XdN6tdRUKmsYV9J/1yLK+pLP5c3a3AhcOUysuGe2J3nzI9rR3iXRZlKfbljkkuMiZz6r
	 CfVAmeG8rB5FFUSZhJS/nUGNbOK0dqmoQk1fIg/h1D85TKzbm6OwCeRjSizRB5j+S3tgp
	 sf5spDMBcPKdjjzMEneiOQK5M/ZujnQ0ai3ecuUAt1JXzIN6iPC4snyaaGYPjv3tVQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaoAuR5k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12878606A327;
	Sun, 13 Dec 2026 16:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaoAuR5k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB7D91F00936;
	Sun, 13 Dec 2026 16:27:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179273;
	bh=rCqhC0On5N9sg+LoNRXPLKJn3s9CVlpEnaSDMrO8ksY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SaoAuR5kPedRcTUPHiP00INauYT/5m2uKU7dRlfSLIkw0M8Ut+rjNwf5YS4wudJjq
	 5xO9xPV9b1JaHLzIm0iFMYPEHcun8EGOSqU3xpAoU6pS6VEXngabNAi/Yx0cfwCKUD
	 Qjy3BUyBpMMGCfQpqrPGNCPWE+HIOYz5DjzrFpucYbZMhRtZAmW65uqPV+dF24rB2C
	 5bbxOAHWma6Dllc6UXR5wcOE8YlXg8CC78adyVa1dsyPkJTie8ExH0WzlDHQAtNwFO
	 UjjIUPfZiAo2FpZGUJUQtJHjrBtiTqqIkFAhGPlKKDNzvIt11mtnjZm1sror8EXhE4
	 YucLk/1RbU2jg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jingoo Han <jingoohan1@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Marc Zyngier <maz@kernel.org>,
	Gustavo Pimentel <gustavo.pimentel@synopsys.com>,
	linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 08/11] PCI: dwc: Synchronise in-flight MSI handlers after clearing chained handlers
Date: Sun, 13 Dec 2026 16:25:04 +0000
Message-ID: <20261213162627.3282537-9-lee@kernel.org>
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

irq_set_chained_handler_and_data(irq, NULL, NULL) masks the IRQ line
and clears the handler pointer without waiting for an in-flight chained
handler running on another CPU.  When dw_pcie_free_msi() subsequently
removes the MSI IRQ domain or the host controller tears down, an active
dw_chained_msi_isr() can suffer a use-after-free.

Clear the chained handlers first, wait for any in-flight hardirq
handlers to finish with synchronize_rcu(), and only then clear the
handler data.  Calling synchronize_rcu() rather than synchronize_irq()
avoids polling IRQCHIP_STATE_ACTIVE while handle_bad_irq() is installed.

Fixes: 7c5925afbc58 ("PCI: dwc: Move MSI IRQs allocation to IRQ domains hierarchical API")
Closes: https://sashiko.dev/#/bug/linux-a392f803-d749-417f-bb89-17e283cf6476
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/pci/controller/dwc/pcie-designware-host.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index 093e1f9b8bd4..321e1edd97d5 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -238,11 +238,22 @@ EXPORT_SYMBOL_GPL(dw_pcie_allocate_msi_domains);
  */
 void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
 {
+	bool masked = false;
 	u32 ctrl;
 
+	for (ctrl = 0; ctrl < MAX_MSI_CTRLS; ctrl++) {
+		if (pp->msi_irq[ctrl] > 0) {
+			irq_set_chained_handler(pp->msi_irq[ctrl], NULL);
+			masked = true;
+		}
+	}
+
+	if (masked)
+		synchronize_rcu();
+
 	for (ctrl = 0; ctrl < MAX_MSI_CTRLS; ctrl++) {
 		if (pp->msi_irq[ctrl] > 0)
-			irq_set_chained_handler_and_data(pp->msi_irq[ctrl], NULL, NULL);
+			irq_set_handler_data(pp->msi_irq[ctrl], NULL);
 	}
 }
 EXPORT_SYMBOL_GPL(dw_pcie_mask_msi);
-- 
2.56.1.987.g2ec0ab4260-goog

