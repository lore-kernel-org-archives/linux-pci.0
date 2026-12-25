Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183878;
	b=0CHyWf1vSnhKTUg71Lau1tbMpXTVeyoZ87t6Lx5RRwXZthwtbGYmSkLWyH+VdqtKX2G+
	 3Jkb2ey8fZ1awGDzanRJaj7xslN9k35DMWoR8/9OBWUsSrMhYA0CUSpZt4/F0d+pkPqJL
	 i5Z97RCq+KIgMJhrv4emKYPwqv+bPVfZxZEp+0S5ZCHygjxb7SnAjWjY8SlestnUW1BhV
	 4wg8l82l3khnUr3XBKWyMG3+xJQZC5C2vO8EeriLBNBXBfyXW+sRZFTw97aKzLd+e/QHe
	 BgIWzEMlUNaaP5Qsxdw3F+rb1Six/y5BYtAm/W2L/JaEZ67Hqj3v43MgqNR4mfA1FJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183878;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QaXEec1gdAM1kZIW0x9zkbTqrUSYzSJL0jdkpy/Wtgw=;
	b=qV4J/2exBFUYz9tY8FdtKFivXxczJlX+xEARWb3fdBaPoo5mfWNT6Xk1zEEPqkHGcAam
	 ihB6lI4NeWjX0NCw9OnA9ldSswtj4slZUL4TimEdxe64Rlxt+/a1s9Ydkjmm5N3FWQTgn
	 QIjm6Bt6CUOV+WMPnN9j94YEdHPIZr5ZjR5DwL6ovv6Uc81JSRWxeHGuBbv1bTXKE0Rfz
	 Xp6dnj+SX95kdmwNma+puXuWD7JVypcJ2lYllofYtXmY7HSGO1lpHHK1EcaIhJ1SHzmhv
	 TPq3GRj8dsMQjyE0Q1n+loPg604g+Q7eC3h9BywpEytP5m+isdUlEl3baI2l/8C1iAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="obA/KDG0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6A8606A321
	for <linux-pci@vger.kernel.org>; Fri, 25 Dec 2026 07:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obA/KDG0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 875CB1F000D9;
	Fri, 25 Dec 2026 07:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183878;
	bh=QaXEec1gdAM1kZIW0x9zkbTqrUSYzSJL0jdkpy/Wtgw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=obA/KDG05McCH+tuFbOde8bVMWpKM8EinEqH3SaZQPZmwuW1wgolMjmhY37VyKHHu
	 vgDQMHm12uD6iY3JXKB7NDgmR8dsrqpHyenehfx9CVueGgKz4vKrUNEM1V2bwfpMqj
	 rAWeMLZ44UfpnEVgTGxHPhgK22MciriqNu5Ky410cFM785apJbJxuFfq250x7KAsVG
	 K6mmkODJb22H7cxHl0KOoii+qx+yyn8DIO1OzhpcroJccasYGXmf6oF8bc/f4p/xvq
	 Is/CifppIm1ZnSqyxXWvGJekTymx3849bmHZEPZGVChxdYpfYEcVHqnzdOhpnuUjEP
	 cyRF4QE6Xq4mw==
Message-ID: <sashiko-outbox-287987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/9] PCI: Add helpers for PCIe Tag capabilities and
 enabled width
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpaC1DaGllbihDQykgQ2hpZW4=?= <cchihchien@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261224073101.757570-5-cchihchien@google.com>
References: <20261224073101.757570-1-cchihchien@google.com>
 <20261224073101.757570-5-cchihchien@google.com>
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
Date: Fri, 25 Dec 2026 07:31:18 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] pci: pci_configure_extended_tags() desyncs saved DEVCTL and
  req_tag_bits
- [Medium] pci: pci_configure_extended_tags() poisons req_tag_bits on
  reset or D3cold
