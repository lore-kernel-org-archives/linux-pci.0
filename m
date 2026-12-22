Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797915857;
	b=kzTFx5yReiZdT7MoWOHBch9UlppvcWVapLliMFPOxNuthDdpxHDYZi91BO5BGw8GSc2s
	 Z8RxmlnbkygWuO6pT97NQ1DzfOHMHJZ6HDDuq4E/B/dZ2PzEzRmC/qU/AdVKTHbuJwM+m
	 1v0enElxemGCtV39X97LAesZoeU4a//gvY9cvkqjREwuIoxVIlLgclYQta3l16XmFpRsR
	 LZI9F4/rAXclC+o5mhRZ1tYrPkd0SABcdkqElCKRDc62AR8Gt38Zs4WqDDcD+q/1PkgBr
	 bchOMFribWkLIRlmmpN4/JwO0kFUh47P9sLAAr700GzwFI33pV2SMzKMM/f+dBN91vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915857;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kxOZM3AM2wdbCtf2tTxExVUMUpL2+P8BHXFmmdhDcgU=;
	b=ejGyw5oNPGS1hIRqVYNlUcAHr3R/XUoHNvhsuH9Zvht6g39AuI6GdKWwE227sr8QYiSR
	 eeE0KML/bH2HbwyD0OXOhJglV10J8gVCbFB3zAuFzqWUxUdzLSUy5XYYiJ6vha0BYNlMr
	 4hZ2Mzr2TfQF4WYprKKmqzQxn4YNBk+vVFOm+ny9HZ2k/nMO+2Qi4No5EovYeqDtSmHgO
	 HXNTZ8eBVqzbhyXwkZzhgAb4NCRszZ6kBBIxzHip4P7gwnmkhevKVhPnxUPqGP+iIpl8a
	 KDBiSyS2rWKwKJoIKCcsJ/BviFMs2C5qn/5oYKMuiiEj5rJcB1pYpfPnRSe/m20RlkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTFTV8iw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3595D606A333;
	Tue, 22 Dec 2026 05:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTFTV8iw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797915856;
	b=G47u+NXDQd8g2WM3klII2obiAfbb1RCIIqbWcMT7+95hZT2qJ56xfC4C/T/jE9VA5Quh
	 00vARNQRGxhj/5+HnUReBFUPzTtMDnOwgDkimdWEr0PKYZhzPaTTOtGFzj8DFth3ST1dA
	 I5ahS4O81h08cRSBglF/F8+MsSTHMcpDydchWwnoM7JqEBa/gStNm33XM/hXjaXCYyzqH
	 k9n3wDVcViGlGgLeeN8o0aeWWHJxHhhhdqyfsM5xqZr2n0aPloBTDZBtpu/0uVG9orI3i
	 +4VONiIcmx0ahWu6VOZ7V9K6eiSKd9u61AOdctrJHfzRPylTk8b/7swchLLotKrRh+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797915856;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kxOZM3AM2wdbCtf2tTxExVUMUpL2+P8BHXFmmdhDcgU=;
	b=JxD1WaLYt+hp9upQxHH0xoGPqSettjzcUWVpn47ckiAw5mQworJjR63t3x3ASg1KDfKR
	 sa01iR4VPkTCk1cpZRM6aOMLVZw+r76GZmALdvBGMbubcbed6FRf1CNQgfC4RIdJi8vOf
	 EKhvKZURNzDQydjzeq7lNeqzW/NHE5UyA+MjbMRBxkgqPtvx/H3JSGZGQm4eQT0TvKX7k
	 GLZV5udCEgOeJPDrZHfwl/X3bcieNspuJGTpCOVdXbInJlBwBfbVjvAtnhwJoeWFbonPg
	 TxQkBYYJV/0grOXUTbPkhxCiI5WL0n+MdLrMocMcSXhw1eq6CNRWoGOpQbNuyMM9zzg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4744C1F000DA;
	Tue, 22 Dec 2026 05:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797915856;
	bh=kxOZM3AM2wdbCtf2tTxExVUMUpL2+P8BHXFmmdhDcgU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oTFTV8iwRQqEvIVMTZRdUJy958Jb4TSRLMwmv5PXbt3yH7tv5n3lBrYZcG9RZ8CAN
	 AXUZY6HkwM2x8K5AVCFwwGh4X+qfHOSbjAPwZ9ABTiEe9F0H4HPfAaCy9EVFE6EVr5
	 WZqikWv4GDgsZLXWs9/F4Vdcam7OF9QvRMsnxMSqwddcxbUZPSIrzFTneVolibL4JY
	 Pv0sSgeis2pCPcOUTbxWw7OzbzlEFxr7OjtKqbJ4iPNpM8H7G2POje+Cc/wMiWsSsY
	 Iw7tC1ir7eQ+PM068R07b4lpU1axLvbDNgtT8G+i8kd6IohMYBgfpqFegUGhyvuXU3
	 XYUvIL5arVoiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CD4B3565F3;
	Tue, 22 Dec 2026 05:04:15 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Tue, 22 Dec 2026 05:04:09 +0000
