Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776521;
	b=ejv8qr2DGRHtAgKaWPR4tgDoGiqFfTIKRLAYI7Hgc/6TYlqiqF9IpsrOZXF+vUHQzvwM
	 /stM4qOJtmYtPX79Dy2JSckpvc/AemzGuOIZqQ/6Aq1Xo37Cub7Pnn0+1PDR2OngGZAN1
	 yV0VUDHn0Ea5I6CK9G9BWjnx1FUX8xn+mY2AHm09wY6qAPoFHLCbGO3Zo9hCSGQpUF3w/
	 3HUZhbzfvr4l1cPg1Bb9cjFowQhmp2bxkhuX3M3q6ldbIlNf+YK0wOwYbNqSwCfEx6xPW
	 RzP54xmqH8ZGqoS49jI8or1MGuu3f7+1FK2edHikiPiEwjReeE+pXtbPc/s70+z5jyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776521;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n5/j3fBImRdcwEuHUw5K9w9+DAipTtk19tOnDdeJWLI=;
	b=iD+ZWIZpgOX7Lta43nlmeie569d7pmle08zzfJ/rg98XyE1RgN3bZB4nLgimzQoQ3jvE
	 ecn3d97RQ1Q/7Y6U5wnlK2i8xCGRD9IsMNcZv138P+A9v0dQDV+rNCG6smScx2a0055+r
	 PAC6wozUUZQql5ZHLLQTaZlcLJFYfp/Id9slyM0WW8LS7tB0cKQcAP/PST/A0+klo0/gX
	 KvT5KDQzHp6SvPhJPT/tQyG20Mk0BFBLc28llKicSbzjOoGi7D09Ew+Uwb/eqEtybegC7
	 IGJW2PXBCGHObuXCjjnoDFCBwONK/1w1I9sh1IzUN2YpKHuckfT1yWeewpMu9lSArbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OR8W9tjZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91857606A31A
	for <linux-pci@vger.kernel.org>; Sun, 20 Dec 2026 14:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OR8W9tjZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5653A1F000D9;
	Sun, 20 Dec 2026 14:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797776520;
	bh=n5/j3fBImRdcwEuHUw5K9w9+DAipTtk19tOnDdeJWLI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OR8W9tjZB4/9Q1GIfewXg71Om22VsCtDx+9W1kPSSGplWqfBNqdAQl6NHhuKhF0af
	 43hLjeMNMQnAdmCaVKkp5yb/4+z09eSE8hhrA7DvIHLF2qZfkVQyfoeQ7F1DH7Eqqq
	 vbbl1Rv23sWQk6Lsqr0LyhJyePgPKigoKgsPkypgYuz+xQkZIFbqb65msp3ZUbVRHy
	 lIXnc5k1DH922XsKc3bF6h+uM8+S9wdU4jkorPoODw6u7cLugXx2rNVzxcjvQ1fEL6
	 eHt6ulnosL0UPdxvSQ7+dVu6v+3ZjOctG6TltTrXlc3SPgsOvUyI9exAu4Vt8jzAPZ
	 dHz1UEYbOajRg==
Message-ID: <sashiko-outbox-280421@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] PCI: shpchp: Fix poll timer teardown and cleanup
 ordering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Runyu Xiao" <runyu.xiao@seu.edu.cn>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261220141115.4186657-1-runyu.xiao@seu.edu.cn>
References: <20261220141115.4186657-1-runyu.xiao@seu.edu.cn>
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
Date: Sun, 20 Dec 2026 14:21:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] PCI: shpchp: pci_hp_deregister() before draining slot->wq in
  cleanup_slots()
- [Medium] PCI: shpchp: free_irq() before masking interrupts in
  shpchp_release_ctlr()
--

commit ef672fedd2799cad85f091c392a002f2b49c5e32
Author: Runyu Xiao <runyu.xiao@seu.edu.cn>

PCI: shpchp: Fix poll timer teardown and cleanup ordering

This commit snapshots shpchp_poll_mode into ctrl->poll_mode, shuts down the
poll timer or synchronizes the IRQ before slot cleanup, and reorders slot
workqueue teardown, IRQ deregistration, and interrupt masking during
controller release.

Link: https://lore.kernel.org/r/c7d31a4.1b587.1a18b257651.Coremail.xuhx@hus=
t.edu.cn

> diff --git a/drivers/pci/hotplug/shpchp_core.c b/drivers/pci/hotplug/shpc=
hp_core.c
> index 8d6f8eea599d5..57697807a0c15 100644
> --- a/drivers/pci/hotplug/shpchp_core.c
> +++ b/drivers/pci/hotplug/shpchp_core.c
> @@ -127,11 +127,15 @@ void cleanup_slots(struct controller *ctrl)
>  {
>  	struct slot *slot, *next;
> =20
> +	list_for_each_entry(slot, &ctrl->slot_list, slot_list) {
> +		pci_hp_deregister(&slot->hotplug_slot);
> +		flush_workqueue(slot->wq);
> +		cancel_delayed_work_sync(&slot->work);
> +		destroy_workqueue(slot->wq);
> +	}
> +
>  	list_for_each_entry_safe(slot, next, &ctrl->slot_list, slot_list) {
>  		list_del(&slot->slot_list);
> -		cancel_delayed_work(&slot->work);
> -		destroy_workqueue(slot->wq);
> -		pci_hp_deregister(&slot->hotplug_slot);
>  		kfree(slot);
>  	}
>  }

