Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797886249;
	b=llYFiGuhs9Acdeue31+FyGdEGZ8YVCgbwgTIyhO34S+UeGOUAmdn0XvX+1mLD3Dk0REm
	 B1iPignihUANoHa0w8reecIfGd4OZTDXD0gVFgkwMlGetbqNeWynqc5Pd2MNIm1Pf4Vg0
	 2nQK9UNQ+u1ZGaKKv3YeWsCH/Ozp8jUBicutMyiAXjO7o7RxSoQRngrg24hVj6edVVvPv
	 5BPO2/iwehV3qg9WHwHPMhNBpDQoBRE3k0i5ISZe+5CKh69m7kBAAi7QfQ6DwCEIZbhlX
	 i8YbkZvbYEOX0lWULHIssh2TgPOjDsHzxFaX4OXQWW6jenUfPsrjYnCryotyAPqoFjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886249;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DrnNKoCisFvzuKAi3VTESbVqnmUIlEeFvRiu6n85RCM=;
	b=gtPpePo2aCRlAqJfwo7I3nEPczaxuQpF9AB1p9DbltcddvhrfCBjKBsj6th33vYLwfjt
	 wFK4XX58lE2roMtJBxoW0PiqUH5/x/E2QWaG6NQurCQ0ed3bDsTY4y1U2uHax32glrLtN
	 5cFAIYnqImoUuRtnjnfxEW543ARMHyDQtYS+I1cWgMgH+F2yF+Lv8i9u91Dxx+5xJv/sJ
	 WtSikBIOkL/fvywIpvojhvwvNosj7MsHN66Ke9vDPT3VzlCWsGeg38Z8h82/JqdPfOZrd
	 RBV8jkfEB93TKB46WBc4aA9a0L7N69fxAoFDAjtRRYUol1HfJRiZpAEKxhDkuMP5DyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbQgF6vt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7079D606A31A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 20:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbQgF6vt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04C0E1F000D9;
	Mon, 21 Dec 2026 20:50:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797886249;
	bh=DrnNKoCisFvzuKAi3VTESbVqnmUIlEeFvRiu6n85RCM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DbQgF6vteB4d7sAq+V1OefjfbUNjsYUj4VT+R4EyOJRbHekaHLdMSMPkkPBbBLxX5
	 40xn2Y3RZIfUrlhTaFPRyjrnJK66s/ZPF/SrEiFIOPrJvsHa6XfBPyBEOoI0Oaf+Q4
	 abyMiUkg6uEnmx4Bh0Bd2F93oxQYGPzrTThIF3P5xJaCs/wj2JUM1Z/YtJmj8bkrXP
	 RYNoI7buHGZ5An6N08pveRYGyknGWDFgOBUBoZ61zMerFGHdcLQHts4JmEXJ2kTQGa
	 8XixGFBn1KxWxFlO4u5gYKTPrmDLfhrtary9ly2DQ733ewvzSPSXyojZXHjwnVjKpA
	 97xfLLFU/CfMA==
Message-ID: <sashiko-outbox-283303@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] PCI: qcom: Reinitialize MSI on resume for
 firmware-managed controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mrinmay Sarkar" <mrinmay.sarkar@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261222-pcie-controller-reset-v4-3-e95dc45e9ea2@oss.qualcomm.com>
References: <20261222-pcie-controller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com>
 <20261222-pcie-controller-reset-v4-3-e95dc45e9ea2@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 20:50:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] PCI: qcom: unlocked dw_pcie_msi_init() race in
  qcom_pcie_resume_noirq()
- [Low] PCI: qcom: missing Fixes trailer for firmware-managed MSI resume
  fix
- [Low] PCI: qcom: redundant of_device_get_match_data() in
  qcom_pcie_resume_noirq()
--

commit 2ffcae5d28d3f9fa8c83c954ee37358310daae8f
Author: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

