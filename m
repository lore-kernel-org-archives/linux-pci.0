Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969384;
	b=JGBaoPs5NMJ+JMJZuxltEmDGFIiiCAG60f84JqTYBHSDdSwyA9PZsH4cHhvBr3gcU/Sx
	 tqYApB5wWCyFzriaERIwJlgQ+8WXXUNJM7ZGtFD9ZwwdQKVFniIUQZhwDbi66rPJAnyrf
	 QqOLEQvGFEQh82HVC5Kg5o8CCnK98qQwbaPzuF4lTVdBQtas3ioGBCQt6aSIVPPPUrTVu
	 LO8/K3V6CBG9Kv4K3e6N9sRrdK7UgtSboZxBRywkOihYLA2rrpF3A73ILKvtMuth/WAyN
	 dyJwgwBhyjw7ZzVx7utOwdmPl4WGEnQmPvS2d5Yj+InjBSJi0fctd7qIoBO8CWjUvAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=qWRhXTmmuQjl6ktcc80IrKGKwfuIx5YRt2CvzrDZfM4=;
	b=xzf2ayuQwYu/H3S61yOz8ciZUYBSDgqOHHajXqUB4RnXg95G4vmU3qnA3aJol/fgLdxK
	 h2F4rFM80PnvCKliVnwVya1cbHua9MdisCoCM1nj6t436qJL64hy1T+xkIMjrqUaRcoiF
	 yHKr7X2rUcpOiO2KwqU/1InumxDrre3+I2W762ORme3YqAJg8qi9T/l+Lv1BniyXd3SX5
	 cfwhgvZ/1LJtL7BrWJ2+GVgKsHFURQ+LUfQsC9HyNLiLbvIQsxh+yr93guEXscz3mkykG
	 SM9JVY8WjD1sZn8VdLy4VWoRE4hIedFpWMYCNyCMxM0FlOc+WzHfhhQPvPqGTG4Xtcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=JAfp+syR;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498B5606A336
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 06:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 498B5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=JAfp+syR
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4v9aK2193956;
	Thu, 10 Dec 2026 22:09:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=q
	WRhXTmmuQjl6ktcc80IrKGKwfuIx5YRt2CvzrDZfM4=; b=JAfp+syRgBFliapqx
	sZ/w7BdFhUQ9Z1KLnpfUbCbyStzrJlAFozjYNdk5eaNZGu/pBlyWRM8W6J1WfDfU
	yLy05VtV4R2BojJGrEr7/0Y1AyCQ9o0t8yIJZ8nQLrlJJN8rV/+Wh072ELeYZiY7
	3KsZMqEOHAW/pTZVnrTvFeeB+GmYNJyE15BLrc1trMZ5RbuZE0GhmkER6FZYCUK8
	VxdE155mlLUi6j/OZRwwUj4LnwTTCmUrvljlkE5zC4DlOj2qqGwBBUAOceuEbRnl
	4+cF9NAFcjyt+ROB4BSjdJ7AUz5K8M+jIYfM3VwwJ7QpHJLdspqO/MA8KHpzqrqR
	v63qw==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jg65q1c3r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 22:09:36 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 22:09:36 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 22:09:36 -0800
Received: from sjc4ccscust-vm06.sclab.marvell.com (unknown [10.110.24.76])
	by maili.marvell.com (Postfix) with ESMTP id F3C3F3F7091;
	Thu, 10 Dec 2026 22:09:35 -0800 (PST)
From: Shailesh Rokade <srokade@marvell.com>
To: <linux-pci@vger.kernel.org>
CC: <dingwei@marvell.com>, <salee@marvell.com>, <srokade@marvell.com>,
        "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>,
        Lorenzo Pieralisi
	<lpieralisi@kernel.org>,
        =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=
	<kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "Rob
 Herring" <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        <linux-arm-kernel@lists.infradead.org>
