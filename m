Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491309;
	b=yzYaHPMOWj6riz3/BPgky1mcfuQbLLyqfsWnDyip/m1h3Ha6pz9vPlDIB883fU0W1Xo5
	 jcSQ7+MBL9GsiHjp8Exo+DD15jbIkxxRnid383Q9UAWYUINeBZIxS5CId8W6mBcn8gySZ
	 nPAO+AwLlEHd0rtakhEj7yOzF4lmcpTWHPA6NX69THP/CeYICh+cCUi8Y2zK3pvzIkVPT
	 z48mwKSwf4KaxtZh5vTwBhYtuBcSqWLnV5/D9Ykzs5DSqa2Rvw/bGFtymuSHLXdZyvlRi
	 NlQXhOUE2HFC2b7gk60NSWRLgWC00L2wBH+kQxXv00eOLcJvkGFaB1uoHu0PC8ocr6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rmBGYXDgUFealFieQu5GoOSx9NuWtMPVN7AqrXpDT2w=;
	b=4fnq+SY0zVjdjpBimgDsC6YnvI3n/XWFHBYchOr/g+91R5D1IgGGPfSHfzlRqmrz14oA
	 iLt5pLvYlE8G/71SzR1U+u10pt0wOyrfQIfkXYQBf/JjfO2xS8gj9EN8ovF7K6IdLKqOB
	 U7YV2joVdwMsQRhARl3xuiVSgpiH/62B8d9U9DdkAQgJrqTk9gfdrm4o8v1B7ytczymOb
	 p1e7M9lGx/ZQ0mvDJNkr9ltsShAJ9zgPDpxaoWKoYUBzr7Py9JxzED3LXVfrBorYKUvVN
	 dEm6A1LmN6ZkfUsvkZKdh6PrPVfYb6FUDJcjyQOhX2nDBjIJmY48xT5mhT5ZeQiylNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHODqPBU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 735D4606A31F
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 20:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHODqPBU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E31301F000D9;
	Mon, 28 Dec 2026 20:55:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491309;
	bh=rmBGYXDgUFealFieQu5GoOSx9NuWtMPVN7AqrXpDT2w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fHODqPBU6ksKBdGYVD3NC05kJlJWesSYZQlK9UzjiBpyh/wsAj1dPPX33cXGXszVX
	 GR6iwKevJw/FqfK71vgy7fQ2wgmPm2QClJnlcddP8oG0t3cz59cOAcmjcvL1n95ezO
	 Mk09Tr+IDHDL1l1z0AGvU2tEB7zvT1TSP757iYFtgnZqSCg44XD45D2VExKftIPjg/
	 +wKynIEUqmgS9bxTp3H3CQdjpyKUTlHkOYYRrZZ+9t5tq+8gDWLtbAj+7bogTCwI2o
	 TTfrJFBi6xb35Xf3jcdGmLa0xOqqQoc1pTNqpdMLPIipKd5OE9tTqlHrswutn5oxDd
	 /lj9v0dNRLI6w==
Message-ID: <sashiko-outbox-290860@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ACPI: PM: Honour StorageD3Enable of the DMA device
 for devices below VMD
Reply-To: sashiko-reviews@lists.linux.dev
To: "Szymon Durawa" <szymon.durawa@linux.intel.com>
Cc: linux-pci@vger.kernel.org, linux-nvme@lists.infradead.org
In-Reply-To: <20261228231133.337933-3-szymon.durawa@linux.intel.com>
References: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
 <20261228231133.337933-3-szymon.durawa@linux.intel.com>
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
Date: Mon, 28 Dec 2026 20:55:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ACPI: PM: acpi_storage_d3() ignores VMD child device ACPI
  companion
--

commit 34d1f8ce80353477ff84fd0c8157681ae680ceb7
Author: Szymon Durawa <szymon.durawa@linux.intel.com>

ACPI: PM: Honour StorageD3Enable of the DMA device for devices below VMD

This commit changes acpi_storage_d3() so that for PCI devices it looks up
the StorageD3Enable property on the ACPI companion of pci_real_dma_dev()
instead of the device itself, allowing storage devices behind Intel VMD to
use the VMD controller's property.

> diff --git a/drivers/acpi/device_pm.c b/drivers/acpi/device_pm.c
> index d975700936e87..43164b6b9133c 100644
> --- a/drivers/acpi/device_pm.c
> +++ b/drivers/acpi/device_pm.c

[ ... ]

> @@ -1526,15 +1527,23 @@ EXPORT_SYMBOL_GPL(acpi_dev_pm_attach);
>   * Although the property has storage in the name it actually is
>   * applied to the PCIe slot and plugging in a non-storage device the
>   * same platform restrictions will likely apply.
> + *
> + * For a PCI device, the property is read from the ACPI companion of
> + * pci_real_dma_dev(), which is the device itself unless its DMA is hand=
led
> + * by another PCI device (e.g. an Intel VMD controller, on which firmware
> + * describes the policy for all devices below it).
>   */
>  bool acpi_storage_d3(struct device *dev)
>  {
> -	struct acpi_device *adev =3D ACPI_COMPANION(dev);
> +	struct acpi_device *adev;
>  	u8 val;
> =20
>  	if (force_storage_d3())
>  		return true;
> =20
> +	if (dev_is_pci(dev))
> +		dev =3D &pci_real_dma_dev(to_pci_dev(dev))->dev;
> +	adev =3D ACPI_COMPANION(dev);
>  	if (!adev)
>  		return false;
>  	if (fwnode_property_read_u8(acpi_fwnode_handle(adev), "StorageD3Enable",

[Severity: Medium]
Can this ignore a StorageD3Enable property defined on a VMD child device's
own ACPI companion?

Child storage devices below VMD can still have their own ACPI companions:
vmd_acpi_find_companion() matches any device on vmd_ops buses with relative
busnr <=3D 31 (not only root ports), and acpi_pci_find_companion() falls ba=
ck
to matching downstream endpoints under a VMD root port's companion.

Because dev is replaced with pci_real_dma_dev() unconditionally, a child
device (such as an NVMe drive or PCH AHCI controller behind VMD) whose own
companion sets StorageD3Enable =3D 1 will regress and stop entering D3 or
DevSlp in s2idle if the VMD controller omits the property.

A per-device StorageD3Enable =3D 0 opt-out on a child companion is also
ignored when the VMD controller sets StorageD3Enable =3D 1.

Should acpi_storage_d3() check StorageD3Enable on ACPI_COMPANION(dev) first,
and fall back to pci_real_dma_dev() only when the device has no companion or
does not define the property?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228231133.3379=
33-1-szymon.durawa@linux.intel.com?part=3D2
