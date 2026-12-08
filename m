Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708637;
	b=dURP0D4H56j2extFMPjeVs3J2byxqclJ4OhllLk0gwaaa3MmnMcVntslPCcH+FQcgHRQ
	 ETqPDTSpRlU4GpQZgY4KgqZJTyb0Sg2z4lyDn5Fx8R8A2lT//hy+/zkwNfFlYkxehqroW
	 DWmmqdbucXZvJfLCAnp+9UUu82GSdqA7+jiZUXDo964/XbYHCfQKQMb1vxpbYxKT5zbO+
	 1WPB5dRyOJQERJNYEJOIouNv+w08duAfHojBOEFBTwLJya5pZrnshfT6wwn1aHxlBylMw
	 97By7wDOKQyqM8DcL3xuMCk21IRebJ7g1WK92cCdk2L6+iakEb/hBOKPrhYsCffRRhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708637;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7RYGPFyofu++eVe1a5fIB2Qf+KXuPX2kLew6iwVhLnE=;
	b=VyunO6eoXH6MVMTOiUDxyNRWxGWaKVxpjab1vWw8v8ZMpf8BhRllYb1drlC16TUyhn1A
	 801+akitsyOdnuCIZ7OXqazQpixRtTZIWeJCbZWWV/lA9ehcKeo71eXsEpZ9tAMObXAty
	 ET4GxvbSdzQW4QDBdtTP0yR5wUIABYNqACQiSOisjg95npg6DQP10FOp0j//UGJwN98Pw
	 RqcXAWtt/UUIpumqupUXU+8AVskPBw5qaRQDKS2U9QhWP3w94DIjXz3xaavR+lfNDAb7h
	 VC+4H81qrtKkjNXAeOG4YXVjdEewwvN2F9YFl3fHK/JJd478UaT7XGoQDEkGFuj1awA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrGkpLYa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A76606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 05:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrGkpLYa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A061C1F00936;
	Tue,  8 Dec 2026 05:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708636;
	bh=7RYGPFyofu++eVe1a5fIB2Qf+KXuPX2kLew6iwVhLnE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=PrGkpLYa2A/UJMivtbxIs9CQfspJxn9A7CyHNRtXDiEMWWRLm6ZjKWX2GwKP4g+rY
	 lx5sJVgu3UcOlPKY/1nmwbqCViF51F6FWexpjRMrCjzXt7pjJVC/rxtDiPVOwC/lmZ
	 mnfLWJyjGp6R3wVQsICmDuiPFkoso7mcX1gbo92qX56M8NT6n3lU92FI76vl6ksAed
	 MIuPZ7IVzmJX9oa/OWwqB3etHJ2Wr/ASzu7es5Qg1zMrgzNP4bb/+OF+AJ3xl/buSs
	 JKY+jo4lrIXar622MDFsM3NmXNj3mCh/Pbf9gjdLkhyzrV8OJEPo4CEIjOGjDMoQEh
	 KDudTbL++lzwQ==
Message-ID: <sashiko-outbox-255819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/13] x86/PCI: Avoid ECAM when allocating MMIO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Siyuan" <hsyysy@163.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261208035054.2801415-6-hsyysy@163.com>
References: <20261208035054.2801415-1-hsyysy@163.com>
 <20261208035054.2801415-6-hsyysy@163.com>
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
Date: Tue, 08 Dec 2026 05:43:56 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] x86/PCI: premature ECAM insertion in pci_mmconfig_insert()
  races with release
- [Medium] x86/PCI: unsynchronized PCI resource reads in
  pcibios_bar_overlaps()
- [Medium] PCI: assign_fixed_resource_on_bus() bypasses
  pcibios_request_resource()
- [Medium] x86/PCI: lockless cfg->res.parent race in
  pci_mmconfig_insert()
- [Medium] x86/PCI: pcibios_request_resource() skips ECAM check for
  bridge windows
- [Low] x86/PCI: redundant E820 rescans and sub-size allocate_resource()
  calls
--

commit 62846fd4eeebfd612de8fe51d5df93e71e595cc8
Author: Yang Siyuan <hsyysy@163.com>

x86/PCI: Avoid ECAM when allocating MMIO

This commit implements pcibios_alloc_resource() and
pcibios_request_resource() on x86 to avoid placing PCI MMIO allocations
and BAR claims inside ECAM apertures, and rejects hot-added ECAM regions
that overlap existing BARs or bridge windows.

> diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-share=
d.c
> index 6c635c6b96256..0f797345b01e3 100644
> --- a/arch/x86/pci/mmconfig-shared.c
> +++ b/arch/x86/pci/mmconfig-shared.c

[ ... ]

> @@ -800,6 +822,243 @@ static int __init pci_mmcfg_late_insert_resources(v=
oid)
>   */
>  late_initcall(pci_mmcfg_late_insert_resources);

[ ... ]

