Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180587;
	b=Vd8ePrA+nyLuQNgP+vPYz88OWH56KXu+pbv3M/8OiWlLTRE0BUOFs0CH6f5u3wF2gLuv
	 VKeJo31MKODES1mYo/1Konx/a9QjiVT0sGmTNVFrqCx58/cG5wGvQtjnyxw0DRvw2FiQw
	 pfDX4hQmT9Mkzd66EjrIO4U8NnUH76aDLRFk5WOCee8Dwj5s9K0hmYolowtAMeXZOuTkQ
	 8zVoLz6tSvqrg6BtFHMEFQ7EI8v/fxDre8FSCbUSrr1zLS1gWR5x9XX8HrL/wUkF+YgIg
	 qbVnnN/LcJwlWeLflCcbQP2xgodMRL6OdnSfljO2wNSzBK3DRO4zycngmAlab5CJWcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180587;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=DC2s+VIG76VZsYoJAvmW/3/9rjFY+rmHVXS0WXt5zsk=;
	b=mIITDfZBdK8U8l7bSsI2iKEfELZhD9RGfV+unyrPX8IDkxGTJxyV5yFoCzVJ+nf2hVj0
	 dR7a9yLwNeJL2THHe62L/gJGyXnfiLmUeKVpVkHfPy+bhy6tLrDnUP9IiBsmS1MHOgUOB
	 9yBGTC/NtycsrpyZUy4bLy2pH8Br/4iW6cYLD6dQZLrh7Uv5AVbVB88qKsmmIdLfyvnK8
	 H56chANz3jQ8xXw64eLPh4TIYe6A9+Knky1I7MfQAiNjPfd6izuy+d4wbJuCxvonOLR/6
	 3hJOS4wKZNOlrbPFzRYl1YiKgBKGJuruf+1olom2kjdJI+GzwW77jSPOjgSwovTu54A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=jD7P+GoI;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A936606A31A;
	Wed,  2 Dec 2026 03:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A936606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=jD7P+GoI
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jfMy91DMPzMln4;
	Wed, 02 Dec 2026 04:02:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796180577;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=DC2s+VIG76VZsYoJAvmW/3/9rjFY+rmHVXS0WXt5zsk=;
	b=jD7P+GoIyS2QsKXPycpuPS+RCuMqd5JqhVpW5+bNJKeoxh+74x5kGtjS/PVT2GvmtWr4Px
	nW4bg1AIRsOBmLaCEW9uRx3IkKsZKa80im/aihyeKWlRhvWUrLh1p5bKGY7tvEI109v3PN
	/uopcInvUQWFvhjgbBlHAAJZWK8IotKatCNMnPWaemlpIFYFj0wld9DK6t01zSCCs+amjz
	zR93H+1zSXUrub1agpVLUVy5H3xxb0KEL7dXUUF9C59OxpvI8ElXGdmiR1NsP4LAi1Tzbc
	JBRGSYVPgZ9XWScX2kbGZ4gnX7plM09nXZFC9DGUnvqOdVmiMlH+7AgDTl29xA==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-pci@vger.kernel.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	stable@vger.kernel.org,
	Koichiro Den <den@valinux.co.jp>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH] PCI: rcar-gen4: Configure bifurcation only on R-Car Gen4 SoC PCIe controller
Date: Wed,  2 Dec 2026 04:02:39 +0100
Message-ID: <20261202030253.135982-1-marek.vasut+renesas@mailbox.org>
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
X-MBO-RS-META: teompitpxnajxgbxiea1yyoikxfuqt47
X-MBO-RS-ID: 1a5835e87f7304f1841

The R-Car Gen5 SoC PCIe4 controller documentation describes the PCIEMSR0
bits 0 and 1 as reserved. The R-Car Gen4 SoC PCIe controller documentation
describes the PCIEMSR0 bits 0 and 1 as BFRCTNST, bifurcation mode setting.
Set the BFRCTNST bits only on R-Car Gen4 SoC PCIe controllers, and do not
configure those bits on R-Car Gen5 SoC PCIe4 controller.

Fixes: 3283c4db6009 ("PCI: rcar-gen4: Add support for R-Car X5H PCIe4")
Cc: stable@vger.kernel.org
Suggested-by: Koichiro Den <den@valinux.co.jp>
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
 drivers/pci/controller/dwc/pcie-rcar-gen4.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
index 2e640110e3910..ebc2957f6d322 100644
--- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
+++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
@@ -100,6 +100,7 @@ struct rcar_gen4_pcie_drvdata {
 	int (*speed_control)(struct rcar_gen4_pcie *rcar);
 	enum dw_pcie_device_mode mode;
 	bool mrrs_256b_limit;
+	bool bifurcation_supported;
 };
 
 struct rcar_gen4_pcie {
@@ -262,7 +263,7 @@ static int rcar_gen4_pcie_common_init(struct rcar_gen4_pcie *rcar)
 		goto err_unprepare;
 	}
 
-	if (dw->num_lanes < 4)
+	if (rcar->drvdata->bifurcation_supported && dw->num_lanes < 4)
 		val |= BIFUR_MOD_SET_ON;
 
 	writel(val, rcar->base + PCIEMSR0);
@@ -1139,6 +1140,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_r8a779f0_pcie = {
 	.speed_control = rcar_gen4_pcie_speed_control,
 	.mode = DW_PCIE_RC_TYPE,
 	.mrrs_256b_limit = true,
+	.bifurcation_supported = true,
 };
 
 static struct rcar_gen4_pcie_drvdata drvdata_r8a779f0_pcie_ep = {
@@ -1148,6 +1150,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_r8a779f0_pcie_ep = {
 	.speed_control = rcar_gen4_pcie_speed_control,
 	.mode = DW_PCIE_EP_TYPE,
 	.mrrs_256b_limit = true,
+	.bifurcation_supported = true,
 };
 
 static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie = {
@@ -1157,6 +1160,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie = {
 	.speed_control = rcar_gen4_pcie_speed_control,
 	.mode = DW_PCIE_RC_TYPE,
 	.mrrs_256b_limit = true,
+	.bifurcation_supported = true,
 };
 
 static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie_ep = {
@@ -1166,6 +1170,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie_ep = {
 	.speed_control = rcar_gen4_pcie_speed_control,
 	.mode = DW_PCIE_EP_TYPE,
 	.mrrs_256b_limit = true,
+	.bifurcation_supported = true,
 };
 
 static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen5_pcie = {
-- 
2.53.0

