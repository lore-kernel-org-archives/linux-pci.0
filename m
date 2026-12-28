Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495145;
	b=ydaYWE60Ieznj91QidokNC5E8+F+Wn/AX+Oo/HtK2ERJps8xc/3kZ4/bj8qWc2rLqo/r
	 2+yAAWVhyRGcvXBiUb33gIq+eARv9qyiUwtRazg9wyPni2/h8FwCJL3x7mt6HL8+Z0Eks
	 N2IO/QAqCC3fqm84jA7LVWyXJRKA1uDEpB7ZXJzJkW9Ie5cWIDU0T9m4/8c8TLA4JmrdK
	 552GDfDdLBrR7GRvF2n/PhEc7U8EtZK/6WvPNOU6zYol2Z7JvZ3Y8GFs112hPX/A/YTjz
	 62fO8DEv02We/ZnR4Fi5qxPQGvkIB1BExMHLNs2uNubWqrxmcGUhGRPNFpPMUzbd1bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fScviBaseAXSkGdK4c3oEaTx/42Rd8ExYaO0oCBhAZI=;
	b=4xgHgLbIo8TKf4VMUjEmLHLqbU+ueVjPEH157UwfPLtnX0HjNWMhbZOIYfqQ+7S9gzNO
	 UswWvdXTheQn2CLpbiMWctWjZ64WNeFqfTPsfEbWY5FB77bAToDmJnqQKZ++oF8LnNeSL
	 yFXMziba7iYYR+NX3zUxyI1Xxy7MAzzlZV5T/IOB/uXpD6Qd/QnLFcREtgYV14pI2ixeC
	 PkamOexFwiIGtH18MjXNwqbMBOpzBI8VcKECunWbkIrD3FHdMGMii3uLB0BF5ctRKiI8v
	 Nd0COkW2SImeRdnZXKX+SAWvlqj8rI68per8sQC8O22OAvDCxhGfCDoWJkVh3edpuiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEUhEkar;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8175606A335;
	Mon, 28 Dec 2026 21:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEUhEkar
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B631F008B3;
	Mon, 28 Dec 2026 21:59:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798495145;
	bh=fScviBaseAXSkGdK4c3oEaTx/42Rd8ExYaO0oCBhAZI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JEUhEkarliAcwJ1+1UjF0cMU61WAExkRHhZ6Vd0Mf4Rm5mLtGm4HzoEAX9kSl9NJG
	 0TKvwi9BBjMSlnotl4NWM7ad6lb96TTQ+RUkGEHPQru7V9IqPvi4pi9Klrviy6+Lz2
	 70h6Kew0AuJAm1jEIsWnIH+fOzrSsYkgHcMcr4uyI4Ccau+cnchdMiQefn3rU/KSOg
	 SqXflVCXJXsYwWupDL3LspQ26Tp8K8TOq8Kfygo1OyY3fWvaXw3I6ZGmyf9ft3Qdl5
	 6BBXb0yHb7penOY18a6ZNhlwN6f/bpABmrVk9XB1Mn1MR9UlMIM7C/qzAAzlt1hEvq
	 48ryexv8fRFhw==
Message-ID: <sashiko-outbox-290900@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] x86/PCI: Disable PME IRQ in D3 on AMD USB4
 tunneled Root Ports
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFyaW8gTGltb25jaWVsbG8gKEFNRCk=?= <superm1@kernel.org>
Cc: x86@kernel.org, linux-pci@vger.kernel.org, linux-usb@vger.kernel.org
In-Reply-To: <20261228-amd-usb4-rp-no-msi-v3-3-d97ed5239f2a@kernel.org>
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
 <20261228-amd-usb4-rp-no-msi-v3-3-d97ed5239f2a@kernel.org>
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
Date: Mon, 28 Dec 2026 21:59:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI/PME: pcie_pme_handle_request() clears pme_poll despite
  no_d3_pme_irq
- [Low] x86/PCI: unsynchronized pci_dev bitfield writes in USB4 PME
  final quirk
--

commit ef4c0d9ca8042347d9d75a7b5598bb9e7185135a
Author: Mario Limonciello (AMD) <superm1@kernel.org>

x86/PCI: Disable PME IRQ in D3 on AMD USB4 tunneled Root Ports

This commit adds a PCI final fixup for AMD USB4 tunneled Root Ports that
sets no_d3_pme_irq to disable native PME interrupts while suspended in D3
and clears pme_poll when ACPI wakeup is available.

Link: https://github.com/omacom/omarchy-pkgs/pull/5210

> diff --git a/arch/x86/pci/fixup.c b/arch/x86/pci/fixup.c
> index eb3703e1cdbea..15f4571e6b8b3 100644
> --- a/arch/x86/pci/fixup.c
> +++ b/arch/x86/pci/fixup.c

