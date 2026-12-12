Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797063592;
	b=xwcAj0C0wkIBzRcN66WC98xg+XJ+cm7kaT7bI02RDqTOrGvYYaGOGtHStXnxsnWqDC/l
	 bjfDBXQaIiqzSecNpo1jvbBZO65Zb1i2krQLt3y3oOSEPAa+MysBF1X4UfLmbRnDtEUPn
	 6F7B/KK1zvUUn8vf54frBieErE5DsVltSx/4ZeWHSS7o0ew1n/Bkd1TBG+PdMQrvVWfpC
	 /BG9xmub7I9EePe/rzDik3ztCzYKWnvJ1Wi6WwqbR88K1DHEOL/g1MDa+6o5XXIrQ0wg+
	 vsm1JC9FwtIFIcFGiFuN20xkwHoYNNJGp/3srNE9g3Q9LpkEakGI5nHXZktOqhYGxVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063592;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MebW34kEBdSU4JBPVAd01JlCTzaA+kunfYZu1GIVkU0=;
	b=ud4QBkfmqH0Rkpg9nTZsYnF3No5yciOFFSWMJR+XZRFQ6AFf2L5DFMiNW/aHvPQnhvqc
	 Yu8TSn6gfTJvsz8f3ok9/j3IQKpAy1rZ6D8q7RhjXM3laR0vuh3btTaxLeD78LOpGWoDK
	 8WAwB1qPsyKhWW/ig88ea+uRqvwrxA9SEXgPGYQj5CrKPcdhykJ3700uXyAZMH9W0C8P4
	 k05OjXTxxMx7KeOX2Vquf+W+Rniw9+3euyHZvtmaFGnoESalxGOOE8ueYC8+QVsTbw8jN
	 jboB056c7mTjw61bo3m8K8aahGNMtMlPYUP2kKPC4/YHQavWSzz0zct+FZOEq57QR/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckGbUiW+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9D2606A31A;
	Sat, 12 Dec 2026 08:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckGbUiW+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797063592;
	b=XlayQMnjLttrRs5GGED5fUx1O1hL+M0U+MqIwwHqwOe2W9R8MNE092tWnH+JebdoUzmD
	 ZEmxzvKowMFgJEztLbbAv/hTRGo8rcee2QDs+gsoNd8RIVRmL1ulx5OCCgOkA4oVJmYIt
	 P15JXd9voW/MDxxBTlmLqJc/BUE+lxlTjTbxMsY2imz9QMSExUflkiKdqbXhRwvjxfXX4
	 F5L0bmLMx5isy8yifVtZRBsp/QN9SlQZMB2+3gxTF8eo4bl2JtnOm5Or1ZlMqc0dWtWWB
	 7r/dp4wTkPvRMQRRc9C6Zk2L4jzDUyBWKX1/J2cJzGiPuM2X77cCvidQ8H2sIe7YlOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797063592;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MebW34kEBdSU4JBPVAd01JlCTzaA+kunfYZu1GIVkU0=;
	b=d046ZgsB38fRjmYqTKLlOVjE4AcAwgvZsAiXzAK12L66R4u+mGS2peXHLF5Cq8SHVKHW
	 RnQM1kh2YfaqC97jxPgdo71iqamIPGlPSn1E4rVSYdLUi/9qipS2RxtqV0V3YW4X+Tu93
	 r8aag7AJDLdTdgDyJ/MreaManjDbAnUEJqh8JZr35s9boPfyUSIIp2gbl0TbIVyxeSEv3
	 fG3F79cPAEqt7akUzD0d/L25JxuMGrcdfiQPTsCVV65fgWvwpxLil5ati1cEZMOO3RXbn
	 6Qn8fO/R51l3+93j84VFZlI5NFvOzITUyN9mWJml2ua6lnri1XPUDMZoN1JSpuxgygg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8D3C81F01562;
	Sat, 12 Dec 2026 08:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797063592;
	bh=MebW34kEBdSU4JBPVAd01JlCTzaA+kunfYZu1GIVkU0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ckGbUiW+EDBl1HugVo2Rx/xMz+n0wXanFu3TBIy0adu0cHSDZkf5tPU9m8jDrgvAz
	 FzKvfOd1i1qt+oqdJr86zWr0W5ylJdW5sx+OzJD+cCJc50csYYH2CmOaERA0o8Xm8H
	 1qa3f5rALGQiKzV7cEyN8JBgqPW7agTE3k8EScPL56gdLYE5Qjd61bzOmVnLmKTJnm
	 i/E95O2vs/KEMJh/BCSz+yJq4dh2Nuie5DxeCVtn+C6PvQYKnqxvlEfSUNp4Y4/Oog
	 N8LQYlzDb1z9O66wfV9sVoeE54Z7dDnCKOPwhFhP2cgD6hTBcA0X36DNObIPidoIyc
	 VpFZ3oUX7Hfbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 191B652D39;
	Sat, 12 Dec 2026 08:19:51 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 11:19:49 +0300
Subject: [PATCH v5 1/7] PCI: dwc: Export the multiplexed MSI interrupt
 handler
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-b4-cs7542-pcie-v5-1-896fa694d6f6@gmail.com>
References: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
In-Reply-To: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Krzysztof Wilczynski <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797063589; l=878;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=GTM2dcmwo0iW4jXggjg5oFsaVaBvkKmvAM9TiaW5zOo=;
 b=DsGPrjzbOzHZm/kTSapOORxRLQIgWtvwaQe4LrBWzISM6Sht4HPdimm3litwP35+F2q0tDFxG
 twfcHzvtRpKCJQiLVcn50Sa3mUV7Mm2IOo4k+euVbSUdZVUn0h+3ndm
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Allow modular host glue with a combined application interrupt to dispatch
the internal MSI receiver without installing a second chained handler.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/pci/controller/dwc/pcie-designware-host.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index bbb02458af58..1d076bb62783 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -85,6 +85,7 @@ void dw_handle_msi_irq(struct dw_pcie_rp *pp)
 			generic_handle_demux_domain_irq(pp->msi_irq_domain, irq_off + pos);
 	}
 }
+EXPORT_SYMBOL_GPL(dw_handle_msi_irq);
 
 /* Chained MSI interrupt service routine */
 static void dw_chained_msi_isr(struct irq_desc *desc)

-- 
2.53.0


