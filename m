Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708504;
	b=V1cZtPOKmDPyn2zSfeo0kQX1/XahDJxhZzMNopDRdTJXEyFtcj1cy0qyiAJnGXLwM5pg
	 lOKvTOx+IHt53/rcxPAOkOwYrt/GsY6GpjKZBmQaFdbUDF11xJFasw118lBsTFT0RPPqJ
	 BM27WD8bu/Qeq1fCGsLcABYREu1zWMSetavwaqnhBXgz/l0hHRkvBTFInTkB8pTGEf1bZ
	 6DJ6Fp89pTTcx1nVBrO3FPwKcfomExD4KMFwauhzL4VLGXaENo341jzkPPMM5ZkcPRdYT
	 kD5n04pSFZRt6j5LGjyEadvIA5dgWvvUT1StZ8rJtAtfBujNX7Cu1/mMix7NuyWuhwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708504;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OlYdIb2NsFfl9W5Uw4yVaNc5JygEx0pp6ERfXBZYgK0=;
	b=B6bt3xdJQvORIHxMgK2gy2gkr7TNZCpDQ+NE4RbtGmIbWACrHPybc+68LAjgMHFTp15G
	 P8ugnY8cQKCp5UqV81HAXx/0V7cilJysljYpMF0FV0ba1iUc11lOLi/wYjsdakYjW173P
	 p1WDxocfwLh9irmfLIhTLLnXMSGYFShrihztZRHr7iYKVSCV0eoShnvk2OhvnJDD+VDpr
	 D+bEoIROwJ3gw3H7CJKNbduO2FJuHCC3PbgxZcbYGgLS3hhaHoL1e0Xj2mpiQvvXEW2cY
	 nhEQ2VUkMUBKF2EK9UFRzbXFI//kyw5hgg7jknDqViZufipZIrgpW/SzX0OKYFpViwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqkOzAyI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0543D606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 05:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqkOzAyI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 235DF1F0092B;
	Tue,  8 Dec 2026 05:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708503;
	bh=OlYdIb2NsFfl9W5Uw4yVaNc5JygEx0pp6ERfXBZYgK0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SqkOzAyIY8Z4aW9RzoJkHWzXF7Sfq6tLvDTieh5FgKTLHA7dWYw7OOR6sqtTX+HOo
	 tmbUmtpIpvUGKoDUDNTmhUG+GqeP1L6TSkJFcFQbiNuR0RtoaFyMp8fYa1EcCzjftb
	 pIsamgWSdC7Jlj1stMHBm0q+r31f+grGMJF6d1FZz9VuyAp55Sn+nA/7pkUOAx5+eP
	 nu+qaRrys1b+P+YB3Au1xi4/HZuwJ7KxVZFZeZxKWetzuYBAiAJPmRcGygT1oOa8Db
	 4DwwO2RGwERCEB7BLszQFtNW9qiwrFBjvzRU47wfJcSMsw986cmdetzUsBXsi/kK+6
	 9hF67keSGa5ZQ==
Message-ID: <sashiko-outbox-255817@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 12/13] PCI/ACPI: Fix host bridge removal lifetime and
 ECAM teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Siyuan" <hsyysy@163.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261208035128.2801816-2-hsyysy@163.com>
References: <20261208035054.2801415-1-hsyysy@163.com>
 <20261208035128.2801816-1-hsyysy@163.com>
 <20261208035128.2801816-2-hsyysy@163.com>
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
Date: Tue, 08 Dec 2026 05:41:42 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] PCI: al: use-after-free reading cfg->priv before cfg->invalid
  check
- [Medium] s390/pci: leak zbus->resources on pci_create_root_bus()
  failure
- [Medium] resource: wraparound in resource_merge_adjacent() can corrupt
  resource tree
- [Medium] PCI: per-page pci_remap_iospace() demotes huge maps and
  amplifies flushes
- [Low] PCI/ACPI: missing Fixes trailer for host bridge removal
  regression
- [Low] PCI: missing lock context annotations on
  pci_config_access_lock/unlock()
--

commit 352c6bc453f1dc9e4abe78b7ce0ccfffae5233e9
Author: Yang Siyuan <hsyysy@163.com>

