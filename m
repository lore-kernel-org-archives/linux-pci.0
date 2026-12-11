Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797017841;
	b=IAOSmbTOye6HksRnxtiFxctK9s3rT00mNtVTRbUwKZlCjv3XDn3rAb472q3P0bdJzKWd
	 hmAmHliIAyGgjtldNRsQr5DcDsue5rHanyBFeWlRHk+a2zJady1boHNyd00gOvaTS96Ef
	 lJNJt+J18FBglGBuGYycYxzFF/BGTGZyj1Q7P+ZBCROjtOxATmIO46otdSpgUDmq5zwvF
	 9TsMlLd+MXeI7ZrClg1i3+TKrgEMOaDKsDvSeUR+3IcgDhJ9i6KHQT6Q/ZPoOmqfQxbGi
	 o5GdgLv7LwbWY5cm/SW8wgLvngedqSQpBUxTI12K57YejcvzEdWpxjmFOTkB/tyq8xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017841;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OasCOCOuGHGK4LgzlWE7NupVgaTgJtem+qSBLjOv/Ek=;
	b=C5H3DVKH7vunxgncvSTQ24zH8a8+pLi17VFRaimr6eGmVB/d92Ax2qmCRQrg+ouWFN2R
	 OZe3WyHdJfQFgDvtIEhiU3ABaJw5oIf423OiEuCjSPGAuZptXqWEhRRjJMRFP/h0bOrEO
	 CLO5Gzh65v14pUs0SaSVaKnKWFqVLDOIVg9Ino4BpCkl1WjuHlmECT5qc757PF+jI6qyj
	 IuX2ubeFN0k/v2cPK1Bz7pc5DhYViJZUhJUj409DlakC/6E2u9Vxql5xAb458f3FZUM26
	 8pm9Y/oW4xdMgjdO5k8kkoNF7Bww4FnhMVu31traGuyiosvwExJyAC13XXgV82L2uRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVYJWeK0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5087606A327;
	Fri, 11 Dec 2026 19:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVYJWeK0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797017841;
	b=nkEYdtqWYHY9QGHXCgZDzd60i7NePL5uLSvmTf3YimyBApNWoUF6jUJAXXHe21BOS7Ko
	 vvxImK7RdW/J7Bu4nlqZLjUeLmpqbd5O3UjEg7BmVevBEnD1Gz+AnkrhXjfpUAwb7m2fH
	 laQI3pKMAKAfsiYZ/jsc9mXe95MCCAkqcZ3Mfq1xnlg9TlA0Gu8YXvK6tAACwIAgTnPC3
	 r/U10vW8PgwWVkOJzz7Xnpjwxa0e6xCp2/Ssjj1tS5xd7/AqLlWGLZ4plEJPFGofhKaHm
	 jDx0m/jTGV+fnwPh8bqj2Gyljgup8R/tAUvcE11IZRR9i/4K+74yFzTmZGg0jsQzwUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797017841;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OasCOCOuGHGK4LgzlWE7NupVgaTgJtem+qSBLjOv/Ek=;
	b=x5VgT0m9K2wogwF9YTUDHqqMLEqeQzgzikQA4xXpa6pKg57x1BEdWyZmfKtuONLi3vN9
	 nq1Ek0kZa+QTo45OsjRRID0zAtd06VutZDFqRg5W7uFlpUSgsyt2okP6xAJerjBm4kirG
	 Ab2AOK+BgElf1mJr5cKgtzycwqTOPPIVbisRoHcMQ2gDedHNTAiLRFBW63fqpzuS7YH0G
	 FqXvgFcz1OWvHloHidnbfXdcy2UPFitIpfmBzlPjUWhwhVxU5pFyaud8CGRAlt68kNX9f
	 2D2rpnS6kxzfbXm1gMGw9xZSFh+OAxrvRMm16iSur5+MErsG0QEXdTN4PW+nlEs3BFA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 13FFD1F01564;
	Fri, 11 Dec 2026 19:37:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017841;
	bh=OasCOCOuGHGK4LgzlWE7NupVgaTgJtem+qSBLjOv/Ek=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FVYJWeK0W5qaogMlZNF3UyVdKvU2amMLMWG85xH4FHOXUQmYeb/yaGg5uDhFWQ3fD
	 wZSC6xgVMGIrbzbAsZH7lWsBiTDiDRiOn36dHwPd6+1e5ZnGeQl4twhAHIoe5JgJiU
	 amImhJNP1FCkvJHRVAoJEv3sZVaKphZE0T5FfFwJi7THn1XoSHiKhvoP8qK/MtUBlv
	 7qDoIVgwiyQp5pSwdYI3F/EEXo2p/t4gVGm0l4XY0Z8O3+KumSDL80NduOxmPTWpBX
	 pEIuhNTWagyabwzbxIeL2u34LBpTgQ7fE5jWPqQET7L5TzRMZxVPgZPVbtrAKdNhsI
	 Q7igPOk02bu/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9C04F529DA;
	Fri, 11 Dec 2026 19:37:20 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Fri, 11 Dec 2026 19:37:16 +0000
