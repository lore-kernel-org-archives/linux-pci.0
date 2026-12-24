Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099819;
	b=0q/IINinchmCRDRVJ9Ph4+J6aEkMCzjM77zMDwmcMf05vzObO0v6Rv+U3ZiJ+oJdYmaL
	 ITzqP5o6YYOqb06oXXkyJ1MVezF5FiOuBhEk9LG8VXIERU3uamNNU/fJrZMMIuQJwP7UW
	 GO8gVQZzoLfKYVvV9VBBWmmJiTcDFPc86E8sCWpPpzkrHXxtk2mc6Ww1Dpus5y5J6tsAZ
	 Omr4A57xp/UT82hAjGKWH74jHA74UUP6JyfTkJGKFnPkxWSsDx0er5W4Bl5q8acHDRtkG
	 uNdUlOkx5MGWjb9VlLL7EbAuw5HdGGsH75qzlvzDW9VBGdfbn7xJ9GX71UV7ER5F7CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099819;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=+nvRFdNb1sKV8X0qprt2U6G4fwdh46IcKmOrCgiuVIk=;
	b=Y4lZ7Lk/Rw4Zlrvti4H7py1rg/BGLAM/h3KiOkiCcx/bJ1hr6n4nNBYCYTHfIF2oGx9v
	 hGDQmICsVe7Qak1dzepAz8EVwWNfT+oMMqcxXPNSo02JxpfCs0cQ47QWUiJisrfgODRh6
	 XjctkvD7oeySWqXOxne83710xTxKxUnOA8Sp3zzZUIESULItpPm5QydlVxtolw09eyf8n
	 wIPlG+2n+gWjIWlFZ+ZoHh8aJCygyr89BpulYU3ddFm7wbFzc2ObzF4LMhfdh4KOJVBv8
	 NSHWJK+undfuc27bKEdfhQTuVeLHy0eUFzsXgTb9cLxzaXhQjAzGK894QAW0IZjJPog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeN1aNyh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF25606A31A
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 08:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeN1aNyh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 880601F000D9;
	Thu, 24 Dec 2026 08:10:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798099819;
	bh=+nvRFdNb1sKV8X0qprt2U6G4fwdh46IcKmOrCgiuVIk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TeN1aNyhYMQD+vJ2MMTAS81aqcEgqc2k6MOjEYxWIAuLllqpALHuXnTnmdJ7alFbC
	 9dnoekOIKHKZA0To59i6sgR2/O9DCETlHDmm/BAZ/qs9AOpYO8BZ+XrtW4/ziwS1jM
	 wdg7Mv3xQGL3zbUxzNwzjjPirZDzhCEzGhNNv7u+4Ys8qoxJX1mgAlSleliSYinsCb
	 2HGARRQujcP+7ZaBGEFbKm1N53EaJ2wMOdCpuG+TNM/96WxQBWoJFG9dKV5Kb/Swv3
	 s1PD8iOaca2+EPZox6a/iLyzfGaxnL2fvSpFy6vbpj1clM7ANQ4FgAciN0PdCTy1EQ
	 VnZNQCTNdt0Fw==
Date: Thu, 24 Dec 2026 13:40:13 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: =?utf-8?B?6LCi5oGp5rO9?= <enzexie86@gmail.com>
Cc: jingoohan1@gmail.com, linux-pci@vger.kernel.org
Subject: Re: PCI: dwc: Why is a second IRQ required by pcie-designware-plat?
Message-ID: <ayzSyf2aic4jFhOn@debian>
References: <d1676e34-1c4a-4b10-92af-a98f2d9c6279@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d1676e34-1c4a-4b10-92af-a98f2d9c6279@gmail.com>

On Tue, Dec 22, 2026 at 02:08:47PM +0800, 谢恩泽 wrote:
> Hi all,
> 
> I am currently working on PCIe RC bring-up on an ARM64 FPGA
> platform using a Synopsys DesignWare PCIe controller with
> Linux v6.18.8.
> 
> The platform uses the "snps,dw-pcie" compatible string and
> the integrated DesignWare MSI controller. I am trying to
> use a single interrupt resource for MSI without relying on
> legacy INTx interrupts.
> 
> With only one interrupt resource specified in the device
> tree, the driver fails to probe with the following error:
> 
>     dw-pcie: error -ENXIO: IRQ index 1 not found
> 
> When two interrupt resources are provided, both pointing
> to the same physical interrupt, the RC initializes
> successfully and the endpoint can be enumerated.
> 
> After looking into dw_plat_add_pcie_port() in
> drivers/pci/controller/dwc/pcie-designware-plat.c,
> I noticed that the driver unconditionally retrieves
> the second IRQ:
> 
>     pp->irq = platform_get_irq(pdev, 1);
>     if (pp->irq < 0)
>         return pp->irq;
> 
> However, I could not find any subsequent use of pp->irq
> in the RC initialization or interrupt handling path of
> this driver.
> 
> MSI interrupts are handled separately through pp->msi_irq[]
> in pcie-designware-host.c.
> 
> I have also checked Linux v7.4 and confirmed that the same
> IRQ lookup is still present.
> 
> Meanwhile, the DT binding in
> 
>     Documentation/devicetree/bindings/pci/snps,dw-pcie.yaml
> 
> specifies minItems: 1 for the interrupts property.
> 
> I would like to understand the original design intent and
> have a few questions:
> 
> 1. Is there any specific reason why the second IRQ is
>    still mandatory, given that it appears to be unused?
> 
> 2. Is a platform providing only a single MSI interrupt
>    resource intended to be supported by this driver?
> 
> 3. Is pcie-designware-plat.c intended to be used directly
>    by platforms that do not require SoC-specific
>    initialization, or is a dedicated glue driver generally
>    preferred?
> 
> There is also a potential backward compatibility concern.
> 
> Some existing platforms, such as Amlogic AXG, specify
> "snps,dw-pcie" as a fallback compatible while providing
> only one interrupt resource. For example:
> 
>     compatible = "amlogic,axg-pcie", "snps,dw-pcie";
> 
> Removing the mandatory second IRQ lookup could allow the
> generic platform driver to proceed with initialization
> and potentially bind to these devices before their
> SoC-specific drivers.
> 
> If such platforms require additional initialization that
> the generic driver does not perform, this could introduce
> regressions.
> 
> Would this be a concern when considering a change to the
> current behavior? How should such cases be handled?
> 

This looks like a genuine bug that went unnoticed for long. I digged up the
driver history and can see that the IRQ 1 was never used. So this was
essentially a dead code and also goes against the binding which only mandates
a single 'msi' interrupt as you reported.

So I've submitted a patch to remove this code:
https://lore.kernel.org/linux-pci/20261224080623.21783-1-manivannan.sadhasivam@oss.qualcomm.com/

Thanks for the report!

- Mani

-- 
மணிவண்ணன் சதாசிவம்
