Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639082;
	b=w/uBj0aYlslmVmwuHZ59QjzNmf6hwZ6bmvbmHKD1fRlSfg4BEURLXOrxokfeaqD4I9qg
	 i4sfBT+FK2zbtOGJ+BoTvN8yV84IoWOt1zCy6YWCPVUJkOLd6vx8E0WJ5pS4mG8ImhV1t
	 MurdbvJb6v1EbSlhLtvWpm2x6WsZ9sE9aKaEqFiDslsxPXAjsFs2ruBusFTgQKnyzMF3g
	 vazxolI4MKJSXCZ5lwK3ArLYh+iasKwKFTwFi+iH3xCPE4zdpC5QufSeFlmphc62BA59C
	 275HJNUYDuxLumx3oND00IOn4Ta2ocmzMeqS+96YHQoflVmO4Daz18jSkBuHknmJvBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639082;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NQmPrJxax48bOJIbuS3T1G4ZYfL0QS5TQHjn2m+Hm0E=;
	b=2fcaRBI8B2ngqXqYcVSuFiOZfLp35+Q+q8fDdxFBdw9iO9WqyT5ffDCe9xC8wCoX6FNv
	 GnXjyShfXSbTFLDmhSqpGUHK3UA7dOK4JE7w5HgdpYxzCgMWZHnfenJrlzuQkobVljI+M
	 DSe+0kDLPhNMGV06TLC58QS4tRLPtmRt0kIfgDg9Rzzd6awtRF2JW5rbfn79qnh9B6mBI
	 STV5Q3nDGLcQuMe1K9acMCUg9Fzgol4yNl0XppPJPIQbPSZWedkHAuNJfjLDos9KOr2v4
	 hcLZ+izoMe6tRtwdhvg2gQv3iEy9HAocWQjFUc2zryRGPDIWsvQE2Te4IN99/I2rFiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVNMxTTd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0DF606A31D
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 10:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVNMxTTd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05B931F00936;
	Mon,  7 Dec 2026 10:24:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639082;
	bh=NQmPrJxax48bOJIbuS3T1G4ZYfL0QS5TQHjn2m+Hm0E=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eVNMxTTd0z7SMEKaWumFMVV5iOMdNbS7DYvTkRCkV3zm1mFi/MitEMEDG2G8jCtaD
	 vP0z4hFD5JLz8TD3+H/4LdUbMvvzBKOb72U0uIsX4/4etjtrTutVS1TRQ2Asu7Q64M
	 WbmyVcuDfNK9HKjDf0n2SFdCJJbra5zmYqrva71Hl4COeeYcL0swr0E4huEJBY3s6z
	 lncjc/1n9/uIbpDYdsBdP9OVKotnCX82yfuYzkSUaehqBVfu831Cm9WlQll7U00y9I
	 NQ8KoMKGJTyi71ArFgsPpt3ZihIo1o5tPBGKu4KaeyddIKyNjZ2WlUgK0NdEnJwDXM
	 hpzF0PUPXTqTg==
Message-ID: <sashiko-outbox-253793@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] x86/PCI: Fix ECAM hot-remove after range trimming
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Siyuan" <hsyysy@163.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261207100335.1563974-6-hsyysy@163.com>
References: <20261207100335.1563974-1-hsyysy@163.com>
 <20261207100335.1563974-6-hsyysy@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:24:41 +0000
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
- [Low] x86/PCI: commit bundles three unrelated bug fixes under a narrow
  title
- [Low] x86/PCI: bug-fix commit is missing Fixes trailers
- [Low] x86/PCI: unlocked list_empty() before mutex in
  pci_mmcfg_for_each_region()
--

commit b83aaca4c7347ea7f11994d9819201716da41369
Author: Yang Siyuan <hsyysy@163.com>

