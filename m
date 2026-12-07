Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659794;
	b=i4XpnbOjvtt0hjx+baX28TeL8Y4e7dXHlEo7RzFb8JQkoJ/2nLPvD0wUsQjBZTnJVSpo
	 CuRmcO3g9XwoX/Ov9oLr1Jmb5zAIlHx/tsA5qDkxXG78ZvazFZcgU8xoGfGbnEz950WFy
	 XS4u7N1aIMcuOQ/w24wl44o3Xsa0epwp9/zoCi2eBYTzi170b0utZ9L3BT1/8WnERm0vI
	 oGkDJpjLR+O/j8OFIOzlMb8REkzL7FvQUuFNoDNZuYdT/A/0Y4wOFLryjYSr4zkrQOgHH
	 XZBJf94mzzGKuu0cw4vkkzABJ1P1W9JHeHSZatMQsWZvvGyutGSV9PTe9Sc6ZDjg4vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659794;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jkxeKVAjUZg72y8ssR4HLdRxcPM2LJIpTyQ6ed24ChI=;
	b=EzIHjvN2TzTDWaJ2DKAAjA2UWKTvomlMea49PHWqSjqaWnec31EYSTrpF+0DIRTZrisl
	 icrdBfq+YjgyLVO1dppySf8G0i8Z3dWl+EGYTL66gHae4592dQA8ZSc3jsGi3BHybZ4Bp
	 8P99/UPLSiKB2WpgQWY9nml9NeQDOUrnD9c8wVqnHujHZBgV2R68GsiW7tWVHSUcC4P3Q
	 GI7HuKzpdfsx9+5/XOaNInys8vg1vjxUcRbh86s+J9T5cK7hOZIz9IZTo54w5yqKVdLSw
	 8E86qJMPHAoh+aAkoAcl4Dx+cmmEbTUc8oCFlHDt96bis6FtZ7N+8TaCG6SHMncUg1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSGo7Y6Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB30606A31F;
	Mon,  7 Dec 2026 16:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSGo7Y6Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28F0F1F00936;
	Mon,  7 Dec 2026 16:09:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659793;
	bh=jkxeKVAjUZg72y8ssR4HLdRxcPM2LJIpTyQ6ed24ChI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PSGo7Y6Z9aKZuCTBnCSnHoeDl93Fs50E1J+T4v/9DIKcqDJWbKddIg9wl1Bdh4b2o
	 3OixJHRgyDfObelHbiPhaJZVgvMd3lgQwvwptFtQ7aEXfD5CTE3dVUeNzCQbX5/eZC
	 BZmnDPs4bvFwRRnbcsBxjeqm86l4bDBI2wrvuHMHtbT8ZO53wk5ev0V66En9rsFjfm
	 54d0VKtQ0TwKYQv6La4gS8eAZgP6cHvOwEzeFnMtrF/JBeO5VspQQjB8vI87uF4y4G
	 kBV2QVdRl1/PyjZBRB8zMklfnGl5F54k0hryYUevRXvocr36DejeT5O5u5jcHYAL09
	 ncNn57kFAx/fg==
Message-ID: <sashiko-outbox-254432@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/1] PCI: imx6: Add default max link speed to i.MX95
 driver data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207150040.2949859-2-stefan.ghetu@nxp.com>
References: <20261207150040.2949859-1-stefan.ghetu@nxp.com>
 <20261207150040.2949859-2-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:09:51 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: imx6: IMX95 Gen3 default contradicts fsl,max-link-speed
  DT binding
--

commit c4e266d1a1befeca1ece58aaba94544332795481
Author: Stefan Ghetu <stefan.ghetu@nxp.com>

PCI: imx6: Add default max link speed to i.MX95 driver data

This commit adds a max_link_speed field to struct imx_pcie_drvdata, sets
it to 3 for IMX95 and IMX95_EP, and uses it in imx_pcie_probe() as the
default when fsl,max-link-speed is not set in devicetree.

> diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controll=
er/dwc/pci-imx6.c
> index 38a59795f98f1..149c1c3a4c155 100644
> --- a/drivers/pci/controller/dwc/pci-imx6.c
> +++ b/drivers/pci/controller/dwc/pci-imx6.c

[ ... ]

> @@ -1973,8 +1974,11 @@ static int imx_pcie_probe(struct platform_device *=
pdev)
>  				 &imx_pcie->tx_swing_low))
>  		imx_pcie->tx_swing_low =3D 127;
> =20
> -	/* Limit link speed */
> -	pci->max_link_speed =3D 1;
> +	/*
> +	 * Use the SoC default link speed, falling back to Gen1 if none is
> +	 * provided. The fsl,max-link-speed property can still override it.
> +	 */
> +	pci->max_link_speed =3D imx_pcie->drvdata->max_link_speed ?: 1;
>  	of_property_read_u32(node, "fsl,max-link-speed", &pci->max_link_speed);
>  	imx_pcie->supports_clkreq =3D of_property_read_bool(node, "supports-clk=
req");
> =20
> @@ -2183,6 +2187,7 @@ static const struct imx_pcie_drvdata drvdata[] =3D {
>  	},
>  	[IMX95] =3D {
>  		.variant =3D IMX95,
> +		.max_link_speed =3D 3,
>  		.flags =3D IMX_PCIE_FLAG_HAS_SERDES |
>  			 IMX_PCIE_FLAG_HAS_LUT |
>  			 IMX_PCIE_FLAG_8GT_ECN_ERR051586 |
> @@ -2243,6 +2248,7 @@ static const struct imx_pcie_drvdata drvdata[] =3D {
>  	},
>  	[IMX95_EP] =3D {
>  		.variant =3D IMX95_EP,
> +		.max_link_speed =3D 3,
>  		.flags =3D IMX_PCIE_FLAG_HAS_SERDES |
>  			 IMX_PCIE_FLAG_8GT_ECN_ERR051586 |
>  			 IMX_PCIE_FLAG_SUPPORT_64BIT,

[Severity: Medium]
Does defaulting IMX95 and IMX95_EP to Gen3 contradict the
fsl,max-link-speed devicetree binding and break backwards compatibility?

Documentation/devicetree/bindings/pci/fsl,imx6q-pcie-common.yaml defines
default: 1 for fsl,max-link-speed unconditionally, and both
fsl,imx6q-pcie.yaml and fsl,imx6q-pcie-ep.yaml inherit it without
overriding the default for i.MX95, i.MX94, or i.MX943.

An existing board DTB or overlay that omits fsl,max-link-speed relying on
the documented Gen1 cap (for instance due to signal-integrity limits)
would now advertise and negotiate 8 GT/s (Gen3) instead of 2.5 GT/s
(Gen1).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207150040.2949=
859-1-stefan.ghetu@nxp.com?part=3D1
