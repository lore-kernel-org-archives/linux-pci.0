Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280678;
	b=MpnuryNaZLjhRrB8LrBWXR16z2Glk701LmuB+ez6eo3OPpxq5tJrN/thOPuLq+/4mVxE
	 z6Tj7XlGIkrq3wYBjIabdZlZwQoy3zRH5Us4ODUit+7nDNxi61/sSa2mIqd9Lgscwrbtz
	 BLHi1PDzQ16wdl7wpBxE6uc+iq4x70BmPVdsGshhmmvIAbHSrHSw/AXt97xvb0HiPppr8
	 JO5xrJm5Inw/m41gq91hLO91YjMQTzdoFSecnDBZ922d4lk4npQLXEy7/SOaSGJ4Hsu6y
	 5f3Okz7no4R8UbkYK2wdK2g2sNZIFk74JupKrk0zb4nNRzkN4SnFCi4wjn+UPghDLXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280678;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=KQpBbJWRxyDGiXXBZeoQzTC5hdz4dAqb1GorbT4eK9E=;
	b=YyBRLG0+kSTmPER/5rzn+jNKOtI1Vs+TsoxEZxR0pYk/veT7aUuw5SU+8HRXqeLbeNpR
	 CuxzqHm6OYVsIzhVNBXUlD7z/FECIUEAQp/8qdTpBZDrMeuSsFjSwqBW2uS6tbAxIfr1H
	 4+DlLggSCSOloaA3nEOTbmLpkXjDambqJIP7bKqum5L6u7mLPW43WbqY139G4A3Y1pEw9
	 OyISqNigslAdXuyEu/G0DUVOAAOs+56jhWRLvPGeeT3zBPlZnVTaB3juUyzEZXQXz7VfM
	 YZYYQbc6kDLWHGkyRKR9lHgS2zFn9cyBiEK+QH74Ois8PEJiw+E9qFVvCcJlXMlfZ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=iZ6q9JG+;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B829D606A337;
	Mon, 14 Dec 2026 20:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B829D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=iZ6q9JG+
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jpBnm5hKWzKnCx;
	Mon, 14 Dec 2026 21:37:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797280668;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=KQpBbJWRxyDGiXXBZeoQzTC5hdz4dAqb1GorbT4eK9E=;
	b=iZ6q9JG+udUN86mL+1ZQhOl1tyJFDDRDHGtAiaN3bfcBCKqMdh9M6vr1yCmWAASsPlvotd
	XCiHq+0pV99CfByywYCpq+rK1Jw5ym+LOs8YYFRCOTFOBHf8hjfXErdolR6CkKDT3X1daC
	3TP2tNRL9H+rQi1yDelnLqRfCJdm53Sq2R76c+EXpMPQi6XX3b27hRFizvew4tWR4htKGg
	vG0LFO+WXph+JTPoLIdHdX5xfwPo0ZrT3y1brtCLmu2D+ZHr01RPfWNZa6K1ScdVJgOG97
	IFNdnlEJCX39l0Hrq+CwUe+zFn1FGSQvo5e/7PmIm2Gnyk0u8VSP0tpEweK8NA==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-pci@vger.kernel.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Koichiro Den <den@valinux.co.jp>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH v2] PCI: rcar-gen4: Use maximum link width from driver data
Date: Mon, 14 Dec 2026 21:37:11 +0100
Message-ID: <20261214203746.321597-1-marek.vasut+renesas@mailbox.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: ca8e7ae778e2449c3d8
X-MBO-RS-META: ag4wha9fk8wjka494zgrepx537gef89p

Stop hard-coding comparison with a magic number, instead use maximum
link width from newly introduced .max_link_width driver data field.
Note that it is not possible to invoke dw_pcie_link_get_max_link_width()
to read out the maximum link width out of the controller registers,
because the controller is not yet initialized enough for that to pass
in rcar_gen4_pcie_common_init(), therefore the driver data approach.
No functional change.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Koichiro Den <den@valinux.co.jp>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Magnus Damm <magnus.damm@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Rob Herring <robh@kernel.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Cc: linux-pci@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org
---
DEPENDS: https://lore.kernel.org/linux-pci/20261202030253.135982-1-marek.vasut+renesas@mailbox.org/
         patch ordering dependency, not functional dependency
