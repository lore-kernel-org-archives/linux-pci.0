Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655013;
	b=G3NSntnIZVnVHJDM0CUoTVRrRWJ32xhygfzX3dbe4MC8MAJYKAvcy0jcOpq+Pk0s1Bct
	 oTmh+i4VGDh97I4/4+8TuHSRiTATBaoZ10ZZ+mob1ygWVenBPSXOvR4k6BG2dv9w8uxyQ
	 vxQiRIzByoaBMjcAVVAhCf7w/wQc2QkYC14wzRBjtZX/T10SS9t/OdCztOCwjtwfR77Jb
	 3CgmLibbFXGKtIJc3nFtBphjywNIpUHapBmBvs3XDW2tdpMUEhm3PXOguA4dG9VNqc9mj
	 HcFElt6kveKksxYHs/B9iPdNbGBx6PrT21WcK+nPy/d+oZhdkXqUtETjn+m5nIieVEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655013;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KEyBN3PQQuXAa9VUIV2MrrPCg5JoR3p/uzGtoVx49E4=;
	b=isLj3ka0/eEaH7JIi0ds+1AaYPSTvSK/UYPF6r3VqRaBF0lR6AANC6DtTHFsvL2j9wZD
	 dwty+yqUk/bUFUNJUQgiRSY+3TC34gbBiD+KfjwBPHpmWwoAeaBOigEuxJJZcAbaofIAv
	 BQ6sY8tazJo4pr+WLmBU9VZF+OBbyBT1sAMKD/7HVphQeafjssFga5//s0EzsayiDyl21
	 iVd1tEJ11S/ZMhY53R7L2vFYph3YKqDAeKeguA6tG9PWRbyd5i286Z46JGbSliiJMyQJO
	 +v3oBJO8lAmTMW6HE2N1oVGbk0N1ePvVu+/B/YOEUw/RRjpTqj1b4y5eo6/Z8qAU3CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2Z+bk5b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79B2606A33E;
	Mon,  7 Dec 2026 14:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2Z+bk5b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19C451F00A13;
	Mon,  7 Dec 2026 14:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655013;
	bh=KEyBN3PQQuXAa9VUIV2MrrPCg5JoR3p/uzGtoVx49E4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C2Z+bk5bJIUvb4ylJwKA7twuYh5ibslce9mN02j1wZf6CnGKfpmxUc/1R62ZOYAPD
	 VvoPXGWNqEYWNNi4tt8FpdTSS3krt1ARfSflMeOI48SGHgMaJo6hPDsomsvfsURrnY
	 XTRZqUro8C3t3Vx/3lpqncCUOCCRc24Vc1eiUYJjBYz7D6Wj0WlJLMieC7BbhE5n04
	 NtOjQxZN+CtvfXdNDYj0FUUounH4NNLosChkXmXCGyKzaG03Znq7WzhBXgMdswRhqC
	 4lsSKfmWdyuoV/Yku/2yZf6G3GtTnfftWQ3ELYIPXclASkbMyxiGkxVKGP0ILSHeGo
	 HXNd/huceD+NA==
Message-ID: <sashiko-outbox-254283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 10/14] vfio/pci: Reset PCIe TPH state on device open
 and close
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chengwen Feng" <fengchengwen@huawei.com>
Cc: kvm@vger.kernel.org, linux-pci@vger.kernel.org
In-Reply-To: <20261207114818.44003-11-fengchengwen@huawei.com>
References: <20261207114818.44003-1-fengchengwen@huawei.com>
 <20261207114818.44003-11-fengchengwen@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:50:12 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vfio/pci: unsynchronized pcie_disable_tph() races with
  external PCI resets
--

commit fb2f7a1406abf2b44af4464440624dc43815cc2e
Author: Chengwen Feng <fengchengwen@huawei.com>

vfio/pci: Reset PCIe TPH state on device open and close

This commit calls pcie_disable_tph() in vfio_pci_core_enable() before the
device reset and in vfio_pci_core_disable() before tearing down IRQs, to
clear stale PCI core TPH state across VFIO open/close cycles.

> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci=
_core.c
> index 4cecccfaa0ec4..919d400350c25 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c

[ ... ]

> @@ -595,6 +596,9 @@ int vfio_pci_core_enable(struct vfio_pci_core_device =
*vdev)
>  	if (ret)
>  		goto out_power;
> =20
> +	/* Reset TPH state for new user session */
> +	pcie_disable_tph(vdev->pdev);
> +
>  	/* If reset fails because of the device lock, fail this path entirely */
>  	ret =3D pci_try_reset_function(pdev);
>  	if (ret =3D=3D -EAGAIN)
> @@ -706,6 +710,9 @@ void vfio_pci_core_disable(struct vfio_pci_core_devic=
e *vdev)
>  	/* Stop the device from further DMA */
>  	pci_clear_master(pdev);
> =20
> +	/* Reset TPH state on user session exit */
> +	pcie_disable_tph(vdev->pdev);
> +
>  	vfio_pci_set_irqs_ioctl(vdev, VFIO_IRQ_SET_DATA_NONE |
>  				VFIO_IRQ_SET_ACTION_TRIGGER,
>  				vdev->irq_type, 0, 0, NULL);

[Severity: Medium]
Can these pcie_disable_tph() calls race with a concurrent external PCI
reset?

Both vfio_pci_core_enable() and vfio_pci_core_disable() run under only
vdev->vdev.dev_set->lock, without pci_cfg_access_lock(pdev).  An external
reset via sysfs (reset_store() -> pci_reset_function()) holds
device_lock(&pdev->dev) and pci_cfg_access_lock(pdev), not dev_set->lock.

pcie_disable_tph() writes PCI_TPH_CTRL via pci_write_config_dword() (which
ignores pdev->block_cfg_access) and clears pdev->tph_enabled without any
locking, while pci_save_tph_state() and pci_restore_tph_state() also read
pdev->tph_enabled unlocked:

CPU0 (reset_store)                CPU1 (vfio_pci_core_disable)
pci_reset_function()
  device_lock(&pdev->dev)
  pci_cfg_access_lock(pdev)
  pci_save_tph_state()
    sees pdev->tph_enabled =3D=3D 1
  __pci_reset_function_locked()
                                  pcie_disable_tph()
                                    sees pdev->tph_enabled =3D=3D 1
                                    pci_write_config_dword(..., 0)
                                      <-- config write mid-reset
  pci_restore_tph_state()
    sees pdev->tph_enabled =3D=3D 1
    restores enabled PCI_TPH_CTRL
                                    pdev->tph_enabled =3D 0
                                      <-- sw/hw TPH state desync

Besides writing PCI_TPH_CTRL mid-reset, this leaves hardware TPH enabled
while pdev->tph_enabled is 0.  If CPU1 then fails pci_dev_trylock(pdev) (or
pci_try_reset_function() returns -EAGAIN in vfio_pci_core_enable()), later
pcie_disable_tph() calls return early and hardware TPH stays enabled.

Wrapping the pcie_disable_tph() calls with pci_cfg_access_lock(pdev) and
pci_cfg_access_unlock(pdev) would serialize them with pci_reset_function()
without blocking on device_lock(&pdev->dev) during pci_device_remove().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114818.4400=
3-1-fengchengwen@huawei.com?part=3D10
