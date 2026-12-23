Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009606;
	b=GVbeBt/aKOeLtI7S+24D4jiWZajYDt3JhRk8QB/rqmskeYu9HRYMoUIZAzJ8fLG8a/Pi
	 m5itKXDgtH9eUpcliucvN8tIlgLQhLNWitTwPr9QFTRtm8igGFJ7ctG4KRrsR9ttt0+jh
	 /QO+bpWNo1dXd4PPDl/mE36iPImO8MqEBHlrpwrzoGuo69J08qeaQuGVWaqffTuGpKdYD
	 dV7WsOy1AHfY3//sIFfr6O08c0UIHhT7bZRf+IaoLRLn18bkHDi0auyZnVc9DIYyc9z6m
	 iQZXX2us5wnxqiY3HlJaKcoPo+h2zZv9ZiME07pM72c9RZ4V3A7PLOMvBYrV4ChyCEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009606;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zOkq/iJJ0JF1BRxABCTcVqIbDiyxFljk00LCRKw5iLE=;
	b=KTOwcvMVR3RHYce5z4diFTCyo6eN58Xz7Ara/q2grSyLWSZmz+UE+X7+7a/ymvFVxGqV
	 5+qcMKdOLZPNk8gpfJEj5smUk8tvr9CpLHRUkZQoLrf4zxV8sXO6ieW1AFRIEsvzNghL/
	 xYFHtjllY/P2tKYeUualbhPI7+af2u/uimYKvlrVFwMGh/rrpCsXGra9EYMQFRQihoB5A
	 ob/RkImTZ8KKYS38roG404aziiyef2kcWRg4tYT8lB2cp4FV4AXCHtyCv6DMG/1iGTw8T
	 zex2J3EEiVrI+pdkZWA3q1vxqeDsN7kGIX7pwG7jAtPMFrppMip5MbZacxHTrgl1ZYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFA5RGN4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDFA606A685;
	Wed, 23 Dec 2026 07:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFA5RGN4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 061F11F000DC;
	Wed, 23 Dec 2026 07:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798009606;
	bh=zOkq/iJJ0JF1BRxABCTcVqIbDiyxFljk00LCRKw5iLE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aFA5RGN4mtGWCqzv9MVp/LU266WtYlNB4WTeqRxTpcYLR+TAVBNuTkA0QS1pYXshB
	 WY+u2WZJmFm11HrFzPa9vLeO67OpjbBJ7e6RtEtJWz+VMw414UEkuUXYO+uKsyIayE
	 DAQLoEZTtUmVVMdPwGvlv6UljeMJquGk3VWdpNvjVJKa3MBMsDCTHuzBXkQsmUay/9
	 oMkmEB8EBeZXIbHZB6RlIhpazPbb8tvOOtN4KrWAfroXz2vVR5KkZ/gr5ob4K2AfZ4
	 Og9F9BrXZ01dfQwQ7sOvTz4EtLDBqN36fAJ1UwFq8N9751OxFPSNYmtyFtH5VDekS3
	 mHOGLWtD+52sQ==
Message-ID: <sashiko-outbox-285689@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] PCI: imx6: Enable clocks before COLD reset on i.MX95
Reply-To: sashiko-reviews@lists.linux.dev
To: hongxing.zhu@oss.nxp.com
Cc: linux-pci@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261223065833.1590358-1-hongxing.zhu@oss.nxp.com>
References: <20261223065833.1590358-1-hongxing.zhu@oss.nxp.com>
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
Date: Wed, 23 Dec 2026 07:06:45 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] PCI: imx6: CLKREQ override runs after REF_USE_PAD and COLD
  reset on i.MX95
- [Low] PCI: imx6: clock stabilization delay placed after COLD reset on
  i.MX95
- [Low] PCI: imx6: duplicated clock enable/disable logic in host init
  and exit
--

commit 47553271e49dc919a155ebdb3ccb19a17cf76669
Author: Richard Zhu <hongxing.zhu@nxp.com>

PCI: imx6: Enable clocks before COLD reset on i.MX95

This commit adds a pre_clk_enable() callback for i.MX95 PCIe so bulk clocks
are enabled before REF_USE_PAD selection and COLD reset, while keeping
ref_clk_en assertion after reset.

> diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controll=
er/dwc/pci-imx6.c
> index 31d386ad919a6..5543995077a0d 100644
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
> +

[Severity: Medium]
Does leaving imx95_pcie_clkreq_override() in imx95_pcie_enable_ref_clk() ke=
ep
host REFCLK gated during REF_USE_PAD setup and COLD reset on CLKREQ#-gated
boards?

