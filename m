Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455233;
	b=Fe5s1LLLnNLHAvr6YN7dYfNkMevsKCy5PlJ9fwlY7jFIVbcEDTPkfqhHe5cX7spCVQ41
	 WFUkissPjXp8fj9sI7uVgEim7P5kVm+f1x5t421Pxb5G3nxdzaezNsU7PJr4Xu9ofOI1F
	 NLiIVb7HHyCoka3ALnKL02vM3wAJHwsiywe+xdLQLtC9OpKI0LoSdBljYjwAhlovpm+Z6
	 RlTsJiEC0OTAEk6W+ZRfnZH2o3ZGNod8IAlBJkS5AliFWfUoWv5pTEUJcDdJnlHzKRnVm
	 W7MhebyRdZG3fGsyDXXO+WqfYfort/cBL/4B4BLZzjOB0F0EGmQ1aUawoV6XHNMOBUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=c/+8Ig55H8y5RMbWDRdVbg+7BVHuzn6pJ02NjN0uW0E=;
	b=HgYPaf1AnSpxwLQe/Y57gphAyJa0PxX3kqed/U56WgMvUDHmCOfSqKiXK3loxcylbx1U
	 Zr8euwKV4rT5ZddPXsw86lfbGQ+/ODtxBjciCwH3CQYF7dtGCXNQjYk+h5I9FzyKEKhI5
	 fO6dmhw7ob46mXqpiickODSCB6fACxzwVDGE6ZWcnGc9zjlCUzN/dxcSh8ytKNUWFnQO7
	 YydV5evHj6zTbCH6vxhfgK5mLJQt/BIHdBGlTTmYLkUFJr6uG1YhmE28R2jJ2U/N+T8eV
	 vLnoBzGGicoquzrPEAxBnv2moXASUQv3qxfpAasFl0HDOTkTMCUkjsGQSG1x3xsR6+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Nd4DGJVq;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952BC606A683
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 10:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 952BC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Nd4DGJVq
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38acbc73b74so5178162eec.0
        for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 02:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798455232; x=1799060032; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c/+8Ig55H8y5RMbWDRdVbg+7BVHuzn6pJ02NjN0uW0E=;
        b=Nd4DGJVqs6O/FE6jt8YvyzPBoJEfN4HyuYQatYlkVI1PM3qyD7SqQ4eYfPOVYUT33v
         vrt7cmAexqY7cPHUxmycoIc6rkK4C8ACWynALiuuJYbnTAnuCdwQUkHCRn2jRfk/TWf4
         XwfKhuFqh480idUJRC86DGwtT8IAP+IEowwSQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455232; x=1799060032;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c/+8Ig55H8y5RMbWDRdVbg+7BVHuzn6pJ02NjN0uW0E=;
        b=2teZwp8bCyHdBsihMRTZ4Uq2YECvkfkcg1VmNgdZQEhQVTY8StkVl/k4VkxXIZQDRX
         oCaxe2xYzCWazwSyfxnRsGAefNPKjCFrYF/vLgz+J+buRR0lq5gOJVOWEXEgUifMCBEL
         IvFaWexBlaiyTFDh6gSiHu2tgzE9UTAj+3b4SH5w1D3uOqMynr3p4huEyG+tqx19/BdZ
         5oo0rGnY//fdM4qycciPXgZPEnHTWKWCd6IOx4b2OYCFN3h4sga6vP0wOzPe70KK6MLF
         W0n9UYpB6yXnaWwsTTnflm5IlaYNvruVn2NnXYoqtZtivvkuh1ipT1306F7E5ox6+him
         zA2w==
X-Forwarded-Encrypted: i=1; AL+hErEnCtsxSNuql4k9C7Mkob/xF5PdPCnzDy7pWHV7BzfuxawEtTWC2NHD59nIUSFObIwbfgMAztTU3aI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAsnwEH00M3HWjsqPbxmhfmRs6+eu3jkiyeaJHO3SEEfkvWmXH
	khCky3dmiT90M2AjnmTsXhQgsfyrXpfEYmdylSGnUSt0KQ8ifaNNQRRLbP7W08/YEQ==
