Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020619;
	b=hU5i37+xju9IHMh/rjzCfl9JPMRfyQFMSIccyrIkPWSAJNxvFuhOk89Sly9pZ29DuXI9
	 csbiA7HzHKQkpdSDJg0TZkzBoWX+2RUspTje2kRmJgE/84ABwQyh5AG1eTtZJPPUonxBW
	 H6VHuLydPXGLCYrd2xRW77nbLIQ1SxoCjq7/a2UyH3ASKk/Y2wNv7TYyS0Awn8/RW5zC1
	 LqZZuZN/txQ1V8D0sr9LnXgBdjdZJhb3kkcqBQ2/f4Te26aYjTE318/f2JaPNgVLDBgnt
	 PiuTQHrHLtep1rZPPhDhDWn77i9Ta8xXKYtuiQ/SjjkiNu9xxWSsw9wVmlzVrkgt12Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hTiPLnuhm9c+sQTiXQOQx7ZKb4J6MdJg30zjhBmPJWM=;
	b=kP3Vq2QHqGYE5+PKvLuCW/c7UBNFbCvIoMah0ZeB4t7tArAlzO7ctwUpk0uAbAwVL8Uk
	 zgTCbgY+6BrxXo1lhFqw4C3r7O801Mm2gG3ajGHWYdTcErYoQW0TxVW9ETI9wjKTAmv0t
	 Q+vI2rTKhYJzo3ogIL9+nTwIpro0ZjXiTTjV1SxovoINwUAdpJLBUXbgh51YI5TQySlM2
	 lg17RotibqeGF3Py9aQtCvI23azapUQrX/MhCRAjBl7FsbLHk6tvKjogAgGH443oztY8A
	 pidgbCfUR1Bul6o6LAnp2EP3KOzHnQ04lrRLaG1HwY5wsnNGbXmykJyFh1Gme2NbTJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsweYfxV;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD550606A330
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 06:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD550606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsweYfxV
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so4322686a12.0
        for <linux-pci@vger.kernel.org>; Sun, 29 Nov 2026 22:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020618; x=1796625418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hTiPLnuhm9c+sQTiXQOQx7ZKb4J6MdJg30zjhBmPJWM=;
        b=DsweYfxVaFhTBlT1DHTpWPt+GXWdRKjga71NzS2MFeLdxHPvxZNnL99HiqcLLLVgNp
         MgPHkFTM2eNZHxbYw+/bYWjTVhYtB/YYtAmRd3LWuTL0mWqdsNdARCdvjVvppJCQzLUq
         dmiUYu/BLhEpuOa+XVl0vRMi6nwbPlTeOkPxAeY/tBMXG2OdOtxDlO2MLtU+6PkpqhcY
         OBA7pbDjcWxNs5jO0mGyXPrlW4+CxSGRufX6r49KYYRQx4ZGsc22hhmvGl2CCrqe4lFa
         91Gs/YcSO5A6htjCfS9nYJEzAxueV1VGuxXI09lYap2MonJ2L979k2ZcVNtrunRRVwAN
         yqIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020618; x=1796625418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hTiPLnuhm9c+sQTiXQOQx7ZKb4J6MdJg30zjhBmPJWM=;
        b=1PW322fIC4d7HSDN4ymhDRi3xeNpClZX4hKtE8qhzOgoBpWu+TBO5fshPRBJ/QD156
         P+XqJDWJ5+lAPmYQYxPf4Lmnz7p2lFllvPL5CPEaSt9DgQapb0+cbWjivtO+KIsrS7Hu
         NnMeMaeF4mZ9fCOPKYBC7mr59Zuz/c1eQ4KA3MiX6flCg4xxptybslsyVhoxLzTx1KPN
         IEU+rHRSzit30/pSb9pJSXGkB7aC0vroV8pSakeMa2YAU+Z+s/LkdqmtmlYkYbqdSDs7
         sDd7MIpk1fNLxktSXAQAugLibn5RPugnqtKT7q9e6r2veGCMRJD2XNxsoCZuXQOVtSxY
         wwfQ==
X-Forwarded-Encrypted: i=1; AL+hErGCdw9A8wePGrTWmxGXqTyOwMMSAAugYwODh9ixO7aITzgrFKtuJxgX3Q0C2zFgMAqNdf1CdorKxbc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FvHt7LFq9Vf7Pn3atfB3m4h1y+3hwCbTqdvQnIEcnLyKY1Xlf
	UWSO8ScBo2X5hgnmnXMeqIGrMNZciPr9UnXf2RSM1CgbyJFZmXYAlCHi
