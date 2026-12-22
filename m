Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797915857;
	b=yKpWUbKcX4ffZwWVhB2qe/HlLndSxyjRfG/jF9nLh9Pb3gaWAfPMnk48cNLLqrmbKQKh
	 L94gNRWdaFjXV3jlP7ai34c5lXNRPBrt4i1B260vPacDgmMQibf0VQmE1YEBy6L80JxGa
	 n2ZOrwwj0ztMu9UXIK342DVGmt11O7SW5agcQONGviLo/uIezwgvsJ9+8OCGq9pRati3U
	 xoAtnoqSt5E42jh7hKbMnpEHPavCDK55rBJ0AsRYhxjirmdOFoRo+LDH1mT9P06la6GIz
	 gnNI6Dd4+xaCxAnx3QY8I/NpXgr30ihK/IyTWOpDrNSJxGPdFYDGbvCE8uKopCRtNIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915857;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3WQQN0DOUMdv0tjRwqYZ9ONM38eMQ3raGSBlw38YqsU=;
	b=WdYpxKwdjrmH9WXP0EJxtNEqIji3L+RVgOWrXgivKlIGS8zsOqieYSux53ghe8QeJp36
	 DwLXoyntP3KcxYk0RgnG0hn5TzcNXbbheqOlU6LoGtK2iOlNRk5/8dcWI82biLzAkSHnB
	 LiAd2hnm1W9Yw/f33577MI+/ICg+zS50V3Rkcbfyd0v201RciqQvhqPEZPSlOXZARCmui
	 3XQjNbKZfFAztB58EUtSuY/aST3TwWMAq72h8WdugOuwX03/Q63HaEQQzTycaWVrdIJGr
	 +fS4Qb8T6p0REquqVeeZ9modhawmSpW4dRC0ESncizShLO1uwE8X2t7zPk/Vz0IXI+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+K5y2cD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 435C1606A338;
	Tue, 22 Dec 2026 05:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+K5y2cD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797915857;
	b=yhwy14c7byEBEmSH8V3PWjH6tkse/saYV7jSD9Mq8zaJaooRMbvFoKPsvuVloy30JkWx
	 4VND19Q4whe/desUJIxncdacHs9lWxagdaZp3NMkbSp2AwQ7qxLpuUzeLlT0qoisx9/+w
	 a7gKQvjFSK9YskFkaIfjGkD5T94nyUOxKUohCW9y/E5Sic4RXuerpP6hyAlmkPBC64GdB
	 xL/Qjb2092Jd+0whP8qU/wWsxYmtkPG7xXCUvRp+buihOZ0GDzChdMXB/sRZgl87pS1dY
	 qHtB2KYWfMfZ+nV0irhgKTi8/MoKT07K9wTHyYGsKos3VFCy3+xuWAbaEn92Fbq4ziA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797915857;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3WQQN0DOUMdv0tjRwqYZ9ONM38eMQ3raGSBlw38YqsU=;
	b=Hdb7fpBl/jOMBb0LTObldfblTuQ43UDefhKvzm8eUepRvT+U3tatNB7fOSJIOco3aRt9
	 SAzkqVZMSZNYD4lnsel6C/Na4u6jcGaJNsSYJ3rmDEZ8dk0BQ0t924/AZu8ZvWTVYLRpL
	 JbSuVmiX0YI/hXJcx/ln7A70y5HaudUrvadUxL6bl4OTT+TaL2/tfvT0JxrpE3obxgc3I
	 sIgQOo4G7Ls0hCv5CsFksYTcvqsLOt1dxeS1+JjHzK9rMmFsMU6s1b3f81X+EkXxCGk1S
	 eu63loDduzdR9AOJIgDQHhxciBQPQtmgP7sMZNvGhlxz98URgjDUQwPB9JXmjV+6B0w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E6211F000DB;
	Tue, 22 Dec 2026 05:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797915857;
	bh=3WQQN0DOUMdv0tjRwqYZ9ONM38eMQ3raGSBlw38YqsU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=P+K5y2cDTjqBysT64aap6TZ54YLXtUAPQ+UzP4H9gaNVVRnEjf+CVvwAG/0S+iyLh
	 j7vhOPgFFRX4+Dt1o3GdAKRb8pg8jUWjTsbmNMtIYCQGwEyvXSfDWeZ85o4eD/arso
	 3fcNfsiOOvXJ2Plo8iK5dQ+cxXr8edbX/UTQVuFQbTCoinx/1qzMJwNHZ58Z/Q7Ka0
	 4f2D823NAps3MH35rdO9CNheUNL3xBh8u21Z8X/rluRPlu4RFEryxFfLiXYCvgaedg
	 qz5fllATN1c0opSiqQ2FK45cyPhUYNvR0ri5zWWH5Eec5PuOrUGJrl4K0VnCbwst+9
	 BF53OYupj1+FA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0F97D56626;
	Tue, 22 Dec 2026 05:04:16 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Tue, 22 Dec 2026 05:04:10 +0000
