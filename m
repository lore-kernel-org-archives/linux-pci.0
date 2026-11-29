Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795966908;
	b=eRFL9SGTmuvIKG2eCAL1qEguXdH6OCOFf+Zgu9F9lS9wl9bbVxUtAIcwvP1ajK+tWsa/
	 2KwutUXITRQac0GHpN524sB+8y36ujzPvzFiTHPaxrxI/Xt3Ey04rxrE6NNBSJWBDSK+u
	 pkQ0ZMNWLvq5gtWIHYc44eakAuKObLAnO3lntjVdzWYU86IbcusFvf+gtbYtlv9i0Z4Hm
	 WVoarHwvCVS53XB74WP42xNSA+cPdOw+6zGcbtGGY1ky+sFhOMXYD1C3skcLEaFIiE1V8
	 eKJUGTIxLjTYV/a3x102xuW18KH8QPTPttSo7NMmo53ZTf0xJCcFbaSnK2YIbyL0NpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966908;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=BOU5DLBhrFu4R3cG6jsBMG7JMaRj3bDtEEHl3IiVa3Q=;
	b=CcmdGXI/OaRyA8CtuGj2s65fUdf0TswET7+ioNGcaRs8rURhi3xEg84QkCWCfB59SS1D
	 XEhIX2cYdxjmf1niQb43cbHdmXYnrvsB/k+DBxjqX8kPtBHZDgh6R49GBoACfYCz+c8zE
	 wCQ6rKFEkSiD0k1FUD8mH9nWfTTO43CX8h9hBnlMiMkeLqFBIBXc2W9U6XCOFOn4djxuE
	 AddQbfxhIIv6QLrPKpbHG3r9woTnszwEqmFmZXyc82JZ3fnr9sxm7e8m6iPY9lCo2n70w
	 6nQKylVsOE2f3wp5DcX+1/iESAZLldZdYH3ZqXhaRMxHEbrAkJH19YT3wddNgSnm9Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=lwjH4hDe;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E456606A31C;
	Sun, 29 Nov 2026 15:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E456606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=lwjH4hDe
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jcrwx2ZPzzMlfF;
	Sun, 29 Nov 2026 16:41:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1795966897;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=BOU5DLBhrFu4R3cG6jsBMG7JMaRj3bDtEEHl3IiVa3Q=;
	b=lwjH4hDel3HLZjRfdifW8+Sf+YSRkfzt/IQnZmv7HzvF/HjcUAL4KWsKNgelNff3ARFYuT
	2iIgYzCy1JlohvZjiOC4nC2V/MFr1NaKCxPf4m+59QVF8mbOXw2zgDJhZEWiCdBZRdMISF
	cqkwE+Fo2cbbRRAjdrDrIcGTw41tGcCNVJ5YUsBagFcbr8qFS4Ii2a67FDyM0zzyAIaKgC
	vJ2iFw7mP0jKAiQ5tQ2eSfm6/I9AGiU4SZPylLW6rxdyD9O2zWH6ClsyEFYZGqwPa2jm2/
	esZN9kzsRZsCWlDLROj3YF/Z2e7EMJaRiOnJ9gH51LZi5EGkbyycHp35glA4fQ==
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
Subject: [PATCH] PCI: rcar-gen4: Set SRIS mode in rcar_gen4_pcie_common_init()
Date: Sun, 29 Nov 2026 16:40:52 +0100
Message-ID: <20261129154135.277882-1-marek.vasut+renesas@mailbox.org>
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
X-MBO-RS-META: nukucgqxfk9m41q3cjtt3ad3tnkumzmf
X-MBO-RS-ID: d0302213a04efc09759

Except for R-Car S4 variant of this controller, all other variants of
this PCIe controller set PCIEMSR0 APP_SRIS_MODE bit as part of their
.link_up callback. Simplify this, introduce .sris_mode flag in driver
data and set it for all but R-Car S4 controller, and then set PCIEMSR0
APP_SRIS_MODE bit based on this flag in rcar_gen4_pcie_common_init()
already. Removes one read-modify-write round. No functional change.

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
 drivers/pci/controller/dwc/pcie-rcar-gen4.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
index 2e640110e3910..6fd745099103c 100644
--- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
+++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
@@ -100,6 +100,7 @@ struct rcar_gen4_pcie_drvdata {
 	int (*speed_control)(struct rcar_gen4_pcie *rcar);
 	enum dw_pcie_device_mode mode;
 	bool mrrs_256b_limit;
+	bool sris_mode;
 };
 
 struct rcar_gen4_pcie {
@@ -265,6 +266,9 @@ static int rcar_gen4_pcie_common_init(struct rcar_gen4_pcie *rcar)
 	if (dw->num_lanes < 4)
 		val |= BIFUR_MOD_SET_ON;
 
+	if (rcar->drvdata->sris_mode)
+		val |= APP_SRIS_MODE;
+
 	writel(val, rcar->base + PCIEMSR0);
 
 	ret = reset_control_deassert(dw->core_rsts[DW_PCIE_PWR_RST].rstc);
@@ -1070,10 +1074,6 @@ static int rcar_gen4_pcie_ltssm_control(struct rcar_gen4_pcie *rcar, bool enable
 	val |= PORT_FORCE_LINK_DDFS;
 	dw_pcie_writel_dbi(dw, PORT_FORCE_LINK, val);
 
-	val = readl(rcar->base + PCIEMSR0);
-	val |= APP_SRIS_MODE;
-	writel(val, rcar->base + PCIEMSR0);
-
 	/*
 	 * The R-Car Gen4 datasheet doesn't describe the PHY registers' name.
 	 * But, the initialization procedure describes these offsets. So,
@@ -1157,6 +1157,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie = {
 	.speed_control = rcar_gen4_pcie_speed_control,
 	.mode = DW_PCIE_RC_TYPE,
 	.mrrs_256b_limit = true,
+	.sris_mode = true,
 };
 
 static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie_ep = {
@@ -1166,6 +1167,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie_ep = {
 	.speed_control = rcar_gen4_pcie_speed_control,
 	.mode = DW_PCIE_EP_TYPE,
 	.mrrs_256b_limit = true,
+	.sris_mode = true,
 };
 
 static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen5_pcie = {
@@ -1174,6 +1176,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen5_pcie = {
 	.ltssm_control = rcar_gen5_pcie_ltssm_control,
 	.speed_control = rcar_gen5_pcie_speed_control,
 	.mode = DW_PCIE_RC_TYPE,
+	.sris_mode = true,
 };
 
 static const struct of_device_id rcar_gen4_pcie_of_match[] = {
-- 
2.53.0

