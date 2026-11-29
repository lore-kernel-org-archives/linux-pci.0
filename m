Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967059;
	b=tRPuWvuK2INeLyVcRoMWo9XIIV2uMbc0mlDinGiMAiNIHHMaCz9FOmNg4Nkq+2G4KBYo
	 gPa0gKVwl5y0TlT6svYW4uem3J/m3fEiJo58p57CeJw/D3+Kt9aOgT+KqBHjG1tatW0BV
	 gKO09d+bp4o00+jAagTFRs3OCoZf4GNWktnkmbaYdnmZt7pWH6qcE+zDxgrXqmZyMoNcX
	 7/43+9lrYlJHr1/ffZq+mIvqD/t5Q2UOMMn8SAQq7PeJMqOFh3IfWr7kuA+aE/R/v8d4u
	 hw/rHn6ZUcT46NH55chJp4kkqqGrsADauzOMd4N5TofFIysD7iW5YfoEHwvDyW9LcJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967059;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=RIm1nTf41RftqfI6UFSQt8dG3q6WvdvXfSKDSxG2+jg=;
	b=SKPf8E1v/UMDtTl0hdNiWBvCxc7fjuf87iqH/bMs91qEd0uqpx7P2UpTUKmCpcKgImkm
	 tLW2OxXYwHGy43acDspcARg90O0b8ZOH7YwUo9InDJYHiSXVt3fpRTIfGcmN3X2m19Dw7
	 WEXEO23SOh0+KOrac/MiNePe/PeOJKiaEERFQ7lDpa8njwP3PNZaFAvwwtf8MpWt0RSRW
	 LPd5T1A/4JqfKo4+XBhB9W8ljW2iABgmiEcQu2bFNjK2qge59QkyNeShpiPRrapsceyRB
	 rFP8FoBuUq7Bv4BOfG66C4zdbpNIsRz1ydGy3U8KXzqpVXacYNgCsiES7M8WrNGTHtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=grCFITPC;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1720A606A31C;
	Sun, 29 Nov 2026 15:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1720A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=grCFITPC
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jcrzy5scgz8twZ;
	Sun, 29 Nov 2026 16:44:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1795967054;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=RIm1nTf41RftqfI6UFSQt8dG3q6WvdvXfSKDSxG2+jg=;
	b=grCFITPClXkUpm+1qHR9ZWu5boouEXj2fFHzJbWkZrWYy4BUNopqgZsLwqbUBgWY91a5iP
	h4uVnJXeDoV+aESfOKJHRFpegBtihhwzPVy/OSr1dptKrv/AgRGbC3R5u4p5AzBFy2WhnP
	CJYaHmVX1mvk5lbpu8N3LQykMwwKn3Eke2U2fcZbdcH/9iY7Ao8i1F4V8I5Q7mgdABNNrO
	/OisuEfm2s+N80Wcet8lsRMy9k/oKTLJfMWDUyOVfpn8jk1c1vdAnLHBOz0XlXgjuTcmG/
	jwZLrYZh8OGJd5HVRxIrb6Cpq95gGX/5b4gyRESpCRmzQWUB5ysybZN5ECNtpg==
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
Subject: [PATCH] PCI: rcar-gen4: Use maximum link width from driver data
Date: Sun, 29 Nov 2026 16:43:58 +0100
Message-ID: <20261129154412.278616-1-marek.vasut+renesas@mailbox.org>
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
X-MBO-RS-ID: 4ddd707d4aa36af0d29
X-MBO-RS-META: 6epdgdag5o8jsoptxu36agzjfxcod6qb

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
DEPENDS: https://lore.kernel.org/linux-pci/20261129154135.277882-1-marek.vasut+renesas@mailbox.org/
         patch ordering dependency, not functional dependency
---
 drivers/pci/controller/dwc/pcie-rcar-gen4.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
index 758f60b68a61a..a2b7bf03fba4b 100644
--- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
+++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
@@ -99,6 +99,7 @@ struct rcar_gen4_pcie_drvdata {
 	int (*ltssm_control)(struct rcar_gen4_pcie *rcar, bool enable);
 	int (*speed_control)(struct rcar_gen4_pcie *rcar);
 	enum dw_pcie_device_mode mode;
+	unsigned int max_link_width;
 	bool mrrs_256b_limit;
 	bool sris_mode;
 };
@@ -263,7 +264,7 @@ static int rcar_gen4_pcie_common_init(struct rcar_gen4_pcie *rcar)
 		goto err_unprepare;
 	}
 
-	if (dw->num_lanes < 4)
+	if (dw->num_lanes < rcar->drvdata->max_link_width)
 		val |= BIFUR_MOD_SET_ON;
 
 	if (rcar->drvdata->sris_mode)
@@ -311,7 +312,7 @@ static int rcar_gen4_v4h_v4m_pcie_init(struct rcar_gen4_pcie *rcar)
 	/* R-Car V4H and V4M specific additional initialization. */
 	val = dw_pcie_readl_dbi(dw, PORT_LANE_SKEW);
 	val &= ~PORT_LANE_SKEW_INSERT_MASK;
-	if (dw->num_lanes < 4)
+	if (dw->num_lanes < rcar->drvdata->max_link_width)
 		val |= BIT(6);
 	dw_pcie_writel_dbi(dw, PORT_LANE_SKEW, val);
 
@@ -342,7 +343,7 @@ static int rcar_gen5_pcie_init(struct rcar_gen4_pcie *rcar)
 
 	val = dw_pcie_readl_dbi(dw, PORT_LANE_SKEW);
 	val &= ~PORT_LANE_SKEW_INSERT_MASK;
-	if (dw->num_lanes < 8)
+	if (dw->num_lanes < rcar->drvdata->max_link_width)
 		val |= BIT(6);
 	dw_pcie_writel_dbi(dw, PORT_LANE_SKEW, val);
 
@@ -1142,6 +1143,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_r8a779f0_pcie = {
 	.ltssm_control = r8a779f0_pcie_ltssm_control,
 	.speed_control = rcar_gen4_pcie_speed_control,
 	.mode = DW_PCIE_RC_TYPE,
+	.max_link_width = 4,
 	.mrrs_256b_limit = true,
 };
 
@@ -1151,6 +1153,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_r8a779f0_pcie_ep = {
 	.ltssm_control = r8a779f0_pcie_ltssm_control,
 	.speed_control = rcar_gen4_pcie_speed_control,
 	.mode = DW_PCIE_EP_TYPE,
+	.max_link_width = 4,
 	.mrrs_256b_limit = true,
 };
 
@@ -1161,6 +1164,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie = {
 	.speed_control = rcar_gen4_pcie_speed_control,
 	.mode = DW_PCIE_RC_TYPE,
 	.mrrs_256b_limit = true,
+	.max_link_width = 4,
 	.sris_mode = true,
 };
 
@@ -1171,6 +1175,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie_ep = {
 	.speed_control = rcar_gen4_pcie_speed_control,
 	.mode = DW_PCIE_EP_TYPE,
 	.mrrs_256b_limit = true,
+	.max_link_width = 4,
 	.sris_mode = true,
 };
 
@@ -1180,6 +1185,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen5_pcie = {
 	.ltssm_control = rcar_gen5_pcie_ltssm_control,
 	.speed_control = rcar_gen5_pcie_speed_control,
 	.mode = DW_PCIE_RC_TYPE,
+	.max_link_width = 8,
 	.sris_mode = true,
 };
 
-- 
2.53.0

