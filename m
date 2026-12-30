Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636607;
	b=YIDZfrN+/lTKgeGlIocXbV81ek1JkQDLIBvnmMfq9R2ZyVzvC60ynjAeVHMS7MHgGwc8
	 13ySGh2FCYdAxrEf0spIEbmJUXO6IoR9ttgkrvzfBPc+m1u9y4QJiSGelCQosc+dEznNN
	 Yl4UP3T9hNwEO6JQT+XPS/tG95JULkTvVrlP4Qwzw/s3/Sr792VC5ZqNIDT8njaKLDvCf
	 VtuHu8m1C/bMrH7zsRh8QvDY4+M36rpLz23x6ztV8qO1gP4XY3f1VzZnNJPndDIal12H3
	 rtiARcbK31drA7Uun8Iu4K5bdKLcc3eAn49tL3mgh1MtAXXDdHshoyY2FJPRAtjtYGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mVlx2CXyPw3vy7umaJ9GVDl4TMVyIb4yHu9NXuDCj0I=;
	b=dGfiMR3hS21YPVt5Ttne1InRT3k4jZfmIzoVsmJrpWEF16OTlkhw0WvWXCVNXFysYsfC
	 nZP2eBwMjBfXG2Wth1mRg74I2Srr4+YlaDEcYzI0g4+4NGsljfE2YkB5/QWrXSmIBUEW5
	 ZgPAf2L8TR9FswxGh/GSjibyQdgUaJOggNH75kfZmZok0OQAT6BufvtMFCMFYVmn8y7rW
	 uBE3DuNM5oeNKHyni74AhmkTqP8LZlFKlicNLSU5gtWZp7fcg9olSBjhl77qQCzLds8az
	 yDFc/fqupu1t8qHBnkJatDDQ2RSFmaGJiu6BIgdsf+ztZxznGORr5lJNFyLcDeUaziw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oUBjh/Ou";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F39606A335
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 13:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F39606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUBjh/Ou
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f7a7d28898so45868665ad.0
        for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 05:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636606; x=1799241406; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mVlx2CXyPw3vy7umaJ9GVDl4TMVyIb4yHu9NXuDCj0I=;
        b=oUBjh/OutHOY4IfINvwl9eEpt7EBH0gV3m2EZlpWuFIsZ1XNa+iacEVopUh69KszhW
         zYtlw7S2G25mipT6zcg0aaZ5JmB9eyQpheFG+FHlwbGYLPB4oSatTftHRz/exz4IXpex
         sIsydCb/lVPnt0dHce4udnPlmYi4ZKcyPJv+UAGeCKa4EhfmldfabuM67NlPQgxi++Gw
         +QnOCa5TnDMa6JuK42lIr66lycdcRko0aMEimKuAZ7uItLXXkDpbZsW7C3+0orSwMWZp
         C5I1npfBcnfLG7uNK3zv577EToRA3KV/E1a62RwdrYLJH0WwFKVVBJaycqn4G5nSzape
         Fybw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636606; x=1799241406;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mVlx2CXyPw3vy7umaJ9GVDl4TMVyIb4yHu9NXuDCj0I=;
        b=gNSL+SOcIHRZ2FzJDxhWXsmV2fXMDH6l7LIPj3ujVOxjY13FDo0h0uY++pZ3huYVj+
         v8jwU+vwAqI0SmcHgDCST7KZ2lMOwoyUSFhy3XxejacQJxoixuEEAE3P1mh+5p/Nd9jP
         9/+TIknubsLp/RmbZfioioMwh74QgHGlcHVRkhBeFU5ccOUMFJmMqSRbDrB3FtnWefGi
         Z8YKIPJYyS6Wqp7bFVajrJN2pHVpSe4UuFl1ofyp+l1HZqoHitvaikmK+ZMW84QDZHS4
         PlMc0GNqUwOKte/eOuA6su9ryNbXy2aWSHpDa0vDpV/8Anijdcu7GPXD4hpVnYtdwOn5
         qXUw==
X-Forwarded-Encrypted: i=1; AL+hErHXLqjyTEImbejswigC50ev3Agb5oiCnrn1oF1/bxKJIuNdOvB8Gz1N19/CgxUMKM6lbpzGDoaOOwo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKpDLkOHhcPhmZBPXC0XSO9zaljvlpDOSZx/lNWbRpL5NksWoe
	fuxhjHchUWraBjgT3b3GyhKH9kXPHHKceCuwTV7MoHjuK/G3YyCMB2F/
