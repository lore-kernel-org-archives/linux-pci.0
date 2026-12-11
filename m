Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797017842;
	b=kBdoHH+24654CIrb84zMOVOhSB44KeW5F/rLUKpTKIr1sICyNR57L47bhsI0WnHAVJYT
	 idJU5igdkBRbZ2df4BnLQ1In568lYN9o7t8yzmyRhcOvGSa902d9jxkS5cgxEO430yUer
	 LBTGOpmIwq6ik/d44R65K4bRrAZmz17c+CCc0rw18nocfHyHBDLFhvK4GmIme56RO1Dmi
	 AH29M2PC9r9DdRBpZOJjeb6ObF/Ck14kbfHDCR9rp7MCvOgwvshgyJBrETSwSUj5vBrqR
	 K4g1dQu7t/vzZdWfe88txd5NPvlHzu34juPBgnavFeNllKz0o9awyOnZSymM8nKIaZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017842;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QVqJoXx6X7vSJKedWLQCwr9yvyM4o9fbRXcfTqDHg5I=;
	b=y/RcA55x3yojHsmjcx26Z4/v062W9CtMOoUyeBJqOuecstyOa9aJGXv3aGmG2K6S9E62
	 Pg/1Qr8wxNQyQIZPN8AmWj3n0raRWmhLRauUQJDAqUDVpoVi4sKZa2RiG94WpLteLeBNp
	 vqPhhqPjoyyPUSJ7P6KfmFmCk+vi1Zk9i7v8QaymYtk2Z82wcd5TeWji/rbBimu4qGlpy
	 9sk0FHet24UfNOxR923jWNcnXmYblWs0ixhYP1T7nYyJH4Oia/ylrSwi3+v7o6EgT7oAL
	 kgU5YKIICYifotmkf2iD9n8DNokPxJNe3Q7PT1nBsXhRVnXS+4rRFxxRtl7tZa/PBgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+RBkgGL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55CEC606A335;
	Fri, 11 Dec 2026 19:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+RBkgGL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797017841;
	b=lNjx1AA3R+ZQl+IwYpXOXsrmPu+V5Jpup7BdPXvXFdxPqjfbWdFUfA91AzHikD2iAV5X
	 22kWA+3GWu1ucDxOKsstwYQ+tfmZ+w7HKEzieO91WgXyZKshoTPk1VoG5WB6rc5NyhVO1
	 0M4J/TO1FfB5oz2QlZn1A56xcDXxd+bXqOkXB1+uVIyB5QFlvaPfGBhkpD3CmLjSeXnku
	 AYlrdLGoJsWVRsJQHY20h5MRhZf/ND3YC6pKGz3FNtf6V47Oi98vkC64DzPWGX1ixXUcR
	 sz5KE4KoRBDRtptyuWto2ckP5jSOh7CsMxslkYaCqmClkY/wcumZ75msPlVcu1IHqvw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797017841;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QVqJoXx6X7vSJKedWLQCwr9yvyM4o9fbRXcfTqDHg5I=;
	b=M29GhizAswZ4rd3CXJK9JEwnQyv08kUlf7LlSH/AHbrBaHNO1QcE8yWUj3m03TmVs9gC
	 XwPeMM8SlVxrRpRZc/wN+rjOWnEyimFPAr01jtTsBpmYLvPJ3VEGD5WK6CO/GQRlnykyJ
	 hlKIjjVclHvDBstuFuL7A/XGCORUKWda+gZRDljb4saziDX4wpzX4QEyvrPbAkS47ltTj
	 BIwLqOR8fMHdJSUAd+SHclkcL24ldfrTA30MghcszRpIpT9tVQbozCKgYazBOnTUCv4TN
	 6W0yIDTEcS6x1s9uqRjp2YE5Wm6kDrzBbByJeYjyWtHyn7Wd9ylA0qBp84eUzQEH3Pg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 432C21F01562;
	Fri, 11 Dec 2026 19:37:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017841;
	bh=QVqJoXx6X7vSJKedWLQCwr9yvyM4o9fbRXcfTqDHg5I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D+RBkgGLHdXpTDciHMBnyrOLahBhwoWo3ExAEzgQhewKcpRHiKDYHkxQ3jm44SS93
	 fY/FAHZDXrPajd9Hv9lIC25NfA/F+qpsA9+M3Qf2NWsbM3G2pe7dPvPTaJrV8dE00q
	 q9YcYq30K9M6/GGUob6We8e4TrYtICUGG7a6LvcMXN2sVNfkSU2ndmuv/1xs5zKEim
	 PDPiTCyoic/g/pCYYQ6vRn7Tr2Cslfynv6agW60A/xy2FNryBPCPXvZM3Wpb4FAiAa
	 hCeV8kBI56PdNK+z2mYiz95Pg8gC48Cwd1yC1dyhBKCyX9GgsbptNEP9zs4gfO4Do1
	 VTF9S4TK+o0Rg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CAE75529DF;
	Fri, 11 Dec 2026 19:37:20 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Fri, 11 Dec 2026 19:37:17 +0000
