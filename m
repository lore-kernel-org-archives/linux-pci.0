Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838647;
	b=h4kYanWsmJOM16yXbkAc4RoJ3OGuGCy/x6qWbtenmtlv1mt79CgRTVyfgUd7PI6QCo6b
	 Zq0HTf9DYnqNaNOXEVEqUo6Zo1w0mDz86PrW/2Hn1/PJJyoDP3bTGLpzYL+1/BKk7LiCe
	 7fE9KjeMCsBKgRNOGygnBaLa5YfQUFxskZHWACqAZofY59Mo+ZasQD0rAIN3d+8X0IhFz
	 zrsI4FLSlvRj4kPovfnGO66s4EgR2O68wkIlRhfetwVAuZqZJcwvNaMTYs4uRMdHc1WZc
	 RYdLCohT+w2EzOT4/MTaINqwtucCTEVM7AGXMO6C0pRkVXwjxYdxwdbUU+/v4LhGS5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838647;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BKx7rN71qjOh1X4ilwAWZwoT/RGASXRs4/AjB8MjxYI=;
	b=vieBv0dOJUP9T/7P+zsqXBLgLybh8apbveBmYZEsYE9AqiQ2GDjrvF7c68QSh7vIRXUb
	 8FfqEThSP2tMo2l0P1w/nEmuwxSmG2FMCTK6zVJneuAJkH2Ux3xHBNWI+RrzmLdRhNLyN
	 f8GNDCjzDvBeP5aldQ+lYuHvvYmaoTcNnsqBeaP5+vkr9JG0FJxKv6kJg8+CxtTpzzfg7
	 LEVE9u1+V9zZZezQxcNuJU4MzcaDzfuVJrZuJTqd4dVbwaDECKS+q6S6FfcsEbkG/CgmC
	 Xiz2HgwqMTnIzBDbT3ot8vV240qgnhi4S1WvAw8uliYowd4S7FH5UUuQRz7wim9DFJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BxwNedv1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AED606A31A;
	Mon, 21 Dec 2026 07:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BxwNedv1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9B641F000D9;
	Mon, 21 Dec 2026 07:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838647;
	bh=BKx7rN71qjOh1X4ilwAWZwoT/RGASXRs4/AjB8MjxYI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BxwNedv1KYGuzLS3zvHVrfrUv+Ke8MtRk7ZWP4ICJACcStZ0SIKoqC8S4FIlBGC9Q
	 DqYElDM9Bi1DKsMyWIqlgPuz/EtGxV3AG2AXPNX14HgLoMcdJ8t405Rys3WHK1PY92
	 J5rmm6/6y8vNy1tqr/yheCibp6qhLsAXT4SC9Ues4bVxkUUNftDYygPD3kHApBKRqP
	 ryM+M4IZiggR8oEuGa3Scrhc+YpSuzxi3Fipw9/phfXO6fzjS1FbkvjSBwlo/fyR7O
	 3LuNYb8Sw39+qpXKKBUT2P+kaJ6NG6qTjEVCml8vreVD3bILRlztQ2hbIDCat248zS
	 IrQ1a3qattjrQ==
Message-ID: <sashiko-outbox-281113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: imx6: Enable clocks before COLD reset on i.MX95
Reply-To: sashiko-reviews@lists.linux.dev
To: hongxing.zhu@oss.nxp.com
Cc: linux-pci@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261221072646.3996416-1-hongxing.zhu@oss.nxp.com>
References: <20261221072646.3996416-1-hongxing.zhu@oss.nxp.com>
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
Date: Mon, 21 Dec 2026 07:37:26 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] PCI: imx6: imx_pcie_host_init() drops clock stabilization
  delay on i.MX95
- [Medium] PCI: imx6: CLKREQ override runs after REF_USE_PAD and COLD
  reset on i.MX95
- [Low] PCI: imx6: unbalanced enable_ref_clk(false) on error in
  imx_pcie_host_init()
- [Low] PCI: imx6: pre_clk_enable(false) is dead code and bypassed in
  clk disable
--

commit eecc9695044a871c402619e45682cd45cbd42c20
Author: Richard Zhu <hongxing.zhu@nxp.com>

PCI: imx6: Enable clocks before COLD reset on i.MX95

This commit adds a pre_clk_enable() callback for i.MX95 PCIe controllers so
that bulk clocks are enabled before REF_USE_PAD configuration and cold rese=
t,
while keeping ref_clk_en low until after reset.

> diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controll=
er/dwc/pci-imx6.c
> index 31d386ad919a6..a0c22dc698312 100644
> --- a/drivers/pci/controller/dwc/pci-imx6.c
> +++ b/drivers/pci/controller/dwc/pci-imx6.c

[ ... ]

> @@ -833,6 +834,18 @@ static int imx95_pcie_enable_ref_clk(struct imx_pcie=
 *imx_pcie, bool enable)
