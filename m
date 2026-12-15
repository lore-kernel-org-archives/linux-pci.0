Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375652;
	b=2b3Tq1oc+v8S5uiwPlKVarxRKlIRYj5d5oO59EBrVc5Ea/T6PaTSmeozwvWWyYiXG/jk
	 U+sKUZ4fxbZf3sS0XHTMTsiTkP+VtcZFdYiK9sRiS2D+IdcgoOznIjpM/UtrzqEa281mO
	 oTpB/n/kIZOyRCPq8aF5ojqajSpMMtUPRfmpoyPbIKFODzmCcqr+fDncuchzq2ETUlBaz
	 oyLH8fy2KVrJMy++gx/EY/7lYoHkTwZAnM3QffUtfjjhbJ7eaAMMAkZmt+1xaf6OuNYZb
	 ez8wqp6Yty7fv3YPKFIygTo71fA+56qse+cGdTyEb2uttjb8x66rDhkpBY9K5icvWfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375652;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=47qeDH69pSG1MWw2GdhMIwzMPgE3ResUhRjW/a9ZJxc=;
	b=nKziStKnPutSvxzAM0bvnuWEsHdv8/NwIjducc9dfE8/z+rBJsUbhD7jJ7d1IZFslHvY
	 oMOOon8yI/pW1CBYPNyjiO3qa/An45sicePbyyhH4Jb6W+gbUB606Nupi5vK+fZiJ7hOD
	 7YLfAMCyeZznvwIoRHfpRVmt7eHbD/7/mwnV3Qlxc5ozo8XgbdcuDqzBZ0UNSEMeBmeZ/
	 sDsjAdnJdZ9F2CcYV5rIMeCsOUgWZ+tYgm86RGYDq8xCSjIv7gqfYx7eD+/i25wFOfdCJ
	 7BA9UYUkJGr/2SuVZtFu55UTKZkhXCIK2Q8i/xKiCMlSdfKt+DNbYXTrOwWOM7aXBqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C633D606A68C
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 23:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C633D606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso8151835e9.1
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 15:00:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375647; x=1797980447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=47qeDH69pSG1MWw2GdhMIwzMPgE3ResUhRjW/a9ZJxc=;
        b=OpgoIKw3djcuX68AQs1JI0V8tapNKnT0KWbINA5/xXGeo9x1AmweXCVSeb8B47+/dg
         YjCSrHX2aBpL8nEi7SYs1oG1jTQw3runhNfZe9jyDJdqiIfyMbYYuvJ7I8oAYG8o4A8t
         fTlMu2K+UccyX0m+j02Y7+JQLljkpq3jfzHgHuFVEQsC3BwFXeSFr4N94enc3BdIVLnK
         nt1FGC0i6mUhwQtcUkuHZMRSC8TIejmEcyvUuAh26u63WkM1rNqQrtqhLxJowTbAh91Q
         4RvYB29UcSa9FNeqdV8a/XZopdQtetxO/cm1wsADTWFao0xEqPnaW/K7Nk2qIzRgS3CJ
         omHw==
X-Forwarded-Encrypted: i=1; AL+hErE9YCHcW69Mv9GM/1eyVdiieZJcAgiqaAOpHxKnJeRh/JGDfQgT6Lz/oTAxaG6ReirNiOsO9N7eii0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3DP5i090QfMd2BVBABZJpziRKTCwEN7Srk7BYEDqP/xcuxDF8
	ctzZieE2g34Vr23NGQ6CKiI+whAgHMU6M3MpW2+CAOEk9zMgl8U1lkhg
X-Gm-Gg: AZFdTZfw3/ub3Ef7x6ywCIs8Ubb2FR21gU4tOOfWNjjkVfb4tU/8jC+P1yM7vquyYVB
	Vv992s2qaqpCMCztox/xWa18c/hVwhqibkbCtTmx9gRlN879+NiUQ1xPwVNnm9QHuYrMisAAcWF
	UT7SmdSnK+5tGkqBVg5CzlluWiX5HMmnrMwQzyT0fLFRVXCtxrziM7n8704rcUjJEz+rPwQBEFj
	UZhF12gSMl9cU7bRZswp3NmNwMG5IRS80zC70FJv3mChvAekpEHiYYUsxCJaLZvKRQr34KHte8R
	OaISaSEnhGtTWyZs72RTg7WByJ1anJijRdngeTWLz/Zp9mqty8/R/zvskgRGFoTVYYbFgVvf3UD
	5KZ7eoLMnz9khhrN3qdd8LGCoiJQFb9EMkaIQKWJl2FBKBWVNAkmHmaDDoA/gDE3TXRuckiahz3
	82QKmX0xtOKXqbYbtt1AWE1xIkERGVkYOeTK050hjJFOvm3jHv1GdDOkgrAHJrfrumg3wU20GnM
	IAUFGFnba+hbE27iccwyBlL/Y7M2wRGHHn6LjhkxA4HjnDuFr7VvnrFpuWn8xq17+BM6zzxweD7
	V1WmY8sqby5Tdyu9JkvRtkWpajUJq4aVKNolaHUjVtutFv03lLdLE5pD3ELiewYkruKkAhEjP2B
	RLSZosmNDuthUqS38xjYVP/ky9JhXe3bq5Zm8k9rCcAbhrA==
