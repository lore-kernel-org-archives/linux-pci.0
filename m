Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290370;
	b=IopLRE+M5wp7fd2sztYH91hLXyM4QyN4fxhJuYE4DEaT0BjnzSMcc9pwRoeK9S4oMhzz
	 RYbhibhsBha33Es6c04NcSee1Gl/w9eY/Gf6vB0SYUUABqCA39Kb+3w0BXYyhd4DNLYHo
	 88TJZZMRmFxn7mRzo+QCBlBOqd9irI1nGwCmq65xRBaYZVBbkgoehzEyfaa5j1Vo2Y44T
	 BZ11+DE+hoRBJhEZ+CVppX6D74UYU2LwvN5CPIm6WGXBrQP9gOEeolaJSyFD3noPZQEgC
	 ChWBaErjRUqqk+8kpcA4RfrZvyDqSU3fwAEX3bkMfXL1PGO45rr4lWs7Sy0/6g89jcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290370;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6i1nXkfj6QgaeDKI/dDuojpg1ebs2GlM98h6qMTW7hM=;
	b=pJIPYUxV2uDpgfZt8tCikAshEkCnogHti9lqYGd7jUfZhDUimSXm90bZ731E4xgS3gRG
	 ApBeQcwKPDHOSTL7oItO0gFx2rkeTfWTEnRFVvKmtqhD/I+GdeSWoDd7ostSs4XdPIld9
	 NSmPms7J9M/DcKJIv6qm3jv69L8lpcAMopMgKCNPd6uB1AVeCMBlO36BJLURDvO/Vdq8+
	 XlmpiZWmC7wTKzAFwxFILgt+9lFX6yHFIszF6Jyhila3VEb713SyyupMNoqVvJCeRD2kK
	 RB/ZYgE8YrvYgP7NZWCRxcgLhoJPl3IWVb9A01UBYX/HcsL6FsiUkIv+qFJZouKeZPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrwsYOQ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E72606A322;
	Thu,  3 Dec 2026 09:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrwsYOQ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92BAF1F000C1;
	Thu,  3 Dec 2026 09:32:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796290370;
	bh=6i1nXkfj6QgaeDKI/dDuojpg1ebs2GlM98h6qMTW7hM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lrwsYOQ2QVAexx3w4TrE2tw0WBG7wxhaUDXyjjVbIOGebJSJXjqH8X2JG07Vy6MiR
	 u/OmgIRVuYa/PEvqsunaKocus4Ah41Savj2e4B7JQ5JZd2STJqssCYbnLc6kZOOjUY
	 qUrLaYWnQSkkaq2/2srHuxmygjrQLwzpI7lX3MaBLoRyVmYyOWTNiCIPhhSFNi8qtm
	 H2dw9l9EGGO0+QTQ3QVsfFxpHb9wX1EweL9wqQTLC8fwD6nznSfx4h9w2YXwV1CDjy
	 qUIa972Y/b6w4xBVfbQl/6cPDU9w3KKa2aw2j8t/VPcn7uB9KNI01yEc74A9kf7rg6
	 m84t8H2GQGTHg==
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
Subject: [PATCH 5/6] PCI: rzg3s-host: Drop read-modify-write approach for the R/W1C registers
Date: Thu,  3 Dec 2026 11:32:23 +0200
Message-ID: <20261203093224.247349-6-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203093224.247349-1-claudiu.beznea@kernel.org>
References: <20261203093224.247349-1-claudiu.beznea@kernel.org>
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

The AXI registers PCI_PINTRCVIS and PCI_PINTRCVIS_MSI are R/W1C. According
to the RZ/G3S HW manual, Rev. 1.30, R/W1C means "it can be cleared to 0b by
writing 1b. Writing 0b does not change anything."

Drop the read-modify-write approach and make use of this hardware
capability. This avoids clearing unwanted interrupts.

Fixes: 7ef502fb35b2 ("PCI: Add Renesas RZ/G3S host controller driver")
Cc: stable@vger.kernel.org
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---

Changes since [1]:
- collected tags

[1] https://lore.kernel.org/all/20261019065025.2146539-1-claudiu.beznea@kernel.org

 drivers/pci/controller/pcie-rzg3s-host.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index cbe25615eb96..ad75e6895259 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -82,6 +82,7 @@
 #define RZG3S_PCI_MSGRCVIE			0x120
 #define RZG3S_PCI_MSGRCVIE_MSG_RCV		BIT(24)
 
+/* Register is R/W1C, it doesn't require locking. */
 #define RZG3S_PCI_MSGRCVIS			0x124
 #define RZG3S_PCI_MSGRCVIS_MRI			BIT(24)
 
@@ -591,11 +592,10 @@ static irqreturn_t rzg3s_pcie_msi_irq(int irq, void *data)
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
@@ -958,9 +958,8 @@ static void rzg3s_pcie_intx_irq_ack(struct irq_data *d)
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

