Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708151;
	b=DkKRQ4GPwbC7bbc7CziuvmUQFPzMGYF82NOJ7sdEmkOtl+ejdca8nFZ6qmD1H8FxohB9
	 Fu+akDORFIsIT4ITPvrgrS9FcjDM36hGPTp5SA3DwkCPHLYoIXpkw2knYK4Q9Xqg+A/4i
	 fpM8ssYtAGP38sjBD8kndeiUqSbGzVnrcIsaw3sHk7LvXqLxmAKCCyGPjB6zbix4HwQae
	 GnklTOPOl1tboOjHs5KHVvbErF4D30OGwv6G0mD9DEC1fs9HZTaSf3ih8Ug7dwYGYumFb
	 xvhfIVlSfky6fAt1k2qO98SRzjt3juULyc1iQ/vn3HBs3azW/Hc9ZDochDwiHtzeNdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708151;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oY+YGA9tFgAn3Xfi2RZBfw9XvGMHK5jZvTf+kgIvTts=;
	b=hwLL2iQVvMyDymNSNTQRnn3RmPWpGJRF2mwWNogq0bRNbEEBTjruOP/YslQzyiZRwGKb
	 A/cWjFx/wxs7Y33E9AZBEIVgDP/Sw+449huh4oZ94xkUG8qApI1o2475lNMI3L5MU52xG
	 hFJV9j6ucUUCMpF+F71HL7sQ9+ReOHa4AmG9k5tZsUpKb8acqPArZwQudREK6xAagQooY
	 ug+5spaWpORzGM7PxrRzVVwQba2PVQN2yb/xoNLOKZCTt/fq53OwxxapNehEDU4skKgqP
	 oEoX136Lu4iyKTDJdzGzmnKIhlKGUndNNIwS/mJjzOlzivUtexk+pbZ/tUCTK3RIbDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9p1OgW1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F25C606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 05:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9p1OgW1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23A001F0092B;
	Tue,  8 Dec 2026 05:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708151;
	bh=oY+YGA9tFgAn3Xfi2RZBfw9XvGMHK5jZvTf+kgIvTts=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=k9p1OgW1LhSGA1PwJvH4jU/0OLyx7nlYaC7cdznYjq+zlXzdzHFT6ZCRKccNmzOy4
	 wxDzmSC59IZOmysq5+yG0+VhLVJp9tRPE6OJXqznHMfHeJQ7xwau+q3THS4yaZxtBv
	 RzzdeP11tTZrotUaNP5nycUGEPWrKNPdprdFdEbVAOKaZr1FLQLFQb0K4LItwb8dgO
	 RSpJMGYXYkXC1tdm6zsLjQLwTKHU3UuvepbcuEYfluyhnZarVGM9NrePxzHHWMpS2P
	 ApbLusNHjDivsuxnqVNoCRDrgpNikK48Fl8pHMJYuqbyuKP3EGsOfVTQdrehvdM5tu
	 78rGDeN8ccGFA==
Message-ID: <sashiko-outbox-255809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/13] PCI: Serialize ECAM registration with BAR
 resize
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Siyuan" <hsyysy@163.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261208035128.2801816-3-hsyysy@163.com>
References: <20261208035054.2801415-1-hsyysy@163.com>
 <20261208035128.2801816-1-hsyysy@163.com>
 <20261208035128.2801816-3-hsyysy@163.com>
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
Date: Tue, 08 Dec 2026 05:35:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] x86/PCI: pci_mmcfg_late_insert_resources() omits
  pci_resize_lock
- [Medium] x86/PCI: pcibios_bar_overlaps() races without
  pci_rescan_remove_lock
--

commit 179bbe46c3508838d7030838f6a5a3cb0ad3c629
Author: Yang Siyuan <hsyysy@163.com>

PCI: Serialize ECAM registration with BAR resize

This commit adds pci_resize_lock to serialize pci_resize_resource() with
pci_mmconfig_insert() and pci_mmconfig_delete() so ECAM regions cannot be
registered or removed while BAR resources are temporarily released during a
resize.

> diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-share=
d.c
> index e1ed41fb0d285..123bc314ea898 100644
> --- a/arch/x86/pci/mmconfig-shared.c
> +++ b/arch/x86/pci/mmconfig-shared.c
> @@ -1179,6 +1179,8 @@ int pci_mmconfig_insert(struct device *dev, u16 seg=
, u8 start, u8 end,
>  	struct resource *tmp =3D NULL;
>  	struct pci_mmcfg_region *cfg;
> =20
> +	guard(mutex)(&pci_resize_lock);
> +
>  	dev_dbg(dev, "%s(%04x [bus %02x-%02x])\n", __func__, seg, start, end);
> =20
>  	if (!(pci_probe & PCI_PROBE_MMCONF) || pci_mmcfg_arch_init_failed)

[Severity: Medium]
Can pcibios_bar_overlaps() in pci_mmconfig_insert() still race with PCI
hotplug or sysfs rescan?

During ACPI host bridge hot-add, acpi_pci_root_add() calls
pci_acpi_scan_root() -> acpi_pci_root_create() -> setup_mcfg_map() ->
pci_mmconfig_insert() before taking pci_lock_rescan_remove().  Meanwhile,
hotplug and sysfs rescan serialize resource release and reassignment under
pci_rescan_remove_lock, not pci_resize_lock:

CPU0 (ACPI host bridge hot-add)   CPU1 (PCI hotplug / sysfs rescan)
acpi_pci_root_add()
                                  pci_lock_rescan_remove()
                                  ...
                                  pci_bridge_release_resources()
                                    pci_release_resource()
  pci_acpi_scan_root()
    ...
    pci_mmconfig_insert()
      guard(mutex)(&pci_resize_lock)
      mutex_lock(&pci_mmcfg_lock)
      pcibios_bar_overlaps()      <-- data race / misses released BAR
      insert_resource_conflict()  <-- inserts ECAM over released range
                                  __assign_resources_sorted()
                                    pci_revert_fw_address() <-- fails

Without pci_rescan_remove_lock (which pcibios_check_ecam_overlaps() takes
before pci_mmcfg_lock), pcibios_bar_overlaps() reads res->start, res->end,
res->flags, and res->parent without synchronization and can miss a
temporarily released BAR or bridge window, letting ECAM claim a range that
hotplug or rescan cannot later revert.

[ ... ]

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 0a40d4a719d81..4cf7f9b8e36ff 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -39,6 +39,13 @@
> =20
>  DEFINE_MUTEX(pci_slot_mutex);
> =20
> +/*
> + * Serialize BAR resize/rollback transactions with ECAM registration and
> + * removal.  ECAM can make the old BAR address invalid while it is
> + * temporarily released for a resize.
> + */
> +DEFINE_MUTEX(pci_resize_lock);
> +
>  const char *pci_power_names[] =3D {
>  	"error", "D0", "D1", "D2", "D3hot", "D3cold", "unknown",
>  };

[Severity: Medium]
Does pci_mmcfg_late_insert_resources() also need pci_resize_lock?

do_initcalls() advances from device_initcall to late_initcall without
calling async_synchronize_full(), so an async or deferred probe of a
built-in GPU driver can run pci_resize_resource() concurrently with
pci_mmcfg_late_insert_resources():

CPU0 (async GPU probe)            CPU1 (late_initcall)
pci_resize_resource()
  guard(mutex)(&pci_resize_lock)
  pci_do_resource_release_and_resize()
    pbus_reassign_bridge_resources()
      pci_release_resource(bridge)
                                  pci_mmcfg_late_insert_resources()
                                    mutex_lock(&pci_mmcfg_lock)
                                    insert_resource(..., &cfg->res)
    /* resize fails, rollback */
    pci_claim_resource(bridge)
      request_resource_conflict() <-- -EBUSY (conflicts with cfg->res)

When a downstream PCI-to-PCI bridge window encloses a boot-time ECAM region
whose cfg->res.parent is still NULL, pbus_reassign_bridge_resources() sees
!res->child and temporarily releases the window.  If
pci_mmcfg_late_insert_resources() inserts cfg->res in the interim, rollback
fails with -EBUSY because request_resource_conflict() does not reparent
cfg->res beneath the window.  The bridge window and device BARs are left
IORESOURCE_UNSET while drivers such as i915 and xe re-enable
PCI_COMMAND_MEMORY to stale hardware BAR addresses.

pci_mmcfg_late_insert_resources() also sets pci_mmcfg_running_state =3D true
without holding pci_resize_lock or pci_mmcfg_lock, whereas
pci_mmconfig_insert() reads it under both.  Acquiring pci_resize_lock
before pci_mmcfg_lock in pci_mmcfg_late_insert_resources() and updating
pci_mmcfg_running_state under those locks would close both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208035054.2801=
415-1-hsyysy@163.com?part=3D13