> PCI/ACPI: Fix host bridge removal lifetime and ECAM teardown
>
> acpi_pci_root_remove() calls pci_remove_root_bus(), which only does
> device_del() and does not drop the initial reference from
> pci_create_root_bus().  The host bridge release callback therefore never
> runs, leaving the bridge and its windows around, and ECAM teardown is not
> called.  Re-adding the same bus with a different _CBA address or the same
> range then hits the stale state.
>
> Drop the reference after removing the bus, but do not rely on the
> release callback for correctness:
>
>   - The bridge window list contains &root->secondary.  If an old bus
>     user still holds a reference, the callback can run after root is
>     freed.  Give the bus range entry its own storage.
>
>   - Detach the windows synchronously but keep their storage until the
>     release callback.  Otherwise a re-add using the same range would nest
>     its window under the stale one and have no space left for BARs.
>     Unmap I/O space here as well, so a same-range re-add cannot remap a
>     virtual address whose page tables are still present.
>
>   - Keep the initial host bridge reference when bus device registration
>     fails, and move windows that pci_register_host_bridge() took off
>     bridge->windows back before returning.  pci_create_root_bus() can
>     then hand the windows to its caller instead of touching a freed
>     bridge or losing the I/O mapping.
>
>   - Tear down ECAM synchronously with a new acpi_pci_root_ops.remove_info
>     callback.  x86 unregisters _CBA; generic ACPI and LoongArch call
>     pci_ecam_remove_resource().  It sets cfg->invalid under
>     pci_config_access_lock() so new accesses fail and in-flight accesses
>     finish, calls the ECAM ops' optional remove callback, then detaches
>     cfg->res from iomem_resource.  cfg and its mapping stay alive until
>     the release callback because they are the root and child bus sysdata;
>     old bus references can outlive pci_remove_root_bus().
>
>   - arm64/RISC-V/LoongArch raw_pci_read/write() now get the bus with
>     pci_get_bus() and hold that reference until the access completes.
>     They also take the config lock, so an old bus or async AER recovery
>     cannot reach a new device at a reused ECAM address.
>
>   - Keep an explicit parent bus reference on SR-IOV virtual buses and
>     leave child->bridge NULL.  This keeps the parent chain (and thus the
>     host bridge and ECAM cfg) alive for old VF buses, without making
>     ACPI hotplug treat the virtual bus as the physical bridge's bus.
>     Also move the PF reference held by a VF from pci_iov_remove_virtfn()
>     to pci_iov_release(), which runs from the VF's final release, so an
>     AER work item still holding the VF cannot see a freed PF through
>     pci_upstream_bridge().  This keeps the put under CONFIG_PCI_IOV.
>
>   - MCFG quirks whose map_bus bypasses pci_ecam_map_bus() (X-Gene, AL,
>     HiSilicon, Thunder PEM, Loongson, Tegra194) check cfg->invalid
>     themselves.  X-Gene and AL implement the new ECAM remove callback to
>     release their devm CSR/DBI regions before a same-range re-add.
>
>   - Unmap I/O space in __acpi_pci_root_release_info() too.  The bus
>     range entry allocation can fail after the _CRS I/O mapping was
>     established, and that failure path does not go through
>     acpi_pci_root_remove_windows().  Also unmap an I/O window before
>     discarding it after an insert_resource_conflict() failure and before
>     dropping entries without IORESOURCE_WINDOW.  ACPI uses
>     logic_pio_trans_cpuaddr_size() to check, in one RCU lookup, that the
>     entire requested range fits the logical-PIO range registered for the
>     same fwnode before mapping.  This cannot match another host bridge's
>     overlapping registration.
>     pci_remap_iospace() rejects unaligned ranges and maps page by page so
>     a failure rollback only covers pages established by this call.
>
>   - Add resource_merge_adjacent() to check adjacency, parent and children
>     under resource_lock, then remove the first window and extend the
>     second.  This preserves coalescing for inserted ACPI windows without
>     racing request_mem_region().  Cleanup only calls remove_resource()
>     when the merged window still has a parent.
>
>   - In the generic ACPI and LoongArch release callbacks, run
>     pci_ecam_remove_resource() if remove_info() was never reached (root
>     creation failed).  This runs the quirk remove callback and releases
>     X-Gene/Graviton CSR/DBI regions, and HiSilicon and Thunder PEM
>     register mappings, before freeing cfg.  Thunder PEM also releases
>     the legacy-firmware range reservations it created, including on the
>     thunder_pem_init() failure path.
>
>   - Use remove_resource() instead of release_resource() when tearing
>     down host bridge windows and when pci_ecam_free() releases ECAM.
>     IOAPIC _CRS resources, another host bridge's windows, and other
>     resources nested under the removed node are reparented instead of
>     left with a dangling parent.
>
>   - Remove the LoongArch caller's extra kfree() after
>     acpi_pci_root_create() failure.  __acpi_pci_root_release_info()
>     already calls release_info(), which frees info and root_ops.
>
> Then drop the host bridge reference with pci_free_host_bridge() so the
> release callback unmaps and frees the remaining objects.
>
> Signed-off-by: Yang Siyuan <hsyysy@163.com>