> +int pcibios_request_resource(int resno, struct resource *root,
> +			     struct resource *res, struct resource **conflict)
> +{
> +	guard(mutex)(&pci_mmcfg_lock);
> +
> +	/*
> +	 * A bridge window may legitimately contain ECAM.  It still takes
> +	 * the lock so registration cannot run between its overlap scan and
> +	 * insertion, but only device BARs are rejected by the ECAM range
> +	 * check.
> +	 */
> +	if (resno < PCI_BRIDGE_RESOURCES && (res->flags & IORESOURCE_MEM) &&
> +	    pcibios_ecam_in_range(res->start, res->end)) {
> +		*conflict =3D NULL;
> +		return -EBUSY;
> +	}
> +
> +	*conflict =3D request_resource_conflict(root, res);

[Severity: Medium]
Should bridge windows only bypass the ECAM check when they actually
contain the ECAM region, rather than skipping it for all bridge windows?

request_resource_conflict() only checks root's range and its direct
children, so it misses an ECAM region that is not yet linked into
iomem_resource (as during subsys_initcall pcibios_resource_survey() before
late_initcall pci_mmcfg_late_insert_resources()) or that encloses root.

If firmware pre-programs a downstream bridge window inside or partially
overlapping ECAM, pcibios_allocate_bridge_resources() claims it instead of
invalidating it for reallocation.  Downstream device BARs behind that
bridge are then rejected by the BAR check and left unassigned.

> +	return *conflict ? -EBUSY : 0;
> +}

[Severity: Medium]
Can assign_fixed_resource_on_bus() bypass pcibios_request_resource() for
an IORESOURCE_PCI_FIXED MMIO BAR that overlaps ECAM?

When pcibios_allocate_dev_resources() fails pci_claim_resource() on a
fixed BAR overlapping ECAM, it preserves r->start and r->end with
r->parent NULL.  At fs_initcall, before ECAM is linked into
iomem_resource, pdev_assign_fixed_resources() claims it directly:

drivers/pci/setup-bus.c:assign_fixed_resource_on_bus() {
	...
		if ((r->flags & mask) =3D=3D (parent_r->flags & mask) &&
		    resource_contains(parent_r, r))
			request_resource(parent_r, r);
	...
}

That claims the ECAM-overlapping BAR into iomem_resource without running
pcibios_ecam_in_range() or taking pci_mmcfg_lock, undoing the earlier
rejection and racing with pci_mmconfig_insert() during hotplug.

[ ... ]

