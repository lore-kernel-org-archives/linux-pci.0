Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513857;
	b=nLpKjdcL9depfu7Mp5m5px1rOnyYhtUtoD0tToSo7KCpsu7d7hYs3bHl2KApXLKeOeJA
	 Fj+oAY28j3cq+TFgXHdxS/Uini9Y8VwT8aRbikw6bC2KFMravNnrEWHnSp+MfLjwCnJ7Y
	 WBSopRb0Sk2qnxZM1Z/78PLljiW+h0tL0ylKsCZPiLfkszCxvNySCPRCe+fF6vgZqkklw
	 b5r7fdvxpP3ayUAz9iBOBL6hZG+IlJ28IB2pa4yE6HK/VDIIZYfjZZcWq+g+fq+SD7ud3
	 5KnOBdrIV0nypMcj6+I3uAPdbh569j5WpEXju+i4E8bngRmPb9wdSlkX0j9lEgoXfaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513857;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3B10yIUIqOGpwt7AnQrYQALygW4uI22PQ8XwDhuVKKI=;
	b=HgHxSR2tWUzexVgI1AbQcNyiIxwzzSBNVqtdqYW/MJgUX2285wk8oo5vazzMrGUhFg3W
	 rJ326PGCNj3P8uNO/7vJBH9Xu8uiZSvIgYo2ShPxGzV5CPXRQPh+ltPePFOhxX3y/9xkp
	 JGR1wxoyFb4zdCDReQ1WLIWfudXhFAowJS+VsPbUyKPMdzIi1oD0vask7T0LR/0LW7lk2
	 qDCTa1i3O1ztPhCCq4aP76sDvOdLYKW8Jmsrrjlh+zyvZSuagRljdjDjDzq80LEAh0vw1
	 e5P0VVLrr5DzsdQOPO8c0CqsuAoDCWwsCvz5A5lzWlhS60bhi41yF4KArTmTDWjUx0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWOwhFzt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F222A606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 13:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWOwhFzt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75DA11F00936;
	Thu, 17 Dec 2026 13:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513856;
	bh=3B10yIUIqOGpwt7AnQrYQALygW4uI22PQ8XwDhuVKKI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jWOwhFztP3tJhXkUVxQmpHXb7f6DWIgifJ2PMyB2UpT77Q7Npx1aRCvla6/ir8Gwl
	 lUuH93/v2vXvMsvWLxtBnVc8gP1ktlHLrTn/bupHSELHX0NntoJF07oBPdH7UkPjzC
	 w9CwVboPYyBN1ihMef7GPC7lT36DKrYKkfmb38QPFSa2SDD5MFuD0zkAq2zPZyfNIv
	 CSzR2hM9q0RapQMF7JHaQ4vJLRZEXpncqk9qq8FvoFwAuKVR4WpougVmv/jh7lPmLj
	 Bo2eWqLe066VUcS24/REyXWBARfL6pRaakpCLfpapmS1mglsL98cdXe+LD9VNJzYOC
	 w4AwFMkLeV9gA==
Message-ID: <sashiko-outbox-275349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: pciehp: Power on an occupied slot whose power
 control reads off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fernand Sieber" <sieberf@amazon.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261217131140.84093-1-sieberf@amazon.com>
References: <20261217131140.84093-1-sieberf@amazon.com>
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
Date: Thu, 17 Dec 2026 13:24:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI: pciehp: pcie_init() powers on empty, open-MRL, or
  disconnected slots
- [Medium] PCI: pciehp: pcie_init() leaves Slot Status bits set after
  PWR_ON write
--

commit 7600ca039e376c3181e14fcd62cb6c00a9722d26
Author: Fernand Sieber <sieberf@amazon.com>

PCI: pciehp: Power on an occupied slot whose power control reads off

This commit updates pcie_init() to turn on slot power and the power
indicator when a slot starts in ON_STATE with Power Controller Control
reading off.

> diff --git a/drivers/pci/hotplug/pciehp_hpc.c b/drivers/pci/hotplug/pcieh=
p_hpc.c
> index 4c62140a3cb44..256c2d5578a07 100644
> --- a/drivers/pci/hotplug/pciehp_hpc.c
> +++ b/drivers/pci/hotplug/pciehp_hpc.c

[ ... ]

> @@ -1082,6 +1085,17 @@ struct controller *pcie_init(struct pcie_device *d=
ev)
>  		if (!pciehp_card_present_or_link_active(ctrl) && poweron) {
>  			pcie_disable_notification(ctrl);
>  			pciehp_power_off_slot(ctrl);
> +		} else if (ctrl->state =3D=3D ON_STATE && !poweron) {

[Severity: Medium]
Can this energize an empty, open-MRL, or disconnected slot?

ctrl->state is ON_STATE whenever subordinate->devices is non-empty from
earlier enumeration.  When poweron is 0, this else-if runs without checking
pciehp_card_present_or_link_active(ctrl) > 0 or MRL_SENS(ctrl) as
__pciehp_enable_slot() does.

If the card was removed or the MRL is open before probe, this powers on an
empty or unlatched slot and triggers a spurious power-off cycle in
remove_board().

On a surprise-removed port, pciehp_get_power_status() reads 0xffff from
PCI_EXP_SLTCTL, which matches PCI_EXP_SLTCTL_PWR_OFF (poweron =3D 0), so
this also logs and issues writes to a dead port.

Guarding this branch alone still strands stale devices when power stays
off, because __pciehp_disable_slot() skips remove_board() while
pciehp_disable_slot() sets ctrl->state to OFF_STATE.  Checking presence and
MRL here and fixing __pciehp_disable_slot() would cover both cases.

> +			u16 cmd =3D PCI_EXP_SLTCTL_PWR_ON, mask =3D PCI_EXP_SLTCTL_PCC;
> +
> +			if (PWR_LED(ctrl)) {
> +				cmd |=3D PCI_EXP_SLTCTL_PWR_IND_ON;
> +				mask |=3D PCI_EXP_SLTCTL_PIC;
> +			}
> +			ctrl_info(ctrl, "Slot #%d: Device present but power off, turning powe=
r on\n",
> +				  PSN(ctrl));
> +			pcie_disable_notification(ctrl);
> +			pcie_write_cmd(ctrl, cmd, mask);

[Severity: Medium]
Can this PWR_ON write leave stale event bits set in PCI_EXP_SLTSTA?

pcie_init() clears PCI_EXP_SLTSTA earlier, before this POWER_CTRL(ctrl)
block, and pcie_init_notification() does not clear it again.  If toggling
PCC from off to on latches DLLSC or PDC (or CC when NO_CMD_CMPL(ctrl) is
set), those bits remain set when notifications are enabled.

Because ctrl->state is ON_STATE, pciehp_handle_presence_or_link_change()
treats a latched DLLSC or PDC as a surprise removal and tears down the live
device at boot.  In MSI mode, a left-set status bit can also block
subsequent edge-triggered hotplug interrupts.

Clearing PCI_EXP_SLTSTA after the POWER_CTRL(ctrl) block, similar to
pcie_clear_hotplug_events(ctrl) in pciehp_resume_noirq(), would prevent
probe-time power writes from leaking spurious events.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217131140.8409=
3-1-sieberf@amazon.com?part=3D1