Subject: [PATCH 4/6] PCI: armada8k: Add support for MAC reset
Date: Fri, 11 Dec 2026 06:09:21 +0000
Message-ID: <20261211060925.1324058-5-srokade@marvell.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211060925.1324058-1-srokade@marvell.com>
References: <20261211060925.1324058-1-srokade@marvell.com>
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
Content-Type: text/plain
X-Proofpoint-GUID: 0I-2OwCyNxl6PUnNWmzKt7arpR8o8TwY
X-Proofpoint-ORIG-GUID: 0I-2OwCyNxl6PUnNWmzKt7arpR8o8TwY
X-Authority-Analysis: v=2.4 cv=ce9HPXDM c=1 sm=1 tr=0 ts=6b1b93a0 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=qit2iCtTFQkLgVSMPQTB:22 a=M5GUcnROAAAA:8 a=rzYGyvY088CZT_6UBdkA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX7wSGVcvMG66+
 6R4Kr6tiFdVzsczbrNpHobt1lpyLY2/T982TgD7Ebtkk8BTFSt21n5PnlOojUc4VXGQwAs22pC3
 eAqfqiFpjB4rIiLiq0gj2tL9XX71pug6TbZfbLsNo+eisxwvHPrruXV/wgkt3JO7KQKg2g8qzMl
 LuJUs3CAaiZgfw2GcZMVKpNBhuO/jbrhn08mdl49o/YAG7En9yk0xCAa/Z+qPlW1c/0fk50uCHC
 Vfod1ElvC6sehIW2fyXUlVvFEElGQSNuDqa3U14yqXvp+jxi2MWHqxK0Q1pfe/24+ymE6I6o7Uv
 X71izKPKxC4rhn483uJxAaP3FzoySMeTOq3ShbLA0HY/S/ds9crsJqLOnwgcVjTV+QVnAZsCpjH
 gEzBPIaoi58ebqrYG3hpGa5xxpVWMfzV9MIC6w/3Ad4LpIttE/cXJk1jk+aL2L8SMxUwbfGLBDD
 cuAQqzUQD/KBktrVqlQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX9JNyaGrn4Uml
 97n1bAj6FWuSeXiaGqxYPwN0jc9156oimD9nQ9BAw77/551uNOkRxFkGgluDj6JFPTwJqlIOvh4
 59x/aOymlfIWPHA9Hv+Dt+BAgG5dVUg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01

Reset the PCIe MAC through the system controller's
soft reset register before link training, so the
controller starts from a known state after PERST
or a link down. The reset bit depends on the PCIe
instance and is selected from the comphy used by
the port. If the optional "marvell,system-controller"
property is missing, the MAC reset is skipped.
Also wait 100 ms when no reset GPIO is present.

Co-developed-by: Wilson Ding <dingwei@marvell.com>
Signed-off-by: Wilson Ding <dingwei@marvell.com>
Signed-off-by: Shailesh Rokade <srokade@marvell.com>
---
 drivers/pci/controller/dwc/pcie-armada8k.c | 74 +++++++++++++++++++++-
 1 file changed, 73 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-armada8k.c b/drivers/pci/controller/dwc/pcie-armada8k.c
index b6564373d9ce..62237b8733ff 100644
--- a/drivers/pci/controller/dwc/pcie-armada8k.c
+++ b/drivers/pci/controller/dwc/pcie-armada8k.c
@@ -17,11 +17,13 @@
 #include <linux/gpio/consumer.h>
 #include <linux/kernel.h>
 #include <linux/init.h>
+#include <linux/mfd/syscon.h>
 #include <linux/of.h>
 #include <linux/of_pci.h>
 #include <linux/pci.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
+#include <linux/regmap.h>
 #include <linux/resource.h>
 
 #include "pcie-designware.h"
@@ -35,6 +37,8 @@ struct armada8k_pcie {
 	struct phy *phy[ARMADA8K_PCIE_MAX_LANES];
 	unsigned int phy_count;
 	struct gpio_desc *reset_gpio;
+	struct regmap *sysctrl_base;
+	u32 mac_reset_bit_mask;
 };
 
 #define PCIE_VENDOR_REGS_OFFSET		0x8000