Subject: [PATCH v2 1/2] PCI: meson: Power the PHY on and reset the
 controller in host .init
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
Message-Id: <20261211-b4-pci-meson-suspend-v2-1-cd4fa0495430@iav.lv>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3928; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=3UMGKsvblIcXQTDtQo+8GZRv/+Y5ZeckvVa4BzgtyRA=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkyAe++ZS3UlnZ0Zq9Wd5g3R+cYi6vh3pkneeVT9/Zoa
 PZ4HJjbUcrCIMbFICumyDLhkMatjCVX//p7mD+AmcPKBDKEgYtTACZSLcDI8GzxCzER9ciCG4lS
 2mdyfwa+2Gay/lKTYNthqS8aPxK+CzIyHJo5bUnC5y2rChX7qi9HSL/zsvcuypheeH3hj+TSLXo
 NPAA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

Move the PHY power on and the PHY and controller reset from probe into
the host .init callback, and add a .deinit that asserts PERST# and
powers the PHY off, and a .stop_link that disables the LTSSM.
dw_pcie_host_init() calls .deinit on a later probe error and
dw_pcie_host_deinit() calls it at remove, so probe and remove do not
power the PHY off themselves.

This prepares for system suspend, where dw_pcie_suspend_noirq() and
dw_pcie_resume_noirq() run the same callbacks.

It also changes the order in probe: the clocks are enabled before the
PHY is powered on and the controller is reset.  Resume runs .init with
the clocks still on, so both take the same order.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/pci/controller/dwc/pci-meson.c | 55 ++++++++++++++++++++++------------
 1 file changed, 36 insertions(+), 19 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
index 03dd1282f3f3..627470c83bb5 100644
--- a/drivers/pci/controller/dwc/pci-meson.c
+++ b/drivers/pci/controller/dwc/pci-meson.c
@@ -315,6 +315,16 @@ static int meson_pcie_start_link(struct dw_pcie *pci)
 	return 0;
 }
 
+static void meson_pcie_stop_link(struct dw_pcie *pci)
+{
+	struct meson_pcie *mp = to_meson_pcie(pci);
+	u32 val;
+
+	val = meson_cfg_readl(mp, PCIE_CFG0);
+	val &= ~APP_LTSSM_ENABLE;
+	meson_cfg_writel(mp, val, PCIE_CFG0);
+}
+
 static int meson_pcie_rd_own_conf(struct pci_bus *bus, u32 devfn,
 				  int where, int size, u32 *val)
 {
@@ -360,6 +370,20 @@ static int meson_pcie_host_init(struct dw_pcie_rp *pp)
 {
 	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
 	struct meson_pcie *mp = to_meson_pcie(pci);
+	int ret;
+
+	ret = meson_pcie_power_on(mp);
+	if (ret) {
+		dev_err(pci->dev, "phy power on failed, %d\n", ret);
+		return ret;
+	}
+
+	ret = meson_pcie_reset(mp);
+	if (ret) {
+		dev_err(pci->dev, "reset failed, %d\n", ret);
+		meson_pcie_power_off(mp);
+		return ret;
+	}
 
 	pp->bridge->ops = &meson_pci_ops;
 
@@ -369,13 +393,23 @@ static int meson_pcie_host_init(struct dw_pcie_rp *pp)
 	return 0;
 }
 
+static void meson_pcie_host_deinit(struct dw_pcie_rp *pp)
+{
+	struct meson_pcie *mp = to_meson_pcie(to_dw_pcie_from_pp(pp));
+
+	gpiod_set_value_cansleep(mp->reset_gpio, 1);
+	meson_pcie_power_off(mp);
+}
+
 static const struct dw_pcie_host_ops meson_pcie_host_ops = {
 	.init = meson_pcie_host_init,
+	.deinit = meson_pcie_host_deinit,
 };
 
 static const struct dw_pcie_ops dw_pcie_ops = {
 	.link_up = meson_pcie_link_up,
 	.start_link = meson_pcie_start_link,
+	.stop_link = meson_pcie_stop_link,
 };
 
 static int meson_pcie_probe(struct platform_device *pdev)
@@ -419,22 +453,10 @@ static int meson_pcie_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	ret = meson_pcie_power_on(mp);
-	if (ret) {
-		dev_err(dev, "phy power on failed, %d\n", ret);
-		return ret;
-	}
-
-	ret = meson_pcie_reset(mp);
-	if (ret) {
-		dev_err(dev, "reset failed, %d\n", ret);
-		goto err_phy;
-	}
-
 	ret = meson_pcie_probe_clocks(mp);
 	if (ret) {
 		dev_err(dev, "init clock resources failed, %d\n", ret);
-		goto err_phy;
+		return ret;
 	}
 
 	platform_set_drvdata(pdev, mp);
@@ -442,14 +464,10 @@ static int meson_pcie_probe(struct platform_device *pdev)
 	ret = dw_pcie_host_init(&pci->pp);
 	if (ret < 0) {
 		dev_err(dev, "Add PCIe port failed, %d\n", ret);
-		goto err_phy;
+		return ret;
 	}
 
 	return 0;
-
-err_phy:
-	meson_pcie_power_off(mp);
-	return ret;
 }
 
 static void meson_pcie_remove(struct platform_device *pdev)
@@ -457,7 +475,6 @@ static void meson_pcie_remove(struct platform_device *pdev)
 	struct meson_pcie *mp = platform_get_drvdata(pdev);
 
 	dw_pcie_host_deinit(&mp->pci.pp);
-	meson_pcie_power_off(mp);
 }
 
 static const struct of_device_id meson_pcie_of_match[] = {

-- 
2.53.0


