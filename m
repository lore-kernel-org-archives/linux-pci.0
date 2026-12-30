Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656747;
	b=3RGFjk+sbmyWs+2unPCja5D1KGQQSWMIiBqz4AegOVfJXieA+GnfX4suuytVHBaYIrFH
	 FD9TifPjmvmQlfvvJ8knc4UV+MuV+u53wz9+d34DyxOIW53tG+ig//V5RyX9tAmd94zV4
	 CK0fg1rzAGn/E5HdBk/T3uZfUwMr6bFeLHSbX5DGiiPq8p/2eeKU860aEh9V6jUKcW+Ws
	 92S6vtQHqTuh3p9T3Tx82MiXOpp6l1PzEiaTz7IkRlLunPkH4sznWEQBwbKmGKt41LYQI
	 twg2YD7Q6bS2qLBpGw7R8c5mcWF+4PaQyrNU+ItFvHUszsvuaqo5624Gc+eMHVx8ybA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656747;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VeLdjIOrufVxXCKqqihSqRj3XOfGG+bGpBJ9dpF7/YQ=;
	b=lRRgUgW2ObDJr5l5ejNbs+BSJFX52RR7D/o+cDtub+arPF6/zGX75LzY+EGAGLCoEK3J
	 ++sXdyE5T4J9TBM2VcpnTprZtoyxUbmVAsBY3+OYPCTWaFwuOpmXaWf56aKmsUClzh/pN
	 NPPxJrvStNX7j/l1BvdNsQrfQDGaKMQcIk+8gnkRGxIdk/qaRPRSN5wRz4pKki35Hkezv
	 ozkVsupo/8zd55feWbprYsN2Bar7pkLJ498Un+hA6LduwNupZGnTdDfCNmyIZYQZUZ6Kl
	 o0DZeJkuq1DptKoKG928sgvmRdbFFNBr1DkdpykBGGfPQMnZiWJ87WUeOEcVVrZW/Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVnK5sBT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F62606A31F
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 18:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVnK5sBT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62D531F000DA;
	Wed, 30 Dec 2026 18:52:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656747;
	bh=VeLdjIOrufVxXCKqqihSqRj3XOfGG+bGpBJ9dpF7/YQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bVnK5sBTixOx2SS1pdMQSa1+JNfay31/c/+qXpUkPvQhVe3s+XuCLD7tJ6k42OYBX
	 /OY6xHUVRdvl6WYswImA970ixtjfAVhkPOYRff4gqssvnS1w7kdHvhtEll13gzvNNz
	 C66pQcpReFKoUBtzKyCQpN4nNfR2P40rVsj9L0bTGRXt25V5QMROJI9tTYBkS8HRmQ
	 jRaWYdtdxAmcNdVm1HK5zOx6LohcILTmM6nsZQWA29O9GESWDPa3CkCwmGPjioeub/
	 4dc8e9pzuhyl32Ylw9W5dMxYLUKfJN047DGXkFu/hDiANLg3Fcqj9nzgrBZWd3m8y2
	 9kvvw/DdS2/qQ==
Message-ID: <sashiko-outbox-293215@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] PCI: acpiphp: Only assign bridge resources when
 needed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christoph Loy" <loy.christoph@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261230183704.20702-4-loy.christoph@gmail.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com>
 <20261230183704.20702-1-loy.christoph@gmail.com>
 <20261230183704.20702-4-loy.christoph@gmail.com>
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
Date: Wed, 30 Dec 2026 18:52:26 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] PCI: acpiphp: unused, fixed, or non-assignable resources
  defeat guard
- [Medium] PCI: acpiphp: IORESOURCE_UNSET bridge windows re-trigger live
  teardown
- [Medium] PCI: acpiphp: bridge window check is dead on x86 after
  resource survey
- [Medium] PCI: acpiphp: skipped assignment leaves bridge window flags
  zeroed on x86
- [Medium] PCI: acpiphp: bridge check omits own BARs and 4th CardBus
  window
- [Medium] PCI: acpiphp: unlocked resource check races with
  pci_resize_resource()
- [Low] PCI: acpiphp: empty non-native hotplug bridges skip window
  reservation
--

commit dda09dff62ad6cfa8c3aca75e8470f7c425b77af
Author: Christoph Loy <loy.christoph@gmail.com>

PCI: acpiphp: Only assign bridge resources when needed

This commit guards pci_assign_unassigned_bridge_resources() in
acpiphp_native_scan_bridge() with a new acpiphp_bridge_needs_assignment()
check so that already-active, unchanged non-hotplug bridges are skipped
during ACPI Notify rescans.

> diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acp=
iphp_glue.c
> index 3d9af2dc6a8b0..92da652add170 100644
> --- a/drivers/pci/hotplug/acpiphp_glue.c
> +++ b/drivers/pci/hotplug/acpiphp_glue.c
> @@ -441,6 +441,68 @@ static int acpiphp_rescan_slot(struct acpiphp_slot *=
slot)
>  	return pci_scan_slot(slot->bus, PCI_DEVFN(slot->device, 0));
>  }
> =20
> +static bool acpiphp_bridge_window_unassigned(struct pci_dev *dev)
> +{
> +	int i;
> +
> +	for (i =3D PCI_BRIDGE_IO_WINDOW; i <=3D PCI_BRIDGE_PREF_MEM_WINDOW; i++=
) {
> +		struct resource *res =3D &dev->resource[i];
> +
> +		if ((res->flags & (IORESOURCE_IO | IORESOURCE_MEM)) &&
> +		    resource_size(res) && !resource_assigned(res))
> +			return true;
> +	}
> +
> +	return false;
> +}

[Severity: Medium]
Does this miss the bridge's own BARs and the fourth CardBus window?
acpiphp_bridge_window_unassigned() only checks PCI_BRIDGE_IO_WINDOW through
PCI_BRIDGE_PREF_MEM_WINDOW, and pci_walk_bus(dev->subordinate, ...) only
visits devices below the bridge (and CardBus subordinate buses are empty).

If a bridge has an unassigned own BAR (Type-1 BAR0/BAR1 or CardBus BAR0),
skipping pci_assign_unassigned_bridge_resources(dev) leaves it unassigned,
and acpiphp_sanitize_bus() in enable_slot() then removes the bridge and its
entire subordinate hierarchy.

> +
> +static int acpiphp_check_child_needs_assignment(struct pci_dev *dev,
> +						  void *data)
> +{
> +	struct resource *res;
> +	bool *need_assignment =3D data;
> +	int i;
> +
> +	/* Newly discovered (not yet added) or still-unassigned required BARs. =
*/
> +	if (!pci_dev_is_added(dev)) {
> +		*need_assignment =3D true;
> +		return 1;
> +	}
> +
> +	pci_dev_for_each_resource(dev, res, i) {
> +		if ((res->flags & (IORESOURCE_IO | IORESOURCE_MEM)) &&
> +		    resource_size(res) && !resource_assigned(res) &&
> +		    !pci_resource_is_optional(dev, i)) {
> +			*need_assignment =3D true;
> +			return 1;
> +		}
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can unused disabled bridge windows or fixed BARs defeat this guard on every
ACPI Notify rescan?  Neither acpiphp_bridge_window_unassigned() nor
acpiphp_check_child_needs_assignment() skips IORESOURCE_DISABLED,
IORESOURCE_PCI_FIXED, or classes rejected by pdev_resources_assignable().

For unused bridge windows, pbus_size_io() and pbus_size_mem() only set
IORESOURCE_DISABLED while leaving IORESOURCE_IO/IORESOURCE_MEM and
start =3D end =3D 0 intact, so resource_size(res) is 1.  On non-x86 ACPI
platforms where pcibios_resource_survey_bus() is a no-op, any active bridge
with an unused I/O or prefetchable MMIO window will keep returning true and
re-running pci_assign_unassigned_bridge_resources(), as will a child with an
unclaimed IORESOURCE_PCI_FIXED BAR on x86.

[Severity: Medium]
What happens if a bridge window previously failed allocation and was marked
IORESOURCE_UNSET by reset_resource()?  reset_resource() leaves
IORESOURCE_IO/IORESOURCE_MEM and non-zero bounds intact on bridge windows,
and acpiphp_sanitize_bus() only checks indices below PCI_BRIDGE_RESOURCES.

On non-x86 ACPI platforms, both helpers will keep matching that failed wind=
ow
on every subsequent ACPI Notify rescan.  When a child bridge window fails
again in round 1, pci_bridge_size_and_assign_resources() invokes
pci_prepare_next_assign_round() with whole_subtree, releasing live
subordinate resources before round 2.

> +
> +/*
> + * Assignment rewrites live bridge windows in hardware and may release
> + * and reassign the hierarchy below the bridge on a failed round, so
> + * only run it when the bridge window is unassigned or devices below
> + * the bridge still need resources.
> + */
> +static bool acpiphp_bridge_needs_assignment(struct pci_dev *dev)
> +{
> +	bool need_assignment =3D false;
> +
> +	if (!dev->subordinate)
> +		return false;
> +
> +	if (acpiphp_bridge_window_unassigned(dev))
> +		return true;
> +
> +	pci_walk_bus(dev->subordinate, acpiphp_check_child_needs_assignment,
> +		     &need_assignment);
> +
> +	return need_assignment;
> +}

[Severity: Low]
Does this skip hotplug window reservation for empty non-native hotplug
bridges?  When a bridge has is_hotplug_bridge set with !hotplug_is_native()
and no children on dev->subordinate yet, cleared or zero-sized windows cause
acpiphp_bridge_needs_assignment() to return false.

Skipping pci_assign_unassigned_bridge_resources(dev) prevents
__pci_bus_size_bridges() from reserving pci_hotplug_*_size or distributing
remaining parent space, so later hot-added devices behind that bridge may
fail allocation.

[ ... ]

> @@ -465,14 +527,9 @@ static void acpiphp_native_scan_bridge(struct pci_de=
v *bridge)
>  		max =3D pci_scan_bridge(bus, dev, max, 1);
>  		if (dev->subordinate) {
>  			pcibios_resource_survey_bus(dev->subordinate);
> -			/*
> -			 * The bridge may have been empty during an earlier
> -			 * scan, leaving its windows unassigned (e.g. the
> -			 * Thunderbolt NHI appearing after the root port was
> -			 * hot-added).  Assign the bridge itself as well,
> -			 * not just the devices below it.
> -			 */
> -			pci_assign_unassigned_bridge_resources(dev);
> +			/* Assign the bridge itself, not just devices below it. */
> +			if (acpiphp_bridge_needs_assignment(dev))
> +				pci_assign_unassigned_bridge_resources(dev);
>  		}
>  	}
>  }

