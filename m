Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639439;
	b=Vw7X/DNkpqbqdavJarEIyopIv5z7N4kvCIOPUjIWLi5xBtW86pjCTWf0f923ddO7ReNg
	 lOsXdhfc1nKpnvHEXN+1wIP9WkjJHzQoGZViHINEqAOruqkRME9Qot8GEoPsXoAKSu+uO
	 ofa1plEODDazBclgBKGT8VJKHzXx1a5XvIOIPVdg81JpBjn/QNs8bvfoN105bIifbr8RD
	 ccbJaS7XVXQdlHy2ggGnOxT4GcyWnf+PB2uEqTnkwe4tPOgMpVZRw8PFdpQNgqZExsjoH
	 Xb4BFYR3Dok+Ce08GI5dOkhf9xrE4espdGK5C22QP4tmb8FWLoEwrCiyG3UcynGlP5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639439;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=d0J/BplOovcCbqKwmvPV8O77JJhwyO6MpPdZSJEWr/Y=;
	b=pLeUurFcMOciXKGBjpNQUZ3SvNFWlR2LlJAbVj3QhX9EwNt3NoZKnSdWZKXHC7eMyA1H
	 4xyrAs+Vob5agvBZcbzWE2yyfIWdr2OZ+nYOOq/yfQ6FlHh1mhEnDQukh5vTFPflwsPUU
	 omoiQxf0EIVgmdouC3OZvoqWGEayFOCKxVQcr16mG8tf9AJl1T/EtJ0JTL1uPdiFR1UTi
	 f8EkiYQKQkOPYav5O5UEDVqqmSS3K0XLmIUIogj7PP3J8E/V18rMbvVMIaiicBl4zE6hi
	 2/oT4Dsbubi+1PboZHXzkLl7oiEg/KfgkV7VyDNVSOmoKSqvf1EkS4tCCScVinE8s6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwDfDunY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A60606A31D
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 10:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwDfDunY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD9171F00A07;
	Mon,  7 Dec 2026 10:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639438;
	bh=d0J/BplOovcCbqKwmvPV8O77JJhwyO6MpPdZSJEWr/Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mwDfDunYAqUZex+uklmy2mtaXn7+vt6oabtR4BPvg6PjtdmULRYSXBQO5cbzfa/dU
	 uKVW4gMi77xLt897ztqAdWkZvIvi2bIbCcafw9X+WEJfny4j43DZko8RfemjwUoszq
	 cb+Hn8b6SBp+C3iBhyKspvNFqnU+pNBmKozop4GMFOgxntHn90hBtuXulXMeu7/FER
	 Kk/G0f2JgWMh8tmCzYHybZ3fY2nXSdPBV6+xiMWlAZ02iQC0siY0GgoZjhvp52uOFt
	 z3lC5Si5O0lX0sPDj+fj0p7p5pkGBzKAB+Y3x8/6eb0OcDiPjE558PUDWfGPSEm3cg
	 PX/7K1xw4EYag==
Message-ID: <sashiko-outbox-253808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] x86/PCI: Avoid ECAM when allocating MMIO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Siyuan" <hsyysy@163.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261207100335.1563974-4-hsyysy@163.com>
References: <20261207100335.1563974-1-hsyysy@163.com>
 <20261207100335.1563974-4-hsyysy@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:30:38 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] x86/PCI: pcibios_bar_overlaps() falsely rejects ECAM on
  unassigned start-0 BARs
- [Medium] x86/PCI: data race and TOCTOU in pcibios_bar_overlaps()
  against BAR updates
- [Low] x86/PCI: duplicate PCI prefix in pr_warn() in
  pcibios_alloc_one()
- [Low] x86/PCI: dead ECAM retry and unsafe unlocked rollback in
  pcibios_alloc_one()
--

commit 8f5caa1de3ee6643a4cab3367cebb059d5729246
Author: Yang Siyuan <hsyysy@163.com>

x86/PCI: Avoid ECAM when allocating MMIO