Per commit 27a064aba2da ("PCI: imx6: Add CLKREQ# override to enable REFCLK
for i.MX95 PCIe"), REFCLK to the host on boards like the i.MX95 EVK remains
gated until imx95_pcie_clkreq_override(imx_pcie, true) runs whenever no
endpoint drives CLKREQ# low (for example, on slots without supports-clkreq
such as pcie1 in imx95-19x19-evk.dts, or while PERST# is asserted earlier in
imx_pcie_host_init()).  That can prevent reliable PHY or controller
initialization.

Keeping imx95_pcie_clkreq_override() in imx95_pcie_enable_ref_clk() also
asserts IMX95_PCIE_REF_CLKEN immediately after ungating REFCLK with no
settling delay before usleep_range(200, 500), conflicting with the
requirement that ref_clk_en stay de-asserted until REFCLK is stable.  Moving
imx95_pcie_clkreq_override() into imx95_pcie_pre_clk_enable() would ungate
REFCLK before REF_USE_PAD configuration and COLD reset.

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
> =20

[Severity: Low]
Should a clock stabilization delay follow pre_clk_enable() before
select_ref_clk_src() and imx_pcie_assert_core_reset() run?

Clock providers in imx_pcie->clks such as hsio_blk_ctl or the extref
gpio-gate-clock on i.MX943 EVK (clk_sleeping_gpio_gate_prepare()) return
immediately after toggling the gate.  If the reference clock buffer needs
settling time, REF_USE_PAD setup and the 15 us COLD reset pulse can finish
before the clock stabilizes, since usleep_range(200, 500) only runs later
after enable_ref_clk().

> @@ -1474,10 +1495,24 @@ static int imx_pcie_host_init(struct dw_pcie_rp *=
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
> +				imx_pcie->drvdata->pre_clk_enable(imx_pcie, false);
> +				goto err_pwrctrl_power_off;
> +			}
> +
> +			/* allow the clocks to stabilize */
> +			usleep_range(200, 500);
> +		}
> +	} else {
> +		ret =3D imx_pcie_clk_enable(imx_pcie);
> +		if (ret) {
> +			dev_err(dev, "unable to enable pcie clocks: %d\n", ret);
> +			goto err_pwrctrl_power_off;
> +		}
>  	}
> =20
>  	if (imx_pcie->phy) {

[ ... ]

> @@ -1527,7 +1562,13 @@ static int imx_pcie_host_init(struct dw_pcie_rp *p=
p)
>  err_phy_exit:
>  	phy_exit(imx_pcie->phy);
>  err_clk_disable:
> -	imx_pcie_clk_disable(imx_pcie);
> +	if (imx_pcie->drvdata->pre_clk_enable) {
> +		if (imx_pcie->drvdata->enable_ref_clk)
> +			imx_pcie->drvdata->enable_ref_clk(imx_pcie, false);
> +		imx_pcie->drvdata->pre_clk_enable(imx_pcie, false);
> +	} else {
> +		imx_pcie_clk_disable(imx_pcie);
> +	}
>  err_pwrctrl_power_off:
>  	if (!pp->skip_pwrctrl_off)
>  		pci_pwrctrl_power_off_devices(dev);
> @@ -1548,7 +1589,13 @@ static void imx_pcie_host_exit(struct dw_pcie_rp *=
pp)
>  			dev_err(pci->dev, "unable to power off PHY\n");
>  		phy_exit(imx_pcie->phy);
>  	}
> -	imx_pcie_clk_disable(imx_pcie);
> +	if (imx_pcie->drvdata->pre_clk_enable) {
> +		if (imx_pcie->drvdata->enable_ref_clk)
> +			imx_pcie->drvdata->enable_ref_clk(imx_pcie, false);
> +		imx_pcie->drvdata->pre_clk_enable(imx_pcie, false);
> +	} else {
> +		imx_pcie_clk_disable(imx_pcie);
> +	}
> =20
>  	if (!pci->pp.skip_pwrctrl_off)
>  		pci_pwrctrl_power_off_devices(pci->dev);

[Severity: Low]
Could this clock enable and teardown logic stay centralized in
imx_pcie_clk_enable() and imx_pcie_clk_disable()?

Those helpers have no other callers in pci-imx6.c.  The new pre_clk_enable
path duplicates enable_ref_clk(), its rollback, and usleep_range(200, 500)
from imx_pcie_clk_enable() (while nesting the delay inside enable_ref_clk),
and both err_clk_disable and imx_pcie_host_exit() repeat the same teardown
block verbatim.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223065833.1590=
358-1-hongxing.zhu@oss.nxp.com?part=3D1
