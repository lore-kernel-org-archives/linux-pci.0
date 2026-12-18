Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611630;
	b=CYrMEsJPkXxCFx7uzQrYzEDUDbg201AAghgHaCFOsmKzuDuETTWqNfI5ONmhCgVlJ6Oc
	 fu5CLOvJqQdkdqDNQWSkmdVk9KDUkSlMlbk0o7N0jbczshI8axBrHUzTWc6DpflTLLz/9
	 arJq29UXPdtkUgGs5PhI8j55n2kFC5qqmObP7+/GA/QYMt/pZPxltSlRvdBYTU+KB3rnK
	 IybXABDSOA+JOxJ8Ql6dAjYtEwblunyz3oTcAAHW0G1kKieXFobw/mPkr/OAB9rNdjl99
	 k8KzCK7eMy9FACM14AO2+Gx5O2bAUYx+Raq6fLu7s20rh6qa16cRaqSRzDnIGIaizLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cnieFqC/QVARszwDzMoalf2fEfNlUvPpjYiqSzmVvxE=;
	b=XTf2HyFR8i36ex9XyUJMBBeYV0CyTlOAbpposIub5CHzOP8ouATlnxqcjYE+GUy17WtK
	 clnjEC9uLU31f2we4ASH2KxeSvI+W/lEpCjih1lA5RxIZAvX43hq6fx8nd4hY978dttLD
	 ckUMAwg6daVMz/RCMa4tNQ1bEkPpz60z3SvgnInSNVXGsD/P67+MpiQlXACClzogTWjtX
	 hgxnjYV6Gr/rn//kicyGSRkNkqs41n5FCUnOHxPmLbBs1vtO24B3TLTa0dd0XiYkRPjJn
	 G1p9Nbeu2eLAiAfUHffVDW7mGlMZYFWTQzB5uHPjAc2vJMm4wTyFQGp/lKH8OjFvzLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VozwOu40;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02180606A32D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 16:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VozwOu40
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C07641F000DB;
	Fri, 18 Dec 2026 16:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611629;
	bh=cnieFqC/QVARszwDzMoalf2fEfNlUvPpjYiqSzmVvxE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VozwOu404d5DC8VVtEge7aSPle0WNAUwnpr1OWOtfbjwuoz1CYmCRRhX8u/9ifNgW
	 H1I4TTTJLkVCcMXvXQTRP4zvu2ohmQha6iEgIZwdRbjsJOy1v10znVc6a1xZqSK4GQ
	 +8zCjgk7h49zt/QBpC9RZy+dXOB0lRYmJ2uUdebc8t0n5fjYYk/BQYNLnefwp87U+g
	 dxKhNtKnmxAn9P5wwJwfosLaSkREXaZQ2qoe3iUkBsSP6ELTHGTmtRsQmgmXeH84Gf
	 Fv+IkzuUyVrhfnsf6uIfnJJOIePTqM9HpOhcho0oWjET3aYo+Os+7c3AypmzIfZkeU
	 UeeSejJpwkQ/A==
Message-ID: <sashiko-outbox-278179@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/DPC: Handle containment triggered before port
 enumeration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261218161848.1123809-1-rathodpriyank@google.com>
References: <20261218161848.1123809-1-rathodpriyank@google.com>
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
Date: Fri, 18 Dec 2026 16:33:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI/DPC: dpc_wait_for_presence() checks LNKSTA at t=3D0 when
  IBPD_DISABLE is set
- [Medium] PCI/DPC: RP PIO Status cleared before RP Busy drains in
  pre-existing DPC
--

commit 19f7a3864dbb2bf3ed0237a3505c570e0d103082
Author: Priyank Rathod <rathodpriyank@google.com>

PCI/DPC: Handle containment triggered before port enumeration

This commit clears pre-existing DPC containment synchronously in
pci_dpc_init() before scanning downstream buses, while deferring AER
status clearing in pci_aer_init() and skipping link retraining in
pcie_failed_link_retrain() when a port is already in DPC.

> diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
> index e030811a43c78..0e9af13ea82d3 100644
> --- a/drivers/pci/pcie/dpc.c
> +++ b/drivers/pci/pcie/dpc.c

[ ... ]