[Severity: Medium]
Is acpiphp_bridge_window_unassigned(dev) reachable on x86 after
pcibios_resource_survey_bus(dev->subordinate)?  On x86,
pcibios_allocate_bridge_resources() zeroes r->flags on every unclaimed
PCI-to-PCI bridge window before acpiphp_bridge_needs_assignment(dev) runs:

arch/x86/pci/i386.c:pcibios_allocate_bridge_resources() {
    ...
		if (!r->start || pci_claim_bridge_resource(dev, idx) < 0) {
			r->start =3D r->end =3D 0;
			r->flags =3D 0;
		}
    ...
}

Because every window then has either flags =3D=3D 0 or resource_assigned(re=
s),
acpiphp_bridge_window_unassigned(dev) is dead code on x86.  In the
Thunderbolt NHI case cited in the commit message, assignment only runs
because the new NHI is not yet added, while empty non-native bridges skip
assignment.

[Severity: Medium]
Does calling pcibios_resource_survey_bus(dev->subordinate) unconditionally
before skipping pci_assign_unassigned_bridge_resources(dev) leave unused
bridge window flags permanently zeroed on x86?  Previously,
pci_assign_unassigned_bridge_resources(dev) always ran afterward and restor=
ed
the window type flags via pci_bridge_check_ranges().

With assignment skipped on unchanged bridges, later callers of
pbus_select_window_for_type() treat those zeroed windows as absent, causing
pci_resize_resource() or pbus_reassign_bridge_resources() on downstream
devices to fail with -EINVAL, -ENOSPC, or -ENOENT.

[Severity: Medium]
Can acpiphp_bridge_needs_assignment(dev) race with a concurrent
pci_resize_resource() from sysfs resourceN_resize or GPU driver probe?
Callers of acpiphp_native_scan_bridge() only hold pci_rescan_remove_lock
(and pci_walk_bus() takes pci_bus_sem for read), whereas
pci_do_resource_release_and_resize() holds device_lock() and
pci_res_setup_lock(pdev->bus) plus pci_bus_sem for read:

CPU0                                   CPU1
acpiphp_native_scan_bridge()           __resource_resize_store()
                                         pci_do_resource_release_and_resize=
()
                                           mutex_lock(pci_res_setup_lock)
                                           pci_release_resource()
                                             res->parent =3D NULL;
  acpiphp_bridge_needs_assignment()
    !resource_assigned(res) =3D=3D true  <-- data race / TOCTOU
                                           pbus_reassign_bridge_resources()
                                           mutex_unlock(pci_res_setup_lock)
  pci_assign_unassigned_bridge_resources()
    mutex_lock(pci_res_setup_lock)
    pci_setup_bridge()  <-- rewrites live windows on active bridge

In addition to torn reads of resource bounds while pci_release_resource()
updates start, end, and flags, observing a transiently released resource
causes pci_assign_unassigned_bridge_resources() to block until the resize
finishes and then call pci_setup_bridge() on the active bridge anyway.
Performing the check under pci_res_setup_lock inside
pci_bridge_size_and_assign_resources() would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230183704.2070=
2-1-loy.christoph@gmail.com?part=3D3