>  	return 0;
>  }
> =20
> +static int imx95_pcie_pre_clk_enable(struct imx_pcie *imx_pcie, bool ena=
ble)
> +{
> +	int r =3D 0;
> +
> +	if (enable)
> +		r =3D clk_bulk_prepare_enable(imx_pcie->num_clks, imx_pcie->clks);
> +	else
> +		clk_bulk_disable_unprepare(imx_pcie->num_clks, imx_pcie->clks);
> +
> +	return r;
> +}

[Severity: Low]
Is the disable path in imx95_pcie_pre_clk_enable() ever called?

imx_pcie_host_exit() and the error path in imx_pcie_host_init() both call
imx_pcie_clk_disable(), which invokes clk_bulk_disable_unprepare() directly
rather than drvdata->pre_clk_enable(imx_pcie, false).  The else branch is
unreachable and breaks callback symmetry for future variants.

Since imx95_pcie_pre_clk_enable() has no i.MX95-specific logic, a drvdata
flag with shared clock helpers would avoid both the dead code and the
duplicated enable_ref_clk() handling in imx_pcie_host_init().

[ ... ]

> @@ -1464,6 +1477,14 @@ static int imx_pcie_host_init(struct dw_pcie_rp *p=
p)
>  		pp->bridge->disable_device =3D imx_pcie_disable_device;
>  	}
> =20
> +	if (imx_pcie->drvdata->pre_clk_enable) {
> +		ret =3D imx_pcie->drvdata->pre_clk_enable(imx_pcie, true);
> +		if (ret) {
> +			dev_err(dev, "Failed to pre_enable PCIe CLK\n");
> +			goto err_pwrctrl_power_off;
> +		}
> +	}
> +
>  	if (imx_pcie->drvdata->select_ref_clk_src)
>  		imx_pcie->drvdata->select_ref_clk_src(imx_pcie);

[Severity: Medium]
Does the reference clock stay gated by CLKREQ# during select_ref_clk_src()
and imx_pcie_assert_core_reset() on boards like the i.MX95 EVK?

Per commit 27a064aba2da ("PCI: imx6: Add CLKREQ# override to enable REFCLK
for i.MX95 PCIe"), the i.MX95 EVK gates host REFCLK with CLKREQ# unless
imx95_pcie_clkreq_override() is enabled.  Here PERST# is already asserted
and slots like pcie1 in imx95-19x19-evk.dts do not drive CLKREQ# low.

Because imx95_pcie_clkreq_override(imx_pcie, true) stays inside
imx95_pcie_enable_ref_clk(), which runs after select_ref_clk_src() and
imx_pcie_assert_core_reset(), the reference clock remains gated during
REF_USE_PAD setup and IMX95_PCIE_COLD_RST toggling.

> @@ -1474,10 +1495,20 @@ static int imx_pcie_host_init(struct dw_pcie_rp *=
pp)
> =20
>  	imx_pcie_configure_type(imx_pcie);
> =20
> -	ret =3D imx_pcie_clk_enable(imx_pcie);
> -	if (ret) {
> -		dev_err(dev, "unable to enable pcie clocks: %d\n", ret);
> -		goto err_pwrctrl_power_off;
> +	if (imx_pcie->drvdata->pre_clk_enable) {
> +		if (imx_pcie->drvdata->enable_ref_clk) {
> +			ret =3D imx_pcie->drvdata->enable_ref_clk(imx_pcie, true);
> +			if (ret) {
> +				dev_err(dev, "Failed to enable PCIe REFCLK\n");
> +				goto err_clk_disable;
> +			}
> +		}

[Severity: Low]
Does jumping to err_clk_disable here trigger an unpaired
enable_ref_clk(imx_pcie, false) call?

imx_pcie_clk_disable() calls enable_ref_clk(imx_pcie, false) before
clk_bulk_disable_unprepare(), unlike imx_pcie_clk_enable() which only
disables bulk clocks on error.  Although latent while
imx95_pcie_enable_ref_clk() returns 0, only bulk clocks should be unwound.

> +	} else {
> +		ret =3D imx_pcie_clk_enable(imx_pcie);
> +		if (ret) {
> +			dev_err(dev, "unable to enable pcie clocks: %d\n", ret);
> +			goto err_pwrctrl_power_off;
> +		}
>  	}

[Severity: Medium]
Does bypassing imx_pcie_clk_enable() on i.MX95 drop the usleep_range(200,
500) clock stabilization delay?

Previously all variants waited 200-500us in imx_pcie_clk_enable() after
enabling clocks and REFCLK.  Now neither imx95_pcie_pre_clk_enable() (before
REF_USE_PAD setup and cold reset) nor the enable_ref_clk() path after reset
waits for clocks to stabilize.

The i.MX95 reference clock gate in clk-imx95-blk-ctl.c is a raw CLK_GATE
MMIO write with no settling delay.  On IMX95_EP, or RC boards without a
reset GPIO, imx_pcie_assert_perst(imx_pcie, false) returns immediately,
entering imx95_pcie_wait_for_phy_pll_lock() with no stabilization wait.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221072646.3996=
416-1-hongxing.zhu@oss.nxp.com?part=3D1