[Severity: Low]
This fixes a regression introduced when pci_remove_root_bus() was switched
from device_unregister() to device_del().  Should this include:

  Fixes: 9885440b16b8 ("PCI: Fix pci_host_bridge struct device release/free=
 handling")

[ ... ]

> diff --git a/drivers/pci/access.c b/drivers/pci/access.c
> index b123da16b63ba..9534b507138bf 100644
> --- a/drivers/pci/access.c
> +++ b/drivers/pci/access.c
> @@ -32,6 +32,19 @@ DEFINE_RAW_SPINLOCK(pci_lock);
>  # define pci_unlock_config(f)	raw_spin_unlock_irqrestore(&pci_lock, f)
>  #endif
> =20
> +unsigned long pci_config_access_lock(void)
> +{
> +	unsigned long flags =3D 0;
> +
> +	pci_lock_config(flags);
> +	return flags;
> +}
> +
> +void pci_config_access_unlock(unsigned long flags)
> +{
> +	pci_unlock_config(flags);
> +}
> +

[Severity: Low]
Will pci_config_access_lock() and pci_config_access_unlock() trigger context
imbalance warnings under Clang context analysis
(CONFIG_WARN_CONTEXT_ANALYSIS_ALL) and Sparse on architectures without
CONFIG_PCI_LOCKLESS_CONFIG?

They acquire and release pci_lock across function boundaries without matchi=
ng
__acquires(&pci_lock) and __releases(&pci_lock) annotations, unlike
pci_wait_cfg() in this same file.

> diff --git a/drivers/pci/controller/dwc/pcie-al.c b/drivers/pci/controlle=
r/dwc/pcie-al.c
> index 718c47d53848a..882e10ce1a9b2 100644
> --- a/drivers/pci/controller/dwc/pcie-al.c
> +++ b/drivers/pci/controller/dwc/pcie-al.c

[ ... ]

> @@ -26,6 +28,9 @@ static void __iomem *al_pcie_map_bus(struct pci_bus *bu=
s, unsigned int devfn,
>  	struct al_pcie_acpi *pcie =3D cfg->priv;
>  	void __iomem *dbi_base =3D pcie->dbi_base;
> =20
> +	if (cfg->invalid)
> +		return NULL;
> +

[Severity: High]
Can al_pcie_map_bus() hit a use-after-free on pcie->dbi_base before checking
cfg->invalid?

al_pcie_init() allocates struct al_pcie_acpi with devm_kzalloc_obj() on
cfg->parent (&adev->dev).  During ACPI root bridge hot-removal,
acpi_device_del() -> device_del() runs devres_release_all() and frees
cfg->priv even while a lingering pci_bus reference keeps cfg alive as
bus->sysdata.  A subsequent config access on that bus reads pcie->dbi_base
before the cfg->invalid check returns NULL.

Moving the cfg->invalid check above the dereference of cfg->priv avoids
touching freed memory.

[ ... ]

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 7c6f2aba81443..0a40d4a719d81 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -4145,7 +4145,12 @@ unsigned long __weak pci_address_to_pio(phys_addr_=
t address)
>  int pci_remap_iospace(const struct resource *res, phys_addr_t phys_addr)
>  {
>  #if defined(PCI_IOBASE)
> +	resource_size_t size =3D resource_size(res);
>  	unsigned long vaddr =3D (unsigned long)PCI_IOBASE + res->start;
> +	unsigned long addr, end =3D vaddr + size;
> +	phys_addr_t paddr =3D phys_addr;
> +	pgprot_t prot =3D pgprot_device(PAGE_KERNEL);
> +	int ret =3D 0;
> =20
>  	if (!(res->flags & IORESOURCE_IO))
>  		return -EINVAL;
> @@ -4153,8 +4158,28 @@ int pci_remap_iospace(const struct resource *res, =
phys_addr_t phys_addr)
>  	if (res->end > IO_SPACE_LIMIT)
>  		return -EINVAL;
> =20
> -	return vmap_page_range(vaddr, vaddr + resource_size(res), phys_addr,
> -			       pgprot_device(PAGE_KERNEL));
> +	/*
> +	 * vmap_page_range() requires page-aligned bounds.  Reject other
> +	 * ranges up front: unmapping a non-page-aligned failure range can
> +	 * otherwise walk past its end.
> +	 */
> +	if (!IS_ALIGNED(vaddr, PAGE_SIZE) || !IS_ALIGNED(size, PAGE_SIZE))
> +		return -EINVAL;
> +
> +	/*
> +	 * Map page by page so a failure rollback is limited to the pages
> +	 * established by this call, not an adjacent mapping that may
> +	 * already exist in the requested range.
> +	 */
> +	for (addr =3D vaddr; addr < end; addr +=3D PAGE_SIZE, paddr +=3D PAGE_S=
IZE) {
> +		ret =3D vmap_page_range(addr, addr + PAGE_SIZE, paddr, prot);
> +		if (ret)
> +			break;
> +	}
> +	if (ret && addr > vaddr)
> +		vunmap_range(vaddr, addr);
> +
> +	return ret;

[Severity: Medium]
Does mapping page by page in pci_remap_iospace() demote huge/contiguous I/O
mappings and amplify cache flushes?

Calling vmap_page_range() with a PAGE_SIZE span prevents 2MB huge PMD
mappings (vmap_try_huge_pmd() requires PMD_SIZE) and 64KB CONT_PTE mappings
on arm64 (arch_vmap_pte_range_map_size() requires CONT_PTE_SIZE), forcing
4KB PTEs and extra PTE page tables for aligned I/O windows on arm64 and
riscv64.  It also calls flush_cache_vmap() on every page, which on xtensa
turns one broadcast flush_cache_all() IPI into size / PAGE_SIZE full cache
flushes (and similarly repeats r4k_blast_dcache() per page on aliasing MIPS
R4k).

Because vmap_pte_range() already BUG()s if any PTE in [vaddr, end) is
populated, a single vmap_page_range(vaddr, end, phys_addr, prot) with
vunmap_range(vaddr, end) on error cannot disturb adjacent mappings outside
the range once vaddr and size are verified page-aligned.

> diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
> index 89a7c52ac3e5b..1255b20ff9b23 100644
> --- a/drivers/pci/probe.c
> +++ b/drivers/pci/probe.c

[ ... ]

> @@ -3262,6 +3282,12 @@ struct pci_bus *pci_create_root_bus(struct device =
*parent, int bus,
>  	return bridge->bus;
> =20
>  err_out:
> +	/*
> +	 * If pci_register_host_bridge() failed before moving the windows
> +	 * back, return them to the caller.  The caller can then unmap and
> +	 * free them together with the rest of its resources.
> +	 */
> +	list_splice_tail_init(&bridge->windows, resources);
>  	put_device(&bridge->dev);
>  	return NULL;
>  }

[Severity: Medium]
Does splicing bridge->windows back to resources on error leak
zbus->resources on s390?

Previously, put_device(&bridge->dev) freed bridge->windows via
pci_release_host_bridge_dev() when pci_register_host_bridge() failed.  In
arch/s390/pci/pci_bus.c, zpci_bus_create_pci_bus() leaves zbus->bus NULL
when pci_create_root_bus() fails, and zpci_bus_release() only calls
pci_free_resource_list(&zbus->resources) inside if (zbus->bus), so the
resource_entry spliced back here is leaked when zbus is freed.

[ ... ]

> diff --git a/kernel/resource.c b/kernel/resource.c
> index 3c987791ca31c..752029fa8e502 100644
> --- a/kernel/resource.c
> +++ b/kernel/resource.c
> @@ -1085,6 +1085,41 @@ int remove_resource(struct resource *old)
>  }
>  EXPORT_SYMBOL_GPL(remove_resource);
> =20
> +/**
> + * resource_merge_adjacent - merge two adjacent resources
> + * @res: resource to merge into @next
> + * @next: adjacent resource following @res
> + *
> + * If @res and @next are adjacent, have the same parent, and @res has no
> + * children, remove @res and extend @next down to @res->start.  The check
> + * and update are done under resource_lock so a concurrent request cannot
> + * add a child to @res in between.
> + *
> + * Return: true if merged, false otherwise.
> + */
> +bool resource_merge_adjacent(struct resource *res, struct resource *next)
> +{
> +	bool merged =3D false;
> +
> +	write_lock(&resource_lock);
> +	if (res->end + 1 =3D=3D next->start && res->parent =3D=3D next->parent =
&&
> +	    !res->child) {
> +		if (res->parent) {
> +			if (__release_resource(res, true))
> +				goto out;
> +		}
> +		next->start =3D res->start;
> +		res->flags =3D 0;
> +		res->start =3D 0;
> +		res->end =3D 0;
> +		merged =3D true;
> +	}
> +out:
> +	write_unlock(&resource_lock);
> +	return merged;
> +}
> +EXPORT_SYMBOL_GPL(resource_merge_adjacent);

[Severity: Medium]
Can res->end + 1 wrap around to 0 in resource_merge_adjacent() and corrupt
the resource tree?

iomem_resource spans [0, (resource_size_t)-1], so two consecutive unsorted
windows with matching flags and offset where the first ends at
(resource_size_t)-1 and the second starts at 0 satisfy res->end + 1 =3D=3D
next->start.  Removing res and setting next->start =3D res->start then leav=
es
an inverted resource (next->start > next->end) in the live resource tree
and bridge->windows.

Checking res->start <=3D res->end && next->start <=3D next->end && res->end=
 <
next->start (and res->sibling =3D=3D next when res->parent is non-NULL) wou=
ld
prevent the wraparound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208035054.2801=
415-1-hsyysy@163.com?part=3D12