- [Low] pci: stale req_tag_bits on SR-IOV VFs after quirk_no_ext_tags()
- [Low] pci: pci_configure_extended_tags() mis-caches tag bits on
  suspended devices
- [Low] pci: unsynchronized PF config reads in pci_bus_add_device() on
  s390
--

commit 6fce65d9b417a05df73479fda0016ffcc54430da
Author: Chih-Chien(CC) Chien <cchihchien@google.com>

PCI: Add helpers for PCIe Tag capabilities and enabled width

This commit caches each PCI device's Completer Tag capability and enabled
Requester Tag width into struct pci_dev during enumeration and exposes
pcie_cmpl_tag_cap() and pcie_req_tag_enabled() to query them without later
config-space reads.

> diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
> index 679afbc6d3109..92572cc516b84 100644
> --- a/drivers/pci/bus.c
> +++ b/drivers/pci/bus.c
> @@ -345,12 +345,16 @@ void __weak pcibios_bus_add_device(struct pci_dev *=
pdev) { }
>  void pci_bus_add_device(struct pci_dev *dev)
>  {
>  	struct device_node *dn =3D dev->dev.of_node;
> +	bool was_virtfn =3D dev->is_virtfn;
> =20
>  	/*
>  	 * Can not put in pci_device_add yet because resources
>  	 * are not assigned yet for some devices.
>  	 */
>  	pcibios_bus_add_device(dev);
> +	/* Refresh cached Tag widths if arch code linked a VF (e.g. s390) */
> +	if (!was_virtfn && dev->is_virtfn)
> +		pci_cache_tag_bits(dev);

[Severity: Low]
Can pci_cache_tag_bits() race with a concurrent PF reset on s390 and
permanently poison vf->req_tag_bits to -EIO?

On s390, zpci_bus_scan_device() holds only pci_rescan_remove_lock and the
VF's zdev->state_lock when calling pci_bus_add_device().  Concurrently,
pci_reset_function(pf) holds device_lock(&pf->dev), pci_cfg_access_lock(pf),
and the PF's zdev->state_lock.  Because kernel pci_read_config_word()
bypasses dev->block_cfg_access, pcie_read_req_tag_bits() reads the PF
directly:

CPU0                              CPU1
zpci_bus_scan_device(vf)          pci_reset_function(pf)
  pci_lock_rescan_remove()          device_lock(&pf->dev)
  pci_bus_add_device(vf)            pci_cfg_access_lock(pf)
    pcibios_bus_add_device(vf)      ...
    pci_cache_tag_bits(vf)            zpci_disable_device(pf_zdev)
      pcie_read_req_tag_bits(vf)
        zpci_cfg_load(pf_zdev)    <-- returns -ENODEV / 0xffff

When the read fails, pci_cache_tag_bits() stores -EIO in vf->req_tag_bits
for the lifetime of the VF, causing later pcie_req_tag_enabled() callers
such as P2PDMA compatibility checks to fail.

[ ... ]

> diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
> index 7b13d8599b76b..54bde596d58f8 100644
> --- a/drivers/pci/probe.c
> +++ b/drivers/pci/probe.c

[ ... ]

> @@ -2416,6 +2520,7 @@ int pci_configure_extended_tags(struct pci_dev *dev=
, void *ign)
>  			pcie_capability_clear_word(dev, PCI_EXP_DEVCTL,
>  						   PCI_EXP_DEVCTL_EXT_TAG);
>  		}
> +		pci_cache_tag_bits(dev);
>  		return 0;
>  	}

[Severity: Low]
Can vf->req_tag_bits stay stale on existing SR-IOV VFs after
quirk_no_ext_tags() disables Extended Tags on their parent PF?

When a device matching quirk_no_ext_tags() is hot-added or rescanned under
a host bridge with an active PF and VFs, pci_walk_bus() invokes
pci_configure_extended_tags().  That updates only pf->req_tag_bits because
pci_configure_extended_tags() returns early when dev->is_virtfn is set, and
__pci_walk_bus() only recurses through dev->subordinate, skipping virtual
SR-IOV buses created by virtfn_add_bus() where bus->self is NULL.

