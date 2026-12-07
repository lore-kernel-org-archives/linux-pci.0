Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649962;
	b=iVugpSxb4S4qCR0NfVRq07wg4Y0WQrcZr4BJkhx26qOpDaFFtBDoquZfHts5Ds+5qH66
	 0fyjOSa9u5upefgylNj5ENaSyjX2Jej1LtFyZA7fE6QvHBrQbI05IOoQYu8B70Ue96a9+
	 DrCAJ5VjtQ7zoaiKBNzF/bMm5fN7LjeLHcHPc7DHFQAJjAYPn/p4OcxF6YeO3KwKTWb8R
	 wZf62dZ547VprxE3BBOMiRaD+KxS5ROoVKGoh/5oeI6SIoStBAgQkCadWYFjN2IxpQn9r
	 gfOFGkRkeC4Ys7+vRS0ucEVjRjy01nRByIRJ6ixONOANQ+vuUaLajasPWhfI31cZDog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649962;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=abK0gpi5oSs3KaU5Gm5f8vss42WWIZi1lYlOUMrl2X4=;
	b=TWyGc5AdmnjJh+F++U0k3mdRu1393Q9ApaJLLdDU5f1MCc6k3zucuTjNM3feykJZlY4k
	 O+nBHzEbg3fWIFg+ieYhWWmrQ6vp1FfrQaRN6TXvfJT5zun9qjS9DTRWJTZBUVGDKuuOp
	 zSUxdtRxVtyuq4oIiFFyiOqghP9xgX5AvCNHpZYzwOOO+tfpzZVaVP0iUsUsEkDaqDhtr
	 aMsT9zZ2Utzz0tUCmcdsJ8lP9vhpxlumSspDyc7ubWEO9tpi6myrYBo3tDfi38VMoyUEW
	 4bqXe9+KuMJkqWXHxrvozWX5A0OFiye9C/EjbqSslVjT1Vyxa34ESqQnfBWYIBRUI6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdoEEeNd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAD0606A31F
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 13:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdoEEeNd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1CBF1F00936;
	Mon,  7 Dec 2026 13:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649961;
	bh=abK0gpi5oSs3KaU5Gm5f8vss42WWIZi1lYlOUMrl2X4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WdoEEeNdTgpTSkm2iuMyZuNDGV3bsSny0c8AnX/s/GCVl6gwi17CckxfiYEQB5eE7
	 fV3TDYHh37gPJdvjDXKZT6RgAuXqsPZ1Lgo7OOLhORqBzzyBA/dCAsKgjBU4ShDP+4
	 aUb6MP3yhl6R9wplsOxrBCY1gWQMV/HxeFI+7OMIhd3cJp1+MECHW63P6mx6GGt7Ln
	 bthNsg0kyWKYV+0JA3tuBdBvtCm8lmaNkmM0btXA2SeV40NjOHEAbUQPWXDrYnYdWT
	 DhIvEVMOikaM8LTdLGbVh4k+orh7P9NTmpVCgN86hmLcCZLQ2OZSHGzvtKM1P9vLnA
	 bpV59n1MhvVQQ==
Message-ID: <sashiko-outbox-254128@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/8] x86/PCI: Avoid ECAM when allocating MMIO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Siyuan" <hsyysy@163.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261207115504.1682865-5-hsyysy@163.com>
References: <20261207115504.1682865-1-hsyysy@163.com>
 <20261207115504.1682865-5-hsyysy@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:26:01 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] x86/PCI: data race and TOCTOU in pcibios_bar_overlaps()
- [Medium] x86/PCI: pcibios_bar_overlaps() skips P2P and CardBus bridge
  windows
--

commit accc3e976f6555b526fdcf7120b829dc0948c65c
Author: Yang Siyuan <hsyysy@163.com>

x86/PCI: Avoid ECAM when allocating MMIO

This commit implements pcibios_alloc_resource() on x86 to split MMIO BAR
allocation ranges around ECAM, E820, and BIOS ROM reservations, and adds
an overlap check in pci_mmconfig_insert() to reject hot-added ECAM
apertures that collide with existing BARs.

> diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-share=
d.c
> index 41cf6ffbc6214..115a1e5caa936 100644
> --- a/arch/x86/pci/mmconfig-shared.c
> +++ b/arch/x86/pci/mmconfig-shared.c

[ ... ]

