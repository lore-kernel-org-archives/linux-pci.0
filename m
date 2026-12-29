Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530114;
	b=Fcwe6KjvpCEVkHr14qRL583+bbxMRlBQakAdh8uiu4rDuEWZwn2bXez7BbP4AoH+gZs3
	 wPT1gT2MkzgJAB+3YhVFvav1bKBMdvU1OKqQwWy5dC6BJRDv/0GjSb0Fj/zhCYKQ+7yji
	 HNNTzRDq1yYpMCNG8YLg8Cp3C5niy6Qtgmk61ApuX83PtdbECdiGd5RlMJ2awh35s8ryg
	 bNqS2xF8tyUIONkmPrgUfXEvNSqMYXpaQPzcAx+KFY39RmXQ+bWW5vyuAwMKInaaU/A1U
	 d5BA+7982vdPqAlvUVU4y69EjElkNmQ0ZXXqltleAKtHglu/XzZ3JFLTaz1sOnLhDPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530114;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hiTgvejKl5yAMq0odKIC0BIamRRrQIcNEO8/S+fBHhM=;
	b=qbnwRGr5V0AAb4RclYtbRy4mygsvwKOi1vq2yR8RuWNa8Td+e4+5h449n+32fdfomGxs
	 MLZRjGmlahr2mMI7LtUqzykhk9dGutKaeoOg3ImllUh+iCF1Svj9EWYHr5ChfZ3UWmVUR
	 pC+CFA5ZXrlRphz/xkiCBemQaB+AsBZbHaeoc184WtveDHa6tpTprgl3e7uzuCJ51W38p
	 sjK4FOzFPtemB/bBW3C8QtbcXhjIxsCGdXOfcadFhJQYzQizbQZDwPRHySlYyylBicdCO
	 EQbSGBxV70BQL9M2CMhHI+aV5RBzYAVoZZOsYDH9aqz819BPL4enIINmY9i07yJ1Y7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Psk9jXfS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74F0606A31F
	for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 07:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Psk9jXfS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F6AF1F000DA;
	Tue, 29 Dec 2026 07:41:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798530114;
	bh=hiTgvejKl5yAMq0odKIC0BIamRRrQIcNEO8/S+fBHhM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Psk9jXfSEQXJGIBA8+W6LTJWTDUHcXi3rYwpr6Xj0SggG+msD5sAQOu8PPMp7qTnn
	 wYizu6F/zpZBTxlc+xeG7NVAWyrCG5Pr51z4idYsyadWRY+kfmY25pHEhMoMv2cRnb
	 uBpV5fkh1akyyODOxHLWMf9gBANJybxKJKSaRzgMcrqvGo6Q0HDRbJbH0axKBMUoAL
	 TcumXtXP3/IgpxLXyHlpdMWGJperCu7vqX2qe/91l8kOMLpu+o7UbB71y3E6AWvlJo
	 IgB6WeFP7UqAlk4ti8pkf5hxcP+tUhBe0mNZtE5snYPNBuBS40hPmuBf82jP/6G4Q7
	 +ovJDwOTY297g==
Message-ID: <sashiko-outbox-291256@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] PCI: Add quirk to ignore PME from D3 on Amazon
 PCIe switch ports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aviv Bakal" <avivb@amazon.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261229072854.2096869-3-avivb@amazon.com>
References: <20261216120436.3025160-1-avivb@amazon.com>
 <20261229072854.2096869-1-avivb@amazon.com>
 <20261229072854.2096869-3-avivb@amazon.com>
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
Date: Tue, 29 Dec 2026 07:41:54 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] PCI: quirk_no_pme_d3() clobbers bridge_d3 false state in final
  fixup
- [Medium] PCI: quirk_no_pme_d3() fails to propagate bridge_d3 change
  upstream
- [Medium] PCI: quirk_no_pme_d3() runs after pci_acpi_setup() enables
  wakeup
- [Medium] PCI: unlocked bitfield and TOCTOU races in quirk_no_pme_d3()
--

commit 2109f90acc7dfa67dece27b9eaf34f8272481264
Author: Aviv Bakal <avivb@amazon.com>

PCI: Add quirk to ignore PME from D3 on Amazon PCIe switch ports

This commit adds a PCI final fixup for Amazon PCI-to-PCI bridges that
clears the D3hot and D3cold bits from pme_support and recomputes
bridge_d3 so hotplug ports stay out of D3.

> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
> index 7f1f47ea2ee41..df86239f5bd88 100644
> --- a/drivers/pci/quirks.c
> +++ b/drivers/pci/quirks.c
> @@ -1476,6 +1476,21 @@ DECLARE_PCI_FIXUP_CLASS_EARLY(PCI_VENDOR_ID_AL, PC=
I_ANY_ID,
>  DECLARE_PCI_FIXUP_CLASS_EARLY(PCI_VENDOR_ID_VIA, PCI_ANY_ID,
>  				PCI_CLASS_STORAGE_IDE, 8, quirk_no_ata_d3);
> =20
> +/*
> + * Amazon 1d0f PCIe switch ports (e.g. 1d0f:cec2) on AWS instances
> + * advertise PME# from D3hot and D3cold but never assert it, so hotplug
> + * events on a port in D3 are lost. bridge_d3 was computed in
> + * pci_pm_init(), so recompute it after dropping the D3 bits.
> + */
> +static void quirk_no_pme_d3(struct pci_dev *pdev)
> +{
> +	pdev->pme_support &=3D ~((PCI_PM_CAP_PME_D3hot | PCI_PM_CAP_PME_D3cold)=
 >>
> +				PCI_PM_CAP_PME_SHIFT);
> +	pdev->bridge_d3 =3D pci_bridge_d3_possible(pdev);

[Severity: High]
Can this unconditional assignment overwrite bridge_d3 from false back to
true on non-hotplug Amazon bridges?

During boot, pci_bus_add_device() skips pci_fixup_final until
fs_initcall_sync(pci_apply_final_quirks) and calls pci_bridge_d3_update()
first.  If a subordinate device blocks D3cold (for example, a child with
no_d3cold), pci_bridge_d3_update() clears bridge_d3 on the parent bridge.

When quirk_no_pme_d3() runs later on a non-hotplug bridge such as a switch
Upstream Port, pci_bridge_d3_possible() still returns true because its
!pci_pme_capable(bridge, PCI_D3hot) check is gated on bridge->is_pciehp.
Overwriting bridge_d3 back to true discards the subordinate restriction
and lets the bridge enter D3/D3cold when a child cannot tolerate it.

This also sets bridge_d3 on bridges lacking a valid PM capability where
pci_pm_init() skipped it, and violates pci_bridge_d3_possible()'s
lifetime-constancy contract.  Applying the PME mask via an early or header
quirk before pci_pm_init() runs would avoid this.

> +}

[Severity: Medium]
Does quirk_no_pme_d3() leave upstream bridges with a stale bridge_d3 =3D
true when it disables D3 on a boot-enumerated hotplug port?

At boot, pci_bus_add_device() runs pci_bridge_d3_update() before
pci_apply_final_quirks(), while the Downstream Port still has bridge_d3
and PME_D3cold set.  Later, quirk_no_pme_d3() clears both and makes
pci_power_manageable(pdev) false without calling pci_bridge_d3_update().

Upstream bridges such as the Switch Upstream Port then retain stale
bridge_d3 =3D true in violation of pci_dev_check_d3cold(), allowing them to
enter D3/D3cold during system suspend or if pcieport is unbound.

> +DECLARE_PCI_FIXUP_CLASS_FINAL(PCI_VENDOR_ID_AMAZON, PCI_ANY_ID,
> +			      PCI_CLASS_BRIDGE_PCI, 8, quirk_no_pme_d3);

[Severity: Medium]
Does running this as a final fixup leave ACPI wakeup spuriously enabled on
Amazon hotplug bridges?

pci_device_add() calls pci_pm_init() and then device_add(), which runs
pci_acpi_setup() before pci_fixup_final.  For bridges with _PRW,
pci_acpi_setup() sees the pre-quirk bridge_d3 =3D true and calls
device_wakeup_enable(dev).

When quirk_no_pme_d3() later flips bridge_d3 to false, wakeup stays
enabled for the bridge's lifetime, and pci_acpi_cleanup() skips
device_wakeup_disable(dev) because it checks pci_dev->bridge_d3.

[Severity: Medium]
Can quirk_no_pme_d3() race with sysfs and ACPI wakeup callbacks now that
device_add() has already exposed the bridge?

On hotplug, pciehp_configure_device() calls device_add() on the bridge and
its children before pci_bus_add_devices() runs pci_fixup_final.  A
concurrent d3cold_allowed_store() on a child can race with
quirk_no_pme_d3() without any shared lock:

CPU0                              CPU1
pciehp_configure_device()
  ... device_add(pdev, child)
                                  d3cold_allowed_store(child)
                                    pci_bridge_d3_update(child)
                                      pci_bridge_d3_possible(pdev) -> true
  pci_bus_add_devices()
    quirk_no_pme_d3(pdev)
      pdev->pme_support &=3D ~...
      pdev->bridge_d3 =3D false
                                      if (!pdev->bridge_d3)
                                        pdev->bridge_d3 =3D true  <-- stuck

Because pci_bridge_d3_possible(pdev) returns false afterwards, future
pci_bridge_d3_update() calls return early and pdev->bridge_d3 stays stuck
at true, re-enabling D3 and losing hotplug events.

In addition, pme_support, pme_poll, bridge_d3, and d3cold_allowed share a
single unsigned int bitfield word in struct pci_dev, so unlocked writes in
quirk_no_pme_d3() also have a data race with d3cold_allowed_store() and
pci_acpi_wake_dev().  Masking pme_support before device_add() avoids both
races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229072854.2096=
869-1-avivb@amazon.com?part=3D2
