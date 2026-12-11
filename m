Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970490;
	b=1mOJAxLjJU4ZImxc9f818cvGZVzucFxAqomN+C3S3XLExafSItfAobhWYJ2heQx2900w
	 tXwMfBxT6ofSHhVJ+ySzwXp+ONwPgq5vz+qq6kEGI+CrR/DHb6fwebpH8EtOcaI6sddmc
	 F7ZHmoFEUj9Hd7asIcYVdklv1B447NOa6vsZgFcHbfuvxLzr7TPAHsL2jOI6qtVIBt+MF
	 Ued67A9wTPRrdHwfIy7oC0CaqKkMkqti5stRVJLM0xGEqkoVuZzIGVzw3aacZVw4vfQoL
	 42FJ6DwTgxGjQafsfrqTeMyrxlxmPy5VBRZv517XiBbPuNIzJslwahdDedh6qwj0Bjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970490;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nSSMlKIWZz/qdy94ADnqN3LDTdYhG3ZUP0yp3fPI4z8=;
	b=qnUmY7+T6+p4D+K24qVAHIAeQI+m7KtzwwHeO6Ei5ZgjotL/6wPjnp5nPBqGqyFkT6Mx
	 f/mJRqLMknsS0Ot7vm+7xvV6XH0mxba+D1P93hcuyTpNX1Zgm1iVa7jjmewAO5HTJ1EmH
	 v1KSCdvH8fiPeG6NEsFwEmRCQSCKlClXWXBLjDVnoNyMs3dn0RU2/riyZL7MUc0eLEmbp
	 2cIoVbrf0lFoHmW2xnlbbeSK4wddF/GZ+1GKOgOAdaYZv/oQFnatrI3NIQ0lm25qaQULa
	 BUq4f86aSjEi/DcXh38GZPvLoWe6KYmwL2D9kenYuVhyjRD9AeYnpl5+RqCIcKgj/0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cbJWnbA7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80102606A685
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 06:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cbJWnbA7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AF771F0093B;
	Fri, 11 Dec 2026 06:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970490;
	bh=nSSMlKIWZz/qdy94ADnqN3LDTdYhG3ZUP0yp3fPI4z8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=cbJWnbA7bkyRpzhtEk/tK2eiPpE2aimUE5MSqxmIX14ZXQ5rJN/oDGfUAH1YiPLxn
	 56hQ153/VDEvvcSl96niU8QAeQuxtxuUGrmQuN15aEcZGA9dF+dXi1etnQhPUPrwAi
	 9syV4o3LunwUTlgDKGzxCO+fnhmnP1Fcm1v1BXlcwm4DNwZMq2Ptgx0Gx0RjV7OP5+
	 ncsUJ4XfNNvSL76ol37ih3YOM6uOnMc2N7DaKONnIkrUqLzKxAkMYwWmiI85TstD5V
	 T+M9wQNQAlAxfM4ZpvG3KQuiCuZCQAJdyN8hQPfxorcPSAkdvks14y+soZSqOGXh1S
	 An4MYvfRnkcSA==
Message-ID: <sashiko-outbox-262682@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] PCI: armada8k: Add support for MAC reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shailesh Rokade" <srokade@marvell.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261211060925.1324058-5-srokade@marvell.com>
References: <20261211060925.1324058-1-srokade@marvell.com>
 <20261211060925.1324058-5-srokade@marvell.com>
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
Date: Fri, 11 Dec 2026 06:28:09 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] PCI: armada8k: NULL dereference of pcie->phy[0] in
  armada8k_mac_reset_init()
- [Medium] PCI: armada8k: 100 ms busy-wait via mdelay() in
  armada8k_pcie_host_init()
- [Medium] PCI: armada8k: broken optional syscon error handling in
  armada8k_pcie_probe()
- [Medium] PCI: armada8k: unhandled reset_gpio ERR_PTR in
  armada8k_pcie_probe()
- [Medium] PCI: armada8k: IRQ handler enabled before
  armada8k_pcie_mac_reset()
- [Medium] PCI: armada8k: missing readback flush in
  armada8k_pcie_mac_reset()
- [Low] PCI: armada8k: armada8k_mac_reset_init() reads private PHY DT
  reg property
--

commit ebe58372542a3528478715f5bf5c9c2a2bb55a93
Author: Shailesh Rokade <srokade@marvell.com>

PCI: armada8k: Add support for MAC reset