---
V2: Drop dependency on SRIS patchset, retain patch ordering dependency on bifurcation fix
---
 drivers/pci/controller/dwc/pcie-rcar-gen4.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
index 7e6eeab812bda..26692a8d48c70 100644
--- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
+++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
@@ -99,6 +99,7 @@ struct rcar_gen4_pcie_drvdata {
 	int (*ltssm_control)(struct rcar_gen4_pcie *rcar, bool enable);
 	int (*speed_control)(struct rcar_gen4_pcie *rcar);
 	enum dw_pcie_device_mode mode;
+	unsigned int max_link_width;
 	bool mrrs_256b_limit;
 	bool bifurcation_supported;
 };
@@ -263,7 +264,7 @@ static int rcar_gen4_pcie_common_init(struct rcar_gen4_pcie *rcar)
 		goto err_unprepare;
 	}
 
-	if (rcar->drvdata->bifurcation_supported && dw->num_lanes < 4)
+	if (rcar->drvdata->bifurcation_supported && dw->num_lanes < rcar->drvdata->max_link_width)
 		val |= BIFUR_MOD_SET_ON;
 
 	writel(val, rcar->base + PCIEMSR0);
@@ -308,7 +309,7 @@ static int rcar_gen4_v4h_v4m_pcie_init(struct rcar_gen4_pcie *rcar)
 	/* R-Car V4H and V4M specific additional initialization. */
 	val = dw_pcie_readl_dbi(dw, PORT_LANE_SKEW);
 	val &= ~PORT_LANE_SKEW_INSERT_MASK;
-	if (dw->num_lanes < 4)
+	if (dw->num_lanes < rcar->drvdata->max_link_width)
 		val |= BIT(6);
 	dw_pcie_writel_dbi(dw, PORT_LANE_SKEW, val);
 
@@ -339,7 +340,7 @@ static int rcar_gen5_pcie_init(struct rcar_gen4_pcie *rcar)
 
 	val = dw_pcie_readl_dbi(dw, PORT_LANE_SKEW);
 	val &= ~PORT_LANE_SKEW_INSERT_MASK;
-	if (dw->num_lanes < 8)
+	if (dw->num_lanes < rcar->drvdata->max_link_width)
 		val |= BIT(6);
 	dw_pcie_writel_dbi(dw, PORT_LANE_SKEW, val);
 
@@ -1139,6 +1140,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_r8a779f0_pcie = {
 	.ltssm_control = r8a779f0_pcie_ltssm_control,
 	.speed_control = rcar_gen4_pcie_speed_control,
 	.mode = DW_PCIE_RC_TYPE,
+	.max_link_width = 4,
 	.mrrs_256b_limit = true,
 	.bifurcation_supported = true,
 };
@@ -1149,6 +1151,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_r8a779f0_pcie_ep = {
 	.ltssm_control = r8a779f0_pcie_ltssm_control,
 	.speed_control = rcar_gen4_pcie_speed_control,
 	.mode = DW_PCIE_EP_TYPE,
+	.max_link_width = 4,
 	.mrrs_256b_limit = true,
 	.bifurcation_supported = true,
 };
@@ -1159,6 +1162,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie = {
 	.ltssm_control = rcar_gen4_pcie_ltssm_control,
 	.speed_control = rcar_gen4_pcie_speed_control,
 	.mode = DW_PCIE_RC_TYPE,
+	.max_link_width = 4,
 	.mrrs_256b_limit = true,
 	.bifurcation_supported = true,
 };
@@ -1169,6 +1173,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie_ep = {
 	.ltssm_control = rcar_gen4_pcie_ltssm_control,
 	.speed_control = rcar_gen4_pcie_speed_control,
 	.mode = DW_PCIE_EP_TYPE,
+	.max_link_width = 4,
 	.mrrs_256b_limit = true,
 	.bifurcation_supported = true,
 };
@@ -1179,6 +1184,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen5_pcie = {
 	.ltssm_control = rcar_gen5_pcie_ltssm_control,
 	.speed_control = rcar_gen5_pcie_speed_control,
 	.mode = DW_PCIE_RC_TYPE,
+	.max_link_width = 8,
 };
 
 static const struct of_device_id rcar_gen4_pcie_of_match[] = {
-- 
2.53.0

