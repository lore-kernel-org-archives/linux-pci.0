Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555822;
	b=v93mgFAWfsAwSM8p09HIcFtL89Z9iHEDtKp/e5n2yXJfzqCdvPchOrTXQftOvzvQS4Yj
	 SxJJFxniPF7g7rZW4Dm1vxdqEUjsr94q3sTcW4NAwDoWrdfD8ph0flrxHaCpF+5S2EocB
	 jgbihgJSZYdRk/mOISfIN9DvYnNUhQPHsIxE5rKHCaj0Hy86xQIvWszh/4NkHUvEY/wvS
	 ucG7iOwQgFn9o5WulCmgdoTV4yh5/a/4qFSEpi2DAAloz1nNY6XHp7JEYMvIyKWLwVw5v
	 /C3pTmJVOL+IaU6ejMgQ7g1YiZpdMqMLY/0/qDjzXJM2YYyffMQ8Nubqz3nCJ66XoEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555822;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5Rz9CkBlDYy5cKyGVmBep5MdK9NQ375coWEQUE0Wn0A=;
	b=MtDPxf1soiXg5R8t8FoklxZzGZhV0E7ufFVGAJa5i8TX+ot6dFp+O+BYmFZXbfzfSPUt
	 Ts6huPRLtBQ+4pv1LWfFEQdIA96snnLogqU1Cd4JMmluawLriJ7HJTXjvjiX444xd2Ft4
	 O4KQmqSRp+M5iPSHfoNDkpACzxrReHERQ+/pwPlINZ5ni7Ma56TX9fonVIwWSN7FZXmvh
	 s+hECDSlvUXQ+XmZlLRWWJJH22cpfLjwgOrbv/tzIYBNTTBZtTwjrDVSNrYiNxv4iAU53
	 PjjVWffVmLzskg2QmC24CTDpIsxjSG0TWt0OUx9zeg0w4XntkukDRc3gGnp2iWWS38A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21B0606A31F
	for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 14:50:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BEAA1F000DA;
	Tue, 29 Dec 2026 14:50:17 +0000 (UTC)
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Jingoo Han <jingoohan1@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Johan Hovold <johan+linaro@kernel.org>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	linux-pci@vger.kernel.org
Subject: [PATCH] PCI: dwc: Bound dw_pcie_detach_msi() loops by num_ctrls
Date: Tue, 29 Dec 2026 20:20:09 +0530
Message-ID: <20261229145010.49253-1-manivannan.sadhasivam@oss.qualcomm.com>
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

dw_pcie_detach_msi() walks the parent MSI IRQs up to MAX_MSI_CTRLS, but
dw_pcie_msi_host_init() only attaches the chained handlers up to
'num_ctrls' (pp->num_vectors / MAX_MSI_IRQS_PER_CTRL). On platforms that
describe more "msiX" lines in DT than the driver's 'num_vectors' uses, such
as qcom,pcie-sa8255p, the detach loop then touches parent IRQs that were
never used.

Avoid this unnecessary work by bounding both loops by 'num_ctrls'.

Fixes: db388348acff ("PCI: dwc: Convert struct pcie_port.msi_irq to an array")
Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-designware-host.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index 6461ece46759..df629d5df5da 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -239,9 +239,11 @@ EXPORT_SYMBOL_GPL(dw_pcie_allocate_msi_domains);
 void dw_pcie_detach_msi(struct dw_pcie_rp *pp)
 {
 	bool masked = false;
-	u32 ctrl;
+	u32 ctrl, num_ctrls;
 
-	for (ctrl = 0; ctrl < MAX_MSI_CTRLS; ctrl++) {
+	num_ctrls = pp->num_vectors / MAX_MSI_IRQS_PER_CTRL;
+
+	for (ctrl = 0; ctrl < num_ctrls; ctrl++) {
 		if (pp->msi_irq[ctrl] > 0) {
 			irq_set_chained_handler(pp->msi_irq[ctrl], NULL);
 			masked = true;
@@ -251,7 +253,7 @@ void dw_pcie_detach_msi(struct dw_pcie_rp *pp)
 	if (masked)
 		synchronize_rcu();
 
-	for (ctrl = 0; ctrl < MAX_MSI_CTRLS; ctrl++) {
+	for (ctrl = 0; ctrl < num_ctrls; ctrl++) {
 		if (pp->msi_irq[ctrl] > 0)
 			irq_set_handler_data(pp->msi_irq[ctrl], NULL);
 	}
-- 
2.53.0

