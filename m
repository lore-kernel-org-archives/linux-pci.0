Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970464;
	b=cvE1e+oiHqupKxu5ydvnOlW5fh6sHvBmk0fvTpwKl/QgJhsQgAaVuQwK5hoMOn1DVraE
	 sHH3dd2dSYO51Jtr13YSAZUQIWf9tGgIBkNtM+8x8eJMqK13nV+NdctlubamIlpx2Ohub
	 IoG/J2IS/LCXY4Ez9NF0HBKzrxXejb1nPw2x0tnjVz/sPUOsl85S7lSeLz7txmPkdA01U
	 dvWMSy7Zp6spTKQTpsm3ecq1Ki+3ahtMBZCl9okhEZQmXSJIx0SG8VNbsBdLDTUsmguIS
	 xUoPHt3jVH9ZKvGiWIq/7Ed+Fza6rGsEI1PTDyhYAoOJijcRaHemYRKCRm2TDFNFd8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970464;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=keEn+PlFycTIIGdlkiLDrs7VlBRJ4vVzvf+ogDs+bjc=;
	b=W14q/tYEj3w2sUHvKuVXwhG1jamyyoemimkKO6AkmRmG8JOGufbSyNpfkHuhu+KoO6ZJ
	 Ewsy3m3pNVwShO9FE2X15SjbczwKF4qBW0HJxgeDXYoBp2VjwBwBV87Ju3Fsb1gNBfWQz
	 joqlSEhrKkYRa3WTkK3pfK6Se4gU8UHdRm+SmJTjuxT3i/Y/uXbi6ISv8K0gGvnUzXae9
	 5d64nOYM8k5LKhmzHuDzMr+4yTSb+rkez3EIAv5IcWmeBkHAJJzsBiuAWFtzjlhFkGUWZ
	 ythGPaLjDPdZvhV1s7aw1i4FKEVYXpqFpRJwZ1AdbxCyHcRBZtHZeC1cCxu5lf01nBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4QdnHo8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10250606A68A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 06:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4QdnHo8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 964B51F0093B;
	Fri, 11 Dec 2026 06:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970463;
	bh=keEn+PlFycTIIGdlkiLDrs7VlBRJ4vVzvf+ogDs+bjc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=G4QdnHo80rEPLOBM3jMALNne/csE1PGTOGRwiMTOr54QuN4bWB7yWwfgmOXPvdvNh
	 zUQ8eSLhg850vUe2w2wrtonN75U5ypKa/IZpCwWuZF9N/EDGCvv06fPh+FyfvgGo6D
	 J0edgIGkKUYeToXvkx2tEpk54vZFB98eXUrBUmK7Eospk1e0doiO58Xg8Gh1S2AgM1
	 KFjiI1hAhpYV1pfBDs7LRq0bx4iXhD164W1KwGtyI3++6Awj80yox6iT4JULK36y7a
	 Ri19WXxAUE1v1D6ftuYjeYvFDna2b3x8PNuC12htLkI285iNHKLiKaPGkk5awwS7IF
	 mSES2GFpHaTWg==
Message-ID: <sashiko-outbox-262679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] PCI: armada8k: Add support for device reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shailesh Rokade" <srokade@marvell.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261211060925.1324058-4-srokade@marvell.com>
References: <20261211060925.1324058-1-srokade@marvell.com>
 <20261211060925.1324058-4-srokade@marvell.com>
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
Date: Fri, 11 Dec 2026 06:27:43 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] PCI: armada8k: reset-gpios polarity breaks CN9130 Clearfog DTS
  nodes
- [Medium] PCI: armada8k: missing IS_ERR check on reset_gpio in
  armada8k_pcie_probe()
- [Medium] PCI: armada8k: missing post-PERST# delay in
  armada8k_pcie_host_init()
- [Medium] PCI: armada8k: armada8k_pcie_probe() deasserts PERST# via
  GPIOD_OUT_LOW
- [Low] PCI: armada8k: includes forbidden legacy header linux/gpio.h
--

commit 6e721f0efc7b2fba49ed1379897e32f997eb8a9b
Author: Shailesh Rokade <srokade@marvell.com>

PCI: armada8k: Add support for device reset

This commit adds optional reset GPIO support to the Armada 8K PCIe
driver to toggle PERST# via gpiod when the link is down during host
initialization.

> diff --git a/drivers/pci/controller/dwc/pcie-armada8k.c b/drivers/pci/con=
troller/dwc/pcie-armada8k.c
> index c2650fd0d4589..280251496113d 100644
> --- a/drivers/pci/controller/dwc/pcie-armada8k.c
> +++ b/drivers/pci/controller/dwc/pcie-armada8k.c
> @@ -13,14 +13,16 @@
>  #include <linux/clk.h>
>  #include <linux/delay.h>
>  #include <linux/interrupt.h>
> +#include <linux/gpio.h>
> +#include <linux/gpio/consumer.h>

