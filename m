Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706599;
	b=pFswidXCdK57q0TY2tMZlmb32ayTDt5QdMBJtbvRvPMp6YUVGQODzdXUM/gCShSTN8Gr
	 jbO43ySJ0OF8NhmQ4GLX5K3GDRwTMRsEpaSeYtn5EYgiLsRAUoh1b3qZTpyS3UiTNyZFA
	 9KvVX5mVW32db2EwTcH0qxbUVf2fzgKWmwDsJkBe0UqElGvn/OcxoURYMqcxry82oPB/1
	 kE8Poy+RnzVldIZFx3Nz/tHskaMfEMQ7eqUQ3G2RHl73yhyxxVaMfiEyx7EdnTLwmHzkY
	 p2bSrx0dcNJdKIwLTsy1qMs2cu2OX1swtiBx51B0ibEYKLUZImZYjgwO3iRjBsD1QJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706599;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4IF40trvIdYxtmdCMv1D/dH89blxM/v8twTjepYllI8=;
	b=Sxry9JG2q3XGU5G1F9KSGfZKIbKuNl/TiGiftOQfI1JIlxYOmpgZKIX0YQEcrfaGeuj/
	 QKblNdLN1EYNdaMP7XWbPxLEmQ9+hcTqiX59YBX0L8rZcMpwdbtBmhW1vwcFBhloSsWqM
	 dmD1V5uSw7mKNzO8wfJVrNzNRCo8CD1bQ7zp2MWDjw11vPZCzepsK55YOVIwNHQHYfejs
	 cxDvLkMaA86zGMhtwxGPUmxM3ag4DtiP/3TS7Ofg5T3xPnjLD/3HHn86sreMVx/jfscYI
	 gsXM3U73ShxLsH0Xe0jJY4upb+0IVzN2p4HlLwKTYTynDusuKzjs6hJGOmGpKpyrNWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYVxd7iU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCB4606A32D;
	Tue,  8 Dec 2026 05:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYVxd7iU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 591BD1F00936;
	Tue,  8 Dec 2026 05:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796706598;
	bh=4IF40trvIdYxtmdCMv1D/dH89blxM/v8twTjepYllI8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SYVxd7iU4ANaEqI0xHl9NxBKOWuE9VM1rNKipE1+nhv1lOdbMgpsTnyAhj+vQ5/2p
	 8tX0j8syx48N73qCUh18nP/zsfX9kv+Q0YZjIuqOltlO4BCKvHHxI3p/xukXhtEYql
	 L9s/d1CKPntuM37DaEKdUO+sO90qFAZB5nRtj61OtL+D7t2mxWhVrBVPHmDGVQi9ed
	 0VOnEuq6+uKIWHrH2I7BnWNFzLbqp6r/GibZJS9aVQ7DS0UJZE7JBpA7qM5C7/JN/U
	 znSOie7jKNe/09lZmL2mZVox/QGlq1Ddx1m2zZbSwQqlmlStm6o3Pudvo/LnzC+a0z
	 wjekATNRYCxOw==
Message-ID: <sashiko-outbox-255780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/9] phy: qcom: combo: Keep the PHY GDSC ON during
 host bus suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-7-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-7-9d9ef2e48434@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 05:09:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] phy: qcom: combo: qmp_combo_runtime_resume() fails to clear
  genpd hwmode
- [Medium] phy: qcom: combo: toggle_gdsc gate omits nord_usb3dpphy_cfg
--

commit 0b0df25cd5183d693e340b71c5bf4c77a858da44
Author: Prashanth K <prashanth.k@oss.qualcomm.com>

phy: qcom: combo: Keep the PHY GDSC ON during host bus suspend

This commit adds a toggle_gdsc flag to struct qmp_phy_cfg, enables it for
Glymur, and uses dev_pm_genpd_set_hwmode() in qmp_combo_runtime_suspend()
to keep the PHY GDSC enabled across runtime suspend while initialized.

> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qual=
comm/phy-qcom-qmp-combo.c
> index c560accce5ed6..cdba749c0649a 100644
> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c

[ ... ]

> @@ -3432,6 +3436,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cf=
g =3D {
>  	.num_resets		=3D ARRAY_SIZE(msm8996_usb3phy_reset_l),
>  	.vreg_list		=3D qmp_phy_vreg_refgen,
>  	.num_vregs		=3D ARRAY_SIZE(qmp_phy_vreg_refgen),
> +	.toggle_gdsc		=3D true,
>  };
> =20
>  static const struct qmp_phy_cfg nord_usb3dpphy_cfg =3D {

[Severity: Medium]
Should nord_usb3dpphy_cfg also set toggle_gdsc, or can the flag be
dropped?

Commit "clk: qcom: negcc-nord: Register set_hwmode_dev callback for USB
GDSCs" registered gdsc_set_hw_stay_on for Nord's USB PHY GDSCs.  With
toggle_gdsc left false on nord_usb3dpphy_cfg, qmp_combo_runtime_suspend()
never enables hwmode, so those GDSCs power off during host bus suspend.

Because dev_pm_genpd_set_hwmode() already returns -EOPNOTSUPP when
set_hwmode_dev is not implemented (and the false call below is already
unguarded), removing toggle_gdsc would match the commit message and cover
both platforms.

> @@ -4723,16 +4728,25 @@ static void qmp_combo_disable_autonomous_mode(str=
uct qmp_combo *qmp)
>  static int __maybe_unused qmp_combo_runtime_suspend(struct device *dev)
>  {
>  	struct qmp_combo *qmp =3D dev_get_drvdata(dev);
> +	const struct qmp_phy_cfg *cfg =3D qmp->cfg;
> =20
>  	dev_vdbg(dev, "Suspending QMP phy, mode:%d\n", qmp->phy_mode);
> =20
>  	guard(mutex)(&qmp->phy_mutex);
> +	dev_pm_genpd_set_hwmode(dev, false);
> =20
>  	if (!qmp->init_count) {
>  		dev_vdbg(dev, "PHY not initialized, bailing out\n");
>  		return 0;
>  	}
> =20
> +	/*
> +	 * Keep the PHY GDSC ON during suspend, so that phy can resume
> +	 * without losing its state after host mode bus suspend.
> +	 */
> +	if (cfg->toggle_gdsc)
> +		dev_pm_genpd_set_hwmode(dev, true);

[Severity: Medium]
Should dev_pm_genpd_set_hwmode(dev, false) be called in
qmp_combo_runtime_resume() instead of at the start of
qmp_combo_runtime_suspend()?

Leaving hw_mode set across resume leaks the PHY GDSC powered on after
driver unbind.  Because qmp_combo_probe() calls pm_runtime_forbid(), the
device remains active during unbind, so genpd_dev_pm_detach() runs while
sc->hw_stay_on is still true and gdsc_disable() skips powering it off.

If the driver is later rebound, genpd_add_device() resets cached
gpd_data->hw_mode to false (as get_hwmode_dev is not implemented) while
sc->hw_stay_on remains true.  Future idle suspends then short-circuit in
dev_pm_genpd_set_hwmode() and fail to turn the GDSC off.

Clearing hwmode in qmp_combo_runtime_resume() also handles
genpd_stop_dev() suspend rollback and avoids toggling hwmode false then
true on consecutive active suspends.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-usb-pcie-g=
dsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com?part=3D7
