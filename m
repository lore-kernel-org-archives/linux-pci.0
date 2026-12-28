Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440529;
	b=kQKtnecIEfcrW5VOpg1lXZGsr5K+qK+NiFdrjd2raOQCVQ1ZiHEnZ7LOW6WbW2bQ7vKk
	 rLoy1Z9z59TENkt7YfHQCMLw3YUDu4JkYLuzN2mmmbt0zWD0+5zBTJTxzYbHtYg/+zmUn
	 z29vjBPB6Zivx2lLVY7+WX07wxY2py7PdqLVRdBnlfHM27oKGassWyaC/QJLiCSD1vdjc
	 6knGV7XYuGfvB68eepRNYlExROKx1Ue9FTaQfOaz2wbAmv5FWbRRzjIwWMX8YwhlcF1iR
	 fsI2qEtaQvy1fZXy66VrRNneyjSoaSZ5mqHN3IRQ1W/WeuwzaNpMDb/6v4KvM/DMUag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440529;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qrfOOhWinY9nCKoV9KMows/YYqnSH8wf1ohcthUJskk=;
	b=fJw4HvUwQxWJBcQhmT4HUIP6eLbEMpS85xx6jlpnG942IbwDfm/hsbin5B1kVUgr/+jJ
	 JQOxuyD6qAOem6oOpb/pr155TrFuHs3NqhrhwffTwiccxFdE3bXCCF8cmgChG8R2BOxJL
	 qGF3qWdd2UDOsBcrPxHPPJ1ZEUEDfommiVTsoyNsNd1B+P3rG90l+xu7HmldZ7lNoSy6g
	 5WnEgRCLXvUizHLJr45K8BgVOAUxXMrhjHjmwNp8jCjVhR4PaJXnYqhaAbucCmj/WCary
	 NmtSVdpGiN8vGuV7bPLkTZpB8UBYiwwM5S7rcqvHXpqwvocxXeiV7QAX43KZPm/5ThA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oob1fOXt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57247606A31F;
	Mon, 28 Dec 2026 06:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oob1fOXt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 047381F000DB;
	Mon, 28 Dec 2026 06:48:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798440529;
	bh=qrfOOhWinY9nCKoV9KMows/YYqnSH8wf1ohcthUJskk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Oob1fOXt9egUay1wFFUVr3BQydFqLpQDzbfD8au0u+26r48JeFaA3hCywYRdnTQ3S
	 QE1+JscNs2UXllcqblppkhNA4knPA+h8J4nStyL/HC6nzX6rFeTWDXNsHO+BNr0qwy
	 E9ITkyQyqYy6I/oXwF2JnYISbeG0bVVoVssVbspqBOzdoG1m9TclulfXTnvMkMRsGm
	 ncB1LYv/Sut9S3Q/AGaoj1E522sZv9EFq5B+1sYXL10gStI+1TXZWGrcd55dF5Srhd
	 ZKzZ56u68FPhkxbP1hgljbA+q1u/Asxeaje+S7gOM4kLS8nJJnlNE8ZriGmOkxYCyb
	 +YsXjxdfAI33g==
Message-ID: <sashiko-outbox-290075@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] PCI: imx6: Enable clocks before COLD reset on
 i.MX95
Reply-To: sashiko-reviews@lists.linux.dev
To: hongxing.zhu@oss.nxp.com
Cc: linux-pci@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261228064211.1087073-3-hongxing.zhu@oss.nxp.com>
References: <20261228064211.1087073-1-hongxing.zhu@oss.nxp.com>
 <20261228064211.1087073-3-hongxing.zhu@oss.nxp.com>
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
Date: Mon, 28 Dec 2026 06:48:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI: imx6: missing clock stabilization delay on early clock
  enable path
- [Low] PCI: imx6: overly complex boolean mode multiplexing in
  imx_pcie_clk_enable()
--

commit 3d783d671c265ee307b2d9707c977c137730e1db
Author: Richard Zhu <hongxing.zhu@nxp.com>

PCI: imx6: Enable clocks before COLD reset on i.MX95

This commit splits bulk clock enablement from reference clock enablement
in imx_pcie_clk_enable() so i.MX95 variants can enable their bulk clocks
before configuring REF_USE_PAD and asserting COLD reset.

> diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controll=
er/dwc/pci-imx6.c
> index 01decceed3668..3d3750809d49c 100644
> --- a/drivers/pci/controller/dwc/pci-imx6.c
> +++ b/drivers/pci/controller/dwc/pci-imx6.c

[ ... ]