[ ... ]

> @@ -1226,3 +1228,33 @@ DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_INTEL, 0x7a4=
8, intel_pcie_pme_unreliable);
>  DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_INTEL, 0x7a49, intel_pcie_pme_unre=
liable);
>  DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_INTEL, 0x7a4a, intel_pcie_pme_unre=
liable);
>  DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_INTEL, 0x7a4b, intel_pcie_pme_unre=
liable);
> +
> +/*
> + * On AMD platforms with integrated USB4 routers, generating a PME MSI w=
hile
> + * the tunneled PCIe Root Port is in D3hot can trigger UR/DPC errors. Ke=
ep
> + * native PCIe PME enabled while in D0 so in-band PM_PME from downstream
> + * tunneled devices works, disable the PME interrupt while suspended in =
D3,
> + * and clear pme_poll since ACPI handles runtime wakeup from D3hot.
> + */
> +static void quirk_amd_usb4_rp_no_d3_pme_irq(struct pci_dev *pdev)
> +{
> +	if (!pci_is_pcie(pdev) || pci_pcie_type(pdev) !=3D PCI_EXP_TYPE_ROOT_PO=
RT)
> +		return;
> +
> +	struct fwnode_handle *fwnode __free(fwnode_handle) =3D
> +		fwnode_find_reference(dev_fwnode(&pdev->dev),
> +				      "usb4-host-interface", 0);
> +	if (IS_ERR(fwnode))
> +		return;
> +
> +	pdev->no_d3_pme_irq =3D 1;
> +#ifdef CONFIG_ACPI
> +	if (acpi_pm_device_can_wakeup(&pdev->dev) ||
> +	    (pdev->bus->bridge && acpi_pm_device_can_wakeup(pdev->bus->bridge)))
> +		pdev->pme_poll =3D false;
> +#endif

[Severity: Medium]
Can pcie_pme_handle_request() clear pme_poll here and permanently break
runtime wakeup from D3hot when ACPI wakeup is unavailable?

When acpi_pm_device_can_wakeup() is false, this quirk relies on pme_poll
remaining true so pci_pme_list_scan() can poll for wakeup while
no_d3_pme_irq disables PMEIE in D3hot.  Native PME interrupts stay enabled
in D0, and if a PME arrives with the Root Port's own Requester ID,
pcie_pme_handle_request() clears port->pme_poll unconditionally:

drivers/pci/pcie/pme.c:pcie_pme_handle_request() {
    ...
	if (port->devfn =3D=3D devfn && port->bus->number =3D=3D busnr) {
		if (port->pme_poll)
			port->pme_poll =3D false;
    ...
}

After that, later D3hot suspends have neither PMEIE nor pme_poll enabled,
so runtime wakeup from D3hot is permanently lost.  Guarding that clear on
!port->no_d3_pme_irq would preserve the polling fallback.

> +	pci_info(pdev, "Disabling PME IRQ in D3 for USB4 tunneled root port\n");
> +}
> +DECLARE_PCI_FIXUP_CLASS_FINAL(PCI_VENDOR_ID_AMD, PCI_ANY_ID,
> +			      PCI_CLASS_BRIDGE_PCI, 8,
> +			      quirk_amd_usb4_rp_no_d3_pme_irq);

[Severity: Low]
Can the unlocked writes to no_d3_pme_irq and pme_poll in this final fixup
race with concurrent updates to the same struct pci_dev bitfield word?

In struct pci_dev, pme_poll, bridge_d3, d3cold_allowed, and no_d3_pme_irq
share one 32-bit bitfield word, so plain assignments compile to non-atomic
read-modify-write operations.  Final fixups run after device_add() has
already registered the ACPI PM notifier and exposed sysfs attributes such
as d3cold_allowed:

CPU0                                  CPU1 (kacpi_notify_wq)
pci_device_add()
  device_add()
    pci_acpi_setup()
      pci_acpi_add_pm_notifier()
pci_bus_add_device()
  pci_fixup_device(pci_fixup_final)
    quirk_amd_usb4_rp_no_d3_pme_irq()
      read bitfield word
                                      pci_acpi_wake_dev()
                                        read bitfield word
      pdev->no_d3_pme_irq =3D 1
      write bitfield word
                                        pci_dev->pme_poll =3D false
                                        write bitfield word  <-- data race

An interleaved read-modify-write can silently clobber no_d3_pme_irq back
to 0, re-exposing the D3hot UR/DPC error, or drop a concurrent pme_poll or
d3cold_allowed update.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-amd-usb4-r=
p-no-msi-v3-0-d97ed5239f2a@kernel.org?part=3D3
