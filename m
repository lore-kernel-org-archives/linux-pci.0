Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557333;
	b=pK4q4KvRSaFbm7fyZaiIgdKt/p1czdS1mmXq63e/csXyggvTjqJGpYVMwPPtSYBTRkyR
	 2PbTVODYt4xA28v+29sUmKQTR20dERsrfQm9Ssy2N5Zq2yIe0rzeqRER9pdEtQA/fzJT/
	 HOducCL6y2+RRkc/7O4ZP/dMZTxk85tdyMw1HXn3EDAZEp8zcEMYCuUNWDyOQ9jCtP+MJ
	 spSEwILF2gsCyc9ERRd9xt3rMezvYMWzAuUusHRCb2Zv51dBI/lzCgs+lhSBhUSAhb0tL
	 ZDvGcxYzLKWsgO8fWlFhuOj837GIakjz9dtwcOU16GuK7RBbKcB/d0jrd04gE+uHQPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557333;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ibqB8Yiy5UNjZt8PHSfLoY202UWdNlaMouScz3qePGY=;
	b=p3m1tQpGTjGKCljMc9IS4Jfl3u0xWW9wY82XRR0WawdyxmpTFttyMpFs7epwpHnu/v1d
	 uj4lyf1RaSKZ1w5y41BCy2ZKjCmtbwE5wVxHatm1NsEgawU8GaR8kb9/ngf1YZGdM0t0G
	 jWiyeO0E5z8Sj6jGkr6aEbcDvZ/++yHVE7hZgeli8r7mVpycwSdJRkWNdFVf40bdPp9iT
	 kYvf2kC20zuPsVVHoboWM/xlRx/+DS2NTWe3bXHzXNE41MQRS2irx756hTF4ERmMJPNhy
	 Bsxbs2+8Ni8drRhivIUV+wMX+HdeEg+CcRyBYYDz90aPbjrwk9lmr4MGMurslYseJaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1RRt6aw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 575E3606A31D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 01:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1RRt6aw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53A91F000D9;
	Fri, 18 Dec 2026 01:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797557332;
	bh=ibqB8Yiy5UNjZt8PHSfLoY202UWdNlaMouScz3qePGY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K1RRt6awb2qb/kBiTc4uGfP0EFjlIjIFObvnwx6/ppQ2dW86L+oxsEnFcoIoGd8tq
	 A6YJwJLlyObTb0pzqko8X7SNqHmUxio0BE/z3y02qQdtSyPPDTalKRJf+rztdy4yI6
	 exFTQmJtZ8J1GOI1p4CHOchQSHl11mCNmJKtWMp7kdwJ5j2w+N2k4LyJzjiIG9PPQS
	 vO+vnsOCCr/8qz7DL3LALu/2wfFxbM988LPCKMoh91vbZs9W/zXFu779eQfL0/tNH/
	 uisv2QRZguqWBuCFvmAU2edrXeoSnxdWmAsgiUv4/sxgbCM3kD9i8F9nyADFNzvwQY
	 iABOBp8HBTknQ==
Message-ID: <sashiko-outbox-276518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] PCI: rockchip-host: Fix hibernation with
 endpoints in D0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261218-b4-rockchip-pcie-hib-v3-1-07d30efb6636@iav.lv>
References: <20261218-b4-rockchip-pcie-hib-v3-0-07d30efb6636@iav.lv>
 <20261218-b4-rockchip-pcie-hib-v3-1-07d30efb6636@iav.lv>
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
Date: Fri, 18 Dec 2026 01:28:52 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] PCI: rockchip-host: rockchip_pcie_restore_noirq() skips
  vpcie12v/3v3/1v8
- [High] PCI: rockchip-host: rockchip_pcie_restore_noirq() leaves PERST#
  as input
- [Medium] PCI: rockchip-host: restore_noirq() leaves GICv3 legacy IRQ
  unmasked
--

commit 7eca6446e3430c8fc76228beccb83ef1fc447f44
Author: Igor Velkov <iav@iav.lv>

PCI: rockchip-host: Fix hibernation with endpoints in D0

