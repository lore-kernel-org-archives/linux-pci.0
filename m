Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455966;
	b=V83reUWtJztNIwrkPVCzqHhN3lwdPS64Pye5Am8JNniDVoNERaDVSRnsEBF4JmX1V1XJ
	 5hBw2pM7rSZO1hFkr8ob+7amBmDi2yD6QWU2pfpXsDlUdvbH3HjUswM3wQK+P90UvOi0O
	 O0BKjxXlpTg2U0mbVKEDB3r3fL+CMmNsU1VRa3SVpX5Ap5zxgsMXzzDNzaYBqz6P0TsbN
	 u2QPSmNP/WX51zVx07N6wr67843b8NQWbu9M84XYhueZ7pQq91sO8igCXiN7TEDp5koBN
	 fl1tXw5uW0jezjIe+Ij9bNMWW0I6PCkH//7JNsyMvKcpiIz0zLOosJdKiiAczTHhq3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D4lFCa4iPnaoddb4647Yxhi3BnDzI+mQwdjfjhaGiJY=;
	b=r3gWv5X+Dyk8Ftp5s6mXBWpY6v1ocoTAubp7xPSrpCmRlpkRRGWiAyzmLtBmFO6KopJ1
	 5+eHqUPN/Vz2JfuYhDgGDzRfv6QH3uvMxiQGUcnMtcYlOupRK9xMXiGPIoi3IK+97e6Ot
	 2dWRGckAHRUwSmfBK8od3/OFgnxOkxm1e4wWH0ws/FrRkovcGNfsdsMe7/bTkLvrmyqbn
	 KRf38aIahoou80pknVM8MapzHt5XxqyXVaIy6nosfhDEx7+kMy/JacDNkKdj+KRvNYZqg
	 f7jwFUkGZz+2XmjkxK9mdtSu1+ZPQJGxFBwHICLZ6EOXJvli5yTbuNlLFs22X5nEE0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EW3+FCf1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E31D606A31F
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 11:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EW3+FCf1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C7C41F000DA;
	Mon, 28 Dec 2026 11:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455966;
	bh=D4lFCa4iPnaoddb4647Yxhi3BnDzI+mQwdjfjhaGiJY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EW3+FCf1ABN30sPaw7+diF58lA68ap1iGDw+LehRDfckQVMqglKOoXKPeft/ROICp
	 CrfsZzzt1yDQDjHuLVPp8OYBt13Ld30cRfWkGVVRc05vos4iq/rxnulN+rfbVDvE7F
	 lptdsdzwG+XJQz1WPgggEwVHSx5x/gwygxu2udZKnSX3oAU3lz7rz+HZWuSywf8IY0
	 QemWaJ6FpoFJIeS+n9L4xoNV1eRvJHcw42lzBvX5tqO9dC6tSiEsJ9MqhsP/X82vnl
	 RTctV6Ss5fda+NynMuqClgktQBJXeGuTD5dIYA87sekUdqUvO2xN+GBq14ptF7PORn
	 2TtFLOcMg0rzA==
Message-ID: <sashiko-outbox-290269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] PCI: mediatek-gen3: Allow MSI and INTx IRQs to wake
 system
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fei Shao" <fshao@chromium.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-2-d3adc44b5934@chromium.org>
References: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
 <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-2-d3adc44b5934@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:06:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: mediatek-gen3: missing IRQCHIP_MASK_ON_SUSPEND on MSI
  and INTx chips
--

commit 71cd355a2f9b1df070a2e2422fb31ca87ee988b4
Author: Fei Shao <fshao@chromium.org>

PCI: mediatek-gen3: Allow MSI and INTx IRQs to wake system

This commit sets IRQCHIP_SKIP_SET_WAKE on the MediaTek Gen3 PCIe MSI and
INTx irqchips so enable_irq_wake() succeeds for PCIe devices during s2idle.

> diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/co=
ntroller/pcie-mediatek-gen3.c
> index 6c1e124e72a42..4ad4e3b5d5c55 100644
> --- a/drivers/pci/controller/pcie-mediatek-gen3.c
> +++ b/drivers/pci/controller/pcie-mediatek-gen3.c
> @@ -613,13 +613,26 @@ static int mtk_pcie_startup_port(struct mtk_gen3_pc=
ie *pcie)
>  				 MSI_FLAG_PCI_MSIX		| \
>  				 MSI_FLAG_MULTI_PCI_MSI)
> =20
> +static bool mtk_pcie_init_dev_msi_info(struct device *dev,
> +				       struct irq_domain *domain,
> +				       struct irq_domain *real_parent,
> +				       struct msi_domain_info *info)
> +{
> +	if (!msi_lib_init_dev_msi_info(dev, domain, real_parent, info))
> +		return false;
> +
> +	info->chip->flags |=3D IRQCHIP_SKIP_SET_WAKE;
> +
> +	return true;
> +}

[ ... ]

> @@ -785,6 +798,7 @@ static struct irq_chip mtk_intx_irq_chip =3D {
>  	.irq_unmask		=3D mtk_intx_unmask,
>  	.irq_eoi		=3D mtk_intx_eoi,
>  	.name			=3D "INTx",
> +	.flags			=3D IRQCHIP_SKIP_SET_WAKE,
>  };

[Severity: Medium]
Should both irqchips also set IRQCHIP_MASK_ON_SUSPEND?

pcie->irq is registered via irq_set_chained_handler_and_data(), so
suspend_device_irq() skips it and leaves the parent GICv3 IRQ unmasked
during suspend.

Neither the per-device MSI/MSI-X chip nor mtk_intx_irq_chip implements
irq_disable or sets IRQ_DISABLE_UNLAZY.  Without IRQCHIP_MASK_ON_SUSPEND,
suspend_device_irq() only lazily disables non-wakeup child IRQs, leaving
their enable bits set in PCIE_MSI_SET_ENABLE_OFFSET and PCIE_INT_ENABLE_REG.

While the controller stays powered during s2idle, a non-wakeup PCIe endpoint
sharing the controller can still fire MSI or INTx and spuriously wake the
CPU out of idle until lazily masked.

Adding IRQCHIP_MASK_ON_SUSPEND to both info->chip->flags and
mtk_intx_irq_chip.flags lets suspend_device_irq() mask non-wakeup lines in
hardware, while resume_device_irqs() restores active lines on resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-mtk-pci=
e-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org?part=3D2