As a result, pcie_req_tag_enabled(vf) continues returning a stale 8 (or 10)
while hardware restricts the VF to 5-bit Tags, which can mislead downstream
P2PDMA compatibility checks.  Follow-up commit "PCI: Enable 10-Bit Tag
support for PCIe Endpoints" refreshes same-bus VFs, but VFs on virtual
SR-IOV buses are still skipped by __pci_walk_bus().

[Severity: Low]
Will pci_configure_extended_tags() mis-cache dev->req_tag_bits when
quirk_no_ext_tags() walks a runtime-suspended sibling device?

quirk_no_ext_tags() walks bridge->bus without waking suspended devices or
checking dev->current_state or PCI_POSSIBLE_ERROR(ctl).  For a sibling in
D3cold, reading PCI_EXP_DEVCTL returns 0xffff, so pci_cache_tag_bits()
permanently overwrites dev->req_tag_bits with -EIO even after the device
later resumes to D0.

For a sibling in D3hot, hardware PCI_EXP_DEVCTL_EXT_TAG is cleared and
req_tag_bits is cached as 5, but runtime resume restores the pre-suspend
PCI_EXP_DEVCTL with Extended Tags re-enabled while the cache remains at 5.
In addition, a non-zero error from pcie_capability_read_word() returns early
without updating dev->req_tag_bits.  Follow-up commit "PCI: Enable 10-Bit
Tag support for PCIe Endpoints" handles the non-zero read error path, but
still poisons req_tag_bits on D3cold devices and leaves saved state stale
for D3hot devices.

[Severity: Medium]
Should pci_configure_extended_tags() also call pcie_update_saved_devctl()
when clearing PCI_EXP_DEVCTL_EXT_TAG?

Already-enumerated peer devices have PCI_EXP_DEVCTL saved in
dev->saved_cap_space by pci_bus_add_device() or runtime suspend to D3hot.
Clearing PCI_EXP_DEVCTL_EXT_TAG in hardware and caching req_tag_bits =3D 5
without updating the saved copy means a later pci_restore_state() on resume
or error recovery writes Extended Tags back into hardware, breaking the
quirk_no_ext_tags() workaround while pcie_req_tag_enabled() remains stuck
at 5.

[Severity: Medium]
Is it safe for pci_configure_extended_tags() to call pci_cache_tag_bits()
on live sibling devices without synchronizing against pci_reset_function()?

quirk_no_ext_tags() walks bridge->bus under pci_bus_sem alone, whereas
pci_reset_function() (for example from sysfs reset_store()) holds
device_lock(&dev->dev) and pci_cfg_access_lock(dev).  Because kernel
pci_read_config_word() does not wait on dev->block_cfg_access, the two
paths run concurrently with no shared lock:

CPU0                              CPU1
quirk_no_ext_tags()               reset_store()
  pci_walk_bus(bridge->bus, ...)    pci_reset_function(dev)
    pci_configure_extended_tags()     pci_dev_save_and_disable(dev)
                                      __pci_reset_function_locked(dev)
      pci_cache_tag_bits(dev)
        pcie_read_req_tag_bits()  <-- reads 0xffff during reset
      WRITE_ONCE(req_tag_bits, -EIO)
                                      pci_dev_restore(dev)

After reset and restore finish, dev->req_tag_bits remains permanently -EIO
and downstream P2PDMA checks reject the device; conversely, if CPU0 clears
PCI_EXP_DEVCTL_EXT_TAG after pci_dev_save_and_disable() and caches 5,
pci_dev_restore() re-enables Extended Tags in hardware while the cache
stays at 5.  The same permanent -EIO poisoning also happens without a reset
race if a walked sibling is runtime-suspended in D3cold.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224073101.7575=
70-1-cchihchien@google.com?part=3D4
