Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665345;
	b=tBXl/C32wbq+8IGlD9MBDBjHh4C7nAbvFd110FJDPBTp3MWlOh75nmRN9gP+aJ/ecBhX
	 u/IBvBPiHS/5efVxAbJcRk6YrJ4UKnEyoc2RvknpWdihQUNcx0E6YpzOXEvrhoU5mv9Hy
	 /VJmx8Wre9rj/OdufTal5zrbA/J6jmMwK7mWu9Kvou64tBhNkX5BBknQV8uJPHA5K1hu8
	 Obe+Mkxo+a0lPQfF64oeh8Eql73v7r+9PFcBmxbv1GURS5cL2dE+byJvHzTHXqKJzi/PF
	 AOhU7O2VxpD+is/TRuZjXEDqa4E9hmVgzv6SzwKWx93Yh6QmepFZ2sk0+InG4/pZ0jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665345;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bT+YvvVz3E6l1+skPRG018hycxnPGJq3tcNJgfxzTYE=;
	b=qz1QXBBKIX2pDPyVuKBiVHToUuKzq7Tt7xtMQZHu8f+6hHjat8kpGVgX1jO3AQCDqJVp
	 UfgwjoyrG9Z2+uX7K1kz3+hkG/NjSIXlLMQ181S0wb5QbBh8PP0Fb1P2Zm1zI/3quh+m0
	 SFZUk/hiFsnI+JbzBq3gNsG5opMI0IYVjQBADaQnTqfpVEMBj346N6WCcfYBVIq9bbUET
	 UVTxNZ0X3CyWHw9s3Rh2S0YNHsyBIQFvrhEqQCHRiFDuD+pLKKOHyXsnXy6j6/IDrkH44
	 yOpWtQWt2e94jsVqwSMMr1j7p7lPLXZv8myD8QYAmz7mvdtMsb+asx7aD45xvjTdKyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWIgxVoV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD79E606A339
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 07:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWIgxVoV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DD7E1F000DB;
	Sat, 19 Dec 2026 07:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797665345;
	bh=bT+YvvVz3E6l1+skPRG018hycxnPGJq3tcNJgfxzTYE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hWIgxVoVcD0YcJP98gnt1vrnCbPkgmlfF4/zqpijRWm0nLD1R85hgn6pPscIeAbzZ
	 JLljWmCNlQAiVi3mQIL9zPOWK/pIwcguCkaPEbm9Fq2SjBLyNC+wDC8xeyoOTIeKbD
	 B02cKyvOdm+p56xsSHuRTDq37l+t1PnetB/jgpMMQnZLAwwWx0Jprh8RJdBCINfYB7
	 36cLpjTsuOgXnpsz+f4rY/KS0c7ROh2DtQwFVfwRJ3jm1jjzd4YQurwWbB/kNp25FN
	 MaC5lvc++khP0JSiqpd3kz+Jm0+igQ4BBKQTsNRyLOUnfNVyFGOjtSTZnL8H827tWj
	 R2yqHY+oova/g==
Message-ID: <sashiko-outbox-279182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 9/9] PCI: pciehp: Clear 10-Bit Tag Requester Enable on
 removal
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpaC1DaGllbihDQykgQ2hpZW4=?= <cchihchien@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261218072840.122022-10-cchihchien@google.com>
References: <20261218072840.122022-1-cchihchien@google.com>
 <20261218072840.122022-10-cchihchien@google.com>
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
Date: Sat, 19 Dec 2026 07:29:05 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] PCI: pciehp_unconfigure_device() permanently demotes Root
  Port 10-bit tags
- [Medium] PCI: pcie_clear_devctl2_and_saved() races with
  host->reset_root_port()
- [Medium] PCI: lockless saved_cap_space walk in
  pcie_clear_devctl2_and_saved() races
- [Low] PCI: pciehp: req_tag_bits update masks
  pcie_clear_devctl2_and_saved() errors
- [Low] PCI: pci_store/load_saved_state() miss dev->pcie_cap_lock on
  PCIe state
--

commit 830c4f056b105cc0fa7d052843a5d13d76d05a6c
Author: Chih-Chien(CC) Chien <cchihchien@google.com>

PCI: pciehp: Clear 10-Bit Tag Requester Enable on removal

This patch adds pcie_clear_devctl2_and_saved() to clear PCI_EXP_DEVCTL2 bits
in hardware and saved PCIe capability state under dev->pcie_cap_lock, and
calls it from pciehp_unconfigure_device() to disable 10-Bit Tag Requester on
the upstream Root Port when a hotplug slot is unconfigured.

Link: https://lore.kernel.org/linux-pci/aoAUGPdr9nKj7OZm@wunner.de/

