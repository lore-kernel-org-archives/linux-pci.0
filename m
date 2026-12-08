Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706588;
	b=t5mmr9m33bqRJAokEYJ8QmI4ukqMhgHmwOG/aU3F5+kfob6+X4lFPfRuwhsMPc3dcppO
	 /uF/hDvz4we+kKYJcZW1Uh8FDXb0dsMCOvQAOyTrIV8CGVop3ha+u4IB4Lhgq2iiqVN9/
	 Vk6S8C0pPblCd+etAnJCFRJElbNVKfXwR7EZhAR3J6BAhRLqe7sM0CpV5KQH3S7JJxhXo
	 q994+ASU+KfjsrKDlGPVevXC98D4tUS9pMIx+SBzlcgonzNdcNyM5LOuF/4tc4gMMIyS9
	 6ELVAMtpHROAJaPg1GkUhjcaipas7Ah7jzlX0RhcFudcUk3BaywvMvd9g3+XNS6JuSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706588;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EoGppkUWFCU+nP2tnW/FyOJGqz2z2ZeUA+FQB++auMo=;
	b=vVTHUv459HbzUDvl4z9TUIuedEt6FHDlETlCPh0pmI6yrEuBRNXmlf/8pT+W4djN411K
	 G+fF1ZzpZlGN8IUfOAoukf7omPXlu9/g9UE22CCQvyDnxbEKZJvK0XQAvRpefz0TvaWVE
	 JTenJX1SpS1HSzjA+6duhIIw9yoWaW17Chn27j8bdYC7und7NuWcQyK9C0W/GSJZOG2Jo
	 u4Ee4s3VK+oJzztFBd9qi7Te+EBln5oTUyCy0iu6N+piczRYVoxy85s0+ho+/mytFfsR/
	 tDdoEVE8/ZIaUp9cSwD6Msmw4JEnFJWAKfYcfgvJDpZf6TD5GUEKNc1q5vrmmzCI6Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDqYVsXr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329E8606A338;
	Tue,  8 Dec 2026 05:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDqYVsXr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 805F11F00936;
	Tue,  8 Dec 2026 05:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796706587;
	bh=EoGppkUWFCU+nP2tnW/FyOJGqz2z2ZeUA+FQB++auMo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GDqYVsXrMseOIDLmJ9NJTNodpePRtR++KqWiKZDQrZ4nRl94x+HRWymrqU5+xvBin
	 U2SIZBh8drCh27TpHUPup4fCcxjlMfJmWoYihY3RUtbHg5ChcN/rwmzIvKbKSIh//e
	 w4MFQK9+pX+fBkwck5uHR6dX9SJkQU/q4CiRxgfmDWK89/wCV7zXyC2CqjaVidaq6c
	 pxp35dGqgPF82w91zcdqhNGywoU2EUvTsjINwbB7CAyFIif1KxfHKOEalF/xgYpCcK
	 kNmYMVePV4DjROuTP0VLrswc1c8jkS4gaW0NDU43vh67bW7MbWcvSCEbAQRUkdLlvA
	 rR81TdyRSASrg==
Message-ID: <sashiko-outbox-255779@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/9] phy: qcom: usb: Keep the PHY GDSC ON during host
 bus suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-8-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-8-9d9ef2e48434@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 05:09:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: qcom-qmp-usb: genpd hwmode leaked across resume and
  unbind/rebind
--

commit 22979e362a69663e434aceab69d3292ff4cea9ac
Author: Prashanth K <prashanth.k@oss.qualcomm.com>

phy: qcom: usb: Keep the PHY GDSC ON during host bus suspend

This commit adds a toggle_gdsc flag to qmp_phy_cfg, enables it for
glymur_usb3_uniphy_cfg, and toggles genpd hwmode in
qmp_usb_runtime_suspend() to keep the PHY GDSC on during suspend when
the PHY is initialized.

> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c b/drivers/phy/qualco=
mm/phy-qcom-qmp-usb.c
> index 6d4a472fedfe8..577410515cebc 100644
> --- a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c

[ ... ]

> @@ -2197,14 +2202,24 @@ static void qmp_usb_disable_autonomous_mode(struc=
t qmp_usb *qmp)
>  static int __maybe_unused qmp_usb_runtime_suspend(struct device *dev)
>  {
>  	struct qmp_usb *qmp =3D dev_get_drvdata(dev);
> +	const struct qmp_phy_cfg *cfg =3D qmp->cfg;
> =20
>  	dev_vdbg(dev, "Suspending QMP phy, mode:%d\n", qmp->mode);
> =20
> +	dev_pm_genpd_set_hwmode(dev, false);
> +
>  	if (!qmp->phy_initialized) {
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
Can this leak the PHY GDSC in hw_stay_on state across resume and driver
unbind?

qmp_usb_runtime_resume() never clears hwmode and qmp_usb_driver has no
.remove callback.  Because qmp_usb_probe() calls pm_runtime_forbid(),
unbinding after a suspend/resume cycle skips qmp_usb_runtime_suspend()
before genpd_dev_pm_detach() frees gpd_data and queues power-off.

gdsc_disable() then sees sc->hw_stay_on still set and leaves the GDSC
powered on.  On rebind, genpd_add_device() resets gpd_data->hw_mode to
false (Glymur PHY GDSCs lack get_hwmode_dev), so later calls to clear
hwmode hit the cached hw_mode check and never clear sc->hw_stay_on.

Moving dev_pm_genpd_set_hwmode(dev, false) to qmp_usb_runtime_resume() (as
in commit "usb: dwc3: qcom: Add support to keep GDSC On during host mode
bus suspend") would clear hw_stay_on on resume, including during unbind's
pm_runtime_get_sync().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-usb-pcie-g=
dsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com?part=3D8
