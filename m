Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639134;
	b=rjSCDXhKGArYMv2tjHo5SBmEJsxmxB+tPzQI8Ukr4wnbYGIsVZnKKOfcoSbVYklIqaDV
	 ERZUtPJtdykR8vH9NfydrwIcXncss3Q/6YZ3fkmRaVF3MAPNl+xqHJgJn7MIo55rjXUb0
	 6G4JZHxnKQQ+amMzsVsn1ycz+j0RydkEAuI2LpM5JT3QeV3Fy8ZIwLoZFNhvAlfa5WsGM
	 8IkGw5RKylCnuh/ALJWbxSsE7kie12Xpn3DGS5bzFUKRadEAN5CgPka9ntjvdqOK17fJV
	 uRmbkvwHXJQ9yG/8pqxPcjGTUJqYF3jjSOybBoHPQI+Y4KblXoWFA04QvMecIlfgcpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639134;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=s8mSH7QGMrYVRKzVsoxxajTRRiCAGLkooPiX60Nptyk=;
	b=Gf3TBHEI1J8O1dGkmAw5gluAarCVFHWfjtjHETUeo87sHDCOHvSvhlGADmjuOOM5qJoc
	 WRc7kZOufr19WFB3L17WT39cfSdcUhvWBwXOCFJj5A/UplJiCE40AHpvah9s5DgQMvKLK
	 x1YikgkXQr6h80xacxmkflM844pJ1mYhzm/6/7mcJINrSBr4yync0+2vBmeItgYLc0ZaP
	 j86oxDB99r5cjoA79yQv+XC4kGXOUGnsiuvuZFLRXGxspDGS7e3I3Okt00qjl9m45E//W
	 mmaCmcOE46y8tubfMQpA+oH/R3wLBNOSZNoeFnqG6Ae73KRwj00LC8P75OiwWfOAKWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8UAtZol;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E38D606A31D
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 10:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8UAtZol
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC9891F00936;
	Mon,  7 Dec 2026 10:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639133;
	bh=s8mSH7QGMrYVRKzVsoxxajTRRiCAGLkooPiX60Nptyk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Q8UAtZolc7r6d9dV8kO1GNTJy+TYBM6ELEnWjQcgSDY9ucOz4B4NeyqBeZMYo8bxm
	 iCj46nUNtKJffMjN69Xaj10pNTMIgj8aodZoSjS9YCabXX4l3kUdRWST8lwZr9DI77
	 afNH+S9l9P8mywLtZnW8bFzlBouwuwWalf3tG06kyWypW0bxxwYlvo5SWqzAhwsTog
	 yoNDY7sXo8SuRwgfPytEen9Ox5WtFff0pwQxjGiysqG4ihATPjJMNzZxi3y4Dwt7hq
	 AcTNTADHmaeDG6ubcX5mDZMlh7OGqyH5MNFjBwQ3/RdBgKbuaKImIfdm4xGMpxojlT
	 BzYg9mUpAiDrA==
Message-ID: <sashiko-outbox-253797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] x86/PCI: Warn when BARs overlap ECAM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Siyuan" <hsyysy@163.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261207100335.1563974-5-hsyysy@163.com>
References: <20261207100335.1563974-1-hsyysy@163.com>
 <20261207100335.1563974-5-hsyysy@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:25:33 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] x86/PCI: pcibios_check_bar_overlaps() skips unclaimed fixed
  BARs
- [Low] x86/PCI: two-pass RCU snapshot in pcibios_check_ecam_overlaps()
  can drop ECAM
- [Low] x86/PCI: pcibios_check_bar_overlaps() duplicates
  pcibios_bar_overlaps()
- [Low] x86/PCI: pcibios_check_bar_overlaps() misses unprogrammed
  zero-based BARs
- [Low] x86/PCI: unsynchronized dev->resource reads in
  pcibios_check_bar_overlaps()
--

commit fa14572c80ca57bbd03f7e7fbd7f6def6d1bf921
Author: Yang Siyuan <hsyysy@163.com>

x86/PCI: Warn when BARs overlap ECAM

This commit adds a late_initcall that snapshots ECAM regions under RCU and
walks all PCI devices to warn when a standard, ROM, or SR-IOV BAR overlaps
an ECAM range.

> diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-share=
d.c
> index 4ce652f50304e..f4136b0469c31 100644
> --- a/arch/x86/pci/mmconfig-shared.c
> +++ b/arch/x86/pci/mmconfig-shared.c
> @@ -1082,6 +1082,96 @@ static bool pcibios_bar_overlaps(const struct reso=
urce *ecam)
>  	return false;
>  }
> =20
> +static void __init pcibios_check_bar_overlaps(const struct resource *eca=
m)
> +{
> +	struct pci_dev *dev =3D NULL;
> +	int i, last =3D PCI_ROM_RESOURCE;
> +
> +#ifdef CONFIG_PCI_IOV
> +	last =3D PCI_IOV_RESOURCE_END;
> +#endif

[Severity: Low]
Can pcibios_check_bar_overlaps() share a helper with pcibios_bar_overlaps()
right above it?  Both duplicate the for_each_pci_dev() walk, BAR index
bounds, and resource filter checks.  The #ifdef CONFIG_PCI_IOV block can
also be replaced with i < PCI_BRIDGE_RESOURCES, and passing the snapshotted
ecam array into a single for_each_pci_dev() walk would avoid rescanning all
PCI devices once per ECAM region.

> +	for_each_pci_dev(dev) {
> +		/*
> +		 * Check the standard BARs, the ROM BAR and the SR-IOV VF
> +		 * BAR resources.  Bridge windows are not reported: they
> +		 * legitimately cover ECAM, and a BAR is what aliases
> +		 * configuration space accesses.
> +		 */
> +		for (i =3D 0; i <=3D last; i++) {
> +			const struct resource *res =3D &dev->resource[i];
> +
> +			if (!(res->flags & IORESOURCE_MEM) ||
> +			    res->end < res->start)
> +				continue;
> +			if ((res->flags & IORESOURCE_UNSET) && !res->parent)
> +				continue;

[Severity: Medium]
Does this skip immovable IORESOURCE_PCI_FIXED BARs that overlap ECAM?

When pci_claim_resource() fails on a fixed BAR during
pcibios_allocate_dev_resources() (for example because the ECAM range is
already reserved or outside host bridge windows), it sets IORESOURCE_UNSET
and leaves res->parent NULL.  Because IORESOURCE_PCI_FIXED is set,
pcibios_allocate_dev_resources() keeps the active hardware range in
res->start..res->end, and pdev_assign_fixed_resources() leaves it unclaimed
through late_initcall.  Checking (res->flags & IORESOURCE_UNSET) &&
!res->parent then silently skips the overlapping fixed BAR.

[Severity: Low]
Could this warn falsely on an unprogrammed zero-based BAR?

__pci_read_base() leaves an unprogrammed memory BAR at [0, size - 1] with
res->parent NULL and IORESOURCE_UNSET clear, and
pcibios_allocate_dev_resources() skips !r->start without setting
IORESOURCE_UNSET.  For devices skipped by pdev_resources_assignable() (such
as host bridges), pdev_sort_resources() never clears these resources either,
so if size reaches ecam->start this emits a spurious overlap warning.
Skipping !res->start && !res->parent alongside the IORESOURCE_UNSET check
avoids that.

> +			if (!resource_overlaps(res, ecam))
> +				continue;
> +
> +			pci_warn(dev, "resource %d %pR overlaps ECAM %pR; configuration space=
 access may be corrupted\n",
> +				 i, res, ecam);
> +		}
> +	}
> +}

[Severity: Low]
Is reading dev->resource[i] here racy with concurrent hotplug or BAR
resizing?

pcibios_check_bar_overlaps() holds neither pci_rescan_remove_lock nor
device_lock(&dev->dev).  At late_initcall, an asynchronous or deferred
driver probe can call pci_resize_resource() (and pciehp/acpiphp hotplug
bringup is already active since device_initcall):

CPU0                                  CPU1
pcibios_check_ecam_overlaps()         pci_resize_resource()
  pcibios_check_bar_overlaps()          ...
                                        pci_release_resource()
                                          release_resource(res)
                                          res->end =3D resource_size(res) -=
 1
                                          res->start =3D 0
    resource_overlaps(res, ecam)  <-- data race / spurious pci_warn()
                                          res->flags |=3D IORESOURCE_UNSET

Between clearing res->start and setting IORESOURCE_UNSET, a large resizable
BAR transiently appears as [0, size - 1] and can trigger a spurious overlap
warning or a KCSAN data-race report (and torn 64-bit reads on 32-bit PAE).

[ ... ]

> +	rcu_read_lock();
> +	list_for_each_entry_rcu(cfg, &pci_mmcfg_list, list)
> +		n++;
> +	rcu_read_unlock();
> +
> +	if (!n)
> +		return 0;
> +
> +	ecam =3D kcalloc(n, sizeof(*ecam), GFP_KERNEL);
> +	if (!ecam)
> +		return 0;
> +
> +	rcu_read_lock();
> +	list_for_each_entry_rcu(cfg, &pci_mmcfg_list, list) {
> +		if (i =3D=3D n)
> +			break;

[Severity: Low]
Can a concurrent ACPI host bridge hot-add cause this two-pass RCU snapshot
to drop an existing ECAM region?

CPU0                                  CPU1
pcibios_check_ecam_overlaps()
  rcu_read_lock()
  counts n entries
  rcu_read_unlock()
  kcalloc(n, ...)
                                      pci_mmconfig_insert()
                                        list_add_sorted(new)
  rcu_read_lock()
  copies first n entries
  if (i =3D=3D n) break  <-- trailing boot ECAM dropped
  rcu_read_unlock()

Because list_add_sorted() inserts by (segment, start_bus), a newly added
region can be placed ahead of an existing boot-time entry, pushing that
entry past index n - 1.  Holding pci_mmcfg_lock across counting, kcalloc(),
and copying (as pci_mmcfg_late_insert_resources() already does) eliminates
the race and simplifies the snapshot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207100335.1563=
974-1-hsyysy@163.com?part=3D4
