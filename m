Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656651;
	b=iqI3/q4XR/WX+J7dH+eBqDGfaZwHyW0m8cOIVJUOo3JWbOkrr8Knra+yAQapb/1FqZ+8
	 Vs7S7lx9GV/YMqWLHk4f9qAkaPOg+mzo7rthkytOyYasjRp/5Pc+SJ4sFNP/V8wffPWvj
	 6F9ohfr/zCSZWbxPU351L3jB+DQ5aITkDD31mZ1at/ftdz3Fgw0AbbB3eq7MJDs6KXw+t
	 DREMBaizFxpwWkmnBR+0bTBbl4niYYGg8tuU0xP6PBr6hXeNA4y6s/Lz3ssDn/NBeqgHO
	 hy9Kdhmv6cJeAQGbCLkF5WzD7LhAzDHXN82fqQpBm8DnblAyh/3mr3W3oTb26TXGdUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656651;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wYZSDaTgudoeGMUVcA4rLXgBZYumkTJB7pJiRTWRfLs=;
	b=lOc84x2QV718ZUERp0PmLHxyc2F63dahg47aNSfv+2dONGBZaBotI9l7bG4uyDn/SkXp
	 KuoS3FkfQ2RNmwJpAumFrVcxP4hJ6F3cY0nnn01ILdC8UZlwEcAzqGShryLJVc48ZH5MV
	 WFVLm46So4wd1scnMP5ZxsdJJ6OAv9uRJb0KAlYcQnfJ3amEIw8R4Ozf0mBWj3deveuEc
	 1U5xWuGDPz8vAkOccJ7S478SG7lGuzXNE1wZfHKLiOohEkQiakYLTukjTOw80jXS2Ioli
	 +Wd4aAlZ2e4bV4RmXumZ24BGor2VwGJ9ArFYsqv/pU+H0uDVZ2gq4RwhbDL7lwW16eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xruy8DYW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC61606A695
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 18:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xruy8DYW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23A1C1F000DA;
	Wed, 30 Dec 2026 18:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656651;
	bh=wYZSDaTgudoeGMUVcA4rLXgBZYumkTJB7pJiRTWRfLs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xruy8DYWmaxKvzHf+8hPZFJnnK/R3OnZ1Bq4rYcjlzGNd3RQkudMH5aRGIqWjhfXS
	 1pVbYfwMuxsWCmG3zZf7BPVjr+Ti05bcB9LJ1RgZAoSqGdC9UfBuDFP/NITbZn53tM
	 5juqQhYtUC0hEL0AiaN245igcsRtErYlwnEmFaDu1cgs8gwEpl1AWfuqOJ+rnZ0Sqw
	 rCbbD1En981B8RqQOVEACDgqiSgCaC5mOrxbSNOU06LzpFv6FJSf/umUrHypsWH6gZ
	 /8LfxKzWnn5jOAAlh0sbUAHMmi9b3IbSKHEdnWfUL1tIZw0qmxOQK8GD28UAnmENHm
	 RCHSd8fgkgw6Q==
Message-ID: <sashiko-outbox-293212@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] PCI: hotplug: Assign bridge windows when rescanning
 non-hotplug bridges
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christoph Loy" <loy.christoph@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261230183704.20702-3-loy.christoph@gmail.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com>
 <20261230183704.20702-1-loy.christoph@gmail.com>
 <20261230183704.20702-3-loy.christoph@gmail.com>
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
Date: Wed, 30 Dec 2026 18:50:50 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] PCI: acpiphp: recursive acpiphp_sanitize_bus() removes
  unrelated live devices
- [High] PCI: acpiphp: bridge resource reassignment disrupts active
  children
- [Medium] PCI: acpiphp: recursive acpiphp_sanitize_bus() misses reset
  failed BARs
- [Medium] PCI: acpiphp: acpiphp_sanitize_bus() races with
  pci_resize_resource()
- [Low] PCI: acpiphp: commit message misquotes replaced helper and prior
  behavior
