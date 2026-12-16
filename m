Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465265;
	b=j+bsQ9xOChHSiLvVY2v2IBnKfo9riFPeqs2S51bAWr4bXDlMpfrRHPxiRZlYabKYPcZf
	 jfavTvJ5flAwAarAwpGUnzJeHbzimPUMOleIzbRhJ1ddiX1UKbhrwnycYtR/l68auJxE7
	 rb5mEhAu1/AIUGDEaWmC0fGgjvwd6PJVHwGXxHOWhf+MsHNbS76bCPKuJj+GCyXFrryow
	 566kwFFgKlKBeCOl2zd4FURPpw6NFCSg6anAkldrn8hZOQEp8icJ6gA/MZ9ECe0vr1AxJ
	 fHyYFX/FlmwkOSS3A0nDELR9Pva9wWLe9p8zi1ETteJqWWefPEGsn2JfgcE1cwLLIfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tbcBv7c0TxIEeRHEs87ECd5bKd95lIHxW1Z5UkrUANI=;
	b=BycYzpHUaNEI7n0AyQUpXcMYJ6gqUIvGpTtosYgNJnVKujPNjJF5x+Rva4+ODBakU1QH
	 AMvYUxR+LWtx/1Jrjnvag1wWS2f0NOLJJ1C4G+xDGDmrvH61DvVqszLEeRwYJa8Kfacx7
	 MhfkPxYj6nWvhRTNPmlN4pLP+iimmUAWUUWTHPOAnaCr8HhDMbImDxeKpOf3uuNPfWIos
	 onyna1KXFw/OtJHEqKCVtiT02MPUPcA9rqEqtn6/Oc6/Qf296AskyCNC0klPPfBJjSJ2x
	 r8oDygJdil3HdzUHgbEeco8QpQd0VcyGeYJna8cCDP8HcuYpjBfDHMyUBAmjNJFeNLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5Zgv470;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2A3606A321
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 23:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5Zgv470
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCC0C1F01562;
	Wed, 16 Dec 2026 23:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465264;
	bh=tbcBv7c0TxIEeRHEs87ECd5bKd95lIHxW1Z5UkrUANI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C5Zgv470oiAo0TV/47RmuZ9445FgOMvhnDiIhsc0tsYrJSx1lZAQQ56y+Ztw8Fbx7
	 uAaKOxK1YLk6NYX8h7oJ0qWHH9PCl6gXnm2HATRSEaWYA8+1ZFimfyqFY30GEtwTeh
	 vxhyBrlmTfdI9e7C24XdO32x1ZawaS582CH7EWFnWExyy7/2KizDGpu/cACvHVs+VC
	 iar8sxgw20hbmg7RIsjurZie07E9Y2V6eZkrqMJs8ADwMx3PjPbW2YCKuBRqVWAWvp
	 2uUy+R4cWdTqZWO11o/XeBkEY0sbg9sfBesQL4Zp2JGvG2H7S6pQ88YZyZtQjd4GUG
	 ETQAM2pTzaelQ==
Message-ID: <sashiko-outbox-274201@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] PCI: mvebu: Assert PERST# during Secondary Bus Reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261216234135.270591-1-rosenp@gmail.com>
References: <20261216234135.270591-1-rosenp@gmail.com>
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
Date: Wed, 16 Dec 2026 23:54:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] PCI: mvebu: gpiod_set_value() under pci_lock sleeps on
  open-drain reset GPIOs
- [Medium] PCI: mvebu: gpiod_set_value() under raw pci_lock can nest
  spinlock_t
- [Medium] PCI: mvebu: PERST# deassertion on bus reset ignores DT
  reset-delay-us
--

commit 5773a425acc50d305613e6056848c40ff10f5f75
Author: Rosen Penev <rosenp@gmail.com>

PCI: mvebu: Assert PERST# during Secondary Bus Reset

This commit asserts the port's reset GPIO (PERST#) alongside
PCIE_CTRL_MASTER_HOT_RESET during a Secondary Bus Reset on the emulated
bridge, provided the GPIO cannot sleep.

> diff --git a/drivers/pci/controller/pci-mvebu.c b/drivers/pci/controller/=
pci-mvebu.c
> index 4e9544d616226..b08c1aa42b126 100644
> --- a/drivers/pci/controller/pci-mvebu.c
> +++ b/drivers/pci/controller/pci-mvebu.c
> @@ -775,12 +775,23 @@ mvebu_pci_bridge_emul_base_conf_write(struct pci_br=
idge_emul *bridge,
> =20
>  	case PCI_INTERRUPT_LINE:
>  		if (mask & (PCI_BRIDGE_CTL_BUS_RESET << 16)) {
> +			bool reset =3D new & (PCI_BRIDGE_CTL_BUS_RESET << 16);
>  			u32 ctrl =3D mvebu_readl(port, PCIE_CTRL_OFF);
> -			if (new & (PCI_BRIDGE_CTL_BUS_RESET << 16))
> +
> +			if (reset)
>  				ctrl |=3D PCIE_CTRL_MASTER_HOT_RESET;
>  			else
>  				ctrl &=3D ~PCIE_CTRL_MASTER_HOT_RESET;
>  			mvebu_writel(port, ctrl, PCIE_CTRL_OFF);
> +
> +			/*
> +			 * Some devices only fully reset on PERST#, so hold it
> +			 * for as long as the Secondary Bus Reset is set. Config
> +			 * writes run under pci_lock, so only a reset GPIO that
> +			 * can't sleep is usable here.
> +			 */
> +			if (port->reset_gpio && !gpiod_cansleep(port->reset_gpio))
> +				gpiod_set_value(port->reset_gpio, reset);

[Severity: Medium]
Can gpiod_set_value() still sleep here if reset-gpios is configured as
open-drain in DT?

gpiod_cansleep() only checks desc->gdev->can_sleep, which is false for
gpio-mvebu.  Without .set_config, gpiolib emulates GPIO_OPEN_DRAIN via
mvebu_gpio_direction_input/output() -> pinctrl_gpio_direction(), which
acquires sleeping pinctrl mutexes under pci_lock with IRQs disabled.

This also fires on any PCI_BRIDGE_CONTROL write (such as
pci_scan_bridge_extend() during boot), not just when
PCI_BRIDGE_CTL_BUS_RESET changes.

[Severity: Medium]
Is !gpiod_cansleep() enough to call gpiod_set_value() under
raw_spinlock_t pci_lock?

gpiod_cansleep() only means the chip does not sleep on non-RT kernels;
non-sleeping providers like gpio-latch or a default MMIO gpio-regmap
still take a regular spinlock_t in .set().

Nesting a spinlock_t under pci_lock triggers a lockdep invalid wait
context splat under CONFIG_PROVE_RAW_LOCK_NESTING and sleeps in atomic
context on PREEMPT_RT.

[Severity: Medium]
Does deasserting PERST# here ignore the DT reset-delay-us property?

During bring-up, mvebu_pcie_powerup() sleeps for reset-delay-us after
deasserting port->reset_gpio, which boards like armada-385-atl-x530.dts
set to 400 ms on a non-sleeping GPIO.

After Secondary Bus Reset, pci_bridge_wait_for_secondary_bus() only
waits pci_bus_max_d3cold_delay() (100 ms by default), so config reads
from pci_dev_wait() can hit the device before its settle window
completes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216234135.2705=
91-1-rosenp@gmail.com?part=3D1