X-Received: by 2002:a05:600c:8284:b0:4bd:7f96:5f0d with SMTP id 5b1f17b1804b1-4bd92d3c0e5mr13894195e9.24.1797375647263;
        Tue, 15 Dec 2026 15:00:47 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:46 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 5/7] PCI: meson: add T7 support
Date: Tue, 15 Dec 2026 23:00:35 +0000
Message-ID: <20261215230037.460215-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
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

On T7 the memory controller drops all DMA from PCIe devices by default.
An NVMe drive enumerates, but its first command times out because the
data it writes to memory never arrives.

The secure firmware can open a window for PCIe DMA over one region
below 4 GiB. Open it over the restricted DMA pool from the device tree
at probe, and close it again on remove.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/pci/controller/dwc/pci-meson.c | 50 ++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
index edf967078389..eb0fbc9f66ac 100644
--- a/drivers/pci/controller/dwc/pci-meson.c
+++ b/drivers/pci/controller/dwc/pci-meson.c
@@ -6,11 +6,14 @@
  * Author: Yue Wang <yue.wang@amlogic.com>
  */
 
+#include <linux/arm-smccc.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
+#include <linux/of_reserved_mem.h>
 #include <linux/pci.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/reset.h>
 #include <linux/resource.h>
 #include <linux/types.h>
@@ -36,6 +39,10 @@
 #define PCIE_CFG_STATUS17		0x44
 #define PM_CURRENT_STATE(x)		(((x) >> 7) & 0x1)
 
+#define MESON_T7_SMC_PROTECT_MEM_BY_TYPE	0xb200e023
+#define MESON_T7_SMC_UNPROTECT_MEM		0xb200e024
+#define MESON_T7_MEM_TYPE_PCIE			0xc
+
 #define PORT_CLK_RATE			100000000UL
 #define MAX_PAYLOAD_SIZE		256
 #define MAX_READ_REQ_SIZE		256
@@ -378,6 +385,39 @@ static const struct dw_pcie_ops dw_pcie_ops = {
 	.start_link = meson_pcie_start_link,
 };
 
+static void meson_pcie_t7_close_dma_window(void *data)
+{
+	struct arm_smccc_res smc;
+
+	arm_smccc_smc(MESON_T7_SMC_UNPROTECT_MEM, (unsigned long)data,
+		      0, 0, 0, 0, 0, 0, &smc);
+}
+
+static int meson_pcie_t7_open_dma_window(struct device *dev)
+{
+	struct arm_smccc_res smc;
+	struct resource res;
+	int ret;
+
+	ret = of_reserved_mem_region_to_resource(dev->of_node, 0, &res);
+	if (ret)
+		return dev_err_probe(dev, ret, "no DMA memory-region\n");
+
+	if (upper_32_bits(res.end))
+		return dev_err_probe(dev, -EINVAL,
+				     "DMA window %pR above 4 GiB\n", &res);
+
+	arm_smccc_smc(MESON_T7_SMC_PROTECT_MEM_BY_TYPE, MESON_T7_MEM_TYPE_PCIE,
+		      res.start, resource_size(&res), 0, 0, 0, 0, &smc);
+	if (smc.a0)
+		return dev_err_probe(dev, -EIO,
+				     "firmware refused DMA window %pR: 0x%lx\n",
+				     &res, smc.a0);
+
+	return devm_add_action_or_reset(dev, meson_pcie_t7_close_dma_window,
+					(void *)smc.a1);
+}
+
 static int meson_pcie_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -437,6 +477,12 @@ static int meson_pcie_probe(struct platform_device *pdev)
 		goto err_phy;
 	}
 
+	if (device_get_match_data(dev)) {
+		ret = meson_pcie_t7_open_dma_window(dev);
+		if (ret)
+			goto err_phy;
+	}
+
 	platform_set_drvdata(pdev, mp);
 
 	ret = dw_pcie_host_init(&pci->pp);
@@ -467,6 +513,10 @@ static const struct of_device_id meson_pcie_of_match[] = {
 	{
 		.compatible = "amlogic,g12a-pcie",
 	},
+	{
+		.compatible = "amlogic,t7-pcie",
+		.data = (void *)true,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_pcie_of_match);
-- 
2.56.1