This commit implements pcibios_alloc_resource() on x86 to split MMIO
allocation ranges around ECAM, E820, and BIOS ROM reservations, and adds
BAR overlap checks and pci_mmcfg_lock serialization to
pci_mmconfig_insert() and pci_mmcfg_late_insert_resources().

> diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-share=
d.c
> index 41cf6ffbc6214..4ce652f50304e 100644
> --- a/arch/x86/pci/mmconfig-shared.c
> +++ b/arch/x86/pci/mmconfig-shared.c

[ ... ]

> @@ -800,6 +822,266 @@ static int __init pci_mmcfg_late_insert_resources(v=
oid)

[ ... ]

> +/*
> + * Check an allocation result against a freshly read ECAM list.  A host
> + * bridge hot-add can publish a new ECAM region after the caller scanned
> + * the list; insert_resource() may then reparent the bus window below the
> + * new ECAM, so allocate_resource() itself cannot see the new ancestor.
> + * Release the allocation and retry if it overlaps the new region.
> + */
> +static int pcibios_alloc_one(struct resource *root, struct resource *res,
> +			     resource_size_t size, resource_size_t min,
> +			     resource_size_t max, resource_size_t align,
> +			     resource_alignf alignf, void *alignf_data)
> +{
> +	struct resource saved;
> +	bool was_linked =3D !!res->parent;
> +	int ret;
> +
> +	if (was_linked)
> +		saved =3D *res;
> +
> +	ret =3D allocate_resource(root, res, size, min, max, align, alignf,
> +				alignf_data);
> +	if (ret || !(res->flags & IORESOURCE_MEM))
> +		return ret;
> +	if (!pcibios_ecam_in_range(res->start, res->end))
> +		return 0;
> +
> +	if (!was_linked) {
> +		release_resource(res);
> +		return -EAGAIN;
> +	}
> +
> +	/*
> +	 * This was a reallocation of an already linked resource.  Do not
> +	 * leave it unlinked: pci_reassign_resource() only restores flags
> +	 * when assignment fails, so put the old range and parent back.
> +	 */
> +	if (!saved.child) {
> +		if (res->parent)
> +			release_resource(res);
> +		res->parent =3D NULL;
> +		res->sibling =3D NULL;
> +	}
> +	res->start =3D saved.start;
> +	res->end =3D saved.end;
> +	res->flags =3D saved.flags;
> +	if (!saved.child && request_resource(saved.parent, res))
> +		pr_warn("PCI: failed to restore resource %pR\n", res);

[Severity: Low]
This file already defines pr_fmt(fmt) as "PCI: " fmt, so this pr_warn()
will print a doubled "PCI: PCI: " prefix.

> +
> +	return -EBUSY;
> +}

[ ... ]

> +restart:
> +	if (retries++ > 8)
> +		return -EBUSY;

[Severity: Low]
Can pcibios_ecam_in_range(res->start, res->end) in pcibios_alloc_one()
ever return true?

pcibios_alloc_resource() holds pci_mmcfg_lock across the entire
pcibios_alloc_resource_locked() call, and pci_mmconfig_insert() and
pci_mmconfig_delete() also hold pci_mmcfg_lock when modifying
pci_mmcfg_list.  Because every subrange passed to allocate_resource() is
already disjoint from pci_mmcfg_list, the post-allocation check, the
rollback path, and the -EAGAIN retry loop are unreachable, and the
comment above pcibios_alloc_one() contradicts pcibios_alloc_resource().

If that rollback path were ever reached, it would also be unsafe: when
saved.child is non-NULL it modifies res->start, res->end, and res->flags
on a linked resource without write_lock(&resource_lock), and when
saved.child is NULL it drops resource_lock between release_resource()
and request_resource(), leaving a window for another allocator to claim
the old range.  Dropping pcibios_alloc_one() and the restart loop to
call allocate_resource() directly would remove both.

[ ... ]