--

commit bf14908816839aa5c8c815790985574b111f787a
Author: Christoph Loy <loy.christoph@gmail.com>

PCI: hotplug: Assign bridge windows when rescanning non-hotplug bridges

This commit switches acpiphp_native_scan_bridge() from
pci_bus_size_and_assign_resources() to
pci_assign_unassigned_bridge_resources() so empty non-hotplug bridges
get their windows assigned on rescan, and makes acpiphp_sanitize_bus()
recurse into subordinate buses.

> acpiphp_native_scan_bridge() then only sized and assigned resources for
> the subordinate bus:
>
>   pcibios_resource_survey_bus(dev->subordinate);
>   pci_bus_size_bridges(dev->subordinate);
>   pci_bus_assign_resources(dev->subordinate);

[ ... ]

> acpiphp_sanitize_bus() only walked &bus->devices.  Since enable_slot()
> now also assigns resources below bridges on that bus via
> acpiphp_native_scan_bridge(), a child below such a bridge whose

[Severity: Low]
Is the commit message accurate about the replaced code and prior
behavior?  Since commit cbb9cc4fee91 ("PCI: Add
pci_bus_size_and_assign_resources()"), acpiphp_native_scan_bridge()
calls pci_bus_size_and_assign_resources(dev->subordinate) rather than
separate pci_bus_size_bridges() and pci_bus_assign_resources() calls.

Also, enable_slot() already assigned resources below bridges on that bus
before this patch.

> diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acp=
iphp_glue.c
> index fc95d5814ecb0..3d9af2dc6a8b0 100644
> --- a/drivers/pci/hotplug/acpiphp_glue.c
> +++ b/drivers/pci/hotplug/acpiphp_glue.c
> @@ -465,7 +465,14 @@ static void acpiphp_native_scan_bridge(struct pci_de=
v *bridge)
>  		max =3D pci_scan_bridge(bus, dev, max, 1);
>  		if (dev->subordinate) {
>  			pcibios_resource_survey_bus(dev->subordinate);
> -			pci_bus_size_and_assign_resources(dev->subordinate);
> +			/*
> +			 * The bridge may have been empty during an earlier
> +			 * scan, leaving its windows unassigned (e.g. the
> +			 * Thunderbolt NHI appearing after the root port was
> +			 * hot-added).  Assign the bridge itself as well,
> +			 * not just the devices below it.
> +			 */
> +			pci_assign_unassigned_bridge_resources(dev);
>  		}
>  	}
>  }

[Severity: High]
Can calling pci_assign_unassigned_bridge_resources(dev) here disrupt
already-active devices below dev->subordinate?  As documented on
pci_rescan_bus_bridge_resize(), bridge resource reassignment requires
child devices to already be removed.

First, __pci_bridge_assign_resources() unconditionally calls
pci_setup_bridge(dev->subordinate), which transiently writes
PCI_PREF_LIMIT_UPPER32 =3D 0 and PCI_IO_BASE_UPPER16 =3D 0x0000ffff, closing
active 64-bit prefetchable MMIO and I/O windows during live DMA or MMIO
traffic.

Second, if any unassigned resource under dev->subordinate fails to fit
on round 1, pci_prepare_next_assign_round() calls
pci_bridge_release_resources() -> release_child_resources(b_win), which
detaches active child BARs, disables the live bridge window, and
permanently orphans drivers' __request_region() descriptors from the
resource tree.

In addition, pci_assign_unassigned_bridge_resources(dev) unconditionally
calls pci_reenable_device(dev) and pci_set_master(dev) even on empty
bridges.  Note that even with the follow-up commit "PCI: acpiphp: Only
assign bridge resources when needed", an active bridge can still be
reassigned if it has an unassigned child BAR or a disabled window with
non-zero size.

