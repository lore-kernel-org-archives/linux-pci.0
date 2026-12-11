Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969383;
	b=d0Jh/HEKj3Yq1PFRMaeWSwiwsR8y1rWj9DO7JLbGJG1UrpkeFodHVLlCmLfpAaNQia6t
	 COMZbAFFFvXYo0dGz98U+K286kgKBkgRMs5H1gbRLRIh/Njvou3Dsz5BWHDzpiGgsWyaO
	 i8OaPtHGwVw15CDhvnE1Ln4xdgQpXVXRqgl5Qphb9MldXsY2tEpNMw3rhEw1cGPVoUr1d
	 yz+9rY6leGGBc+gQR7/7Q8/R88j+57RTOy8WOmDVzGOBjcXoX/XdB87FPAuQzOWt1ObT6
	 rihOLom1fVzwS5amVLz8jC+f3KBvz2/l7sUOAjN1bUDcA5p0iKvZbuSIln31CHioqRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969383;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=sp2DWsAZXcurRD/z3ozhx+P6T1GK73K9RzYMWRkJJ/g=;
	b=RbO4ovbvq5Ufdb1lqr2fDB1aabR2ufh+G8VPMU9uPTQiMlJbPt9TzXp4g28gH6rXefmJ
	 X6a45mTxMaCVwHAxR7Wq6W0LbBYytBsJDjtVg6EJLXrWln/iPi3M0b/UKOyzx03cE8cFd
	 vrqRLOKgToHpnI8jFLcdsejiSE/Pw85+PE2+teVWu9uoQtvAwhLkIS0Wf/rhBco8mQQl2
	 xFlNRFdP2P0byRm+NDLh9eufvk2FlX/xaDuhPC8vXtMdfupZKT1L672f/KwKBUlqzg8Qh
	 QXxyfRXcasDSUI3BRtj9dZUcg9YBUi/2/M9hAvFfbdD0sDzJXj+zReBG3FdYoCYrMLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=Y+Jkcn2V;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254D7606A31D
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 06:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 254D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=Y+Jkcn2V
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4ub9x909111;
	Thu, 10 Dec 2026 22:09:36 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=s
	p2DWsAZXcurRD/z3ozhx+P6T1GK73K9RzYMWRkJJ/g=; b=Y+Jkcn2VR5IVkxUYZ
	4HZneVQG75asnWt0YZNX5EkFVR1gS0zbITXe2TJTWZIVlU4wi4BDWeG7T3QfM0TF
	Tuv97nT7oZ2dAlY4F+Q5ShWIpke50xNYybcprD+ix3L/qAd6WXUcR7C0iN15d+im
	XYGG9Puk9t69leAEaqwGlKwRHwKQvoOo+WtfTOPsBZeL9lakseUKN6eWQjb7ob1Q
	eyP1OrcYF8BGVScBb2MWjW3Dvx6hWb0FxCN0ve2Olyd92YIH8lNZaQRvUlhnOunI
	GRXYCQJwwf7nD90X/lwiowzbR/aaA6UU66P4/7g8RFGgD+7HqCBn3s+A03zW57wa
	y/wLw==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jfrsc5rcb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 22:09:35 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 22:09:34 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 22:09:34 -0800
Received: from sjc4ccscust-vm06.sclab.marvell.com (unknown [10.110.24.76])
	by maili.marvell.com (Postfix) with ESMTP id 018783F7091;
	Thu, 10 Dec 2026 22:09:33 -0800 (PST)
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
Subject: [PATCH 3/6] PCI: armada8k: Add support for device reset
Date: Fri, 11 Dec 2026 06:09:20 +0000
Message-ID: <20261211060925.1324058-4-srokade@marvell.com>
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
X-Proofpoint-ORIG-GUID: nfu-aMiuiP14Kw1DjR1xupFASt_Vgbvt
X-Authority-Analysis: v=2.4 cv=LK7z05W9 c=1 sm=1 tr=0 ts=6b1b93a0 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=TtqV-g6YmW1Jfm2GSLaY:22 a=M5GUcnROAAAA:8 a=JsbBGC7fuIHt4tjktXcA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: nfu-aMiuiP14Kw1DjR1xupFASt_Vgbvt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX4PktKp38ENKm
 FwgrqRD9bDlNiK0/9PBNjxBUPrgo922gPWKk+AghhKP5NHK/ztGSPI+PKpuwt4XHskyGGMwLr+3
 R5HqN0Du3JWKkD8UXDIcbH43RX4C9Xb+VYVc2bCRQp2HHgpTghz/SF5kM6ksMjKMrg0dcmNGRGv
 7ae/MtrLx8jMkxGc4ibrLA4csk01lpHRa5RXhJx/bpjNYz7SDc+ZIx3IIKyh0Ljti02HX/lo/3h
 W2oEvkBSYFgV0OvYbdV1L1y3B8fgKPhznB7BAGQcPYR1MH2yYC3jz7KrqIbQXwlRXYveE3jXd74
 ZUSAlk8z8cl9Qn1Z2glreRnkYliSzrLHwxbFM2aQeR3vbnVhIS4FdCvowrDVeX7QaoO/ly2lkmk
 bltUKFLVPK1f/D8SL6/Khhs8QV/HHu67t4DB3Wa/yQ25VENp0Gyx9iX2lQgnM8xXvg5MeaAQbk0
 tOnaS84tY6+pK+cpW7A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX2smjhkomEBLy
 rx6jGIl9Lb1rmktgjs4SL7gLw899mK9MJw09UVVOz5x9ctuCRlgPuDnDKimjKy7pT2oY77Xllsd
 dIM9EpzJ/o0k7g6a2a/jYQq44BLuJ3s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01