> PCI: qcom: Reinitialize MSI on resume for firmware-managed controllers
>
> On firmware-managed PCIe controllers, hardware context is lost across
> system suspend. While firmware reinitializes the controller through
> the power domain framework during resume, the DesignWare MSI registers
> are not preserved across the power cycle and must be reprogrammed by
> the driver.
>
> Reinitialize the DesignWare MSI configuration during resume for
> firmware-managed controllers to restore MSI functionality after
> the controller is power-cycled.
>
> Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

[Severity: Low]
This fixes broken MSI delivery after resume on firmware-managed
controllers.  Should it include:

  Fixes: 5af84e8928cb ("PCI: qcom: Skip system suspend/resume for firmware-=
managed PCIe")

> diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/control=
ler/dwc/pcie-qcom.c
> index 23acb564ae8ae..afe06dea44600 100644
> --- a/drivers/pci/controller/dwc/pcie-qcom.c
> +++ b/drivers/pci/controller/dwc/pcie-qcom.c
> @@ -2608,13 +2608,15 @@ static int qcom_pcie_resume_noirq(struct device *=
dev)
>  	int ret;
>  	const struct qcom_pcie_cfg *pcie_cfg =3D of_device_get_match_data(dev);
> =20
> -	if (pcie_cfg && pcie_cfg->firmware_managed)
> -		return 0;
> -
>  	pcie =3D dev_get_drvdata(dev);
>  	if (!pcie)
>  		return 0;
> =20
> +	if (pcie_cfg && pcie_cfg->firmware_managed) {

[Severity: Low]
Now that dev_get_drvdata(dev) is checked first, is the
of_device_get_match_data(dev) lookup still needed?  Both
platform_set_drvdata() sites populate pcie->cfg before publishing
drvdata, so checking pcie->cfg->firmware_managed directly would match
qcom_pcie_shutdown() and drop the redundant match-table walk.

> +		dw_pcie_msi_init(&pcie->pci->pp);
> +		return 0;
> +	}

[Severity: Medium]
Can this dw_pcie_msi_init() call race with MSI mask/unmask updates on
pp->irq_mask[] and PCIE_MSI_INTR0_MASK?

dw_pcie_msi_init() reads pp->irq_mask[ctrl] and writes
PCIE_MSI_INTR0_MASK without holding pp->lock or disabling local IRQs,
whereas dw_pci_bottom_mask() and dw_pci_bottom_unmask() serialize both
under pp->lock.

By the time dpm_resume_noirq() invokes qcom_pcie_resume_noirq(), local
IRQs are enabled, secondary CPUs are online, the controller is powered
on, and the chained MSI parent IRQ is not masked across suspend/resume:

CPU0                                CPU1
qcom_pcie_resume_noirq()
  dw_pcie_msi_init()
    load pp->irq_mask[ctrl] (M)
                                    dw_chained_msi_isr()
                                      handle_edge_irq()
                                        mask_ack_irq()
                                          dw_pci_bottom_mask()
                                            lock(&pp->lock)
                                            pp->irq_mask[ctrl] =3D M'
                                            write PCIE_MSI_INTR0_MASK =3D M'
                                            unlock(&pp->lock)
    write PCIE_MSI_INTR0_MASK =3D M   <-- overwrites M' with stale mask

This leaves PCIE_MSI_INTR0_MASK out of sync with pp->irq_mask[ctrl] and
IRQD_IRQ_MASKED.  A lost mask leaves a lazily-disabled vector unmasked
in hardware while later mask_irq() calls return early, and a lost unmask
leaves an active vector masked until another vector in the same block
changes.

dw_pcie_msi_init() also writes PCIE_MSI_INTR0_ENABLE before programming
PCIE_MSI_ADDR_LO and PCIE_MSI_ADDR_HI.

Taking raw_spin_lock_irqsave(&pp->lock, flags) in dw_pcie_msi_init()
(and programming the MSI address registers before enabling the interrupt
block), or masking the chained MSI parent IRQs across suspend/resume,
would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-pcie-contr=
oller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com?part=3D3
