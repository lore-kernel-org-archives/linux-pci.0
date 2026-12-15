Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376413;
	b=Wgv06BU2oJOf5lxTRzEIGX34TJwxHHcQofPA2S06y5WRsb96bZ+m6O05oJiM95+jXgGr
	 pPe1QWYNKpsrFkxXIZ9WlW2yUu7IAzHnOhG9A07NJH9krk/AmQrfeTR279kmGnyiAHrVO
	 IBtVPqtuV7yhY+MLwaszP7iIXbxZciPsVqUd5OkPdwUXOMElGFRI8R4vFdtFbYyIVyTe2
	 DlVDgS3M89IH6VQS9zzrs0fmTJQus7hafmKJjeBI/pATiB6NDfb53zSWBhECCkOO+oYrO
	 nnp/ro56bGCg9jR3DDd0Uy2Dd8MeaWtQj3TW9yyAftXhPFD1UarqEUnxEpQeGVKsbPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2xVwlm/9jLX3BNNTyV9wNqle0IuvHky2kZl8hxpAUSY=;
	b=xO1C+KK0lRWAhW8OEBBfVSnwZ6dcOkE4WkKZvydrOJLOmlAuoT1LmjoOjYl+N+DygkMc
	 AXn20p2Gu3ajCGux6DSb64wWFYA9EhpZ5xndKdhV3w/NTUQszxEiDpg7M02F19pYHA2uo
	 V/l39BErIsIlNW5qaWBzzm2TRxWY+UCJOervMAJehfATMKBlaGSJwu60im/95NsMGGNdO
	 nsjiyVn5sIJe8QLyqaSBXbOSW4CWzkpAeZjBrjYxC5jGoMkNd5dLKHPFquvqi74g75AaW
	 wKPJ0xIItq76ixctXLhwOpfD0AD5f9F9PprAK2oJO9hC/PPj7bRKnIjhCpsDRTMefEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uw7DRc4s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2251F606A31D;
	Tue, 15 Dec 2026 23:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uw7DRc4s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D1D81F00936;
	Tue, 15 Dec 2026 23:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376412;
	bh=2xVwlm/9jLX3BNNTyV9wNqle0IuvHky2kZl8hxpAUSY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uw7DRc4sXefMH4FgTCia962IfvyI5zoiGjsjqnm+ahNv/Gur9HVbD0CeZdPPdE8b1
	 x3I4IAPZeS7GmH5PHw9m0G7JYH+nIZUmWutaMvbA4BIovc+nf9yDFDSjQ/RQTm3FbQ
	 midrxzJzXN9zuQxuW5kOqCFRxraCBxAmn2bc8IPVMGjvT/7IoxCMJyd/gkhPqjBgGZ
	 OTDpiKcZQ27lcxWtzuy90ERnRKTGTJfkiM/g2ILdt42+u/BonDPKndEAfZr8EyY8vq
	 IBBKGleplBQgcSgmCuF7Ghv/m0bc2cowXiFdN1fl53JeWlFj2ybFdkMvLxb2PNw5tE
	 rRkJB5VUB5A6w==
Message-ID: <sashiko-outbox-271572@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] arm64: dts: amlogic: t7: add the PCIe A controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261215230037.460215-7-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
 <20261215230037.460215-7-tanure@linux.com>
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
Date: Tue, 15 Dec 2026 23:13:31 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: amlogic: t7: unclocked pcie_a_phy MMIO access in
  meson_pcie_probe()
- [Medium] clk: meson: t7: missing PLL table/range breaks clk_set_rate()
  on pcie_a port
- [Medium] arm64: dts: amlogic: t7: pcie_a interrupt-map uses
  edge-rising for shared INTx
--

commit b14691c47ea5dc1ba77af72fe481e8f81d7ccf71
Author: Lucas Tanure <tanure@linux.com>

arm64: dts: amlogic: t7: add the PCIe A controller