[Severity: High]
Can calling pci_hp_deregister() before draining slot->wq cause a NULL point=
er
dereference or use-after-free in workqueue handlers?

pci_hp_deregister() calls both pci_hp_del() and pci_hp_destroy(), and
pci_hp_destroy() sets slot->pci_slot to NULL before destroying the pci_slot.
Any work item running concurrently or draining on slot->wq, such as
handle_button_press_event() or shpchp_pushbutton_thread(), calls slot_name()
-> hotplug_slot_name() -> pci_slot_name(slot->pci_slot), which dereferences
slot->pci_slot unconditionally.

Calling pci_hp_del() before flushing and destroying slot->wq and deferring
pci_hp_destroy() until after destroy_workqueue() would unpublish sysfs while
keeping slot_name() valid during drain.

[ ... ]

> diff --git a/drivers/pci/hotplug/shpchp_hpc.c b/drivers/pci/hotplug/shpch=
p_hpc.c
> index 183bf43510a10..b4d1bf6e2187c 100644
> --- a/drivers/pci/hotplug/shpchp_hpc.c
> +++ b/drivers/pci/hotplug/shpchp_hpc.c

[ ... ]

> @@ -539,8 +539,20 @@ void shpchp_release_ctlr(struct controller *ctrl)
>  	int i;
>  	u32 slot_reg, serr_int;
> =20
> +	WRITE_ONCE(ctrl->releasing, true);
> +	if (ctrl->poll_mode)
> +		timer_shutdown_sync(&ctrl->poll_timer);
> +	else
> +		synchronize_irq(ctrl->pci_dev->irq);
> +
> +	cleanup_slots(ctrl);
> +
> +	if (!ctrl->poll_mode)
> +		free_irq(ctrl->pci_dev->irq, ctrl);
> +
>  	/*
> -	 * Mask event interrupts and SERRs of all slots
> +	 * Mask event interrupts and SERRs of all slots and controller after
> +	 * shpc_isr() can no longer run and race on register read-modify-write.
>  	 */
>  	for (i =3D 0; i < ctrl->num_slots; i++) {
>  		slot_reg =3D shpc_readl(ctrl, SLOT_REG(i));
> @@ -552,23 +564,14 @@ void shpchp_release_ctlr(struct controller *ctrl)
>  		shpc_writel(ctrl, SLOT_REG(i), slot_reg);
>  	}
> =20
> -	cleanup_slots(ctrl);
> -
> -	/*
> -	 * Mask SERR and System Interrupt generation
> -	 */
>  	serr_int =3D shpc_readl(ctrl, SERR_INTR_ENABLE);
>  	serr_int |=3D (GLOBAL_INTR_MASK  | GLOBAL_SERR_MASK |
>  		     COMMAND_INTR_MASK | ARBITER_SERR_MASK);
>  	serr_int &=3D ~SERR_INTR_RSVDZ_MASK;
>  	shpc_writel(ctrl, SERR_INTR_ENABLE, serr_int);
> =20
> -	if (shpchp_poll_mode)
> -		timer_delete(&ctrl->poll_timer);
> -	else {
> -		free_irq(ctrl->pci_dev->irq, ctrl);
> +	if (!ctrl->poll_mode)
>  		pci_disable_msi(ctrl->pci_dev);
> -	}
> =20
>  	iounmap(ctrl->creg);
>  	release_mem_region(ctrl->mmio_base, ctrl->mmio_size);

[Severity: Medium]
Can calling free_irq() while SHPC interrupts are still unmasked trigger an
unhandled interrupt storm on a shared INTx line?

shpc_init() registers shpc_isr() with IRQF_SHARED and falls back to shared
level-triggered INTx when pci_enable_msi() fails, while shpc_isr() clears
GLOBAL_INTR_MASK on exit.  Because __free_irq() leaves a shared IRQ enabled
at the interrupt controller when another device still has a handler, an SHPC
event asserting between free_irq() and the SERR_INTR_ENABLE write has no
handler left to clear the RW1C status bits, which can cause the IRQ core to
disable the shared line for sibling devices (or deliver a stray MSI before
pci_disable_msi() when per-vector masking is absent).

Masking the slot and controller interrupts in synchronization with shpc_isr=
()
(and synchronizing the IRQ) before calling free_irq() and pci_disable_msi()
would keep the hardware quiet before removing the handler.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220141115.4186=
657-1-runyu.xiao@seu.edu.cn?part=3D1
