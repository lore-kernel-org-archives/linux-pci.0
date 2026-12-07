Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660578;
	b=PhVkdVoiwvbUKN5hr+8XbIrq2RVE16NW/TmPjA6p9V0cOY3UtsWV967Ys8M2XSiEuXtp
	 DjHGf8/oxKu75K7ul08O/wNbhamZSy2uQiaNVGw+gL/jWLOmQZ3xRZh20oQiFafjsYHA0
	 YDqmdIuCc68VdpaMz3qxhYOj+Ioe+g7ZVClIY8NCOcqTHjSZNxJybvDhBO708RO/yVqvM
	 IoGUbWjR1mLQPCJ3DV49/iE1NcoZCOPnmq6IQrT7HFdYXsNpro89NkQxV72Zy4GaSJ1gG
	 uWVt+76va6nOBdTPlXISdQBoipmJpPm57eh3ev917q9QxbnzWexdOXZdpBMaxseCt+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660578;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=iUf8PeE2QPIMu8YIb11sVyl2kEWC3YTN+vZXA+kOQrU=;
	b=Uazu0J3blDJH9jDAmSnC9W72ZDShCgU7yciOh9lYBeyx9xpCUA2c9vNn/Rx0FANsTu/r
	 4/QCusg77NmWSgb96qJZIV1x4n4NaV3l8vmwWynRA4zAt3l2MkYUPenlefREIf8gawim8
	 fQLP7ou4Se5gOATncTaNbkxV3KjAVVdRbZIqCp/2wltdqf9b+TbdOin1ec4ZoYu7Uk1/J
	 SUGdBR+HecWJRUWStEXfgHb68+DQM5yTD1pAfwFSRJAJK9Re/Q7lbj24JFONf5kceCvsj
	 0MZu2GRooMx3E34hH9O/dnbxBhY5HolC8s+nrQikXSYHaIeg4qeZi29dsMVknX3nHxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNXFA714;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11E7606A686
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 16:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNXFA714
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD79C1F00A10;
	Mon,  7 Dec 2026 16:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660577;
	bh=iUf8PeE2QPIMu8YIb11sVyl2kEWC3YTN+vZXA+kOQrU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SNXFA714VGBcKuVAOGrHz+ziJs4aiqCyWmi2KeVv4m1SSo+DI9fhvBr4S2lk9QObx
	 /0rrtwjH1DuePUJkXQRM+0L7TZg0kEGbKDTg5eIAW986owt3ZjBPE2K90ORQNep33m
	 DfGMwCSTq739TFQNvPyCpXv3G1E4D2W/qXjFaTl/gHmkU+ufmvow5mBO0Xu3DfSwUe
	 EgtLmIt22iH0Oq+e1J9z+nbFkh+eVIr7bUMmnC8WrYbHiBwaRV3fyNb2ajpmDZxGfe
	 sH3U1DXk4BsXDlAHwxF2PBPZveW1y+jN6TZu0FYMIrtWqS+qsJ+HcdP2VrerVSiv4a
	 8Nk5r/I69AfdQ==
Message-ID: <sashiko-outbox-254460@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] PCI: qcom: Reinitialize MSI on resume for
 firmware-managed controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mrinmay Sarkar" <mrinmay.sarkar@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261207-pcie-controller-reset-v3-2-1c9217745e70@oss.qualcomm.com>
References: <20261207-pcie-controller-reset-v3-0-1c9217745e70@oss.qualcomm.com>
 <20261207-pcie-controller-reset-v3-2-1c9217745e70@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:22:57 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] PCI: qcom: unlocked dw_pcie_msi_init() in
  qcom_pcie_resume_noirq()
- [Low] PCI: qcom: missing Fixes trailer for firmware-managed MSI resume
  fix
- [Low] PCI: qcom: redundant of_device_get_match_data() in
  qcom_pcie_resume_noirq()
--

commit a2ce48ee573e810103b0d07c436fb22637cdf2fd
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
This fixes broken MSI after suspend/resume on firmware-managed controllers.
Should this include:

  Fixes: 5af84e8928cb ("PCI: qcom: Skip system suspend/resume for firmware-=
managed PCIe")

> diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/control=
ler/dwc/pcie-qcom.c
> index c1e0ffa912e31..d2f7315304955 100644
> --- a/drivers/pci/controller/dwc/pcie-qcom.c
> +++ b/drivers/pci/controller/dwc/pcie-qcom.c
> @@ -2600,13 +2600,15 @@ static int qcom_pcie_resume_noirq(struct device *=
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
Now that pcie is fetched and checked for NULL before this branch, can this
check pcie->cfg->firmware_managed directly, matching qcom_pcie_shutdown()?
Both qcom_pcie_ecam_host_init() and qcom_pcie_probe() populate pcie->cfg
before calling platform_set_drvdata(), so the of_device_get_match_data()
lookup and local pcie_cfg variable are no longer needed.

> +		dw_pcie_msi_init(&pcie->pci->pp);
> +		return 0;
> +	}

[Severity: Medium]
Can dw_pcie_msi_init() race with dw_pci_bottom_mask() or
dw_pci_bottom_unmask() on pp->irq_mask[] and PCIE_MSI_INTR0_MASK?

During dpm_resume_noirq(), local IRQs are enabled and secondary CPUs are
online.  The chained MSI handler dw_chained_msi_isr() is not suspended by
suspend_device_irq(), and on firmware-managed controllers the link can
already be live because genpd_finish_resume() either kept the SCMI power
domain on for active wakeup or already powered it back on via firmware.

Normal suspended MSIs are only lazily disabled in software rather than
masked in hardware, so an arriving MSI triggers the mask path while
dw_pcie_msi_init() is running without holding pp->lock or disabling IRQs:

qcom_pcie_resume_noirq()
  dw_pcie_msi_init()
    read pp->irq_mask[ctrl] (unmasked)
    <hardirq>
      dw_chained_msi_isr()
        handle_edge_irq()
          mask_ack_irq() -> dw_pci_bottom_mask()
            sets IRQD_IRQ_MASKED
            pp->irq_mask[ctrl] |=3D BIT(bit)
            write PCIE_MSI_INTR0_MASK (masked)
    write PCIE_MSI_INTR0_MASK (stale unmasked)  <-- overwrites mask

Writing the stale value leaves the disabled MSI unmasked in hardware while
IRQD_IRQ_MASKED is already set, so subsequent mask_irq() calls return early
and the hardware mask stays out of sync with software state.

dw_pcie_msi_init() also enables PCIE_MSI_INTR0_ENABLE before programming
PCIE_MSI_ADDR_LO and PCIE_MSI_ADDR_HI.

Protecting the register writes in dw_pcie_msi_init() with
raw_spin_lock_irqsave(&pp->lock, flags) and programming PCIE_MSI_ADDR_LO/HI
before PCIE_MSI_INTR0_ENABLE would serialize it against the mask/unmask
callbacks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-pcie-contr=
oller-reset-v3-0-1c9217745e70@oss.qualcomm.com?part=3D2