This commit adds PCIe MAC soft reset support through the system controller
regmap before link training, deriving the reset bit from the port's comphy,
and adds a 100 ms delay when no reset GPIO is present.

> diff --git a/drivers/pci/controller/dwc/pcie-armada8k.c b/drivers/pci/con=
troller/dwc/pcie-armada8k.c
> index 280251496113d..49e79fadb2fbf 100644
> --- a/drivers/pci/controller/dwc/pcie-armada8k.c
> +++ b/drivers/pci/controller/dwc/pcie-armada8k.c

[ ... ]

> @@ -168,6 +174,24 @@ static int armada8k_pcie_start_link(struct dw_pcie *=
pci)
>  	return 0;
>  }
> =20
> +static void armada8k_pcie_mac_reset(struct dw_pcie *pci)
> +{
> +	struct armada8k_pcie *pcie =3D to_armada8k_pcie(pci);
> +
> +	if (!pcie->sysctrl_base || !pcie->mac_reset_bit_mask)
> +		return;
> +
> +	dev_dbg(pci->dev, "resetting mac\n");
> +
> +	regmap_write_bits(pcie->sysctrl_base, UNIT_SOFT_RESET_CONFIG_REG,
> +			  pcie->mac_reset_bit_mask, 0x0);
> +	udelay(1);

[Severity: Medium]
Can armada8k_pcie_irq_handler() access DBI registers while the MAC is held
in soft reset here?

armada8k_add_pcie_port() requests pp->irq with IRQF_SHARED before
dw_pcie_host_init() runs armada8k_pcie_host_init():

armada8k_pcie_host_init()
  armada8k_pcie_mac_reset()
    regmap_write_bits(..., 0x0)
    udelay(1)
    <hardirq>
      armada8k_pcie_irq_handler()
        dw_pcie_readl_dbi(...)  <-- DBI access while MAC in reset

If a shared interrupt or a bootloader-left-unmasked controller interrupt
fires during the reset window, the handler performs DBI MMIO reads and
writes on the resetting PCIe block, risking a bus hang or SError.
Disabling pp->irq around the MAC reset or requesting the IRQ after
dw_pcie_host_init() would prevent this.

> +
> +	regmap_write_bits(pcie->sysctrl_base, UNIT_SOFT_RESET_CONFIG_REG,
> +			  pcie->mac_reset_bit_mask, pcie->mac_reset_bit_mask);
> +	udelay(1);
> +}

[Severity: Medium]
Should each regmap_write_bits() be followed by a regmap_read() before
udelay(1)?

pcie->sysctrl_base is mapped with ioremap() (Device-nGnRE on arm64), so
the writes to UNIT_SOFT_RESET_CONFIG_REG are posted and are not ordered
before udelay(1) or before the dw_pcie_readl_dbi() access to pci->dbi_base
right after armada8k_pcie_mac_reset() returns.  Without a readback flush,
the 1 us reset pulse can be shortened or the subsequent DBI access can
arrive before reset deassertion takes effect, risking an incomplete reset
or a bus fault.

[ ... ]

> @@ -194,7 +218,11 @@ static int armada8k_pcie_host_init(struct dw_pcie_rp=
 *pp)
>  			msleep(100);
>  			/* Deassert #PERST */
>  			gpiod_set_value_cansleep(pcie->reset_gpio, 0);

[Severity: Medium]
Can pcie->reset_gpio hold an ERR_PTR here?

In armada8k_pcie_probe() (added in commit "PCI: armada8k: Add support for
device reset"), devm_gpiod_get_optional() is only checked for
ERR_PTR(-EPROBE_DEFER), so any other error such as -EBUSY or -EINVAL is
stored in pcie->reset_gpio.  The if (pcie->reset_gpio) check then treats
it as valid, skipping the new else branch and passing an error pointer to
gpiod_set_value_cansleep(), which triggers invalid GPIO warnings and fails
to assert PERST#.  Checking IS_ERR(pcie->reset_gpio) in
armada8k_pcie_probe() and returning PTR_ERR(pcie->reset_gpio) would fix
this.

> -		}
> +		} else
> +			mdelay(100);

[Severity: Medium]
Should this use msleep(100) inside braces instead of mdelay(100)?

armada8k_pcie_host_init() runs in sleepable context, as the msleep(100)
right above already assumes.  mdelay(100) busy-spins the CPU for 100 ms on
every unlinked controller without reset-gpios, stalling boot for hundreds
of milliseconds on multi-CP boards such as cn9132-clearfog.dts.

