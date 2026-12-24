Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099591;
	b=bLfUvx5zNklnKd3eoue8dU8ojS+DsSL95QnPMf9aKwhBJ3amMhmTiC4G9x0LA6OUHLP7
	 HQGui8m6joKQFWFA0EMW6nE18DbeP9DS1WpGxd9WoTDaS9wTtC2DEdZfnup1uZIWORQv8
	 8rg+xfgix3ksDdE0z3OGJwSNsjUij6RHfaiQZ6CmZBj9Z3Z8g8SHITOw57yFnqwGO1qJV
	 siUJP2gz4MA7pMW7Ad+dZG+g5s6Aimjrth6Gtr44z704962aNM8f7KRRMkLsht+kKCBsI
	 OMt/vVAYj6UNZ75bkFUO+bN/75G5viI2excrbf2+QoGPO4wJ8/Wjpp1lXM/eSK53i7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099591;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y6dsedVK+vSltuYNuzdaS7dVyE8+2iqR+sRiRaOyg9I=;
	b=GvWMpG9J1tH75CjxjEYUSH7hcA/gboIGDb3qxTYlm0Z9dEmWCfXpQelVJSJcP/qcrNhY
	 SEdHlGOP/CmkXJmxWPlRVAht/yeiiobz6dqd/7nHdtCxRbCHgh0OOY9+C6Qb+3XLbRYrM
	 CZM3wwW+QrBIb7babP1BeeNDtz1rt/c+GmTYo/bda2Ik9mm7ByGaz5TlO3Qcn+zCnQ121
	 eSgMYCSbmCbkKqIwes8IkV2PwZZey3fc1vCCcCC+I09DUS7YP4iF3g7W3prXrls/nKcgJ
	 SqecaU0b1j4tTIhnDJ16D090wccFEaXpQ3cNN3p1WmlwLU7oe0Yjlf9cSWRnAhtEkKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52605606A31A;
	Thu, 24 Dec 2026 08:06:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D00C21F000D9;
	Thu, 24 Dec 2026 08:06:26 +0000 (UTC)
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>
Cc: linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Enze Xie <enzexie86@gmail.com>,
	Pratyush Anand <pratyush.anand@gmail.com>,
	Joao Pinto <Joao.Pinto@synopsys.com>
Subject: [PATCH] PCI: dwc-plat: Drop the unused platform_get_irq() code
Date: Thu, 24 Dec 2026 13:36:23 +0530
Message-ID: <20261224080623.21783-1-manivannan.sadhasivam@oss.qualcomm.com>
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

From the initial commit onwards, this driver never used the IRQ index 1
obtained via 'platform_get_irq(pdev, 1)'. It earlier used IRQ index 0, the
'msi' SPI interrupt, but that code got moved to the DWC core with commit
5bcb1757e637 ("PCI: dwc: Move MSI interrupt setup into DWC common code").
Also, the DT binding for this platform mandates a minimum of only one IRQ
('msi'). So this code breaks the platforms that supply only one 'msi' IRQ
like the ARM64 FPGA platform mentioned in the bug report, with the error
below:

  dw-pcie: error -ENXIO: IRQ index 1 not found

Drop this unused code so the driver conforms to the binding.

Fixes: 5a3aa2a8fae4 ("PCI: designware: Add driver for prototyping kits based on ARC SDP")
Reported-by: Enze Xie <enzexie86@gmail.com>
Closes: https://lore.kernel.org/linux-pci/d1676e34-1c4a-4b10-92af-a98f2d9c6279@gmail.com
Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: stable@vger.kernel.org
---
 drivers/pci/controller/dwc/pcie-designware-plat.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware-plat.c b/drivers/pci/controller/dwc/pcie-designware-plat.c
index 14d94e761229..64fc554b0ddc 100644
--- a/drivers/pci/controller/dwc/pcie-designware-plat.c
+++ b/drivers/pci/controller/dwc/pcie-designware-plat.c
@@ -74,10 +74,6 @@ static int dw_plat_add_pcie_port(struct dw_plat_pcie *dw_plat_pcie,
 	struct device *dev = &pdev->dev;
 	int ret;
 
-	pp->irq = platform_get_irq(pdev, 1);
-	if (pp->irq < 0)
-		return pp->irq;
-
 	pp->num_vectors = MAX_MSI_IRQS;
 	pp->ops = &dw_plat_pcie_host_ops;
 
-- 
2.53.0

