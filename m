Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410905;
	b=Tj1Ghexll3S9c3rmXD4/fbbvFG+6CF3BMSP9NR01gHaEmlAPF8RR3at0swXMgzIX2Jx2
	 KQWf5MiLh1N0RVwn9twy7wPhpaVXso06lQaeKOu1xQvEMLkV52KAs+terDZJt5f18j7KJ
	 Cn0GF6uAP/FCQn7Mg+My00QdKNn0AFu2O4zRxl/7g/IHLygpmy52mNmeBWNZlKwbbgQ5w
	 3zvry00iq8kJ5OTlKLYhFAxGdDXy65Kgv1eMKAud7PcaN5/NUz6WBgCkQpHBtGvip1Cwx
	 ip5Z7+uWgumEcaktFZRwQLkJk6B4WNw5zw1f9ZeWHu3z47WU6GhmR9dnleCQBm0yWUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410905;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k0Ft6zgYrVmz5w1H340CmqnyxvRT2r1o6o1rqQ1LkHE=;
	b=1ZCk1CHaY6qAMvCy0uJjT6XeiRtJ4sC0fE7z5KkD4xNkZEcECq6jGqFLHgWtcIaWyL74
	 xOFWRwzBv43/48LEYaEckM6/QJX9MvSdXA+pSPHxkI+fgPX6Paz08o9GWCF7awVW1SqN8
	 N3a5wZsd/82bzJduNY9pN9goEHzX3d9t+jSaW84FHOo9Mo8ZLWCDztgHH+ozSwEHhV3Gd
	 HETv7n1vwMR2QjPnneCEBJ37ZbdWCipdDCQ+ISZ9NFtex4P1yHFTjY9Rx14MBbmyuhO3N
	 2Kf1PifyIPV9gdG94LXO3cQ624lRmGVxf+QCzzlj3WcMLRdN1coqWPWVS+zNMYTKlUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWA1CPxj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302E7606A31F;
	Wed, 16 Dec 2026 08:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWA1CPxj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA3C21F00936;
	Wed, 16 Dec 2026 08:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410905;
	bh=k0Ft6zgYrVmz5w1H340CmqnyxvRT2r1o6o1rqQ1LkHE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IWA1CPxjAUutZBrmXXH+TpMaF6HQRX8GKb+EcwYijMA9voONlCr9Eaxxz2ffdwqHt
	 Dktx5hmmfb/eRGea/JayB4UQYCYFXxyuR5vx6j4wZEawkC1J8oqt2DUvR1p8vTr+lk
	 RlI6UxWf12ldpx9NMtjqbYHrVNANzfMiF60OKeHk0pyUGDB6dN5kwz/Ruyfi/8yjTK
	 +jQeB3vSFzzHcASQiLxLkFNOPKdtF6YqDnbrh8hf8RijaFxfDY6+X0QVkEPVy12kKg
	 Eo6uUdcUbA6/lNPbnbZSuU5vvzLF2K2xkVnxlkyEoDPBBUK6/tMVaKDta7qQRZZDvm
	 CQJ+OKL0Sikew==
Message-ID: <sashiko-outbox-272564@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] PCI: imx6: Enable clocks before COLD reset on i.MX95
Reply-To: sashiko-reviews@lists.linux.dev
To: hongxing.zhu@oss.nxp.com
Cc: linux-pci@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261216084252.888661-1-hongxing.zhu@oss.nxp.com>
References: <20261216084252.888661-1-hongxing.zhu@oss.nxp.com>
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
Date: Wed, 16 Dec 2026 08:48:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI: imx6: early imx_pcie_clk_enable() asserts ref_clk_en
  before COLD reset
- [Low] PCI: imx6: missing Fixes trailer for i.MX95 early clock
  enablement bug fix
--

commit ff58376333f664aa93fb7e7c5e26cc7c7f102b83
Author: Richard Zhu <hongxing.zhu@nxp.com>

> PCI: imx6: Enable clocks before COLD reset on i.MX95
>
> The i.MX95 PCIe controller must have its reference clocks running
> before the COLD reset is asserted and before the REF_USE_PAD bit is
> configured (see the =E2=80=9CPCIe initialization sequence=E2=80=9D chapte=
r of the
> i.MX95 Reference Manual).
>
> Move clock enablement earlier in the initialization flow for i.MX95
> to comply with this hardware requirement. Other i.MX variants continue
> to enable clocks after reset configuration as before.
>
> Signed-off-by: Richard Zhu <hongxing.zhu@nxp.com>

[Severity: Low]
This fixes an i.MX95 initialization ordering bug introduced by commit
47f54a902dcd ("PCI: imx6: Toggle the core reset for i.MX95 PCIe") and
re-exposed by commit c9dc7d730319 ("PCI: imx6: Move clock enable after
core reset assertion").  Should this include:

  Fixes: 47f54a902dcd ("PCI: imx6: Toggle the core reset for i.MX95 PCIe")

> diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controll=
er/dwc/pci-imx6.c
> index 31d386ad919a6..737dfe4eb45d4 100644
> --- a/drivers/pci/controller/dwc/pci-imx6.c
> +++ b/drivers/pci/controller/dwc/pci-imx6.c

[ ... ]

> @@ -1464,6 +1465,14 @@ static int imx_pcie_host_init(struct dw_pcie_rp *p=
p)
>  		pp->bridge->disable_device =3D imx_pcie_disable_device;
>  	}
> =20
> +	if (imx_check_flag(imx_pcie, IMX_PCIE_FLAG_EN_CLK_EARLY)) {
> +		ret =3D imx_pcie_clk_enable(imx_pcie);
> +		if (ret) {
> +			dev_err(dev, "unable to enable pcie clocks: %d\n", ret);
> +			goto err_pwrctrl_power_off;
> +		}
> +	}
> +
>  	if (imx_pcie->drvdata->select_ref_clk_src)
>  		imx_pcie->drvdata->select_ref_clk_src(imx_pcie);
> =20

[Severity: Medium]
Does moving the full imx_pcie_clk_enable() call here assert
IMX95_PCIE_REF_CLKEN too early on i.MX95?

When enable_ext_refclk is false, imx_pcie_clk_enable() calls
imx95_pcie_enable_ref_clk() and sets IMX95_PCIE_REF_CLKEN.  That now
happens before select_ref_clk_src() sets IMX95_PCIE_REF_USE_PAD and
before imx_pcie_assert_core_reset() toggles IMX95_PCIE_COLD_RST:

drivers/pci/controller/dwc/pci-imx6.c:imx95_pcie_core_reset() {
	...
		 *                ______________
		 * phy_reset ____/              \________________
		 *                                   ____________
		 * ref_clk_en_______________________/
		 * Toggle COLD reset aligned with this sequence for i.MX95 PCIe.
		 */
		regmap_set_bits(imx_pcie->iomuxc_gpr, IMX95_PCIE_RST_CTRL,
				IMX95_PCIE_COLD_RST);
	...
}

Holding ref_clk_en high across the COLD reset pulse violates this PHY
power-up sequence and risks PHY initialization or PLL lock instability.
Decoupling clk_bulk_prepare_enable() from enable_ref_clk() would start
the clocks early while keeping ref_clk_en low until after COLD reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216084252.8886=
61-1-hongxing.zhu@oss.nxp.com?part=3D1
