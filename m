Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006537;
	b=ZOZyCWeyyPbJdPAFtxRdQX+T5u+2Tpjz2SYrfPfWEH81jM4MUjaAa8ldE5eGbD1VGbIb
	 JillVsvsWS9jiAWu55HIpxrf8GlKIGxnVMvkaNGMthG8g8a0gf6um0aAc1b6SBz06abml
	 P5I8qDnO1ss0+4TECf6WUYH4Kkxs9ascfzmqavWj3Wt0OE2pjBsWgOR6EePRIUQy422B7
	 yihPv4YSV1SVTg6AYjThmT9+4IV0XVmu4wlvXy0CGDW6fm3Ta/YN8F/uStBuEOOsq/hkl
	 UVTInYwuOdjk4gLY808CdkPrSHLiXqt+vGSTL/78aktQgryH5OXn6JeeSAXx00najjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006537;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=10DzD0CICzbD4ytz3OSCmPWM1xk0YVCAKXrr5lgWGGw=;
	b=P2t2woJKbpOFL2Hzcl3zSamOHqLV+ezvsTG1oI95r/5n3xwbjpNyXUp5dZPji6hs/Zc5
	 /SdoAVXx6em8VRWPiaANCqclaWBdU8frB49ImwaYLU5s3hZA6k+XYvCBcZJlTMhBBqoB0
	 WG/123x/8i+vlMNvJAOgtiZzNMpLTQN3wpaCu6zuohT56RJnjOK3ASnTakTaC/auILHHT
	 B3nnmeRSlg2+VYqmMLiUTftP39dm9gtuuMaq14A/MKq54lAz85sjETRokz2jZUnWvNXcT
	 IP9jrQcd2GxbJEdHt1PHyOGpvA1wLqK5NaugnLHPrqY4EiEgukIbYe5C7rw8mLj/jLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pg721Sq9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C329C606A695;
	Fri, 11 Dec 2026 16:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pg721Sq9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF78B1F01576;
	Fri, 11 Dec 2026 16:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006537;
	bh=10DzD0CICzbD4ytz3OSCmPWM1xk0YVCAKXrr5lgWGGw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pg721Sq9y02oQlWNHXJPPCbLPctksoN9m1OdYQKfOmXh8xKPRkmYifD2AJIxs/d4G
	 Dhtg4utz8ERwLi1yPUGiHIFeL3Pe0BbqssIr/RLyKRx+j5U/0OSNAOuIPINvHtk6ic
	 OakjOsRYlsajSlM0FnKa6NcTOSFJJ4pRYjyEZrFeZiusRwmx/I7XdCCFTMyCT5pbvT
	 E31oWPbwfstBBnJhI0UDoyyE8NXAkw6iojJEqE4brzXROUqU7ZyFpDc4in0V/NuTZ8
	 q+oFxeV6NpG6ATVkfJv9wNgR/1ZYYIhJiwpzNw+SnKCqLO1SIxDMpxHpA0MZ0r5hW2
	 MKOnI3MMxtMlw==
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
Subject: [PATCH 08/12] PCI: dwc: Synchronise in-flight MSI handlers after clearing chained handlers
Date: Fri, 11 Dec 2026 16:26:17 +0000
Message-ID: <20261211162734.32596-9-lee@kernel.org>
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
 drivers/pci/controller/dwc/pcie-designware-host.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index 4983cb458520..2e560dda2545 100644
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