@@ -71,6 +75,8 @@ struct armada8k_pcie {
 #define AX_USER_DOMAIN_MASK		0x3
 #define AX_USER_DOMAIN_SHIFT		4
 
+#define UNIT_SOFT_RESET_CONFIG_REG	0x268
+
 #define to_armada8k_pcie(x)	dev_get_drvdata((x)->dev)
 
 static void armada8k_pcie_disable_phys(struct armada8k_pcie *pcie)
@@ -168,6 +174,24 @@ static int armada8k_pcie_start_link(struct dw_pcie *pci)
 	return 0;
 }
 
+static void armada8k_pcie_mac_reset(struct dw_pcie *pci)
+{
+	struct armada8k_pcie *pcie = to_armada8k_pcie(pci);
+
+	if (!pcie->sysctrl_base || !pcie->mac_reset_bit_mask)
+		return;
+
+	dev_dbg(pci->dev, "resetting mac\n");
+
+	regmap_write_bits(pcie->sysctrl_base, UNIT_SOFT_RESET_CONFIG_REG,
+			  pcie->mac_reset_bit_mask, 0x0);
+	udelay(1);
+
+	regmap_write_bits(pcie->sysctrl_base, UNIT_SOFT_RESET_CONFIG_REG,
+			  pcie->mac_reset_bit_mask, pcie->mac_reset_bit_mask);
+	udelay(1);
+}
+
 static int armada8k_pcie_host_init(struct dw_pcie_rp *pp)
 {
 	u32 reg;
@@ -194,7 +218,11 @@ static int armada8k_pcie_host_init(struct dw_pcie_rp *pp)
 			msleep(100);
 			/* Deassert #PERST */
 			gpiod_set_value_cansleep(pcie->reset_gpio, 0);
-		}
+		} else
+			mdelay(100);
+
+		/* Reset the MAC */
+		armada8k_pcie_mac_reset(pci);
 	}
 
 	/* Set the device to root complex mode */
@@ -283,6 +311,41 @@ static const struct dw_pcie_ops dw_pcie_ops = {
 	.start_link = armada8k_pcie_start_link,
 };
 
+static void armada8k_mac_reset_init(struct armada8k_pcie *pcie)
+{
+	u32 comphy_id;
+	int ret;
+
+	if (!pcie->sysctrl_base || !pcie->phy_count)
+		return;
+
+	ret = of_property_read_u32(pcie->phy[0]->dev.of_node,
+				   "reg",
+				   &comphy_id);
+	if (ret)
+		return;
+
+	if (pcie->phy_count == 1) {
+		switch (comphy_id) {
+		case 0:
+			pcie->mac_reset_bit_mask = BIT(13); /* PCIE x4 instance */
+			break;
+		case 4:
+			pcie->mac_reset_bit_mask = BIT(11); /* PCIE x1 instance 0 */
+			break;
+		case 5:
+			pcie->mac_reset_bit_mask = BIT(12); /* PCIE x1 instance 1 */
+			break;
+
+		default:
+			break;
+		}
+	} else if (pcie->phy_count == 2 || pcie->phy_count == 4) {
+		if (comphy_id == 0)
+			pcie->mac_reset_bit_mask = BIT(13); /* PCIE x4 instance */
+	}
+}
+
 static int armada8k_pcie_probe(struct platform_device *pdev)
 {
 	struct dw_pcie *pci;
@@ -341,6 +404,15 @@ static int armada8k_pcie_probe(struct platform_device *pdev)
 	if (ret)
 		goto fail_clkreg;
 
+	pcie->sysctrl_base = syscon_regmap_lookup_by_phandle(dev->of_node,
+							     "marvell,system-controller");
+	if (IS_ERR(pcie->sysctrl_base)) {
+		dev_warn(dev, "failed to get system controller\n");
+		pcie->sysctrl_base = NULL;
+	}
+
+	armada8k_mac_reset_init(pcie);
+
 	platform_set_drvdata(pdev, pcie);
 
 	ret = armada8k_add_pcie_port(pcie, pdev);
-- 
2.25.1

