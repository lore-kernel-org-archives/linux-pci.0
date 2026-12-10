Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868827;
	b=IrqCEDgEblH5XTenLVNdd2yqMRISUBZR51tJErY0l6mqnEu+4LgHbrABVHbaCL5K+w5m
	 RveajJ2xiuCeECj/xLIsT0Ah8jXfxySF6Lv1wGx6gPJ2xt1RwZW8EY2YBTHtz0ieHxbUy
	 +REbzNkqn/7RU9g0GXVMYJbJ/IbsciASGAqokfrXbXYfBinKHgYsm93xzV+892VKLrzJV
	 s6xlm+cdD0nfWM1ACqcDr48PRXmPxUvmGekuJMzhmLLogRIRTvtVVgkakNuoV3WwAAnJq
	 uOc3djdD2Tm+xT/vh3zl/BsRW/Zt9Px5cgX4jlIZ8vJ0DsC5G6JOspuqxb8cj/THg6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868827;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=KEjO3Zbl+dvMExYdIajdDAJIIFKmehjF5oVAgJsl0pA=;
	b=2QNOx6Q4mFKeAtnqsaxReDoSLaLI+PsGka4Ghx40iq9EZB4sWgWNVCprMQjNq4Dw7NUa
	 ubBxxiqqe8tWmQQD15xbCfb8TlJ44rXfp5nRBssz5lxA2EvvrKBMfzNl77usqshqXcoQr
	 cOxY1JjM7miT/uTGMbe40qSFxOYuMYGzoRoCCGBPRdg33eKSPFOrI4TUgg0L9vSxSDgqK
	 qf/3ndytmS0/h1e/5ERKQ2r7bvxy987prpMskL7APZ7gvk3Cfnrq7O9C8G+2CExoZhOhU
	 PNHiZK/KTWK/Qw9+59WYVggqlVj5rBw6FRhu4O5V5z8U9je6Mt3euXF36MZCnED8lAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="ilhw/KWE";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AFD4606A32E;
	Thu, 10 Dec 2026 02:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AFD4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ilhw/KWE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=KE
	jO3Zbl+dvMExYdIajdDAJIIFKmehjF5oVAgJsl0pA=; b=ilhw/KWEFeXqzQ7jk2
	FoyVZzdy9fDwVZqCVq3pxJ4gV84ZDlamzrw4rm0B+dOhVBBhl5kQ3Aco+xyBdh32
	q3D1eCcQ82xOaGNfkwCWtmDLT98R5xeJdZyGpyWDPUclfqZxyMFULSpGmTt0eRF7
	TGsymfml+moqWTVtMqgbIhYe8=
Received: from Precision-7960.. (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgC3p3uxChprEDsvJw--.41190S4;
	Thu, 10 Dec 2026 10:13:08 +0800 (CST)
From: Hans Zhang <18255117159@163.com>
To: lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	bhelgaas@google.com,
	mani@kernel.org,
	yue.wang@Amlogic.com
Cc: neil.armstrong@linaro.org,
	robh@kernel.org,
	jingoohan1@gmail.com,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hans Zhang <18255117159@163.com>
Subject: [PATCH 2/2] PCI: meson: Rename meson_size_to_payload() to meson_size_to_mrrs()
Date: Thu, 10 Dec 2026 10:13:00 +0800
Message-ID: <20261210021300.1804221-3-18255117159@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210021300.1804221-1-18255117159@163.com>
References: <20261210021300.1804221-1-18255117159@163.com>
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
X-CM-TRANSID:PCgvCgC3p3uxChprEDsvJw--.41190S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar45ZrWDGFW5ur18AFWxtFb_yoW8CrWkpF
	W5WFs5CF4rAr4Fgw4qka1rCayaq3Z7Ary7J3sxuw1S9F9FkFnrJFyfKFW09ayxWFsrW3WS
	yFn8try8XFs5AF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pROdbbUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7BQRtGsaCrRuTAAA3w

meson_size_to_payload() is now only used to configure the Max Read
Request Size, so rename it to meson_size_to_mrrs() and update its
comment and warning message to match.

No functional change intended.

Signed-off-by: Hans Zhang <18255117159@163.com>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
---
 drivers/pci/controller/dwc/pci-meson.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
index 2cdbc56fb21e..77df0cef5e8c 100644
--- a/drivers/pci/controller/dwc/pci-meson.c
+++ b/drivers/pci/controller/dwc/pci-meson.c
@@ -254,17 +254,17 @@ static void meson_pcie_ltssm_enable(struct meson_pcie *mp)
 	meson_cfg_writel(mp, val, PCIE_CFG0);
 }
 
-static int meson_size_to_payload(struct meson_pcie *mp, int size)
+static int meson_size_to_mrrs(struct meson_pcie *mp, int size)
 {
 	struct device *dev = mp->pci.dev;
 
 	/*
-	 * dwc supports 2^(val+7) payload size, which val is 0~5 default to 1.
+	 * dwc supports 2^(val+7) MRRS, which val is 0~5 default to 1.
 	 * So if input size is not 2^order alignment or less than 2^7 or bigger
 	 * than 2^12, just set to default size 2^(1+7).
 	 */
 	if (!is_power_of_2(size) || size < 128 || size > 4096) {
-		dev_warn(dev, "payload size %d, set to default 256\n", size);
+		dev_warn(dev, "MRRS %d, set to default 256\n", size);
 		return 1;
 	}
 
@@ -276,7 +276,7 @@ static void meson_set_max_rd_req_size(struct meson_pcie *mp, int size)
 	struct dw_pcie *pci = &mp->pci;
 	u32 val;
 	u16 offset = dw_pcie_find_capability(pci, PCI_CAP_ID_EXP);
-	int max_rd_req_size = meson_size_to_payload(mp, size);
+	int max_rd_req_size = meson_size_to_mrrs(mp, size);
 
 	val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_DEVCTL);
 	val &= ~PCI_EXP_DEVCTL_READRQ;
-- 
2.43.0