[ ... ]

> @@ -283,6 +311,41 @@ static const struct dw_pcie_ops dw_pcie_ops =3D {
>  	.start_link =3D armada8k_pcie_start_link,
>  };
> =20
> +static void armada8k_mac_reset_init(struct armada8k_pcie *pcie)
> +{
> +	u32 comphy_id;
> +	int ret;
> +
> +	if (!pcie->sysctrl_base || !pcie->phy_count)
> +		return;
> +
> +	ret =3D of_property_read_u32(pcie->phy[0]->dev.of_node,
> +				   "reg",
> +				   &comphy_id);

[Severity: Medium]
Can pcie->phy[0] be NULL here even when pcie->phy_count is non-zero?

armada8k_pcie_setup_phys() sets pcie->phy[i] =3D NULL and continues when
devm_of_phy_get_by_index() returns -ENODEV:

drivers/pci/controller/dwc/pcie-armada8k.c:armada8k_pcie_setup_phys() {
    ...
	for (i =3D 0; i < ARMADA8K_PCIE_MAX_LANES; i++) {
		pcie->phy[i] =3D devm_of_phy_get_by_index(dev, node, i);
		if (IS_ERR(pcie->phy[i])) {
			if (PTR_ERR(pcie->phy[i]) !=3D -ENODEV)
				return PTR_ERR(pcie->phy[i]);

			pcie->phy[i] =3D NULL;
			continue;
		}

		pcie->phy_count++;
	}
    ...
}

If lane 0 returns -ENODEV (for example, a disabled PHY node) while a later
lane succeeds, dereferencing pcie->phy[0]->dev.of_node causes a NULL
pointer dereference during probe.  Checking !pcie->phy[0] or finding the
first non-NULL PHY entry avoids this.

> +	if (ret)
> +		return;
> +
> +	if (pcie->phy_count =3D=3D 1) {
> +		switch (comphy_id) {
> +		case 0:
> +			pcie->mac_reset_bit_mask =3D BIT(13); /* PCIE x4 instance */
> +			break;
> +		case 4:
> +			pcie->mac_reset_bit_mask =3D BIT(11); /* PCIE x1 instance 0 */
> +			break;
> +		case 5:
> +			pcie->mac_reset_bit_mask =3D BIT(12); /* PCIE x1 instance 1 */
> +			break;
> +
> +		default:
> +			break;
> +		}
> +	} else if (pcie->phy_count =3D=3D 2 || pcie->phy_count =3D=3D 4) {
> +		if (comphy_id =3D=3D 0)
> +			pcie->mac_reset_bit_mask =3D BIT(13); /* PCIE x4 instance */
> +	}
> +}

[Severity: Low]
Is reaching into struct phy's dev.of_node to parse the comphy provider's
private "reg" property the right way to select the MAC reset bit?

Besides reaching into private PHY internals and hardcoding CP110 syscon
bitmasks, this silently skips MAC reset on valid DTs that omit the
optional phys property or on pcie0 nodes where comphy lane 0 is not listed
first.  Describing the reset through the reset controller subsystem or
passing the reset bit via DT syscon phandle arguments would avoid both
issues.

[ ... ]

> @@ -341,6 +404,15 @@ static int armada8k_pcie_probe(struct platform_devic=
e *pdev)
>  	if (ret)
>  		goto fail_clkreg;
> =20
> +	pcie->sysctrl_base =3D syscon_regmap_lookup_by_phandle(dev->of_node,
> +							     "marvell,system-controller");
> +	if (IS_ERR(pcie->sysctrl_base)) {
> +		dev_warn(dev, "failed to get system controller\n");
> +		pcie->sysctrl_base =3D NULL;
> +	}

[Severity: Medium]
Does this warn on every boot for DTBs without the optional
"marvell,system-controller" property while silently ignoring real lookup
errors?

syscon_regmap_lookup_by_phandle() returns ERR_PTR(-ENODEV) when the
property is absent, triggering a spurious dev_warn(), and can also return
ERR_PTR(-EPROBE_DEFER) or ERR_PTR(-ENOMEM), which are cleared to NULL and
permanently disable MAC reset instead of deferring or failing probe.
Using syscon_regmap_lookup_by_phandle_optional() and propagating IS_ERR()
via goto disable_phy (to unwind the already-enabled PHYs) would handle
both cases properly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211060925.1324=
058-1-srokade@marvell.com?part=3D4
