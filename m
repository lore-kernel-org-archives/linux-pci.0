Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555028;
	b=0waOl3B1CoSHl8/KlaFnkm40Aiuy8PCnJqR3ucuju4Fp6+shfUay/tP4h+5o78re1nPi
	 OrOpNnrz6IGQ3Kn4wdS+Kzeq/1KjPmq5VlhIxdjU3x+LmDVsOEocSjrfKTk2yNse0jYUL
	 TQVugOsmkhiEd+EqfNCGs28fnL6+PAdMurF7ZAnvZN5Cb1yVB/uG4AK+OdBKkAGLDCgeH
	 wERmtX4JJvNO8pyzM2bfErGKJ0MJhSVTwh0D6isjP59NAnnst2TWpTn52UF+AbLTv1Lv9
	 swvGvsrPBL0LrqKzYqh1HOjR5eTLibg1sibH3iyorQy6S6D4nyaTW0gaMsGDVVn7DEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555028;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MO4VE1aG2Ghwpg1DMxPXlgg0sdMS9kvE63oYr9zuWmc=;
	b=JOwI5Zbx1CUxuBnVmYvozao0xt/v9zE/r53Ik2fSNwqE7S8QpgJvBWK2KVv/FtrfEGeJ
	 mll3cztZmxS0EOFRcK5ckKxDXbZNdaCpp4RRrJ71qtK5wogTHJxczrnoKBjB5iczh2zjZ
	 h0DNHjgPeRe7PRB3I1NsWhz6QKZh/Z7CY7ytFnonr2RsGPGO1gSLk9BOGuLLX/cy65sbd
	 VPcIq1DPd9ucHWvAQ9tM/Zm0ewDi59AIe96qB3EkriShh1sPHuJAWSnDpm0QKKle45M9z
	 +TeV/kVj/FzOf/1+Rnvyy1JXX09D3f/fyNv+cPVw94OpAho5wElqFrAFmGtBZnAct+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF442606A31F;
	Tue, 29 Dec 2026 14:37:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F09221F000D9;
	Tue, 29 Dec 2026 14:37:04 +0000 (UTC)
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Jingoo Han <jingoohan1@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	linux-pci@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH] PCI: dwc: Rename 'dw_pcie_mask_msi()' to 'dw_pcie_detach_msi()'
Date: Tue, 29 Dec 2026 20:06:45 +0530
Message-ID: <20261229143646.47343-1-manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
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

dw_pcie_mask_msi() is only detaching the chained MSI handlers from the
parent IRQs and not really masking the MSIs. So the API name is misleading
and conflates with the existing 'irq_mask/irq_unmask' callbacks.

So rename it to dw_pcie_detach_msi() to match its working.

Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-designware-host.c | 8 ++++----
 drivers/pci/controller/dwc/pcie-designware.h      | 4 ++--
 drivers/pci/controller/dwc/pcie-qcom.c            | 2 +-
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index a5f3ee85b3b7..6461ece46759 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -228,7 +228,7 @@ int dw_pcie_allocate_msi_domains(struct dw_pcie_rp *pp)
 EXPORT_SYMBOL_GPL(dw_pcie_allocate_msi_domains);
 
 /**
- * dw_pcie_mask_msi - Detach and mask the chained MSI parent interrupt(s)
+ * dw_pcie_detach_msi - Detach the chained MSI handler(s)
  * @pp: DWC PCIe RP private data
  *
  * Detach the chained MSI handler(s), which masks the parent IRQ line(s),
@@ -236,7 +236,7 @@ EXPORT_SYMBOL_GPL(dw_pcie_allocate_msi_domains);
  * dw_pcie_free_msi()). Safe for the shutdown() path, where PCI devices
  * and their MSI descriptors are not removed.
  */
-void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
+void dw_pcie_detach_msi(struct dw_pcie_rp *pp)
 {
 	bool masked = false;
 	u32 ctrl;
@@ -256,11 +256,11 @@ void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
 			irq_set_handler_data(pp->msi_irq[ctrl], NULL);
 	}
 }
-EXPORT_SYMBOL_GPL(dw_pcie_mask_msi);
+EXPORT_SYMBOL_GPL(dw_pcie_detach_msi);
 
 void dw_pcie_free_msi(struct dw_pcie_rp *pp)
 {
-	dw_pcie_mask_msi(pp);
+	dw_pcie_detach_msi(pp);
 
 	irq_domain_remove(pp->msi_irq_domain);
 }
diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
index f5ed1c16256e..e98d2e382592 100644
--- a/drivers/pci/controller/dwc/pcie-designware.h
+++ b/drivers/pci/controller/dwc/pcie-designware.h
@@ -908,7 +908,7 @@ void dw_handle_msi_irq(struct dw_pcie_rp *pp);
 void dw_pcie_msi_init(struct dw_pcie_rp *pp);
 int dw_pcie_msi_host_init(struct dw_pcie_rp *pp);
 void dw_pcie_free_msi(struct dw_pcie_rp *pp);
-void dw_pcie_mask_msi(struct dw_pcie_rp *pp);
+void dw_pcie_detach_msi(struct dw_pcie_rp *pp);
 int dw_pcie_setup_rc(struct dw_pcie_rp *pp);
 int dw_pcie_host_init(struct dw_pcie_rp *pp);
 void dw_pcie_host_deinit(struct dw_pcie_rp *pp);
@@ -939,7 +939,7 @@ static inline int dw_pcie_msi_host_init(struct dw_pcie_rp *pp)
 static inline void dw_pcie_free_msi(struct dw_pcie_rp *pp)
 { }
 
-static inline void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
+static inline void dw_pcie_detach_msi(struct dw_pcie_rp *pp)
 { }
 
 static inline int dw_pcie_setup_rc(struct dw_pcie_rp *pp)
diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index 656541d89bf5..283a1981369d 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -2505,7 +2505,7 @@ static void qcom_pcie_shutdown(struct platform_device *pdev)
 		disable_irq(pcie->global_irq);
 
 	if (pci->pp.use_imsi_rx)
-		dw_pcie_mask_msi(&pci->pp);
+		dw_pcie_detach_msi(&pci->pp);
 
 	if (!pcie->cfg->firmware_managed && !pci->suspended)
 		dw_pcie_suspend_noirq(pci, true);
-- 
2.53.0

