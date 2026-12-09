Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848011;
	b=XNqRtSwjVTqjXEZ6OEvggHq1fnwCF9suTBSAS+EtU+rsn8OQSQz5Jijs8L0wd5efeHdB
	 J/VBgvdxzCoF9IpI0To9oJPze479NPWMlNl2WhJhNB9f7qsmMKuLXa1q3OuTsFw4IyWlJ
	 kilNkfmDw2vvERgJ+Uj0I32ztzbt4cSImZ3V+18RtN97uFswH2hJlv1/pZq2wJys8W1/A
	 jnG8WCJ38kQTdpueIYj6hy2cHiBMb+GUhMTz0IcOicaKgZKP/pA2k7KQn71TjmG59v5sQ
	 /YZH1hJwAWC26MNgYMXxv6HoO9UIuLJ4XYOhoVeCH022mFYdWOirP4gD2osi7cmpmLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848011;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pPcrg6i3NMRPsFRdb26Kel58E9q14MfYlRlSnTD+eng=;
	b=vvJ8qgytoECd0Bp06KF+1nKFkDppVZ1V2KlOfjGZyS7kIHvSoru9z0fqEMKdRGiF79WA
	 EH0ivV3XGi+0AWN7yORo12yv/eHipaXgP1qUWoDOwb5YydtCF3R1auJRQUCQmeAbp4C5f
	 jou2f5BnrbC9IuABBY4TEODt+fydADwmav9e79bAQtMvuB64SJxYLkVbnA7TfrOkCeLfI
	 MON9BD6FbHjp5k/08DM0w6dVNnT7fNPbGmcTIgLy3Q1XOLdDJUOqZAFuqe1cJjIEOPfrY
	 fXI5PnemNUc50t11Tdf4WgHyeM/lEt51fFJ2Xh/zdDeTCZvavEXVZZxrFUMGKxFbAaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ju5bcLVC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC065606A31A
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 20:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ju5bcLVC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 466A51F0092B;
	Wed,  9 Dec 2026 20:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848011;
	bh=pPcrg6i3NMRPsFRdb26Kel58E9q14MfYlRlSnTD+eng=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ju5bcLVCIKn6gdjOTFMzUiWZQxr76hEG5DG2zctPpVhqKtyZhMCt58iJ7WQGFmnbX
	 1gt6t4Zuk5L9LIlasoTzCaQ8Idrqi6w3cspTus99/idA7nmSdgCqm9QBAhI2lDzxyv
	 wttyzUOzYSjhnzumnBSHG+rToHp8gIKYDHgvPaywG7Mf2Ue034ypR/0rDi/reNT36Z
	 YPet3JW9DMpDrJEs2oq3E6tYnM9UGCjRoEpae9ipCKveLQAHjqBLOKhhiFolAi1lWh
	 bJ5nSFlBk3MEtB2RPV46NFlof9fkKg7dW+e0FhGy3BiIzM+TiJiH/Txp9Nn6Myj+5r
	 UfDwSatCgwR0A==
Message-ID: <sashiko-outbox-259608@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/PM: Put devices without a driver or PM ops into D3
 on suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mario Limonciello" <mario.limonciello@amd.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261209-pci-suspend-unbound-d3-v1-1-8a868d59765f@amd.com>
References: <20261209-pci-suspend-unbound-d3-v1-1-8a868d59765f@amd.com>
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
Date: Wed, 09 Dec 2026 20:26:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] PCI/PM: pci_pm_suspend() skips clearing state_saved for !pm
  devices
- [High] PCI/PM: pci_pm_suspend_noirq() puts active !pm devices into D3
  without resume
--

commit e47dc4574c05c9821b25f212f047d284dcc67885
Author: Mario Limonciello <mario.limonciello@amd.com>

PCI/PM: Put devices without a driver or PM ops into D3 on suspend

This commit removes the !pm early path in pci_pm_suspend_noirq() so PCI
devices without a driver or dev_pm_ops fall through to
pci_pm_suspend_noirq_common() and enter a low-power state during suspend.

Link: https://lore.kernel.org/r/20261209053109.981058-1-yogesh.gaur@intel.c=
om

> diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
> index 2748ca22e9cf2..12dea46cd967a 100644
> --- a/drivers/pci/pci-driver.c
> +++ b/drivers/pci/pci-driver.c
> @@ -966,12 +966,7 @@ static int pci_pm_suspend_noirq(struct device *dev)
>  	if (pci_has_legacy_pm_support(pci_dev))
>  		return pci_legacy_suspend_late(dev);
> =20
> -	if (!pm) {
> -		pci_save_state(pci_dev);
> -		goto set_unknown;
> -	}
> -
> -	if (pm->suspend_noirq) {
> +	if (pm && pm->suspend_noirq) {

[Severity: High]
Can pci_pm_suspend_noirq_common() skip both pci_save_state() and
pci_prepare_to_sleep() here because pci_pm_suspend() still returns early
when !pm without clearing pci_dev->state_saved?

pci_bus_add_device() calls pci_save_state() before probe, and
pci_pm_runtime_suspend() sets state_saved on unbound devices while
leaving them in D0.  Before this patch, the !pm branch saved state
unconditionally and did not touch skip_bus_pm.

With state_saved still true on the first suspend after boot,
pci_pm_suspend_noirq_common() skips pci_save_state() and
pci_prepare_to_sleep().  On resume, bound !pm devices then have their
live config space overwritten with the stale pre-probe boot snapshot.

Staying in D0 also sets pci_dev->bus->self->skip_bus_pm, blocking parent
bridges from entering D3 and defeating s2idle D3 for driver-less devices.
Clearing state_saved for !pm devices in pci_pm_suspend() would also need
pm_runtime_resume() first in case the device is already in D3cold.

[Severity: High]
Is it safe to put all !pm devices into D3hot or D3cold when no driver
callback can quiesce hardware before suspend or restore internal state
on resume?

When !pm, pci_pm_resume() only restores PCI config space and calls
pci_pm_reenable_device().  A D3hot transition with No_Soft_Reset cleared
or a D3cold transition resets device-internal MMIO registers and queues
that s2idle previously preserved in D0.

This regresses bound !pm drivers that do not expect a D3 reset across
s2idle, such as cxl_pci_driver (active CXL.mem), riscv_iommu_pci_driver
(IOMMU registers not reprogrammed on resume), idxd_pci_driver, and
pf_stub_driver with active VFs.

It also affects actively used unbound PCI devices, such as display
controllers driven by simpledrm or efifb (losing UEFI modesetting on
resume) and the AMD IOMMU managed by amd_iommu_syscore_ops, whose
syscore callbacks run outside dpm_suspend_noirq() and dpm_resume_noirq().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-pci-suspen=
d-unbound-d3-v1-1-8a868d59765f@amd.com?part=3D1