> x86/PCI: Fix ECAM hot-remove after range trimming
>
> pci_mmconfig_delete() matches the bus range recorded by ACPI.  If
> is_mmconf_reserved() reduced cfg->end_bus when the ECAM was added,
> the original range no longer matches and hot-remove returns -ENOENT.
> Re-adding the same host bridge then returns -EEXIST and ACPI keeps the
> old mapping.
>
> Match a region with the same start whose (possibly reduced) range is
> contained in the recorded range.
>
> The deletion path also used release_resource(), which unlinks ECAM
> without reparenting its children.  A bridge window that was nested under
> ECAM during insertion is left with a parent pointer to the freed cfg.
> Use remove_resource() so the children are moved back to ECAM's parent.
>
> Finally, pci_mmcfg_for_each_region() walks the list through
> arch_apei_filter_addr without holding pci_mmcfg_lock or an RCU read-side
> critical section, so hot-remove could free a region during the walk.
> The callback may allocate memory, so take pci_mmcfg_lock (the same lock
> hot-remove uses) instead of an RCU read-side section.
>
> Use pcibios_ecam_range() for the reported range as well.  cfg->res can
> have been reset by a hotplug reallocation while the actual mapping still
> uses address/start_bus/end_bus.

[Severity: Low]
Should this be split into three separate patches?  The subject only
describes the trimmed bus-range match in pci_mmconfig_delete(), while the
diff also switches release_resource() to remove_resource() and fixes
locking and range calculation in pci_mmcfg_for_each_region().  Splitting
these independent fixes makes git bisect and targeted stable backports
cleaner.

> Signed-off-by: Yang Siyuan <hsyysy@163.com>

[Severity: Low]
These are bug fixes, so should they include Fixes trailers?  Specifically:

  Fixes: 9c95111b330d ("x86/PCI: add pci_mmconfig_insert()/delete() for PCI=
 root bridge hotplug")
  Fixes: d91525eb8ee6 ("ACPI, EINJ: Enhance error injection tolerance level=
")

> diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-share=
d.c
> index f4136b0469c31..94d5997b6ceef 100644
> --- a/arch/x86/pci/mmconfig-shared.c
> +++ b/arch/x86/pci/mmconfig-shared.c

[ ... ]

> @@ -681,16 +681,28 @@ static int pci_mmcfg_for_each_region(int (*func)(__=
u64 start, __u64 size,
>  				     void *data), void *data)
>  {
>  	struct pci_mmcfg_region *cfg;
> +	u64 start, end;
>  	int rc;
> =20
>  	if (list_empty(&pci_mmcfg_list))
>  		return 0;
> =20
> +	/*
> +	 * The callback may allocate memory, so use the mutex rather than
> +	 * an RCU read-side critical section.  Hot-remove takes the same
> +	 * lock before it unlinks and frees a region.
> +	 */
> +	mutex_lock(&pci_mmcfg_lock);

[Severity: Low]
Can the unlocked list_empty(&pci_mmcfg_list) check bypass pci_mmcfg_lock
during ECAM hot-remove?

CPU0                           CPU1
pci_mmconfig_delete()
  mutex_lock(&pci_mmcfg_lock)
  list_del_rcu(&cfg->list)
  synchronize_rcu()
                               apei_resources_request()
                                 ...
                                   pci_mmcfg_for_each_region()
                                     list_empty(&pci_mmcfg_list) -> true
                                     return 0
                                 request_mem_region()  <-- fails -EINVAL
  pci_mmcfg_arch_unmap(cfg)
  remove_resource(&cfg->res)
  mutex_unlock(&pci_mmcfg_lock)

When pci_mmconfig_delete() removes the last ECAM region, list_del_rcu()
empties pci_mmcfg_list before synchronize_rcu() and
remove_resource(&cfg->res).  A concurrent apei_resources_request() (for
example from EINJ) returns early without waiting on pci_mmcfg_lock, skips
filtering the ECAM range, and request_mem_region() collides with the
still-active cfg->res and fails with -EINVAL.

A symmetric window exists during pci_mmconfig_insert() of the first
region, which inserts cfg->res into iomem_resource before
list_add_sorted(cfg).  Dropping the unlocked list_empty() check lets
list_for_each_entry() under pci_mmcfg_lock handle the empty list cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207100335.1563=
974-1-hsyysy@163.com?part=3D5