X-Gm-Gg: AZFdTZfz8f6nVtRQB1Hibd1yxXf9NqnwmWj6kekaRSC9P25jK6gaVp7lYop6mKwtg7i
	5JGJ9VS2UF19NSy0vrb81dP5AKFDh96wszCRyyYT+ipThXRYI8WmYtO1eaLJS0tYW954hxRF6t9
	eJlIAeIWU8bqOSpfYs5tHiQEa2LmSw7ry1YTz+VysM2NDe7PgxSVSy4+mOnu3R0hNUMBtiogbaq
	iz9Qf3AlOZDOzeblrtcbf7664tV8jjBv2bVdF2zXRZ7L9Ms/T1ws7ZFWmxXWdaY5+A1zOinjLSx
	l3C6SlOpH5BV+nNOmrD0MRxE6WPT1nj+77ChvsWkixhrrXbYbqmnkKG2XDnWIo7uS77+oj0uOe5
	UjV9RYWSUD3/7NN+FLfw48M70TMfoVqEeO6AWrTxu5vla96Q+q+BIULe87OLu2glbfTlIFkBGJ6
	xI2rf+V6O1k8+TL9EddZnjhtnsQEYPqU9HxikLXmiT8byUdEJobcNUDTrzEP5ws+UiUFFS6+QbW
	YjjJkFNnvT6FBR9J6qa4Q/MhWsw2chvvl2HC8lJLx8qIwsm/OjbgXdpy0XTswRmJK7zEgnQ3OH4
	1hC2kMcVnUcg6h1e/N06PToM7R0=
X-Received: by 2002:a17:90b:5109:b0:39e:6a7e:ee18 with SMTP id 98e67ed59e1d1-3b41c9157acmr31814233a91.36.1796020618200;
        Sun, 29 Nov 2026 22:36:58 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm50581729a91.9.2026.11.29.22.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:57 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vladimir Oltean <olteanv@gmail.com>,
	Rhys Tumelty <rhys@tumelty.co.uk>,
	Inochi Amaoto <inochiama@gmail.com>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Manikandan K Pillai <mpillai@cadence.com>,
	"vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>,
	Hans Zhang <18255117159@163.com>,
	Yao Zi <me@ziyao.cc>
Cc: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>
Subject: [PATCH v6 8/8] ata: ahci_imx: Use bulk PHY APIs for calibration PHYs
Date: Mon, 30 Nov 2026 14:36:07 +0800
Message-ID: <20261130063607.294823-9-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130063607.294823-1-inochiama@gmail.com>
References: <20261130063607.294823-1-inochiama@gmail.com>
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

Currently the i.MX8QM SATA PHY relies on the first two HSIO lanes
for shared impedance calibration. Store these calibration PHYs in
a bulk array and acquire them by name with devm_phy_bulk_get().
Then process it in the lane id order in the imx8_sata_enable().

The document of this controller shows that the PHY will enter
calibration mode only after it is deasserted. And this deassert
is performed in the PHYs' power_on() callback. As the init()
callback only enabled the clocks of the calibration PHY. It
should be safe to use bulk api to init all the calibration PHYs
before powering on them, as the bulk api can preserve the power
on order.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Vladimir Oltean <olteanv@gmail.com>
---
 drivers/ata/ahci_imx.c | 54 +++++++++++++-----------------------------
 1 file changed, 17 insertions(+), 37 deletions(-)

diff --git a/drivers/ata/ahci_imx.c b/drivers/ata/ahci_imx.c
index 6aaa18e29abc..3f7856eb4f08 100644
--- a/drivers/ata/ahci_imx.c
+++ b/drivers/ata/ahci_imx.c
@@ -25,6 +25,8 @@
 
 #define DRV_NAME "ahci-imx"
 