> diff --git a/drivers/pci/hotplug/pciehp_pci.c b/drivers/pci/hotplug/pcieh=
p_pci.c
> index 65e50bee1a8c0..b95b88415dcaf 100644
> --- a/drivers/pci/hotplug/pciehp_pci.c
> +++ b/drivers/pci/hotplug/pciehp_pci.c

[ ... ]

> @@ -137,5 +137,21 @@ void pciehp_unconfigure_device(struct controller *ct=
rl, bool presence)
>  		pci_dev_put(dev);
>  	}
> =20
> +	/*
> +	 * Firmware may have enabled 10-Bit Tag Requester on the Root Port for
> +	 * the removed device.  Clear it in hardware and in saved state so a
> +	 * subsequently hot-added device that only supports 8-bit Completer
> +	 * Tags will not receive 10-bit-tagged Config Requests during
> +	 * enumeration, even after a Root Port reset and pci_restore_state().
> +	 */
> +	rp =3D pcie_find_root_port(ctrl->pcie->port);
> +	if (rp && (rp->devcap2 & PCI_EXP_DEVCAP2_10BIT_TAG_REQ)) {
> +		if (pcie_clear_devctl2_and_saved(rp,
> +						 PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN))
> +			pci_info(rp, "disabling 10-Bit Tag Requester on hot-remove\n");
> +		if (READ_ONCE(rp->req_tag_bits) > 8)
> +			WRITE_ONCE(rp->req_tag_bits, 8);
> +	}

[Severity: Medium]
Does clearing PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN here permanently demote the
Root Port to 8-bit tags until reboot?

pci_configure_tags() only enables 10-bit tags on PCI_EXP_TYPE_ENDPOINT, and
pciehp_configure_device() never re-enables 10-Bit Tag Requester on the Root
Port.  Because any hot-remove or transient link-down via
pciehp_handle_presence_or_link_change() runs this path and also clears the
saved state, Root Port outbound Non-Posted Request tag concurrency drops 3x
(from 768 tags to 256) until reboot, throttling host-initiated MMIO reads a=
nd
AtomicOps to remaining sibling devices behind a switch and to any newly
hot-added 10-bit-capable device.

[Severity: Medium]
Can pcie_clear_devctl2_and_saved(rp, ...) race with host->reset_root_port()
and access an unclocked, reset-asserted Root Port?

When ctrl->pcie->port is a Switch Downstream Port,
pciehp_unconfigure_device() holds pci_rescan_remove_lock and the downstream
port's reset_lock, but neither device_lock(&rp->dev) nor
pci_cfg_access_lock(rp).  Concurrently, a bus or bridge reset on rp calls
host->reset_root_port() without holding rp->pcie_cap_lock:

CPU0                              CPU1
pciehp_unconfigure_device(sdp)    pcibios_reset_secondary_bus(rp)
  ...                               host->reset_root_port(host, rp)
  pcie_clear_devctl2_and_saved()      clk_bulk_disable_unprepare(...)
                                      reset_control_assert(...)
    spin_lock(&rp->pcie_cap_lock)
    pcie_capability_read_word()   <-- unclocked DBI MMIO access

On DesignWare hosts such as Rockchip (rockchip_pcie_rc_reset_root_port()) a=
nd
Qualcomm (qcom_pcie_reset_root_port()), dw_pcie_own_conf_map_bus() maps Root
Port config accesses directly to DBI MMIO, so reading or writing
PCI_EXP_DEVCTL2 while clocks are off and reset is asserted can trigger an
External Abort / SError or bus hang.  Note that if pci_cfg_access_lock(rp) =
is
used to serialize this, care is needed when ctrl->pcie->port =3D=3D rp beca=
use
pci_try_reset_slot() takes pci_cfg_access_lock(rp) before pciehp_reset_slot=
()
takes ctrl->reset_lock.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index b70b90f75ef8a..56182e0a288ce 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c

[ ... ]

> @@ -1680,7 +1681,9 @@ static int pci_save_pcie_state(struct pci_dev *dev)
>  	pcie_capability_read_word(dev, PCI_EXP_LNKCTL, &cap[i++]);
>  	pcie_capability_read_word(dev, PCI_EXP_SLTCTL, &cap[i++]);
>  	pcie_capability_read_word(dev, PCI_EXP_RTCTL,  &cap[i++]);
> +	spin_lock_irqsave(&dev->pcie_cap_lock, flags);
>  	pcie_capability_read_word(dev, PCI_EXP_DEVCTL2, &cap[i++]);
> +	spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
>  	pcie_capability_read_word(dev, PCI_EXP_LNKCTL2, &cap[i++]);
>  	pcie_capability_read_word(dev, PCI_EXP_SLTCTL2, &cap[i++]);
> =20