[Severity: Low]
Can <linux/gpio.h> be dropped?  include/linux/gpio.h states that GPIO
consumers must only include <linux/gpio/consumer.h>, and this driver
only uses descriptor-based GPIO consumer APIs.

[ ... ]

> @@ -171,10 +174,27 @@ static int armada8k_pcie_host_init(struct dw_pcie_r=
p *pp)
>  	struct dw_pcie *pci =3D to_dw_pcie_from_pp(pp);
> =20
>  	if (!dw_pcie_link_up(pci)) {
> +		struct armada8k_pcie *pcie =3D to_armada8k_pcie(pci);
> +
>  		/* Disable LTSSM state machine to enable configuration */
>  		reg =3D dw_pcie_readl_dbi(pci, PCIE_GLOBAL_CONTROL_REG);
>  		reg &=3D ~(PCIE_APP_LTSSM_EN);
>  		dw_pcie_writel_dbi(pci, PCIE_GLOBAL_CONTROL_REG, reg);
> +
> +		if (pcie->reset_gpio) {
> +			dev_dbg(pci->dev, "resetting device via gpio\n");
> +
> +			/* Assert #PERST */
> +			gpiod_set_value_cansleep(pcie->reset_gpio, 1);
> +			/*
> +			 * Ensure that PERST has been asserted for at least 100
> +			 * ms. Section 2.2 of PCI Express Card Electromechanical
> +			 * Specification Revision 3.0
> +			 */
> +			msleep(100);
> +			/* Deassert #PERST */
> +			gpiod_set_value_cansleep(pcie->reset_gpio, 0);
> +		}
>  	}

[Severity: High]
Does this polarity break existing in-tree CN9130 Clearfog device trees?

arch/arm64/boot/dts/marvell/cn9130-cf.dtsi (cp0_pcie2) and
arch/arm64/boot/dts/marvell/cn9130-cf-pro.dts (cp0_pcie1) declare
reset-gpios with GPIO_ACTIVE_HIGH under the assumption that dw-pcie
inverts polarity internally.  Deasserting PERST# with logical 0 (and
requesting GPIOD_OUT_LOW in probe) drives those lines physically low,
leaving active-low PERST# permanently asserted on those boards.

Updating those DTS nodes to GPIO_ACTIVE_LOW before or alongside this
change, or preserving DTB compatibility, would avoid this regression.

[Severity: Medium]
Should this wait PCIE_RESET_CONFIG_WAIT_MS after deasserting PERST#?

After armada8k_pcie_host_init() returns, dw_pcie_wait_for_link() polls
at PCIE_LINK_WAIT_SLEEP_MS (90 ms) intervals and then calls
pci_host_common_link_train_delay(), which skips the 100 ms sleep when
max_link_speed <=3D 2 (5.0 GT/s or less).  If the link comes up within the
first poll window, pci_host_probe() can issue Configuration Requests
less than 100 ms after PERST# deassertion, violating PCIe r6.0 sec 6.6.1
and risking endpoint enumeration failures.

Also, msleep(100) could use PCIE_T_PVPERL_MS from drivers/pci/pci.h.

[ ... ]

> @@ -303,6 +323,12 @@ static int armada8k_pcie_probe(struct platform_devic=
e *pdev)
>  			goto fail_clkreg;
>  	}
> =20
> +	pcie->reset_gpio =3D devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_LO=
W);

[Severity: Medium]
Does requesting reset_gpio with GPIOD_OUT_LOW prematurely deassert
PERST# during probe?

Since armada8k_pcie_host_init() treats logical 0 as deasserted,
GPIOD_OUT_LOW immediately drives PERST# deasserted before
armada8k_pcie_setup_phys() initializes the COMPHYs and before
armada8k_pcie_host_init() checks dw_pcie_link_up().  On a cold-boot slot
held in reset, this produces a spurious deassert-then-reassert glitch
while PHYs are uninitialized, or leaves PERST# deasserted if PHY setup
defers or fails.

Requesting the GPIO with GPIOD_ASIS here and calling
gpiod_direction_output() in armada8k_pcie_host_init() would avoid
deasserting PERST# early without disturbing a link already brought up by
firmware.

> +	if (pcie->reset_gpio =3D=3D ERR_PTR(-EPROBE_DEFER)) {
> +		ret =3D -EPROBE_DEFER;
> +		goto fail_clkreg;
> +	}

[Severity: Medium]
Should this check IS_ERR(pcie->reset_gpio) instead of only
ERR_PTR(-EPROBE_DEFER)?

devm_gpiod_get_optional() already returns NULL when the GPIO is absent,
so any other error such as -EBUSY or -EIO leaves an ERR_PTR in
pcie->reset_gpio.  In armada8k_pcie_host_init(), if (pcie->reset_gpio)
then evaluates to true, passing the error pointer twice to
gpiod_set_value_cansleep() (triggering validate_desc() warnings),
sleeping 100 ms, and failing to reset the endpoint.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211060925.1324=
058-1-srokade@marvell.com?part=3D3