> @@ -736,6 +743,15 @@ static void acpiphp_sanitize_bus(struct pci_bus *bus)
>  	unsigned long type_mask =3D IORESOURCE_IO | IORESOURCE_MEM;
> =20
>  	list_for_each_entry_safe_reverse(dev, tmp, &bus->devices, bus_list) {
> +		/*
> +		 * Assignment in enable_slot() also covers devices below
> +		 * bridges on this bus, so sanitize those hierarchies too;
> +		 * otherwise pci_bus_add_devices() would add a device
> +		 * whose required resources were never assigned.
> +		 */
> +		if (dev->subordinate)
> +			acpiphp_sanitize_bus(dev->subordinate);
> +
>  		for (i =3D 0; i < PCI_BRIDGE_RESOURCES; i++) {
>  			struct resource *res =3D &dev->resource[i];
>  			if ((res->flags & type_mask) && !res->start &&

[Severity: High]
Can this unconditional recursion in acpiphp_sanitize_bus() remove
unrelated live devices?  enable_slot() passes slot->bus, which can be a
root bus (via acpiphp_check_host_bridge()) or a switch bus with sibling
and native-hotplug (pciehp) bridges, and the walk does not filter by
slot->device, skip hotplug_is_native(dev), or skip pci_dev_is_added(dev).

On any descendant device, a disabled >4GB 64-bit BAR on a 32-bit kernel
(left by __pci_read_base() with IORESOURCE_MEM | IORESOURCE_UNSET |
IORESOURCE_DISABLED, start =3D=3D 0, and end =3D=3D -1) or an unassigned BA=
R on
a device skipped by pdev_resources_assignable() satisfies
(res->flags & type_mask) && !res->start && res->end.
acpiphp_sanitize_bus() will then call pci_stop_and_remove_bus_device(),
forcibly unbinding and removing healthy, already-added devices.

[Severity: Medium]
Does recursive acpiphp_sanitize_bus() actually catch devices whose BAR
assignment failed in enable_slot()?  Both
pci_assign_unassigned_bridge_resources() and
pci_assign_unassigned_slot_resources() call __assign_resources_sorted(),
which runs reset_resource() on every failed non-bridge resource:

drivers/pci/setup-bus.c:reset_resource() {
    ...
	res->start =3D 0;
	res->end =3D 0;
	res->flags =3D 0;
}

On final failure after round 2, pci_bridge_size_and_assign_resources()
frees fail_head without restoring those fields.  Because both res->flags
and res->end are 0, (res->flags & type_mask) && !res->start && res->end
is false for failed assignable BARs, so pci_bus_add_devices() still adds
those devices anyway.

[Severity: Medium]
Can recursing into already-added subordinate devices race with
pci_resize_resource()?  acpiphp_sanitize_bus() runs under only
pci_rescan_remove_lock, whereas pci_resize_resource() (called from GPU
driver probe or sysfs resourceN_resize) holds device_lock(&pdev->dev),
pci_res_setup_lock, and pci_bus_sem without pci_rescan_remove_lock:

CPU0                                 CPU1
enable_slot()                        __resource_resize_store()
  pci_lock_rescan_remove()             device_lock(&pdev->dev)
  ...                                  pci_do_resource_release_and_resize()
  acpiphp_sanitize_bus(bus)              lock(pci_res_setup_lock)
    ...                                  down_read(&pci_bus_sem)
                                         pci_release_resource(pdev, i)
                                           res->start =3D 0
                                           res->end =3D size - 1
    sees !res->start && res->end
    pci_stop_and_remove_bus_device()  <-- tears down device mid-resize

Because pci_release_resource() temporarily sets res->start =3D 0 and
res->end =3D size - 1 while keeping IORESOURCE_MEM set,
acpiphp_sanitize_bus() observes the BAR as unassigned and calls
pci_stop_and_remove_bus_device(), which writes PCI_PM_CTRL via
pci_pme_active() mid-resize and unbinds the live device once device_lock
is released.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230183704.2070=
2-1-loy.christoph@gmail.com?part=3D2
