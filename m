Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706623;
	b=eilMrkdUfJsvSmswopkQTUPelPy67SzGgr3/tEnuS8UtYAJYjdZgPKWNVzoBPHxaZBeI
	 4zBDc7n+TZBMlRuZuobovn1VlcoleiAAzUM8JwPGZQ+Ioe/ZUdKNqb9nQoekF0apB0bls
	 QZQAOcQ4buel9dtvVJnXew6i0BbNdU+GPUq+ewxCvt2ZaLE5l3tMhVck4tSQUcNtbj2nC
	 qTErNlo9idpNcWfH8YexhHOmJ5mkRNX4Z3V6Lal+uyMdcuG0xhUsCGN0vkHj4aZFqoFWd
	 mBC2ZmK95GL1Y//KlPyraUxUhtpyDqor0d2Ip5+cyaRqzbX61ViQ4TTZgWJror+kUXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706623;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KohMZ2OPUqfxaYPPvfdLpdu/LAtBohkBUbCpMPi00gw=;
	b=qAboyC5dMzudgD+/byRP27dbCGxTVUm0Io6QewqAjjG/e5sWGI9sWSuCvetS0cEmqZmV
	 sg9vfo81NizRN/nEND2lU8TxsQq5alP/EumgEafzOaQe7FMiKJ66IcPN2O8huTEbgTs9m
	 PzbLqIZedDkiKO3g7hcqUocnpCbblqtvPvNYE2WX5urLSAJLeDtKikOshoHvblNkB+X/o
	 81Wt8gFycdMV/6XWTOSUkTT/4v6XGLTyw4bEgvbCvydol5EjM/Hce9Zpm0YXzte2YEftG
	 2Ocj5gQfyzqkZh7fbWP3D2eMPB10IaAEB5V6Qrsyowokq5fMXaydPdIvyuoPvyrkl0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3rTFrPG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF98606A336;
	Tue,  8 Dec 2026 05:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3rTFrPG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6126B1F00A11;
	Tue,  8 Dec 2026 05:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796706622;
	bh=KohMZ2OPUqfxaYPPvfdLpdu/LAtBohkBUbCpMPi00gw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C3rTFrPGAeTWqfdmQNu4h8CdosEqKKHmrJyRIoeUIdLTnckF6IMCOTxLgE0EQrews
	 9M1c8QtnODm7XLGOtB7mrWfoSgO0qdzxoPM45fcf/LO5VINh57uwtc4IaaD0Syovww
	 fUlia1K13SWkhE5Od0iDzIjatsdoD0rl0/6F4JOue4bIGItkONP2yQgzzzX8CDzotR
	 UZGYvve+JyJlcOQ/B0a8+Yjq+ZecwrCiiJbTnMMFvuRecoPclpdNX8Ifu+RFCOL9sE
	 hrEiUEyZKcgR4zqooxTxXWb44moFaWAC4OtKkTi+CD4TWp10EUuUh1iPkK/am8Utoj
	 QXcpizQiOWjbg==
Message-ID: <sashiko-outbox-255782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/9] clk: qcom: negcc-nord: Register set_hwmode_dev
 callback for USB GDSCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 05:10:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: qcom: negcc-nord: missing hwmode get/detach leaves
  hw_stay_on stale
--

commit 4fc0c698881e9d5f1740f3c3ab4c57272a553bbe
Author: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

clk: qcom: negcc-nord: Register set_hwmode_dev callback for USB GDSCs

This patch registers gdsc_set_hw_stay_on as the set_hwmode_dev callback for
the five USB GDSCs in the Nord NE_GCC driver so USB consumers can keep their
GDSCs enabled in host mode.

> diff --git a/drivers/clk/qcom/negcc-nord.c b/drivers/clk/qcom/negcc-nord.c
> index 0e33737475d98..78b5f551d61d7 100644
> --- a/drivers/clk/qcom/negcc-nord.c
> +++ b/drivers/clk/qcom/negcc-nord.c
> @@ -1711,6 +1711,7 @@ static struct gdsc ne_gcc_usb20_prim_gdsc =3D {
>  	.clk_dis_wait_val =3D 0xf,
>  	.pd =3D {
>  		.name =3D "ne_gcc_usb20_prim_gdsc",
> +		.set_hwmode_dev =3D gdsc_set_hw_stay_on,
>  	},
>  	.pwrsts =3D PWRSTS_OFF_ON,
>  	.flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,

[Severity: Medium]
Can registering set_hwmode_dev without get_hwmode_dev or detach_dev leave
sc->hw_stay_on stuck true on ne_gcc_usb20_prim_gdsc and the other four USB
GDSCs?

If a consumer detaches while sc->hw_stay_on is true (for example, when
dwc3_qcom_remove() returns early after pm_runtime_resume_and_get() fails),
genpd_remove_device() frees gpd_data without clearing hw_stay_on, so
gdsc_disable() keeps skipping power-down with no consumers attached.

When a consumer later reattaches, genpd_add_device() initializes
gpd_data->hw_mode to false because get_hwmode_dev is NULL.  Any later
dev_pm_genpd_set_hwmode(dev, false) then returns early without calling
gdsc_set_hw_stay_on(), leaving sc->hw_stay_on stuck true.

Unbinding and rebinding ne_gcc_nord_driver has the same stale-state problem
because neither gdsc_init() nor gdsc_unregister() resets sc->hw_stay_on.
Registering matching get_hwmode_dev and detach_dev callbacks and clearing
sc->hw_stay_on in gdsc_init() would keep genpd and gdsc state in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-usb-pcie-g=
dsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com?part=3D5
