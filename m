Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567003;
	b=R8IO3Er6s+ChA5myA+q3s8ZB7S+SbmwPFreDXadJ1LPi3wfaYHBenky9CcZjOJKTHDHr
	 dH8HiSmKZA1szdjBgmt/LcY4zLKlnTpKcjZFuRaS/ntXOEsnP+CxCgMvY/mYNZYm+QOIr
	 2qjQ0QpYQ3DnxJRugi3rx8gowDFrl777Gmx9Y0u93DCTthwGMDLI4QAbJ/BXXuLT4AhdE
	 3ClA5ZZXbLbPGqeoJAGpp/gx1JgbulK1xvOW63wXk6a023Pj7YAQennSi+2F2rsMl6EDC
	 aj7VrDhSbEwAjcJei/X6bX6r+qdMbsLVHZGCqG3YaK/Iq18N1I0zXQ2Ckti+N44LnpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567003;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T7vR2/LFT6jsDJzspA2fNfeMJegBlDSW7NOVhOh0pHk=;
	b=BNBtgqi8QoxD+2pTwRezk0g4uzgDgTO1ODa4HT0au/9OKRfZEDt9w0NnS6XkrvXLVvue
	 pGAhjxjpyVeUyXfYcSGhvi/zpUZD3XwlldRq8LGN2iu6Swdia0KDjFgZFSDG1iPkn6hYG
	 nA9S0Prry0TIuYfp5gTCSwVbG1VN2T2THk3unT8zXAY6UWq8i5aGp3sKYsJczujCR9FV7
	 63Ey1MjWmol+zSIC7Bn9vP2ZYACmA0OwRME4OK71zlgB+zl5Lpm1bKgSadeR2IrkEl5Gd
	 84igpgCItpDVsqRZEn5q8OjAVbOAmFMkvwO2hHKwAfTSsRKfrStI+Ga+g9Cgzn/cfiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWaUiP4B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F2B606A33A
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 04:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWaUiP4B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA58D1F000DD;
	Fri, 18 Dec 2026 04:10:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797567002;
	bh=T7vR2/LFT6jsDJzspA2fNfeMJegBlDSW7NOVhOh0pHk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KWaUiP4BZbpiqjdZ9opJu4VHt38lWSBYlzpggO5bkU9PXLARRwHCP3bixyZGVgoq4
	 Kj3KKko5pSBWpvCqEyTX4JFOmLDoCjAA/D/vu2/E6GtmGzNO2d7ePpsc5ERJ8fMOox
	 /6dN3fvmmLTIVumuijR0yrTscRDW759jR8/SU9Oq1Ln8la2B+eCHorHpO15+31V3se
	 FujdAbFvswq4aWcFk/F3CjR+cpRRnT1E6z/aggCuBCp5gELg+5TjrWTd+dzo/8U+i/
	 ODUVQck3kcosTSuk9tl5dk68neyrttDOD16YOAdiTRN7ZewPkPpI9Y3jW3l0QzwoEb
	 5s/MR5l1/cl/g==
Message-ID: <sashiko-outbox-276681@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] PCI/AER: Expose AER configuration registers through
 sysfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261218035230.3496134-2-rathodpriyank@google.com>
References: <20261218035230.3496134-1-rathodpriyank@google.com>
 <20261218035230.3496134-2-rathodpriyank@google.com>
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
Date: Fri, 18 Dec 2026 04:10:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI/AER: aer_config_rmw_dword() fails with -EACCES before
  pm_runtime_enable()
--

commit fe94594c0bd2f3af45202027234764f1d8404cef
Author: Priyank Rathod <rathodpriyank@google.com>

PCI/AER: Expose AER configuration registers through sysfs

This commit exposes per-device PCIe AER configuration registers
(uncorrectable_mask, uncorrectable_severity, correctable_mask,
ecrc_gen_enable, ecrc_check_enable, and root_error_command) through
sysfs under /sys/bus/pci/devices/<dev>/aer/, with serialization against
AER state save/restore and interrupt handling.

> diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
> index 1973b6eba6b38..0f39099686343 100644
> --- a/drivers/pci/pcie/aer.c
> +++ b/drivers/pci/pcie/aer.c

[ ... ]

> @@ -781,11 +1220,521 @@ const struct attribute_group aer_stats_attr_group=
 =3D {
>  aer_ratelimit_attrs(correctable)
>  aer_ratelimit_attrs(nonfatal)

[ ... ]

> +static int aer_config_rmw_dword(struct pci_dev *pdev, int reg,
> +				enum pci_aer_save_idx save_idx,
> +				u32 user_val, u32 rsvdp_mask,
> +				u32 clear, u32 set, bool update_root_cmd)
> +{

[ ... ]

> +	ret =3D pm_runtime_resume_and_get(&pdev->dev);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can pm_runtime_resume_and_get() fail with -EACCES on an active D0 device
before pci_bus_add_device() enables runtime PM?

During enumeration, pci_pm_init() leaves runtime_status at RPM_ACTIVE with
disable_depth at 1 and last_status at RPM_INVALID.  pci_device_add() then
publishes the aer attributes and emits KOBJ_ADD before pci_bus_add_device()
calls pm_runtime_enable().

In that window, pm_runtime_resume_and_get() enters rpm_resume() without
RPM_TRANSPARENT:

drivers/base/power/runtime.c:rpm_resume() {
    ...
	} else if (dev->power.disable_depth > 0) {
		if (dev->power.runtime_status =3D=3D RPM_ACTIVE &&
		    dev->power.last_status =3D=3D RPM_ACTIVE)
			retval =3D 1;
		else if (rpmflags & RPM_TRANSPARENT)
			goto out;
		else
			retval =3D -EACCES;
	}
    ...
}

When a udev add rule reacts to KOBJ_ADD during hotplug or rescan while bus
scanning, resource assignment, or earlier sibling probes are still running,
writes to the AER mask, severity, and ECRC attributes fail spuriously with
-EACCES even though the device is already active in D0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218035230.3496=
134-1-rathodpriyank@google.com?part=3D1