> +static bool dpc_wait_for_presence(struct pci_dev *pdev)
> +{
> +	unsigned long timeout;
> +	u16 sltctl, sltsta, lnksta;
> +
> +	if (pcie_capability_read_word(pdev, PCI_EXP_SLTCTL, &sltctl) ||
> +	    PCI_POSSIBLE_ERROR(sltctl))
> +		return false;
> +
> +	/*
> +	 * When In-Band PD Disable is Set, Presence Detect State reflects
> +	 * out-of-band PRSNT# immediately (PCIe r7.0 sec 7.5.3.11).
> +	 */
> +	if (sltctl & PCI_EXP_SLTCTL_IBPD_DISABLE) {
> +		if (pcie_capability_read_word(pdev, PCI_EXP_SLTSTA, &sltsta) ||
> +		    PCI_POSSIBLE_ERROR(sltsta) ||
> +		    pcie_capability_read_word(pdev, PCI_EXP_LNKSTA, &lnksta) ||
> +		    PCI_POSSIBLE_ERROR(lnksta))
> +			return false;
> +
> +		return (sltsta & PCI_EXP_SLTSTA_PDS) ||
> +		       (lnksta & (PCI_EXP_LNKSTA_DLLLA | PCI_EXP_LNKSTA_LT));
> +	}

[Severity: Medium]
Can the PCI_EXP_LNKSTA_DLLLA | PCI_EXP_LNKSTA_LT fallback ever succeed
here when PCI_EXP_SLTCTL_IBPD_DISABLE is set?

dpc_clear_pre_existing_containment() clears PCI_EXP_DPC_STATUS_TRIGGER
after verifying DLLLA is 0 and calls dpc_wait_for_presence() right away.
The LTSSM has not yet left Disabled for Polling or L0, so an immediate
LNKSTA read sees both DLLLA and LT clear.

On a hot-plug port with PCI_EXP_SLTCTL_IBPD_DISABLE set where out-of-band
PRSNT# reads 0 (unwired or still mating), dpc_wait_for_presence() returns
false immediately and skips pcie_wait_for_link(pdev, true).  The bridge
scan then misses the device, and pcie_init() can power off the slot.

[ ... ]

> +static void dpc_clear_pre_existing_containment(struct pci_dev *pdev)
> +{

[ ... ]

> +	surpdn =3D dpc_is_surprise_removal(pdev);
> +	if (!surpdn)
> +		dpc_process_error(pdev);
> +
> +	if (status & PCI_EXP_DPC_STATUS_INTERRUPT)
> +		pci_write_config_word(pdev, cap + PCI_EXP_DPC_STATUS,
> +				      PCI_EXP_DPC_STATUS_INTERRUPT);
> +
> +	/*
> +	 * PCIe r7.0 sec 6.2.11 requires leaving the port in DPC until
> +	 * Data Link Layer Link Active and DPC RP Busy read 0b.
> +	 */
> +	if (!pcie_wait_for_link(pdev, false)) {
> +		pci_err(pdev, "Data Link Layer Link Active not cleared in 1000 msec\n"=
);
> +		goto err_clear_aer;
> +	}
> +
> +	if (pdev->dpc_rp_extensions && dpc_wait_rp_inactive(pdev))
> +		goto err_clear_aer;
> +
> +	if (surpdn) {
> +		pci_aer_raw_clear_status(pdev);
> +		pci_clear_surpdn_errors(pdev);
> +		if (pcie_aer_is_native(pdev))
> +			pcie_clear_device_status(pdev);
> +	} else if (pcie_aer_is_native(pdev)) {
> +		pci_aer_clear_status(pdev);
> +		pcie_clear_device_status(pdev);
> +	}
> +
> +	pci_write_config_word(pdev, cap + PCI_EXP_DPC_STATUS,
> +			      PCI_EXP_DPC_STATUS_TRIGGER);

[Severity: Medium]
Does the non-surpdn path leave sticky PCI_EXP_DPC_RP_PIO_STATUS bits
latched when pdev->dpc_rp_extensions is set?

dpc_process_error() runs before dpc_wait_rp_inactive(), so any in-flight
RP PIO requests that complete with errors while DPC RP Busy drains can
re-set PCI_EXP_DPC_RP_PIO_STATUS after dpc_process_rp_pio_error() clears
it, and non-RP-PIO triggers never clear PCI_EXP_DPC_RP_PIO_STATUS at all.

Unlike the surpdn path (which calls pci_clear_surpdn_errors()), the
non-surpdn branch only clears AER and Device Status after
dpc_wait_rp_inactive().  Leftover RP PIO Status bits freeze RP PIO Header
Log and First Error Pointer capture for future RP PIO errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218161848.1123=
809-1-rathodpriyank@google.com?part=3D1