[ ... ]

> @@ -1719,7 +1723,9 @@ static void pci_restore_pcie_state(struct pci_dev *=
dev)
>  	pcie_capability_write_word(dev, PCI_EXP_LNKCTL, cap[i++]);
>  	pcie_capability_write_word(dev, PCI_EXP_SLTCTL, cap[i++]);
>  	pcie_capability_write_word(dev, PCI_EXP_RTCTL, cap[i++]);
> +	spin_lock_irqsave(&dev->pcie_cap_lock, flags);
>  	pcie_capability_write_word(dev, PCI_EXP_DEVCTL2, cap[i++]);
> +	spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
>  	pcie_capability_write_word(dev, PCI_EXP_LNKCTL2, cap[i++]);
>  	pcie_capability_write_word(dev, PCI_EXP_SLTCTL2, cap[i++]);
>  }

[Severity: Low]
Should pci_store_saved_state() and pci_load_saved_state() also take
dev->pcie_cap_lock when copying the PCI_CAP_ID_EXP save buffer?

Both functions memcpy() tmp->cap.data without holding dev->pcie_cap_lock.
With a Root Port bound to xen-pciback (which accepts PCI_HEADER_TYPE_BRIDGE
in pcistub_probe()) while a descendant Switch Downstream Port runs pciehp,
pcistub_put_pci_dev() -> pci_load_saved_state() can race with cap[4] &=3D ~=
clear
in pcie_clear_devctl2_and_saved() and overwrite the cleared
PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN bit right before pci_restore_state().

[ ... ]

> +bool pcie_clear_devctl2_and_saved(struct pci_dev *dev, u16 clear)
> +{
> +	struct pci_cap_saved_state *save_state;
> +	unsigned long flags;
> +	bool cleared =3D false;
> +	u16 ctl2;
> +
> +	save_state =3D pci_find_saved_cap(dev, PCI_CAP_ID_EXP);

[Severity: Medium]
Can this lockless pci_find_saved_cap() walk race with dpc_probe() inserting=
 a
save buffer into rp->saved_cap_space?

pcie_port_device_register() probes PCIE_PORT_SERVICE_HP before
PCIE_PORT_SERVICE_DPC, so hotplug can already run while dpc_probe() calls
pci_add_ext_cap_save_buffer() -> pci_add_saved_cap() -> hlist_add_head() on
the same Root Port without locking or release ordering:

CPU0                            CPU1
pcie_port_device_register(rp)
  pcie_device_init(rp, HP)
    pciehp_probe()
  pcie_device_init(rp, DPC)     pciehp_ist()
    dpc_probe()                   pciehp_unconfigure_device()
      pci_add_saved_cap()           pcie_clear_devctl2_and_saved(rp)
        hlist_add_head(...)           pci_find_saved_cap(rp, ...)
                                        hlist_for_each_entry() <-- data race

On weakly-ordered architectures, _pci_find_saved_cap() can observe the new
head before its next pointer or fields are visible, spuriously returning NU=
LL
(leaving PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN set in saved state for a later
pci_restore_state()) or reading stale slab contents.

> +	spin_lock_irqsave(&dev->pcie_cap_lock, flags);
> +	if (save_state && save_state->cap.size >=3D 5 * sizeof(u16)) {
> +		u16 *cap =3D (u16 *)&save_state->cap.data[0];
> +
> +		cap[4] &=3D ~clear;
> +	}
> +	if (!pcie_capability_read_word(dev, PCI_EXP_DEVCTL2, &ctl2) &&
> +	    !PCI_POSSIBLE_ERROR(ctl2) && (ctl2 & clear)) {
> +		pcie_capability_write_word(dev, PCI_EXP_DEVCTL2, ctl2 & ~clear);
> +		cleared =3D true;
> +	}
> +	spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
> +
> +	return cleared;
> +}

[Severity: Low]
Does returning a plain bool here hide config read and write failures from
pciehp_unconfigure_device()?

A failed pcie_capability_read_word() or PCI_POSSIBLE_ERROR(ctl2) returns fa=
lse
just like an already-clear bit, and a failed pcie_capability_write_word() is
ignored while still returning true.  As a result, pciehp_unconfigure_device=
()
can log that 10-Bit Tag Requester was disabled even if the write failed, and
it unconditionally sets rp->req_tag_bits to 8 instead of reading back hardw=
are
or recording -EIO as pci_configure_tags() does, leaving cached tag width out
of sync with hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218072840.1220=
22-1-cchihchien@google.com?part=3D9