Support issuing #PERST via GPIO as described in pci.txt dt-binding
document.

Co-developed-by: Wilson Ding <dingwei@marvell.com>
Signed-off-by: Wilson Ding <dingwei@marvell.com>
Signed-off-by: Shailesh Rokade <srokade@marvell.com>
---
 drivers/pci/controller/dwc/pcie-armada8k.c | 28 +++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-armada8k.c b/drivers/pci/controller/dwc/pcie-armada8k.c
index a75e6ec06bb5..b6564373d9ce 100644
--- a/drivers/pci/controller/dwc/pcie-armada8k.c
+++ b/drivers/pci/controller/dwc/pcie-armada8k.c
@@ -13,14 +13,16 @@
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/interrupt.h>
+#include <linux/gpio.h>
+#include <linux/gpio/consumer.h>
 #include <linux/kernel.h>
 #include <linux/init.h>
 #include <linux/of.h>
+#include <linux/of_pci.h>
 #include <linux/pci.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/resource.h>
-#include <linux/of_pci.h>
 
 #include "pcie-designware.h"
 
@@ -32,6 +34,7 @@ struct armada8k_pcie {
 	struct clk *clk_reg;
 	struct phy *phy[ARMADA8K_PCIE_MAX_LANES];
 	unsigned int phy_count;
+	struct gpio_desc *reset_gpio;
 };
 
 #define PCIE_VENDOR_REGS_OFFSET		0x8000
@@ -171,10 +174,27 @@ static int armada8k_pcie_host_init(struct dw_pcie_rp *pp)
 	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
 
 	if (!dw_pcie_link_up(pci)) {
+		struct armada8k_pcie *pcie = to_armada8k_pcie(pci);
+
 		/* Disable LTSSM state machine to enable configuration */
 		reg = dw_pcie_readl_dbi(pci, PCIE_GLOBAL_CONTROL_REG);
 		reg &= ~(PCIE_APP_LTSSM_EN);
 		dw_pcie_writel_dbi(pci, PCIE_GLOBAL_CONTROL_REG, reg);
+
+		if (pcie->reset_gpio) {
+			dev_dbg(pci->dev, "resetting device via gpio\n");
+
+			/* Assert #PERST */
+			gpiod_set_value_cansleep(pcie->reset_gpio, 1);
+			/*
+			 * Ensure that PERST has been asserted for at least 100
+			 * ms. Section 2.2 of PCI Express Card Electromechanical
+			 * Specification Revision 3.0
+			 */
+			msleep(100);
+			/* Deassert #PERST */
+			gpiod_set_value_cansleep(pcie->reset_gpio, 0);
+		}
 	}
 
 	/* Set the device to root complex mode */
@@ -303,6 +323,12 @@ static int armada8k_pcie_probe(struct platform_device *pdev)
 			goto fail_clkreg;
 	}
 
+	pcie->reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_LOW);
+	if (pcie->reset_gpio == ERR_PTR(-EPROBE_DEFER)) {
+		ret = -EPROBE_DEFER;
+		goto fail_clkreg;
+	}
+
 	/* Get the dw-pcie unit configuration/control registers base. */
 	base = platform_get_resource_byname(pdev, IORESOURCE_MEM, "ctrl");
 	pci->dbi_base = devm_pci_remap_cfg_resource(dev, base);
-- 
2.25.1