> +static bool pcibios_bar_overlaps(const struct resource *ecam)
> +{
> +	struct pci_dev *dev =3D NULL;
> +	int i, last =3D PCI_ROM_RESOURCE;
> +
> +#ifdef CONFIG_PCI_IOV
> +	last =3D PCI_IOV_RESOURCE_END;
> +#endif
> +
> +	for_each_pci_dev(dev) {
> +		for (i =3D 0; i <=3D last; i++) {
> +			const struct resource *res =3D &dev->resource[i];
> +
> +			if (!(res->flags & IORESOURCE_MEM) ||
> +			    res->end < res->start)
> +				continue;
> +			/*
> +			 * A BAR that is already in the resource tree is
> +			 * committed even if PCI core has not cleared
> +			 * IORESOURCE_UNSET yet.
> +			 */
> +			if ((res->flags & IORESOURCE_UNSET) && !res->parent)
> +				continue;

[Severity: High]
Can pcibios_bar_overlaps() falsely reject a valid ECAM aperture on an
unassigned BAR whose start is 0?

When firmware leaves a BAR unprogrammed, __pci_read_base() initializes
res to [0, size - 1] with res->parent =3D=3D NULL and without setting
IORESOURCE_UNSET (and sriov_init() scales unprogrammed VF BARs the same
way).  On a multi-root system, acpi_pci_root_add() adds devices under
root bridge 0 at subsys_initcall time before pcibios_assign_resources()
assigns them at fs_initcall time.

If any device has an unassigned BAR or SR-IOV VF BAR array of 4GB or
more, its [0, size - 1] range overlaps a 32-bit ECAM window when a
subsequent root bridge calls setup_mcfg_map() -> pci_mmconfig_insert().
That causes pci_mmconfig_insert() to reject ECAM with -EBUSY; on any
non-zero PCI segment, check_segment() turns that into -EIO and aborts
acpi_pci_root_create(), leaving the entire host bridge unusable.

Skipping unlinked resources when !res->parent && (!res->start ||
(res->flags & (IORESOURCE_UNSET | IORESOURCE_DISABLED))) would avoid
matching unassigned start-0 BARs.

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
Can pcibios_bar_overlaps() race with concurrent BAR release and restore
paths to allow an active BAR to overlap a newly inserted ECAM region?

acpi_pci_root_add() calls pci_acpi_scan_root() -> pci_mmconfig_insert()
before acquiring pci_lock_rescan_remove(), so pcibios_bar_overlaps()
reads dev->resource[] under only pci_mmcfg_lock without resource_lock or
pci_rescan_remove_lock.  During concurrent host-bridge hot-add and BAR
resizing:

CPU0                                CPU1
acpi_pci_root_add()                 pci_do_resource_release_and_resize()
  pci_acpi_scan_root()                pci_release_resource(res)
    pci_mmconfig_insert()               /* parent=3DNULL, IORESOURCE_UNSET =
*/
      mutex_lock(&pci_mmcfg_lock)     pci_assign_unassigned_bus_resources()
      pcibios_bar_overlaps()            pcibios_alloc_resource()
        /* skips released BAR */          mutex_lock(&pci_mmcfg_lock)
      insert_resource_conflict()            /* blocks */
        /* reparents bridge win */
      list_add_sorted(cfg)
      mutex_unlock(&pci_mmcfg_lock)
                                          /* realloc fails, unlocks */
                                      pci_dev_res_restore()
                                      pci_claim_resource()
                                        <-- BAR overlaps active ECAM

Because insert_resource_conflict() reparents any contained bridge window
underneath cfg->res, CPU1's pci_claim_resource() only checks siblings
inside that bridge window and succeeds without holding pci_mmcfg_lock,
committing a BAR that overlaps ECAM and corrupting config space.

The unlocked reads in pcibios_bar_overlaps() also data-race with
non-atomic updates in pci_release_resource() and pci_revert_fw_address(),
which can expose transient states or torn 64-bit bounds on 32-bit PAE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207100335.1563=
974-1-hsyysy@163.com?part=3D3
