Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761000;
	b=LsrTZc9AbwUBE6PBPSQDfTxtlg7KaEYrJLCAGKDe0//cJ0aNl2wOsmLKmfbRBquNcbx9
	 VmAEwNmX9uBEVKE51CdNuZHjGl8TS9SCx1eYxO3vmHe5XvmSJwHch6SBZeU+PA+TBcu9h
	 dOlz7kzEYmhtbWew61UrWEVJ/tEsePA1FhaaWis55WjwoaAGhHyZUq/J5nXC9dapDC5hp
	 SBTLvNbjyulS+HcXOrh26DGLFtaWMJJ6tRf3iyN+a33t9gUOLC1gEXgsfsc0Ox1wmIZBC
	 aI2H6xRPASQleMhaz1ozFJu5p/PlYfPu3wNhaK1nfdC0AB+VuDCD28VewKU3UXmRUeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761000;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PmNsymSIiuFgzTwLd9gtdS8SmQlM20wlXR5qMQYQJGQ=;
	b=h2IrjKauByxVwsrH9/+mI5tJ/IAeC/dYGQQOlzoiegh5DeMOQGpvUdarX4w+cR0M55L9
	 g6Vpw2lS4kgoNfAhz2xkp5b/pbuy4m0/6y2DPP+grID6HNISPadsIbRFsaTQWxStyNqQI
	 joFs+euvGWNYgm3dJXtpWFjDHZvAud5OXrGHRvbxQ64jdZzMfXAPDkEvoG59U2m4TSMV/
	 YCUwT3Ld/RLnEVO5a6JjUjj/LZzNRazJfB766ooG7OVvEHAzwFsIoDExnKbFCUSMA75LG
	 zXSD/5OzMKqqEhgMU9vbC4YPT6zzBrdH7/92Dj8v3K/nJ+IFIXFVoVOD8DxODJoP0qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4ZCrhgf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 070C0606A31D;
	Tue,  8 Dec 2026 20:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4ZCrhgf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B80A21F0092B;
	Tue,  8 Dec 2026 20:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760999;
	bh=PmNsymSIiuFgzTwLd9gtdS8SmQlM20wlXR5qMQYQJGQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H4ZCrhgfTi383HXSzBYV4notq3bsr3nFP+ebq8UpePB7V+Lg1CcQviwMFNCfaitXT
	 cv/IVgUJtvcLC8kzq9sh56LDBLCkv+/TcIx6hjlr7tQcLhD2K6fIWW/1fxs5U5ayFE
	 GaP5B10l/gPlz4KeMuLr5T9MtX5t/HcLLqjxApzFAxwSAU7aJUByccncI0Hk2rx+yq
	 CInNcK7UWzF/qcqaoCcNNS24KKUMV5jcC/4l9IVnuF7Lme8oDxauLaWTU4HnHuvaEd
	 nFhpsfAG+hlecbRTsVC9+cRg7Kx2aS6X3fx/4+NuyeOv7j17sO16PiAL/yJjBqC77J
	 J6yl1zFfyCwfQ==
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
Subject: [PATCH v2 6/7] PCI: rzg3s-host: Drop read-modify-write approach for the R/W1C registers
Date: Tue,  8 Dec 2026 22:16:04 +0200
Message-ID: <20261208201605.4099948-7-claudiu.beznea@kernel.org>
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

The AXI registers PCI_PINTRCVIS and PCI_MSGRCVIS are R/W1C. According to
the RZ/G3S HW manual, Rev. 1.30, R/W1C means "it can be cleared to 0b by
writing 1b. Writing 0b does not change anything."

Drop the read-modify-write approach and make use of this hardware
capability. This avoids clearing unwanted interrupts.

Fixes: 7ef502fb35b2 ("PCI: Add Renesas RZ/G3S host controller driver")
Cc: stable@vger.kernel.org
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---

Changes in v2:
- adjusted the patch description

Changes since [1]:
- collected tags

[1] https://lore.kernel.org/all/20261019065025.2146539-1-claudiu.beznea@kernel.org

 drivers/pci/controller/pcie-rzg3s-host.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 537d8469ce38..97bd9f0128df 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -82,6 +82,7 @@
 #define RZG3S_PCI_MSGRCVIE			0x120
 #define RZG3S_PCI_MSGRCVIE_MSG_RCV		BIT(24)
 
+/* Register is R/W1C, it doesn't require locking. */
 #define RZG3S_PCI_MSGRCVIS			0x124
 #define RZG3S_PCI_MSGRCVIS_MRI			BIT(24)
 
@@ -593,11 +594,10 @@ static irqreturn_t rzg3s_pcie_msi_irq(int irq, void *data)
 		return IRQ_NONE;
 
 	/* Clear the MSI */
-	rzg3s_pcie_update_bits(host->axi, RZG3S_PCI_PINTRCVIS,
-			       RZG3S_PCI_PINTRCVIS_MSI,
-			       RZG3S_PCI_PINTRCVIS_MSI);
-	rzg3s_pcie_update_bits(host->axi, RZG3S_PCI_MSGRCVIS,
-			       RZG3S_PCI_MSGRCVIS_MRI, RZG3S_PCI_MSGRCVIS_MRI);
+	writel_relaxed(RZG3S_PCI_PINTRCVIS_MSI,
+		       host->axi + RZG3S_PCI_PINTRCVIS);
+	writel_relaxed(RZG3S_PCI_MSGRCVIS_MRI,
+		       host->axi + RZG3S_PCI_MSGRCVIS);
 
 	for (u8 reg_id = 0; reg_id < regs; reg_id++) {
 		status = readl_relaxed(host->axi + RZG3S_PCI_MSIRS(reg_id));
@@ -960,9 +960,8 @@ static void rzg3s_pcie_intx_irq_ack(struct irq_data *d)
 {
 	struct rzg3s_pcie_host *host = irq_data_get_irq_chip_data(d);
 
-	rzg3s_pcie_update_bits(host->axi, RZG3S_PCI_PINTRCVIS,
-			       RZG3S_PCI_PINTRCVIS_INTX(d->hwirq),
-			       RZG3S_PCI_PINTRCVIS_INTX(d->hwirq));
+	writel_relaxed(RZG3S_PCI_PINTRCVIS_INTX(d->hwirq),
+		       host->axi + RZG3S_PCI_PINTRCVIS);
 }
 
 static void rzg3s_pcie_intx_irq_mask(struct irq_data *d)
-- 
2.43.0