Subject: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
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
Message-Id: <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv>
In-Reply-To: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv>
To: Yue Wang <yue.wang@Amlogic.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Andrew Murray <amurray@thegoodpenguin.co.uk>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4175; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=6Mor5nTGVenO1lNWlVxOgKdjCgGkL1lIrepqtOWhPh4=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkyAe+PfNRfJKvDPOveU+cJM4xNbXY0MhunKU36uO1rw
 YQSvy1fO0pZGMS4GGTFFFkmHNK4lbHk6l9/D/MHMHNYmUCGMHBxCsBEfp9iZDh/ovTR/hiWbl7N
 CZmfzc5918le//5XXt3Nw18/bvfz8l/IyLBiXVBITvKV0h+hzmfPdW6xtElufOHy+wh38oT6My/
 4JnIBAA==
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

On SM1 the controller sits in the PCIE power domain, which genpd
switches off in the noirq suspend phase.  The driver has no PM
callbacks, so the controller comes back unprogrammed and the first
config access to the Root Port after resume hangs the CPU.  On
ODROID-HC4 (ASM1061 SATA behind the port) s2idle never returns.

Add noirq PM callbacks that call dw_pcie_suspend_noirq() and
dw_pcie_resume_noirq(): suspend broadcasts PME_Turn_Off and waits for
L2 if the link is up, then calls .deinit; resume calls .init, programs
the Root Complex, MSI and iATU registers and restarts the link.

Set suspend_poweroff when the controller has a power domain, as on SM1,
so that suspend enters L2 even when D3cold is not possible.  Without one
(G12A, G12B, AXG) the generic code keeps the link up unless D3cold is
possible, and otherwise runs the same sequence; neither case is tested
there.

Send PME_Turn_Off through the apps_pm_xmt_turnoff bit of PCIE_CFG0
in a .pme_turn_off callback, so that no outbound iATU window is needed
for the Msg TLP.  Bit 12 is apps_pm_xmt_turnoff in the description of
this wrapper in the Amlogic A311D (G12B) datasheet, where bit 7 is the
app_ltssm_enable the driver already uses.  I have not checked AXG.

Fixes: 1f8607d59763 ("arm64: dts: meson-g12a: Add PCIe node")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/pci/controller/dwc/pci-meson.c | 37 ++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
index 627470c83bb5..5de3833ab553 100644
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
@@ -27,6 +28,7 @@
 /* PCIe specific config registers */
 #define PCIE_CFG0			0x0
 #define APP_LTSSM_ENABLE		BIT(7)
+#define APPS_PM_XMT_TURNOFF		BIT(12)
 
 #define PCIE_CFG_STATUS12		0x30
 #define IS_SMLH_LINK_UP(x)		((x) & (1 << 6))
@@ -401,9 +403,22 @@ static void meson_pcie_host_deinit(struct dw_pcie_rp *pp)
 	meson_pcie_power_off(mp);
 }
 
+static int meson_pcie_pme_turn_off(struct dw_pcie_rp *pp)
+{
+	struct meson_pcie *mp = to_meson_pcie(to_dw_pcie_from_pp(pp));
+	u32 val;
+
+	val = meson_cfg_readl(mp, PCIE_CFG0);
+	meson_cfg_writel(mp, val | APPS_PM_XMT_TURNOFF, PCIE_CFG0);
+	meson_cfg_writel(mp, val, PCIE_CFG0);
+
+	return 0;
+}
+
 static const struct dw_pcie_host_ops meson_pcie_host_ops = {
 	.init = meson_pcie_host_init,
 	.deinit = meson_pcie_host_deinit,
+	.pme_turn_off = meson_pcie_pme_turn_off,
 };
 
 static const struct dw_pcie_ops dw_pcie_ops = {
@@ -429,6 +444,10 @@ static int meson_pcie_probe(struct platform_device *pdev)
 	pci->pp.ops = &meson_pcie_host_ops;
 	pci->num_lanes = 1;
 
+	/* Genpd switches the controller's power domain off in suspend */
+	pci->pp.suspend_poweroff = of_property_present(dev->of_node,
+						       "power-domains");
+
 	mp->phy = devm_phy_get(dev, "pcie");
 	if (IS_ERR(mp->phy)) {
 		dev_err(dev, "get phy failed, %pe\n", mp->phy);
@@ -477,6 +496,23 @@ static void meson_pcie_remove(struct platform_device *pdev)
 	dw_pcie_host_deinit(&mp->pci.pp);
 }
 
+static int meson_pcie_suspend_noirq(struct device *dev)
+{
+	struct meson_pcie *mp = dev_get_drvdata(dev);
+
+	return dw_pcie_suspend_noirq(&mp->pci, false);
+}
+
+static int meson_pcie_resume_noirq(struct device *dev)
+{
+	struct meson_pcie *mp = dev_get_drvdata(dev);
+
+	return dw_pcie_resume_noirq(&mp->pci);
+}
+
+static DEFINE_NOIRQ_DEV_PM_OPS(meson_pcie_pm_ops, meson_pcie_suspend_noirq,
+			       meson_pcie_resume_noirq);
+
 static const struct of_device_id meson_pcie_of_match[] = {
 	{
 		.compatible = "amlogic,axg-pcie",
@@ -494,6 +530,7 @@ static struct platform_driver meson_pcie_driver = {
 	.driver = {
 		.name = "meson-pcie",
 		.of_match_table = meson_pcie_of_match,
+		.pm = pm_sleep_ptr(&meson_pcie_pm_ops),
 	},
 };
 

-- 
2.53.0


