Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462805;
	b=wkmxTjOITSTwQzTmxju46PdrnQrnaiAl6k7DqnmIjNkDTCGmncffBaOXjrWbvMJyEWyd
	 71GuyVXfjSUCLnTYwN7qo3ozKyFjjVjOE3T+IhKIR7ykvfOzsfrSJdz0cM7C300CjndAR
	 ZWsvafbkwVnto6HL6BTXXhmVCRCnDPHC5c//WI1LdP9OPuiv1z5qCpv3ELqvV7PZBo7yh
	 PZxsBUZ4FT5seyGIgMlPSpVvM6pzhtoIQ9ekQ22DxHETTbMPg4S1qoBYmFjlPYYIZLX5F
	 ikxDXydKBCYiYunwDnyGbWdh1YHifO7rqyNbXY8Eqws9doRU0xbZf4fQqcE72xT/33Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ndDv+eZh23XS3uva5/f2tuD4Y7IXY2Et0628HrkTUss=;
	b=oUYWI903iQpFpxAs1URlfpwoKkWVHQ00a/CnrKf0Pc+gk6riCRndBHg8dsAHGKlzM5pn
	 Mb/CN3/7eXnOU9Ds7l06i4WVfX7WMVP3Uzyn9n48L1FMobYaUkbDxHvkWnQiwJEEUAwk8
	 uAUIqU2XuuAx3qif6Cyr7f5yE0o8EkDIf0GnKLXbYOxxU2ntNR8fLeeTtXLPNWJcf9uiQ
	 MH4rLxmxuJIDLZL6QkErdE3a849UP/V7IqfTZzShjqMLBa/amxb/7AtsGdD3vWtD70z8r
	 QdnM7TpZt1Y+Vll7FqwqGAWVye0VUrBZUp0NHvxl6F/vAs+/h8Rc7wVIoUxgJ8gKPmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPsCdz1Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828EA606A687
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 13:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPsCdz1Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B77C1F000DB;
	Mon, 28 Dec 2026 13:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462805;
	bh=ndDv+eZh23XS3uva5/f2tuD4Y7IXY2Et0628HrkTUss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UPsCdz1QBHpqivcr8VlPXzxiPRwDVK5sVaHdamLWWwYUdriYsi0mekT14dwqeI5G5
	 FQ465jjGgoLy2tvRE3HLhcJdBgBKStyHYarGcu/7aXyQcYclofyrjbwU25puQ6kL+k
	 DE4K6JFeQsTEFWvary1dQIsMlDGYYSjkfAAO+Z4uV6/xT26jOld3GT/9LY6Us37pni
	 NAUYXmTVldLCqkt8fIr1///YmUkV5dOhoweFZZ4yOPXa0C5TKcQVDe5jL9N31aSptx
	 TNgj5uZ2cLVVeatcLC3U4WqbNAf4+spxTOK9o3uTu1aLRkx+WTCfe+UoPx+hCy4jp+
	 LwXcmk48MVp2A==
Message-ID: <sashiko-outbox-290402@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] PCI: pciehp: Fix deadlock between reset_lock and
 pci_rescan_remove_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Zhu" <zhujia.zj@bytedance.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261228124405.16736-3-zhujia.zj@bytedance.com>
References: <20261228124405.16736-1-zhujia.zj@bytedance.com>
 <20261228124405.16736-3-zhujia.zj@bytedance.com>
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
Date: Mon, 28 Dec 2026 13:00:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI: pciehp: concurrent SBR before pci_scan_slot() lacks 1s
  readiness wait
- [Medium] PCI: pciehp: SBR events re-enable slot after failed
  pciehp_configure_device()
--

commit fe14879aa1dd1d52d455b41ab5aeb3264eb039c1
Author: Jia Zhu <zhujia.zj@bytedance.com>

PCI: pciehp: Fix deadlock between reset_lock and pci_rescan_remove_lock

This commit releases ctrl->reset_lock before acquiring
pci_rescan_remove_lock and re-acquires it afterwards in
pciehp_configure_device() and pciehp_unconfigure_device() to enforce a
consistent pci_rescan_remove_lock -> ctrl->reset_lock lock ordering.