> @@ -837,21 +838,37 @@ static void imx95_pcie_clr_clkreq_override(struct i=
mx_pcie *imx_pcie)
>  	imx95_pcie_clkreq_override(imx_pcie, false);
>  }
> =20
> -static int imx_pcie_clk_enable(struct imx_pcie *imx_pcie)
> +static int imx_pcie_clk_enable(struct imx_pcie *imx_pcie, bool pre_en_cl=
k)
>  {
> -	struct dw_pcie *pci =3D imx_pcie->pci;
> -	struct device *dev =3D pci->dev;
> -	int ret;
> +	bool flag_en_clk_early =3D false;
> +	int r;
> =20
> -	ret =3D clk_bulk_prepare_enable(imx_pcie->num_clks, imx_pcie->clks);
> -	if (ret)
> -		return ret;
> +	/*
> +	 * +-------------------+------------+-----------------+----------------+
> +	 * | FLAG_EN_CLK_EARLY | pre_en_clk | clk_bulk_enable | enable_ref_clk |
> +	 * +-------------------+------------+-----------------+----------------+
> +	 * | TRUE              | TRUE       | Enabled         | Not invoked    |
> +	 * +-------------------+------------+-----------------+----------------+
> +	 * | TRUE              | FALSE      | Not invoked     | Enabled        |
> +	 * +-------------------+------------+-----------------+----------------+
> +	 * | FALSE             | FALSE      | Enabled         | Enabled        |
> +	 * +-------------------+------------+-----------------+----------------+
> +	 */
> +	if (imx_check_flag(imx_pcie, IMX_PCIE_FLAG_EN_CLK_EARLY))
> +		flag_en_clk_early =3D true;
> +	if (pre_en_clk || !flag_en_clk_early) {
> +		r =3D clk_bulk_prepare_enable(imx_pcie->num_clks, imx_pcie->clks);
> +		if (r)
> +			return r;
> +	}
> =20
> -	if (imx_pcie->drvdata->enable_ref_clk)
> -		imx_pcie->drvdata->enable_ref_clk(imx_pcie, true);
> +	if (!pre_en_clk) {
> +		if (imx_pcie->drvdata->enable_ref_clk)
> +			imx_pcie->drvdata->enable_ref_clk(imx_pcie, true);
> =20
> -	/* allow the clocks to stabilize */
> -	usleep_range(200, 500);
> +		/* allow the clocks to stabilize */
> +		usleep_range(200, 500);
> +	}
>  	return 0;
>  }

[Severity: Medium]
Should the early clock enable path also wait for the clocks to stabilize
before returning?

With usleep_range(200, 500) gated behind if (!pre_en_clk), calling
imx_pcie_clk_enable(imx_pcie, true) returns immediately after
clk_bulk_prepare_enable().  imx_pcie_host_init() then runs
select_ref_clk_src() and imx_pcie_assert_core_reset() with no delay.

On i.MX95, the ref clock in clk-imx95-blk-ctl.c is a plain register gate
and external reference clocks backed by gpio-gate-clock (such as on
imx943-evk.dts) return immediately from clk_sleeping_gpio_gate_prepare()
without waiting for oscillator startup.  Running REF_USE_PAD setup and the
15 us COLD reset pulse before the clocks settle risks PHY initialization
failure or PLL lock timeout.

Waiting usleep_range(200, 500) right after clk_bulk_prepare_enable() would
ensure the bulk clocks have stabilized before COLD reset.

[ ... ]

> @@ -1448,6 +1465,14 @@ static int imx_pcie_host_init(struct dw_pcie_rp *p=
p)
>  		pp->bridge->disable_device =3D imx_pcie_disable_device;
>  	}
> =20
> +	if (imx_check_flag(imx_pcie, IMX_PCIE_FLAG_EN_CLK_EARLY)) {
> +		ret =3D imx_pcie_clk_enable(imx_pcie, true);
> +		if (ret) {
> +			dev_err(dev, "unable to enable pcie clocks: %d\n", ret);
> +			goto err_pwrctrl_power_off;
> +		}
> +	}
> +
>  	if (imx_pcie->drvdata->select_ref_clk_src)
>  		imx_pcie->drvdata->select_ref_clk_src(imx_pcie);
> =20
> @@ -1458,7 +1483,7 @@ static int imx_pcie_host_init(struct dw_pcie_rp *pp)
> =20
>  	imx_pcie_configure_type(imx_pcie);
> =20
> -	ret =3D imx_pcie_clk_enable(imx_pcie);
> +	ret =3D imx_pcie_clk_enable(imx_pcie, false);
>  	if (ret) {
>  		dev_err(dev, "unable to enable pcie clocks: %d\n", ret);
>  		goto err_pwrctrl_power_off;

[Severity: Low]
Could this be simplified by splitting bulk clock enablement from reference
clock enablement instead of multiplexing both through imx_pcie_clk_enable()?

imx_pcie_host_init() is the only caller and already checks
IMX_PCIE_FLAG_EN_CLK_EARLY, so checking it again in imx_pcie_clk_enable()
is redundant and leaves the (false, true) state undocumented in the table.

The second call's error path also jumps to err_pwrctrl_power_off even
after bulk clocks were enabled early, which only avoids a leak because
enable_ref_clk() returns void.

Enabling the bulk clocks either before select_ref_clk_src() when
IMX_PCIE_FLAG_EN_CLK_EARLY is set or after imx_pcie_configure_type()
otherwise, followed by a void ref_clk helper, would drop the boolean
parameter, the redundant flag check, and the misleading error label.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228064211.1087=
073-1-hongxing.zhu@oss.nxp.com?part=3D2