X-Gm-Gg: AZFdTZfx0OgZzizZDcndBIbwNcPtQ8G8wA2Hnnx3DoD4PiAEQ/jW+uFwSTBHQXUmr1Z
	pyPP91V4F+rAIom2gDx21AwMcUZXnj1u7gIp6Msue6IATq/g9Cbts64NBIQYcaZT2ebrnFqMXXM
	XpUNtc6Fcuo/OVQtmg/UbY/KMocFDfK4b0gz8Qcd/j6IM0oZp3wEmF1ftV79VhIebty+frNVtdo
	HYYssvYnuu3v5FZO1QGWYgND9q34S6WapLfsXieyAy9IK4YasAP+lEvmRIQ8rgRI9NQ6Q+P4mmO
	XQdJSuZCs0IkSzdk4ZTZ+ehe3jDKm6XWa8BtP12ZmV7SwUPRgPXueIW2yxDt07rODIkRYbwR2Tt
	RvfD+p4d6Vzbx6BTDUguL1ne0SaMlHxdY8B9qI52CalvtPopkbJH9iKSB8OqIWhTRli60dDBijd
	Rde71bBtunxRKfzYcDgR4EilhXsBac2T9fOGWlOLP0HorInC6yoIss/2b8Otreb7SLe8wTp/3/X
	YihvxJKS2BiTr63perkWLSbWDsnW767om5XwDEiE4y8rn9iJIh/9Z+slMr1s39G2s5JJ1uu2yJO
	i6AxHl7K/QRw+nzQDThIK6Leign28S6uthDrbkfzmkklutfuTT9t2piXq1lSo55V+uj97IKTCqm
	TQfoAxEaAWGYC0+tUimai1QnHg6fIPt3GwzDL6Q01
X-Received: by 2002:a05:693c:8604:b0:38d:289d:b304 with SMTP id 5a478bee46e88-38d289dba0dmr14137506eec.1.1798455231595;
        Mon, 28 Dec 2026 02:53:51 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (244.140.236.35.bc.googleusercontent.com. [35.236.140.244])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm21674342eec.17.2026.12.28.02.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:53:50 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Mon, 28 Dec 2026 18:53:19 +0800
Subject: [PATCH 2/2] PCI: mediatek-gen3: Allow MSI and INTx IRQs to wake
 system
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-2-d3adc44b5934@chromium.org>
References: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
In-Reply-To: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
To: Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Jianjun Wang <jianjun.wang@mediatek.com>, linux-pci@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0

The MediaTek Gen3 PCIe MSI and INTx irqchips lack wakeup support, so
enable_irq_wake() fails with -ENXIO. As a result, pcie_pme_suspend()
disables Root Port PME interrupts instead of arming them, breaking PCIe
wakeup when the controller stays powered during s2idle.

Set IRQCHIP_SKIP_SET_WAKE on both the MSI and INTx irqchips. These
irqchips have no dedicated wakeup mask registers, and all supported SoCs
route the chained pcie->irq directly to GICv3, which already sets
IRQCHIP_SKIP_SET_WAKE.

Signed-off-by: Fei Shao <fshao@chromium.org>
---
 drivers/pci/controller/pcie-mediatek-gen3.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
index 6c1e124e72a4..4ad4e3b5d5c5 100644
--- a/drivers/pci/controller/pcie-mediatek-gen3.c
+++ b/drivers/pci/controller/pcie-mediatek-gen3.c
@@ -613,13 +613,26 @@ static int mtk_pcie_startup_port(struct mtk_gen3_pcie *pcie)
 				 MSI_FLAG_PCI_MSIX		| \
 				 MSI_FLAG_MULTI_PCI_MSI)
 
+static bool mtk_pcie_init_dev_msi_info(struct device *dev,
+				       struct irq_domain *domain,
+				       struct irq_domain *real_parent,
+				       struct msi_domain_info *info)
+{
+	if (!msi_lib_init_dev_msi_info(dev, domain, real_parent, info))
+		return false;
+
+	info->chip->flags |= IRQCHIP_SKIP_SET_WAKE;
+
+	return true;
+}
+
 static const struct msi_parent_ops mtk_msi_parent_ops = {
 	.required_flags		= MTK_MSI_FLAGS_REQUIRED,
 	.supported_flags	= MTK_MSI_FLAGS_SUPPORTED,
 	.bus_select_token	= DOMAIN_BUS_PCI_MSI,
 	.chip_flags		= MSI_CHIP_FLAG_SET_ACK,
 	.prefix			= "MTK3-",
-	.init_dev_msi_info	= msi_lib_init_dev_msi_info,
+	.init_dev_msi_info	= mtk_pcie_init_dev_msi_info,
 };
 
 static void mtk_compose_msi_msg(struct irq_data *data, struct msi_msg *msg)
@@ -785,6 +798,7 @@ static struct irq_chip mtk_intx_irq_chip = {
 	.irq_unmask		= mtk_intx_unmask,
 	.irq_eoi		= mtk_intx_eoi,
 	.name			= "INTx",
+	.flags			= IRQCHIP_SKIP_SET_WAKE,
 };
 
 static int mtk_pcie_intx_map(struct irq_domain *domain, unsigned int irq,

-- 
2.98.0.rc2.307.g244b56dba8-goog