Subject: [PATCH v3 2/2] PCI: meson: Raise N_FTS and advertise the matching
 L0s exit latency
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
Message-Id: <20261222-b4-pci-meson-n-fts-v3-2-5f84858b41d5@iav.lv>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3497; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=tSHGwHpFPgbDoh/UKMinpTWc8kGwBkG2M848fGaEmzo=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNlaLOd+hy6u9JuV9mKnn7i/A9u/wq/vdYNszGKXXww7E
 FtwOrOyo5SFQYyLQVZMkWXCIY1bGUuu/vX3MH8AM4eVCWQIAxenAEzkfxHD/5wZ+6t2l4kccI7d
 J6n0Pmh1tHkF84OguSf2PVszv06kQIrhf0Ht/9VLs85obHiZ0rxcePIb7aqI6qAPn7Rvc3/j6Fb
 /xwoA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

The driver leaves N_FTS, the number of Fast Training Sequences the Root
Port needs to get out of L0s, at the hardware default of 44.  On
ODROID-HC4 (SM1, ASM1061 SATA behind the port, 5 GT/s x1) the link then
drops when ASPM L0s and L1 are both on: rebinding ahci, which resets the
SATA ports, loses the ASM1061 after 2 to 17 rounds, and it stays lost
until PERST#.
Since v6.18 the ASPM core turns both states on by default on devicetree
platforms if both ends of the link support them.

More FTS make the loss rarer: it came in rounds 6 and 11 with 128, in
round 101 with 192, and not at all in 1700 rounds with 255.  Set 255, the
maximum, as pcie-dw-rockchip does.

255 FTS take 4.08 us at 2.5 GT/s, but the Root Port advertises an L0s
exit latency of 512 ns to 1 us.  Advertise more than 4 us, so that the
ASPM core leaves L0s towards the Root Port off for any endpoint that sets
a limit.  The ASM1061 accepts at most 1 us; ODROID-HC4 now runs with L1
only.

Keep both values in match data, so that a controller that needs other
ones can have them.

Fixes: 9c0ef6d34fdb ("PCI: amlogic: Add the Amlogic Meson PCIe controller driver")
Cc: stable@vger.kernel.org # 6.18.x
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/pci/controller/dwc/pci-meson.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
index fcfdd032d925..a7c9bc31a0e5 100644
--- a/drivers/pci/controller/dwc/pci-meson.c
+++ b/drivers/pci/controller/dwc/pci-meson.c
@@ -9,6 +9,7 @@
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
+#include <linux/of.h>
 #include <linux/pci.h>
 #include <linux/platform_device.h>
 #include <linux/reset.h>
@@ -59,6 +60,11 @@ struct meson_pcie_rc_reset {
 	struct reset_control *apb;
 };
 
+struct meson_pcie_of_data {
+	u8 n_fts;		/* N_FTS for Gen1 and Gen2 */
+	u8 l0s_exit_latency;	/* LNKCAP L0SEL that covers n_fts */
+};
+
 struct meson_pcie {
 	struct dw_pcie pci;
 	void __iomem *cfg_base;
@@ -361,11 +367,16 @@ static const struct dw_pcie_ops dw_pcie_ops = {
 
 static int meson_pcie_probe(struct platform_device *pdev)
 {
+	const struct meson_pcie_of_data *data;
 	struct device *dev = &pdev->dev;
 	struct dw_pcie *pci;
 	struct meson_pcie *mp;
 	int ret;
 
+	data = of_device_get_match_data(dev);
+	if (!data)
+		return -EINVAL;
+
 	mp = devm_kzalloc(dev, sizeof(*mp), GFP_KERNEL);
 	if (!mp)
 		return -ENOMEM;
@@ -373,6 +384,9 @@ static int meson_pcie_probe(struct platform_device *pdev)
 	pci = &mp->pci;
 	pci->dev = dev;
 	pci->ops = &dw_pcie_ops;
+	pci->n_fts[0] = data->n_fts; /* Gen1 */
+	pci->n_fts[1] = data->n_fts; /* Gen2 */
+	pci->l0s_exit_latency = data->l0s_exit_latency;
 	pci->pp.ops = &meson_pcie_host_ops;
 	pci->num_lanes = 1;
 
@@ -441,12 +455,21 @@ static void meson_pcie_remove(struct platform_device *pdev)
 	meson_pcie_power_off(mp);
 }
 
+/* With the default N_FTS of 44 the link can drop with L0s and L1 on */
+static const struct meson_pcie_of_data meson_pcie_data = {
+	.n_fts = 255,
+	/* More than 4 us: 255 FTS take 4.08 us at 2.5 GT/s */
+	.l0s_exit_latency = 0x7,
+};
+
 static const struct of_device_id meson_pcie_of_match[] = {
 	{
 		.compatible = "amlogic,axg-pcie",
+		.data = &meson_pcie_data,
 	},
 	{
 		.compatible = "amlogic,g12a-pcie",
+		.data = &meson_pcie_data,
 	},
 	{},
 };

-- 
2.53.0