+#define NUM_CALIPHY		2
+
 enum {
 	/* Timer 1-ms Register */
 	IMX_TIMER1MS				= 0x00e0,
@@ -66,8 +68,7 @@ struct imx_ahci_priv {
 	struct clk *ahb_clk;
 	struct regmap *gpr;
 	struct phy *sata_phy;
-	struct phy *cali_phy0;
-	struct phy *cali_phy1;
+	struct phy_bulk_data cali_phys[NUM_CALIPHY];
 	bool no_device;
 	bool first_time;
 	u32 phy_params;
@@ -428,30 +429,20 @@ static int imx8_sata_enable(struct ahci_host_priv *hpriv)
 	 * Initialize the first two lane PHYs here, although only the
 	 * third lane PHY is used by SATA.
 	 */
-	ret = phy_init(imxpriv->cali_phy0);
+	ret = phy_bulk_init(NUM_CALIPHY, imxpriv->cali_phys);
 	if (ret) {
 		dev_err(dev, "cali PHY init failed\n");
 		return ret;
 	}
-	ret = phy_power_on(imxpriv->cali_phy0);
+	ret = phy_bulk_power_on(NUM_CALIPHY, imxpriv->cali_phys);
 	if (ret) {
 		dev_err(dev, "cali PHY power on failed\n");
-		goto err_cali_phy0_exit;
-	}
-	ret = phy_init(imxpriv->cali_phy1);
-	if (ret) {
-		dev_err(dev, "cali PHY1 init failed\n");
-		goto err_cali_phy0_off;
-	}
-	ret = phy_power_on(imxpriv->cali_phy1);
-	if (ret) {
-		dev_err(dev, "cali PHY1 power on failed\n");
-		goto err_cali_phy1_exit;
+		goto err_cali_phy_exit;
 	}
 	ret = phy_init(imxpriv->sata_phy);
 	if (ret) {
 		dev_err(dev, "sata PHY init failed\n");
-		goto err_cali_phy1_off;
+		goto err_cali_phy_off;
 	}
 	ret = phy_set_mode(imxpriv->sata_phy, PHY_MODE_SATA);
 	if (ret) {
@@ -465,10 +456,8 @@ static int imx8_sata_enable(struct ahci_host_priv *hpriv)
 	}
 
 	/* The cali_phy# can be turned off after SATA PHY is initialized. */
-	phy_power_off(imxpriv->cali_phy1);
-	phy_exit(imxpriv->cali_phy1);
-	phy_power_off(imxpriv->cali_phy0);
-	phy_exit(imxpriv->cali_phy0);
+	phy_bulk_power_off(NUM_CALIPHY, imxpriv->cali_phys);
+	phy_bulk_exit(NUM_CALIPHY, imxpriv->cali_phys);
 
 	/* RxWaterMark setting */
 	val = readl(hpriv->mmio + IMX8QM_SATA_AHCI_PTC);
@@ -480,14 +469,10 @@ static int imx8_sata_enable(struct ahci_host_priv *hpriv)
 
 err_sata_phy_exit:
 	phy_exit(imxpriv->sata_phy);
-err_cali_phy1_off:
-	phy_power_off(imxpriv->cali_phy1);
-err_cali_phy1_exit:
-	phy_exit(imxpriv->cali_phy1);
-err_cali_phy0_off:
-	phy_power_off(imxpriv->cali_phy0);
-err_cali_phy0_exit:
-	phy_exit(imxpriv->cali_phy0);
+err_cali_phy_off:
+	phy_bulk_power_off(NUM_CALIPHY, imxpriv->cali_phys);
+err_cali_phy_exit:
+	phy_bulk_exit(NUM_CALIPHY, imxpriv->cali_phys);
 
 	return ret;
 }
@@ -844,15 +829,10 @@ static int imx8_sata_probe(struct device *dev, struct imx_ahci_priv *imxpriv)
 		return dev_err_probe(dev, PTR_ERR(imxpriv->sata_phy),
 				     "Failed to get sata_phy\n");
 
-	imxpriv->cali_phy0 = devm_phy_get(dev, "cali-phy0");
-	if (IS_ERR(imxpriv->cali_phy0))
-		return dev_err_probe(dev, PTR_ERR(imxpriv->cali_phy0),
-				     "Failed to get cali_phy0\n");
-	imxpriv->cali_phy1 = devm_phy_get(dev, "cali-phy1");
-	if (IS_ERR(imxpriv->cali_phy1))
-		return dev_err_probe(dev, PTR_ERR(imxpriv->cali_phy1),
-				     "Failed to get cali_phy1\n");
-	return 0;
+	imxpriv->cali_phys[0].id = "cali-phy0";
+	imxpriv->cali_phys[1].id = "cali-phy1";
+
+	return devm_phy_bulk_get(dev, NUM_CALIPHY, imxpriv->cali_phys);
 }
 
 static int imx_ahci_probe(struct platform_device *pdev)
-- 
2.56.1