Subject: [PATCH v3 1/2] PCI: dwc: Let drivers set the advertised L0s exit
 latency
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
Message-Id: <20261222-b4-pci-meson-n-fts-v3-1-5f84858b41d5@iav.lv>
References: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
In-Reply-To: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
To: Yue Wang <yue.wang@Amlogic.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Heiko Stuebner <heiko@sntech.de>, Hanjie Lin <hanjie.lin@amlogic.com>, 
 Jingoo Han <jingoohan1@gmail.com>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Lucas Tanure <tanure@linux.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, linux-rockchip@lists.infradead.org, 
 stable@vger.kernel.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2311; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=CezJvCnTs4EPYKzdYibYcT4gv2YKZRPvvY3SRMcHOWc=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNlaLGc5ToesnGuiWnYw+s3FXt35WRU61cK7UqPXH1owN
 eV3clx6RykLgxgXg6yYIsuEQxq3MpZc/evvYf4AZg4rE8gQBi5OAZhI5F6GPzybVCd8FLxw8XN7
 Fc8KoZhaG2/vaSfkZJ89UO97rmvdd4aR4c/mBSedff+ukTtbHlXCkylSF2Eyi9Hk8eyrS0J3vHw
 YwAQA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

A driver can raise N_FTS through struct dw_pcie, but the L0s Exit Latency
in Link Capabilities stays at the hardware default.  A larger N_FTS makes
the exit from L0s longer, so the advertised latency can end up too low,
and the ASPM core relies on it to decide whether to enable L0s.

Add l0s_exit_latency next to n_fts and program it in dw_pcie_setup().
Zero keeps the hardware default, so nothing changes for the drivers that
do not set it.

Suggested-by: Shawn Lin <shawn.lin@rock-chips.com>
Cc: stable@vger.kernel.org # 6.18.x
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/pci/controller/dwc/pcie-designware.c | 9 +++++++++
 drivers/pci/controller/dwc/pcie-designware.h | 1 +
 2 files changed, 10 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
index f7d22a7a1f4f..f6df5ba454ae 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -1270,6 +1270,7 @@ void dw_pcie_program_t_power_on(struct dw_pcie *pci, u32 t_power_on)
 
 void dw_pcie_setup(struct dw_pcie *pci)
 {
+	u8 offset;
 	u32 val;
 
 	dw_pcie_link_set_max_speed(pci);
@@ -1291,6 +1292,14 @@ void dw_pcie_setup(struct dw_pcie *pci)
 		dw_pcie_writel_dbi(pci, LINK_WIDTH_SPEED_CTRL, val);
 	}
 
+	/* Configure the advertised L0s Exit Latency */
+	if (pci->l0s_exit_latency) {
+		offset = dw_pcie_get_pcie_cap(pci);
+		val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_LNKCAP);
+		FIELD_MODIFY(PCI_EXP_LNKCAP_L0SEL, &val, pci->l0s_exit_latency);
+		dw_pcie_writel_dbi(pci, offset + PCI_EXP_LNKCAP, val);
+	}
+
 	if (dw_pcie_cap_is(pci, CDM_CHECK)) {
 		val = dw_pcie_readl_dbi(pci, PCIE_PL_CHK_REG_CONTROL_STATUS);
 		val |= PCIE_PL_CHK_REG_CHK_REG_CONTINUOUS |
diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
index f5ed1c16256e..90b45fde14cf 100644
--- a/drivers/pci/controller/dwc/pcie-designware.h
+++ b/drivers/pci/controller/dwc/pcie-designware.h
@@ -570,6 +570,7 @@ struct dw_pcie {
 	int			num_lanes;
 	int			max_link_speed;
 	u8			n_fts[2];
+	u8			l0s_exit_latency;	/* L0SEL, 0: default */
 	struct dw_edma_chip	edma;
 	phys_addr_t		edma_reg_phys;
 	resource_size_t		edma_reg_size;

-- 
2.53.0