X-Gm-Gg: AZFdTZesS/2y+zAsGpCsy0e/ub+8OuSUVtS7wiGoHPYWGWu2xqB+W7g72lDdygvFbyr
	CwN5F+xYUsU6/J0jYtut96sKAzJVjBDfc/4Z+/+xWt1mxOZdua9djnz+J3ymlaN4w0quHLmhkZq
	hfEx0njGfTdlXB9h99YMkedPszvHzgRaMiWT7L7vSielX6KujKRn3LswEPhOjdTiQy7BkKtggFu
	CqcNplx7GxNRTa3nsFQbr5SNIfcPAphy2uDnmyP8Hqa5fr6E/Z6uCpPKeofAeCQ1mmF+ALPHsfC
	WfJBNQzZaxeeRlR6x5mDS+V+aerHXF0vRzTcUEJHloTAnSv1OX3e+vVvJK6/5Hbd1jjXivW/mRw
	2IPqzLgkdFe568G0EhwFnRalpGWcjQ1tmSDtGxtfoqzkZB9YAFox7sZJDQ50vsPpkBFDpeh+dbk
	DIaklmAP3bJtT0SugtVkp4Dasm7Ieoz/aUSvWpg1M4jzSv4cnvcQ1SU9oyTHg9c0LmVE5EcABuc
	iQwRK8pwU71synrq/zcyQA03ubriR50SIGduFzjeJDoOMaq/fuAV1P1lneBuwwKWYBZ2Sc9INji
	Sacsf3yuJrxujdpejkvM5c9dFLl/nimmXuyytwdbPONopDretH+IWcrl+HJ9wA==
X-Received: by 2002:a17:90b:4d86:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3bbbb4514ffmr18312531a91.20.1798636606486;
        Wed, 30 Dec 2026 05:16:46 -0800 (PST)
Received: from localhost ([47.82.70.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm31710260a91.15.2026.12.30.05.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:16:46 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	robh@kernel.org,
	bhelgaas@google.com,
	marek.vasut@mailbox.org
Cc: s-vadapalli@ti.com,
	Frank.Li@nxp.com,
	cassel@kernel.org,
	dbgh9129@gmail.com,
	kishon@kernel.org,
	den@valinux.co.jp,
	nm@ti.com,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2] PCI: keystone: Deinitialize endpoint on remove
Date: Wed, 30 Dec 2026 21:16:30 +0800
Message-ID: <20261230131630.1745139-1-lgs201920130244@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In endpoint mode, ks_pcie_probe() initializes the DesignWare endpoint
via dw_pcie_ep_init() and notifies bound EPF drivers via
pci_epc_init_notify(), while ks_pcie_remove() disables runtime PM and
the PHYs without tearing down the endpoint state. This leaves the
endpoint eDMA, debugfs, outbound iATU MSI mapping, and EPC memory
windows active across driver unbind.

Cache the controller mode in struct keystone_pcie during probe and,
when operating in DW_PCIE_EP_TYPE mode, call pci_epc_deinit_notify()
followed by dw_pcie_ep_deinit() in ks_pcie_remove() before disabling
runtime PM and the PHYs.

Fixes: 23284ad677a9 ("PCI: keystone: Add support for PCIe EP in AM654x Platforms")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
---
Changes in v2:
  - Cache mode in struct keystone_pcie instead of calling
    of_device_get_match_data() again in ks_pcie_remove() (Marek Vasut).
  - Keep pci_epc_deinit_notify() in ks_pcie_remove() rather than moving
    it into dw_pcie_ep_deinit(): dw_pcie_ep_deinit() is also called on
    probe error paths before pci_epc_init_notify() and on PERST#-driven
    controllers where epc->init_complete may not be set, while
    pcie-qcom-ep and pcie-stm32-ep already call pci_epc_deinit_notify()
    explicitly before dw_pcie_ep_deinit().
  - Rebase onto linux-next and capitalize the subject summary.
  - Link to v1: https://lore.kernel.org/r/20260916080030.2960608-1-lgs201920130244@gmail.com

 drivers/pci/controller/dwc/pci-keystone.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pci/controller/dwc/pci-keystone.c b/drivers/pci/controller/dwc/pci-keystone.c
index 93332fa2fad7..2e65d060d4fd 100644
--- a/drivers/pci/controller/dwc/pci-keystone.c
+++ b/drivers/pci/controller/dwc/pci-keystone.c
@@ -137,6 +137,7 @@ struct keystone_pcie {
 	/* Application register space */
 	void __iomem		*va_app_base;	/* DT 1st resource */
 	struct resource		app;
+	enum dw_pcie_device_mode mode;
 	bool			is_am6;
 };
 
@@ -1218,6 +1219,7 @@ static int ks_pcie_probe(struct platform_device *pdev)
 
 	ks_pcie->np = np;
 	ks_pcie->pci = pci;
+	ks_pcie->mode = mode;
 	ks_pcie->num_lanes = num_lanes;
 	ks_pcie->phy = phy;
 
@@ -1336,8 +1338,14 @@ static int ks_pcie_probe(struct platform_device *pdev)
 static void ks_pcie_remove(struct platform_device *pdev)
 {
 	struct keystone_pcie *ks_pcie = platform_get_drvdata(pdev);
+	struct dw_pcie *pci = ks_pcie->pci;
 	struct device *dev = &pdev->dev;
 
+	if (ks_pcie->mode == DW_PCIE_EP_TYPE) {
+		pci_epc_deinit_notify(pci->ep.epc);
+		dw_pcie_ep_deinit(&pci->ep);
+	}
+
 	pm_runtime_put(dev);
 	pm_runtime_disable(dev);
 	ks_pcie_disable_phy(ks_pcie);

base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.43.0