> @@ -800,6 +822,212 @@ static int __init pci_mmcfg_late_insert_resources(v=
oid)
>   */
>  late_initcall(pci_mmcfg_late_insert_resources);

[ ... ]

> +/*
> + * Check whether any valid BAR overlaps the new aperture.  This catches
> + * both a BAR inside ECAM and ECAM inside a larger BAR; the latter would
> + * otherwise be nested below that BAR by insert_resource_conflict().
> + */
> +static bool pcibios_bar_overlaps(const struct resource *ecam)
> +{
> +	struct pci_dev *dev =3D NULL;
> +	int i;
> +
> +	for_each_pci_dev(dev) {
> +		for (i =3D 0; i < PCI_BRIDGE_RESOURCES; i++) {
> +			const struct resource *res =3D &dev->resource[i];
> +
> +			if (!pcibios_bar_valid(res))
> +				continue;
> +			if (resource_overlaps(res, ecam)) {
> +				pci_dev_put(dev);
> +				return true;
> +			}
> +		}
> +	}
> +
> +	return false;
> +}

[Severity: Medium]
Should this loop also check PCI-to-PCI and CardBus bridge windows
(PCI_BRIDGE_RESOURCES through PCI_BRIDGE_RESOURCE_END)?

Unlike host bridge windows on pci_host_bridge->windows,
dev->resource[PCI_BRIDGE_RESOURCES..] are positively-decoded downstream
MMIO windows.  If one contains a hot-added ECAM aperture,
insert_resource_conflict() nests cfg->res under that bridge window.

Hot-removing the P2P bridge then calls release_resource() in
pci_free_resources() without reparenting children and frees the pci_dev,
leaving cfg->res.parent dangling for a use-after-free when
pci_mmconfig_delete() later runs.

In the reverse containment direction, the bridge keeps decoding MMIO
inside ECAM while new BAR allocations behind it fail.

[ ... ]

> @@ -844,9 +1072,12 @@ int pci_mmconfig_insert(struct device *dev, u16 seg=
, u8 start, u8 end,
>  	} else if (!pci_mmcfg_reserved(dev, cfg, 0)) {
>  		dev_warn(dev, FW_BUG "ECAM %pR isn't reserved\n",
>  			 &cfg->res);
> +	} else if (pcibios_bar_overlaps(&cfg->res)) {
> +		dev_warn(dev, "ECAM %pR overlaps an assigned BAR; not using ECAM\n",
> +			 &cfg->res);
>  	} else {
>  		/* Insert resource if it's not in boot stage */
> -		if (pci_mmcfg_running_state)
> +		if (pci_mmcfg_running_state && !cfg->res.parent)
>  			tmp =3D insert_resource_conflict(&iomem_resource,
>  						       &cfg->res);

[Severity: Medium]
Can pcibios_bar_overlaps() race with concurrent BAR release, resize, or
restore paths on another bus?

acpi_pci_root_add() calls pci_acpi_scan_root() -> setup_mcfg_map() ->
pci_mmconfig_insert() before acquiring pci_lock_rescan_remove(), so
pcibios_bar_overlaps() runs with only pci_mmcfg_lock held.  PCI core
paths like pci_do_resource_release_and_resize() do not take that lock:

CPU0                                CPU1
                                    pci_do_resource_release_and_resize()
                                      pci_release_resource()
                                      ...
                                      pcibios_alloc_resource()
                                        mutex_lock(&pci_mmcfg_lock)
acpi_pci_root_add()
  ...
  pci_mmconfig_insert()
    mutex_lock(&pci_mmcfg_lock)
    pcibios_bar_overlaps(&cfg->res)
      /* skips released BAR */
    insert_resource_conflict(...)
    list_add_sorted(cfg)
    mutex_unlock(&pci_mmcfg_lock)
                                        /* allocation fails */
                                      pci_dev_res_restore()
                                      pci_claim_resource()
                                        <-- BAR overlaps active ECAM

When insert_resource_conflict() reparents a contained bridge window under
cfg->res, the subsequent pci_claim_resource() only checks siblings inside
that bridge window and succeeds, leaving an active BAR aliasing ECAM.

Separately, pcibios_bar_valid() reads res->flags, res->start, res->end,
and res->parent unlocked while pci_release_resource() or
pci_revert_fw_address() updates them in separate non-atomic stores,
causing a data race (including torn 64-bit reads on 32-bit PAE x86).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115504.1682=
865-1-hsyysy@163.com?part=3D4