This commit skips powering down the Rockchip PCIe host controller on
non-firmware suspend when pci_host_common_d3cold_possible() disallows
D3cold, masks the chained legacy INTx parent IRQ while powered down, and
adds a restore_noirq callback to reinitialize the port after hibernation.

> diff --git a/drivers/pci/controller/pcie-rockchip-host.c b/drivers/pci/co=
ntroller/pcie-rockchip-host.c
> index 1e1556e436b8e..bc55c50dc3819 100644
> --- a/drivers/pci/controller/pcie-rockchip-host.c
> +++ b/drivers/pci/controller/pcie-rockchip-host.c

[ ... ]

> @@ -904,6 +943,20 @@ static int rockchip_pcie_resume_noirq(struct device =
*dev)
>  	return err;
>  }
> =20
> +static int rockchip_pcie_restore_noirq(struct device *dev)
> +{
> +	struct rockchip_pcie *rockchip =3D dev_get_drvdata(dev);
> +
> +	/*
> +	 * The port may be in any state. Drop the PHY, clock and 0.9 V
> +	 * references the driver holds so that resume starts afresh.
> +	 */
> +	if (!rockchip->powered_down)
> +		rockchip_pcie_power_down(rockchip);
> +
> +	return rockchip_pcie_resume_noirq(dev);
> +}
> +
>  static int rockchip_pcie_probe(struct platform_device *pdev)

[Severity: High]
Does rockchip_pcie_restore_noirq() leave vpcie12v, vpcie3v3, and vpcie1v8
physically off after hibernation?

rockchip_pcie_set_vpcie() enables all four supplies at probe, so the
restored image keeps their software enable counts non-zero.  On boards
like rk3399-roc-pc-mezzanine.dts, a boot kernel that does not probe
pcie-rockchip-host drives the GPIO-gated vpcie3v3 supply low.

Neither regulator_pm_ops nor rockchip_gpio_driver restores supply state on
hibernation restore, and rockchip_pcie_restore_noirq() only cycles
vpcie0v9.  The other rails remain off when rockchip_pcie_host_init_port()
runs, causing Gen1 link training to time out with -ETIMEDOUT.

[Severity: High]
Will rockchip_pcie_restore_noirq() leave perst_gpio configured as an input
in hardware?

rockchip_pcie_parse_dt() configures perst_gpio as an output once at probe
via GPIOD_OUT_LOW.  Across hibernation power-off, RK3399 GPIO banks lose
power and port_ddr resets to input, and rockchip_gpio_driver has no PM
restore callback to reprogram it.

If the boot kernel does not probe pcie-rockchip-host,
rockchip_pcie_host_init_port() only calls gpiod_set_value_cansleep(),
which sees GPIOD_FLAG_IS_OUT set in the restored descriptor and writes
only port_dr in rockchip_gpio_set().

PERST# is then never driven as an output, leaving endpoints stuck in reset
so link training times out with -ETIMEDOUT.  Calling
gpiod_direction_output() when reinitializing the port would restore the
direction.

[Severity: Medium]
Can legacy_irq remain unmasked in GICv3 during restore when
rockchip->powered_down is already true in the hibernation image?

If all endpoints were in D3hot during freeze_noirq, the image saves
powered_down =3D true and IRQD_IRQ_MASKED on legacy_irq.  In the boot
kernel, probing the driver unmasks legacy_irq in GICD_ISENABLER, and
PMSG_QUIESCE leaves it unmasked if an endpoint is in D0.

Because irq-gic-v3 does not restore GICD_ISENABLER across
swsusp_arch_resume(), legacy_irq stays unmasked in hardware when
rockchip_pcie_restore_noirq() runs.  It skips rockchip_pcie_power_down(),
and mask_irq() would no-op anyway because irqd_irq_masked() is set.

rockchip_pcie_host_init_port() then asserts pm_rsts and core_rsts, or
disables clocks and vpcie0v9 on failure, while an INTx can still enter
rockchip_pcie_intx_handler() and read PCIE_CLIENT_INT_STATUS on a reset
or unclocked APB bus.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-rockchi=
p-pcie-hib-v3-0-07d30efb6636@iav.lv?part=3D1
