Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884401;
	b=lNw67o/oewCoTejsnxiwFtixo+90Flfq9G7jJHDAWz849fHJtSCywi7B0AMcsziXjxS4
	 VPtB5MHIb3vaftjYKM50X7X19LmBEvgfoin2/Z4WDjZlf1Sjm0Gd8iqyFhNSxSWoaLvNh
	 Sdp8+EanNeJhZtq9bU9lZPtu8FwrBgJHWVkFeUfnDSM6/cVcD3GnIZpTJlAwobW9u0FFR
	 15JzcLjrtbOcRaO7EwkMhUvzkKuQoGqVZxrd8mtuNR9foECh88vFZ0nZNjCSwVzR5PJKb
	 YwW90IWxGg8cLCUib/JmeQKFlhvhVHJ/3XJ/i8QDEMq2ITQb4CDxqfE35yeJU4zqWNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884401;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ad3Jb1qqltGlLcW0c2+yqdeVxTl10Idjk9vr/X1/z+w=;
	b=EaI1ggKShOFgfrCCirtIya7ZS7byQF1cRftryNkZBlx/prnUxXe+GoRltehvWf0uOCBg
	 CZJAemS6caV1DEnTaBiXBwtp8GKSmrBW181UQZ08fR4VArLE/puTpLeZcmNOokLf3SF8i
	 VCAWONSKlH/TcfVFqrHwqxpxUa1mcUxETYKvIh3+FA0Wdch7bQV0mq1uim4oEXMrvYZkh
	 CmvwAcfR1N4UDeHHGa1/XCuCdoUtJjApWuahVn/gsnndUnEuOGHCXEybqspl6hFmdeJx3
	 QcvQ1AEhEPni14n5zlElfGxdICvcwBbxlCItqlLkhE2apVXK2zaedSzxDeRVMZ3hLbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3ibvYZ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99AE606A31A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 20:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3ibvYZ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C3BE1F000D9;
	Mon, 21 Dec 2026 20:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884400;
	bh=Ad3Jb1qqltGlLcW0c2+yqdeVxTl10Idjk9vr/X1/z+w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F3ibvYZ8kFvTM0h4oMwnljq8a1xhHpruRuU2HxWjpu5FER/vl9Vu8ecRhC38o8wFU
	 CFmJvC2tak79hX4m9GqaKYcIkYTAm6QAPp3k8dw4tn7JXxsxOtGq9OKOmTLKDBlrVQ
	 MoSyNJswn3Hk8u30R7DBKfpHJjON7RuJvuCMc2NJwZqnDhw28SW+xLoVr1+BxCL/du
	 GO1M370bJztxsgUTXdYb451IGZ25NW3FrLb7mr0oTbQczp3rBj4jkPvYJ1/N0j2Q3Q
	 T8CzZBi+ccHwwlt2E9sq8FBz3F4ze/oQajKEpv/G+mbQ+N5FwnlT272sI1O6nSWiFx
	 +6+Rc7gyfgXVw==
Message-ID: <sashiko-outbox-283228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/3] PCI: dwc: Add dw_pcie_unmask_msi() to restore
 chained MSI handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mrinmay Sarkar" <mrinmay.sarkar@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261222-pcie-controller-reset-v4-1-e95dc45e9ea2@oss.qualcomm.com>
References: <20261222-pcie-controller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com>
 <20261222-pcie-controller-reset-v4-1-e95dc45e9ea2@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 20:20:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI: dwc: dw_pcie_unmask_msi() loops MAX_MSI_CTRLS instead of
  num_ctrls
- [Low] PCI: dwc: missing mask state tracking risks unbalanced
  irq_chip_pm_get()/put()
--

commit 75f0b418843e89f0f87e15780564590a6902daa0
Author: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

PCI: dwc: Add dw_pcie_unmask_msi() to restore chained MSI handlers

This commit adds dw_pcie_unmask_msi() as the counterpart to
dw_pcie_mask_msi(), re-attaching dw_chained_msi_isr() to the parent MSI
interrupt lines via irq_set_chained_handler_and_data().

> diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/=
pci/controller/dwc/pcie-designware-host.c
> index 4983cb4585207..da13fb3da02ed 100644
> --- a/drivers/pci/controller/dwc/pcie-designware-host.c
> +++ b/drivers/pci/controller/dwc/pcie-designware-host.c
> @@ -247,6 +247,25 @@ void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
>  }
>  EXPORT_SYMBOL_GPL(dw_pcie_mask_msi);
> =20
> +/**
> + * dw_pcie_unmask_msi - Restore the chained MSI parent interrupt handler=
(s)
> + * @pp: DWC PCIe RP private data
> + *
> + * Counterpart of dw_pcie_mask_msi(). Re-attach the chained MSI handler(=
s)
> + * to the parent IRQ line(s).
> + */
> +void dw_pcie_unmask_msi(struct dw_pcie_rp *pp)
> +{
> +	u32 ctrl;
> +
> +	for (ctrl =3D 0; ctrl < MAX_MSI_CTRLS; ctrl++) {
> +		if (pp->msi_irq[ctrl] > 0)
> +			irq_set_chained_handler_and_data(pp->msi_irq[ctrl],
> +							 dw_chained_msi_isr, pp);
> +	}
> +}

[Severity: Medium]
Can this loop attach dw_chained_msi_isr() to unused split MSI parent IRQs?

dw_pcie_parse_split_msi_irq() populates pp->msi_irq[] for every split
msiX interrupt in DT even when a driver pre-sets a smaller
pp->num_vectors, as qcom_pcie_ecam_host_init() does on qcom,pcie-sa8255p
(32 vectors, so num_ctrls is 1, while msi0..msi7 are all populated).

dw_pcie_msi_host_init(), dw_pcie_msi_init(), and dw_handle_msi_irq() all
bound their loops by num_ctrls =3D pp->num_vectors / MAX_MSI_IRQS_PER_CTRL.
Looping to MAX_MSI_CTRLS here unmasks parent lines whose status registers
dw_handle_msi_irq() never clears, risking an unhandled interrupt storm.

Bounding this loop by num_ctrls would also let dw_pcie_msi_host_init()
call dw_pcie_unmask_msi() instead of duplicating the handler attachment
loop, matching how dw_pcie_free_msi() reuses dw_pcie_mask_msi().

> +EXPORT_SYMBOL_GPL(dw_pcie_unmask_msi);
> +
>  void dw_pcie_free_msi(struct dw_pcie_rp *pp)
>  {
>  	dw_pcie_mask_msi(pp);

[Severity: Low]
Does pairing dw_pcie_mask_msi() and dw_pcie_unmask_msi() without tracking
the masked state risk unbalanced irq_chip_pm_get()/irq_chip_pm_put()
calls?

In __irq_do_set_handler(), chained handler install and uninstall
unconditionally call irq_chip_pm_get() and irq_chip_pm_put() without
checking whether desc->action is already set or cleared.

If a caller masks MSI during a controller power cycle, hits a resume
error, and skips dw_pcie_unmask_msi(), a later dw_pcie_free_msi() or
shutdown call runs dw_pcie_mask_msi() again and underflows runtime PM
usage_count on parent irqchips with domain->pm_dev set.

Tracking the chained MSI state in struct dw_pcie_rp would make both
helpers idempotent and keep the PM reference count balanced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-pcie-contr=
oller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com?part=3D1