This commit adds the PCIe A controller and its PHY device-tree nodes for
the Amlogic T7 SoC, leaving both disabled for board files to enable.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boo=
t/dts/amlogic/amlogic-t7.dtsi
> index aacdd0db1ca20..bfae79fd4bf7f 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> @@ -247,6 +247,37 @@ soc {
>  		#size-cells =3D <2>;
>  		ranges;
> =20
> +		pcie_a: pcie@f5000000 {
> +			compatible =3D "amlogic,t7-pcie", "snps,dw-pcie";

[ ... ]

> +			interrupts =3D <GIC_SPI 141 IRQ_TYPE_LEVEL_HIGH>;
> +			#interrupt-cells =3D <1>;
> +			interrupt-map-mask =3D <0 0 0 0>;
> +			interrupt-map =3D <0 0 0 0 &gic GIC_SPI 143 IRQ_TYPE_EDGE_RISING>;

[Severity: Medium]
Should interrupt-map use IRQ_TYPE_LEVEL_HIGH instead of IRQ_TYPE_EDGE_RISING
for GIC SPI 143?

PCIe legacy INTx virtual wires are level-triggered.  Sharing an edge-rising
GIC SPI across all four INTx lines drops assertions whenever a second
source asserts while the line is already high, stalling legacy INTx
endpoints.  The sibling node in meson-g12-common.dtsi uses level-high here.

[ ... ]

> +			clocks =3D <&clkc_periphs CLKID_SYS_PCIE_PHY>,
> +				 <&clkc_periphs CLKID_SYS_PCIE>,
> +				 <&pcie CLKID_PCIE_PLL>;
> +			clock-names =3D "general", "pclk", "port";

[Severity: Medium]
Will wiring CLKID_PCIE_PLL as the port clock fail rate setting in
meson_pcie_probe_clocks()?

meson_pcie_probe_clocks() calls clk_set_rate() for 100 MHz on the port
clock before enabling it.  In drivers/clk/meson/t7-pll.c, t7_pcie_pll_dco
uses meson_clk_pcie_pll_ops without defining .table or .range, so
meson_clk_get_pll_get_index() always returns -EINVAL.

As a result, clk_round_rate() returns 0, leaving the cached rate stale at
0 Hz after clk_prepare_enable() or aborting meson_pcie_probe() with -EINVAL
when the initial PLL rate is non-zero and not an exact divider multiple of
100 MHz.

Giving t7_pcie_pll_dco a single-entry .table like g12a_pcie_pll_dco would
avoid this.

[ ... ]

> @@ -624,6 +655,14 @@ gpio_intc: interrupt-controller@4080 {
>  					<10 11 12 13 14 15 16 17 18 19 20 21>;
>  			};
> =20
> +			pcie_a_phy: phy@2a000 {
> +				compatible =3D "amlogic,t7-pcie-phy";
> +				reg =3D <0x0 0x2a000 0x0 0x2000>;
> +				resets =3D <&reset RESET_PCIE_PHY>;
> +				#phy-cells =3D <0>;
> +				status =3D "disabled";
> +			};

[Severity: High]
Can meson_pcie_probe() access pcie_a_phy registers while CLKID_SYS_PCIE_PHY
is gated off?

Because CLKID_SYS_PCIE_PHY is assigned to pcie_a rather than pcie_a_phy, it
is not enabled until meson_pcie_probe_clocks() runs.  However,
meson_pcie_probe() calls meson_pcie_power_on() first, which writes
MESON_PCIE_REG0 in phy_axg_pcie_init() and phy_axg_pcie_power_on().

Since t7_sys_pcie_phy in drivers/clk/meson/t7-peripherals.c does not set
CLK_IGNORE_UNUSED and CONFIG_PCI_MESON defaults to m, clk_disable_unused
gates the clock off before the driver probes.  Touching the PHY registers
while its APB clock is off hangs the board or drops the PHY init writes.

Either meson_pcie_probe_clocks() needs to run before meson_pcie_power_on()
and meson_pcie_reset(), or pcie_a_phy needs to own and enable
CLKID_SYS_PCIE_PHY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215230037.4602=
15-1-tanure@linux.com?part=3D6
