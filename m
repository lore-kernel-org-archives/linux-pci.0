Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776899;
	b=012T++bcVeWcNgIKlYtji27CUBsM4ncxvajhUr3xjfMe89khSAON+psMvmDyUauBfQ2s
	 P+zodWpXqTqy3YCLEnwUbakWeuYOObwICEDKeAgodo1rRTRNIykHkSKCc7rZTzyVBKzTV
	 o4g38ZzToj3A4XhxlCtp3JEtBnbV3BmifTqx0rNCpXAVHzq1lp1VBjg+2HbNDLeUH2ZgO
	 Mjob5q7n7vetIieTmW5p+EMvdBJc/rQCWY8xOl3JhiIlJxg2fI4FjiMqD0ojZNeEvNwsw
	 CTK+hMVopU1GdMsZ8Ev1u3dBAfGF+4a6JJnxtqm4Ptfsmz1d3YxiW+kMQOb+VXMLoAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776899;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GdoCBEHca1FdBWpOG/stfJdOp2UCOvhYtY7JVrHhnaw=;
	b=PclOyp0eztn7bkSQEfgkmZZhtcqbnVFomU8fK01Zszab7wR1vdea0rw+dQhxU3SJKWQt
	 VmnV3Wdmxl4U9pSl+apqGsTUoqXIwwqNd5y7Skdg1IQPQUPD+GUorr7dtjd+tz00SRQv8
	 a9OLtm54gHxQO2csQC3XCvkVZoSdsLGPGW2IvGyvP8couD0ntB0egIrzZUR8ktQPD1W4K
	 lhTy4R17LxXfqJrv3uT2HRD/6b7sDMwKXjcalkkqKiiXDhTABUxs1iMdqrzHbOZA77SYY
	 0RCcRm16sO/Ss7athBsV2RpFY2JuMlBJGZ8pcwBLkWwz28ipMvkIRt53FD3bwFC1mGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlA6YfXA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B54606A31A
	for <linux-pci@vger.kernel.org>; Sun, 20 Dec 2026 14:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlA6YfXA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49BEB1F000D9;
	Sun, 20 Dec 2026 14:28:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797776899;
	bh=GdoCBEHca1FdBWpOG/stfJdOp2UCOvhYtY7JVrHhnaw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BlA6YfXA/nhn/eG8/P7/IYbrLZXtpc0slsM3jRqeb+Gh/JTKUBj0Hx5t3dpRIthy5
	 xleCusvkd/cSBv7ToDxfkwKn36lXT8ICBPpD0y+ssDHqVYwZSlAlGj91O9ztjcT7GA
	 1GzDLK8TnD1CYhcJBxbjwAy5A+u1uQQkDXZPXH/G6HsTdKRSAR0oUglXfj+L0csTZI
	 5MZH4slgDM9bWUSR93tquEj8IOhs0a5w2lcaqHzxjaJWNXSMNM5XJQZM8Vl2yB206G
	 pofZ/8MT8rULCaFOccLN33ebnPWJdzcEdRw+rvhUJ0Cs19ORqOHtnY5SiztxshYGgE
	 2eUWWQL4/Sg+w==
Message-ID: <sashiko-outbox-280425@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/PM: Restore bridge bus numbers before platform
 power-up
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oliver Schinagl" <oliver+list@schinagl.nl>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261220141807.22462-1-oliver+list@schinagl.nl>
References: <20261220141807.22462-1-oliver+list@schinagl.nl>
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
Date: Sun, 20 Dec 2026 14:28:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] PCI/PM: pci_pm_restore_busnrs() accesses config space of D3cold
  bridges
--

commit 5255bf46b1f01ad5acc0227f6c36c14876299f18
Author: Oliver Schinagl <oliver@schinagl.nl>

PCI/PM: Restore bridge bus numbers before platform power-up

This commit adds pci_pm_restore_busnrs() and calls it from
pci_pm_default_resume_early() to restore a PCI bridge's saved bus number
register before powering the bridge up.

> diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
> index 2748ca22e9cf2..c5eeb3c911313 100644
> --- a/drivers/pci/pci-driver.c
> +++ b/drivers/pci/pci-driver.c
> @@ -614,8 +614,26 @@ static void pci_pm_default_resume(struct pci_dev *pc=
i_dev)
>  	pci_enable_wake(pci_dev, PCI_D0, false);
>  }
> =20
> +/*
> + * Firmware power-up methods may access devices below a bridge, which th=
ey
> + * find through its bus numbers, so put those back before powering it up.
> + */
> +static void pci_pm_restore_busnrs(struct pci_dev *pci_dev)
> +{
> +	u32 saved, val;
> +
> +	if (pci_dev->hdr_type !=3D PCI_HEADER_TYPE_BRIDGE || !pci_dev->state_sa=
ved)
> +		return;
> +
> +	saved =3D pci_dev->saved_config_space[PCI_PRIMARY_BUS / 4];
> +	pci_read_config_dword(pci_dev, PCI_PRIMARY_BUS, &val);
> +	if (val !=3D saved && !PCI_POSSIBLE_ERROR(val))
> +		pci_write_config_dword(pci_dev, PCI_PRIMARY_BUS, saved);
> +}
> +
>  static void pci_pm_default_resume_early(struct pci_dev *pci_dev)
>  {
> +	pci_pm_restore_busnrs(pci_dev);
>  	pci_pm_power_up_and_verify_state(pci_dev);
>  	pci_restore_state(pci_dev);
>  	pci_pme_restore(pci_dev);

[Severity: High]
Can pci_pm_restore_busnrs() access config space of a bridge that is still
in PCI_D3cold?

pci_pm_default_resume_early() also runs on pci_pm_runtime_resume(), where
bridges with state_saved set are routinely in PCI_D3cold.  Main power and
reset delays are only established by platform_pci_set_power_state() inside
pci_pm_power_up_and_verify_state().

Reading PCI_PRIMARY_BUS before then can trigger PCIe Unsupported Request
or Completion Timeout AER errors, or synchronous external aborts on host
controllers that trap failed config cycles.

For bridges that exit D3cold via ACPI _PR0 power resources together with
_PS0, acpi_device_set_power() enables _PR0 and immediately evaluates _PS0,
so a pre-power-up read still sees an unpowered bridge and skips the write.

Should pci_pm_restore_busnrs() check that the bridge is not in PCI_D3cold
(via pci_dev->current_state and platform_pci_get_power_state()) before
touching config space?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220141807.2246=
2-1-oliver+list@schinagl.nl?part=3D1