> +	if (pci_use_e820) {
> +		for (i =3D 0; i < e820_table->nr_entries; i++) {
> +			struct e820_entry *entry =3D &e820_table->entries[i];

[ ... ]

> +		/* Try the space before this reservation first */
> +		if (hit_start > start) {
> +			ret =3D allocate_resource(root, res, size, start,
> +						min_t(u64, hit_start - 1, max),
> +						align, alignf, alignf_data);
> +			if (!ret)
> +				return 0;
> +		}

[Severity: Low]
Is there unnecessary work here when pci_use_e820 is enabled and [min, max]
overlaps ECAM with a fragmented E820 map?

First, pcibios_alloc_resource_locked() calls allocate_resource() for every
gap with hit_start > start even when hit_start - start < size cannot fit
the request.  Each futile call takes write_lock(&resource_lock) and walks
root's children and e820_table in __find_resource_space().

Second, pcibios_next_reserved() rescans the sorted e820_table from index 0
on every iteration without stopping on the first match or when s > max.

Checking hit_start - start >=3D size before calling allocate_resource() and
breaking early on e820_table would avoid the redundant scans and lock
acquisitions.

[ ... ]

> +static bool pcibios_bar_valid(const struct resource *res)
> +{
> +	if (!(res->flags & IORESOURCE_MEM) || res->end < res->start)
> +		return false;
> +
> +	/*
> +	 * An unlinked window can be a sizing placeholder whose start field
> +	 * is an alignment, not an address.  reassign_resources_sorted() can
> +	 * set the same flag on a linked window that still has a real
> +	 * address, so only reject the unlinked case.
> +	 */
> +	if (!res->parent && (res->flags & IORESOURCE_STARTALIGN))
> +		return false;
> +
> +	if (!res->start)
> +		return false;
> +
> +	/*
> +	 * An unlinked fixed BAR can remain active after pci_claim_resource()
> +	 * failed; keep it even though it has IORESOURCE_UNSET set.  Other
> +	 * unlinked resources are either unprogrammed or not in use yet.
> +	 */
> +	if (!res->parent && !(res->flags & IORESOURCE_PCI_FIXED) &&
> +	    (res->flags & (IORESOURCE_UNSET | IORESOURCE_DISABLED)))
> +		return false;
> +
> +	return true;
> +}
> +
> +/*
> + * Check whether any valid BAR or downstream bridge window overlaps the
> + * new aperture.  This catches both a resource inside ECAM and ECAM insi=
de
> + * a larger resource; the latter would otherwise be nested below it by
> + * insert_resource_conflict().
> + */
> +static bool pcibios_bar_overlaps(const struct resource *ecam)
> +{
> +	struct pci_dev *dev =3D NULL;
> +	int i;
> +
> +	for_each_pci_dev(dev) {
> +		for (i =3D 0; i <=3D PCI_BRIDGE_RESOURCE_END; i++) {
> +			const struct resource *res =3D pci_resource_n(dev, i);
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
Can pcibios_bar_overlaps() race with concurrent PCI resource updates on
other buses?

acpi_pci_root_add() calls pci_acpi_scan_root() -> pci_mmconfig_insert()
before acquiring pci_lock_rescan_remove().  pcibios_bar_valid() and
resource_overlaps() therefore read res->flags, start, end, and parent
without holding pci_rescan_remove_lock or resource_lock.

Meanwhile, PCIe hotplug or sysfs rescan on another bus mutates those
fields outside pci_mmcfg_lock:

CPU0                              CPU1
acpi_pci_root_add()               pci_revert_fw_address()
  ...                               resource_set_range(res, fw_addr, sz)
  pci_mmconfig_insert()             res->flags &=3D ~IORESOURCE_UNSET
    mutex_lock(&pci_mmcfg_lock)     pcibios_request_resource()
    pcibios_bar_overlaps()            mutex_lock(&pci_mmcfg_lock) (blocks)
      pcibios_bar_valid(res)  <-- sees uncommitted fw_addr as valid

The same race occurs with pbus_size_mem(), which writes an alignment
placeholder into b_res and clears IORESOURCE_DISABLED before setting
IORESOURCE_STARTALIGN, and with pci_release_resource() updating resource
fields in separate non-atomic stores (allowing torn 64-bit reads on PAE).

As a result, pcibios_bar_overlaps() can falsely reject a valid hot-added
ECAM aperture on transient state or miss a real overlap.

[ ... ]

> @@ -844,9 +1103,12 @@ int pci_mmconfig_insert(struct device *dev, u16 seg=
, u8 start, u8 end,
>  	} else if (!pci_mmcfg_reserved(dev, cfg, 0)) {
>  		dev_warn(dev, FW_BUG "ECAM %pR isn't reserved\n",
>  			 &cfg->res);
> +	} else if (pcibios_bar_overlaps(&cfg->res)) {
> +		dev_warn(dev, "ECAM %pR overlaps an assigned BAR or bridge window; not=
 using ECAM\n",
> +			 &cfg->res);
>  	} else {
>  		/* Insert resource if it's not in boot stage */
> -		if (pci_mmcfg_running_state)
> +		if (pci_mmcfg_running_state && !cfg->res.parent)
>  			tmp =3D insert_resource_conflict(&iomem_resource,
>  						       &cfg->res);

[Severity: Medium]
Can calling pci_mmcfg_reserved() before pcibios_bar_overlaps() let
release_child_resources() clobber cfg->res before the overlap check?

When ECAM is not in ACPI motherboard resources but is_efi_mmio(&cfg->res)
is true, pci_mmcfg_reserved() immediately inserts cfg->res into
iomem_resource.  If an existing downstream bridge window b_win contains
cfg->res, __insert_resource() nests cfg->res beneath b_win:

CPU0                              CPU1
pci_mmconfig_insert()
  pci_mmcfg_reserved()
    insert_resource_conflict()
      cfg->res.parent =3D b_win
                                  pci_bridge_release_resources(bus, b_win)
                                    release_child_resources(b_win)
                                      cfg->res.parent =3D NULL
                                      cfg->res.start =3D 0
                                      cfg->res.end =3D size - 1
  pcibios_bar_overlaps(&cfg->res)  <-- scans [0, size - 1], misses overlap
  insert_resource_conflict()       <-- inserts corrupted [0, size - 1]

Even without a concurrent release_child_resources(), inserting cfg->res
with IORESOURCE_BUSY before pcibios_bar_overlaps() transiently reparents
contained BARs and causes spurious -EBUSY errors before rejection.
Checking pcibios_bar_overlaps() before pci_mmcfg_reserved() avoids both.

[ ... ]

> @@ -865,8 +1127,13 @@ int pci_mmconfig_insert(struct device *dev, u16 seg=
, u8 start, u8 end,
>  	}
> =20
>  	if (cfg) {
> +		/*
> +		 * remove_resource() reparents any children back to cfg's
> +		 * parent, unlike release_resource() which would leave them
> +		 * pointing at freed cfg.
> +		 */
>  		if (cfg->res.parent)
> -			release_resource(&cfg->res);
> +			remove_resource(&cfg->res);
>  		kfree(cfg);
>  	}

[Severity: Medium]
Can this unlocked cfg->res.parent check race with release_child_resources()
and cause a NULL pointer dereference in __release_resource()?

Because pci_mmconfig_insert() does not hold pci_rescan_remove_lock or
resource_lock here, a concurrent PCIe hotplug or sysfs bus rescan on an
enclosing bridge window b_win can detach cfg->res after the parent check:

CPU0                              CPU1
pci_mmconfig_insert()
  if (cfg->res.parent)  (b_win)
                                  pci_bridge_release_resources(bus, b_win)
                                    release_child_resources(b_win)
                                      cfg->res.parent =3D NULL
  remove_resource(&cfg->res)
    __release_resource()
      p =3D &old->parent->child;  <-- NULL pointer dereference

__release_resource() dereferences old->parent->child unconditionally
without checking old->parent for NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208035054.2801=
415-1-hsyysy@163.com?part=3D5
