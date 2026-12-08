Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708054;
	b=G8cQm+kDE3QatSHk/t+LRDjs0qshtFE2WIzKI74B2s1xfIL6ErjPG4o+uZQ5aL9sYaZc
	 Rmv29cU6DikS0QUoXrRftKPB9EqXY/smxMMx1gWdAawaRNVbp+isN5HJiHZ8jS1PlDY+H
	 iUqG+El8731By5b2VRKbyZMLE8M7O05S9vYB4GEYC1XhT8ux298kiV9FJMz1f9uFS/Liv
	 Z1Y5yQsq2g6sNiv+b0rlj8IJqon35AapoMPy1PSMbsU7K9Vh6VWglutrUU1/Ba40KcYiH
	 x4stBGVSY/WdsHw/YI6xLfKg6bSrvuhnXbnsb7zQGygVo/wL3S5J2faLZpkuyyADLZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708054;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0wSYw3sOCOVAB61AJXEDpXpF0DDI0IDJ5tJWIRl07BE=;
	b=FWAiZDoifx5d3UjAwyVe/jUb17Od9yqV+1Nsbm7DSuo0KXi007u5zkfYEr0iF6oj0qBp
	 b5iWlrKFKLAwqloYyp8uycPvRPvWLJLjLxsejur0NgcA82aXBHcJVK1uahwgcA/mMK9ba
	 2uvGWvkwvPrEFhXcRCGp08FqIfm6r1XAbzO98ZwkUUywGwIMcxGY10HPAN68C/WDr1gNl
	 2wbX9rrQ23urYyshkG/ojKaa7R4FbumP+mVihaBVS3Egwe6Wc9QNNXGBYe6plOS+PjkRL
	 BfxLo8ze/ifl8XUunQxjaus3fH/vh9y9Gvauu+R9BnpDZp+YW90veH/5ABDxiQ9K4Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SO4SnU3p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F29D606A32D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 05:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SO4SnU3p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0E171F00936;
	Tue,  8 Dec 2026 05:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708054;
	bh=0wSYw3sOCOVAB61AJXEDpXpF0DDI0IDJ5tJWIRl07BE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SO4SnU3pVPMUhwLrY9S2tTfKVPDtER0TeqdPJXliPkqBeMSH7boy23cAN+AjPyA03
	 hhZEHxCKgCz8uKKh1k42nBmTpZaZJ+pjgO70o91WealNVJgxqFAB6USxVvrCRrQYqi
	 IN+9JygeN8YgAuXIBqNQS2rZeC9G/pxlIFbtqVw+dqJU6nZSWYs8KEudUXa0Fvbabl
	 fZIMvpAFsd1S0UafvIAviGoSIeqpEemsN8wAisA1zxLXvc0tCcsYoo/5b0C3RM0C3L
	 98b0w2mF8A09qY/mR/flt4DBg4cbmo16c4RKELXdd+q9vv23nZHSypIN1QVgka7K6S
	 2eJGJiMKEcl2w==
Message-ID: <sashiko-outbox-255807@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/13] x86/PCI: Sync ECAM resource after bus number
 fixup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Siyuan" <hsyysy@163.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261208035054.2801415-4-hsyysy@163.com>
References: <20261208035054.2801415-1-hsyysy@163.com>
 <20261208035054.2801415-4-hsyysy@163.com>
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
Date: Tue, 08 Dec 2026 05:34:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] x86/PCI: pci_mmcfg_sync_resources() writes live iomem_resource
  without lock
--

commit 236489703c77e913535052b9e5d6e3b7cf5208ea
Author: Yang Siyuan <hsyysy@163.com>

x86/PCI: Sync ECAM resource after bus number fixup

This commit adds pci_mmcfg_sync_resources() and calls it from
__pci_mmcfg_init() after pci_mmcfg_reject_broken() to update each ECAM
region's resource size and name from its final bus range.

> diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-share=
d.c
> index 9749820f68f7e..6c635c6b96256 100644
> --- a/arch/x86/pci/mmconfig-shared.c
> +++ b/arch/x86/pci/mmconfig-shared.c
> @@ -680,6 +680,29 @@ static int pci_mmcfg_for_each_region(int (*func)(__u=
64 start, __u64 size,
>  #define set_apei_filter()
>  #endif
> =20
> +/*
> + * Sync cfg->res with the bus range that will be mapped.  Do this only
> + * after pci_mmcfg_reject_broken(): is_mmconf_reserved() uses the current
> + * resource size as the starting point when it halves the range to find a
> + * firmware reservation, so changing it before that check would alter the
> + * sizes it tries.
> + */
> +static void __init pci_mmcfg_sync_resources(void)
> +{
> +	struct pci_mmcfg_region *cfg;
> +
> +	list_for_each_entry(cfg, &pci_mmcfg_list, list) {
> +		if (cfg->end_bus < cfg->start_bus)
> +			continue;
> +
> +		resource_set_size(&cfg->res,
> +				  PCI_MMCFG_BUS_OFFSET(cfg->end_bus - cfg->start_bus + 1));
> +		snprintf(cfg->name, PCI_MMCFG_RESOURCE_NAME_LEN,
> +			 "PCI ECAM %04x [bus %02x-%02x]",
> +			 cfg->segment, cfg->start_bus, cfg->end_bus);
> +	}
> +}
> +
>  static void __init __pci_mmcfg_init(int early)
>  {
>  	pr_debug("%s(%s)\n", __func__, early ? "early" : "late");
> @@ -688,6 +711,8 @@ static void __init __pci_mmcfg_init(int early)
>  	if (list_empty(&pci_mmcfg_list))
>  		return;
> =20
> +	pci_mmcfg_sync_resources();

[Severity: Low]
Can pci_mmcfg_sync_resources() race with concurrent iomem_resource readers
by writing cfg->res.end and cfg->name without resource_lock?

When pci_mmcfg_late_init() runs from acpi_init() after smp_init(),
pci_mmcfg_reserved() can insert cfg->res into iomem_resource when
is_efi_mmio(&cfg->res) is true.  pci_mmcfg_sync_resources() then writes
cfg->res.end and cfg->name on that live resource without resource_lock:

CPU0                              CPU1
acpi_init()
  pci_mmcfg_late_init()
    __pci_mmcfg_init(0)
      pci_mmcfg_reject_broken(0)
        pci_mmcfg_reserved()
          insert_resource_conflict(...)
      pci_mmcfg_sync_resources()  ioremap()
        resource_set_size(...)      iomem_map_sanity_check()
          <-- unlocked write          read_lock(&resource_lock)
                                      for_each_resource(...) <-- data race

On the current is_efi_mmio() path, cfg->end_bus was not adjusted, so the
writes store the same values already in cfg->res.end and cfg->name.  Even
so, mutating an already-inserted resource without resource_lock violates
the resource_lock contract and is a data race under CONFIG_KCSAN_STRICT.

Skipping entries with cfg->res.parent set or whose resource size did not
change would avoid writing to live iomem_resource nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208035054.2801=
415-1-hsyysy@163.com?part=3D3