> diff --git a/drivers/pci/hotplug/pciehp_pci.c b/drivers/pci/hotplug/pcieh=
p_pci.c
> index 65e50bee1a8c0..f6cf4247b26ca 100644
> --- a/drivers/pci/hotplug/pciehp_pci.c
> +++ b/drivers/pci/hotplug/pciehp_pci.c
> @@ -36,7 +36,14 @@ int pciehp_configure_device(struct controller *ctrl)
>  	struct pci_bus *parent =3D bridge->subordinate;
>  	int num, ret =3D 0;
> =20
> +	/*
> +	 * Release reset_lock before acquiring pci_rescan_remove_lock to
> +	 * maintain a consistent pci_rescan_remove_lock -> reset_lock order
> +	 * and avoid deadlocks with concurrent slot resets.
> +	 */
> +	up_read(&ctrl->reset_lock);
>  	pci_lock_rescan_remove();
> +	down_read_nested(&ctrl->reset_lock, ctrl->depth);
> =20
>  	dev =3D pci_get_slot(parent, PCI_DEVFN(0, 0));
>  	if (dev) {

[Severity: Medium]
Can a concurrent Secondary Bus Reset in this new unlocked window cause
pci_scan_slot() to fail on endpoints that need more than 100 ms after
reset to respond?

pciehp_check_link_status() normally runs pcie_wait_for_link() (DLLLA
plus 100 ms) followed by a 1000 ms pci_bus_check_dev() readiness poll.
Dropping ctrl->reset_lock here lets a concurrent pciehp_reset_slot()
(e.g. from reset_subordinate_store()) reset the empty subordinate bus:

pciehp_ist (hot-add)              reset_subordinate_store()
pciehp_check_link_status()
  pcie_wait_for_link()
  pci_bus_check_dev() (1s poll)
pciehp_configure_device()
  up_read(&ctrl->reset_lock)
                                  pciehp_reset_slot()
                                    down_write(&ctrl->reset_lock)
                                    pci_bridge_secondary_bus_reset()
                                    pcie_wait_for_link() (100 ms only)
                                    up_write(&ctrl->reset_lock)
  pci_lock_rescan_remove()
  down_read_nested(&ctrl->reset_lock)
  pci_scan_slot()  <-- single read fails if endpoint needs >100 ms

Because parent->devices is empty, pci_bridge_wait_for_secondary_bus()
returns without calling pci_dev_wait(), and pciehp_reset_slot() only
waits via pcie_wait_for_link() without the 1000 ms readiness poll.

Without Configuration RRS Software Visibility,
pci_bus_generic_read_dev_vendor_id() fails immediately on 0xffffffff or
0x00000000, so pci_scan_slot() returns 0 and board_added() powers off
the slot via set_slot_off().

[Severity: Medium]
Does a concurrent pciehp_reset_slot() in this window also leave reset
link-change events unhandled if pci_scan_slot() subsequently fails,
causing the slot to be re-enabled after set_slot_off()?

Previously, the only up_read(&ctrl->reset_lock) in
pciehp_configure_device() was around pci_bus_add_devices(), after which
pciehp_enable_slot() always transitioned to ON_STATE.  In this new
window, ctrl->state is POWERON_STATE and pci_scan_slot() can fail:

pciehp_ist (hot-add)              reset_subordinate_store()
ctrl->state =3D POWERON_STATE
pciehp_configure_device()
  up_read(&ctrl->reset_lock)
                                  pciehp_reset_slot()
                                    /* state !=3D POWEROFF_STATE */
                                    pci_hp_ignore_link_change()
                                    pci_bridge_secondary_bus_reset()
                                      /* queues DLLSC/PDC */
                                    pci_hp_unignore_link_change()
  pci_scan_slot() -> 0 (-ENODEV)
board_added()
  set_slot_off()
pciehp_enable_slot()
  ctrl->state =3D OFF_STATE
pciehp_ist() (next pass)
  ctrl->state =3D=3D ON_STATE is false  <-- SBR events not ignored
  pciehp_handle_presence_or_link_change()
    pciehp_enable_slot()  <-- re-enables slot

Because ctrl->state is POWERON_STATE during the reset,
pciehp_reset_slot() relies on pciehp_ist() seeing ctrl->state =3D=3D ON_STA=
TE
rather than clearing PCI_EXP_SLTSTA and ctrl->pending_events directly.

Once the failed hot-add sets ctrl->state =3D OFF_STATE, the queued
DLLSC/PDC events fall through to pciehp_handle_presence_or_link_change()
and immediately re-trigger pciehp_enable_slot(), overriding
set_slot_off() and the Attention Indicator fault state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228124405.1673=
6-1-zhujia.zj@bytedance.com?part=3D2
