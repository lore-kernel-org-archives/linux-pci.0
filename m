Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637904;
	b=4ENHtBH2a8aAv5Z7AE7w0xB8Zuh1v9Ka8zfqfwdEMiOLWSsSh5SFEQhEWVYKkmOCe6zt
	 +QV1Li3ERxrMcpkWj30sVktpFJ9aYpvUhEYagri5NF5yT0nUn60aeIYdYiWB0dg3cz69/
	 Ps8rIfST4Xund7Nr0+8CaQ5uTJMwdKHwk6mo/22AUMDzsrBg78Fl8onEq0+53aiHni1iV
	 CGNs3PdqXArJO/6mWh0c+tUYIUIFzhxj29b5DYWgS104nLwk+L/4/PmYUqNUkTOHIGnUS
	 aI1B6S+XKVGvZgtOwxpS1aZ9Ke0iSF6LXIP3KCm75KXCj5olllr++VH1UDBetosJrpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637904;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=c/L10J/VumilZHYA0jvMjUT5aRcyuT2tqDZjy3hm0mI=;
	b=1cibFLskw6hsjK/fA8dxFoEKj+9cnlJt1QKZl8i2OXqiGvVvCGaXuO+sgrYB4CdZmLjo
	 tSiSZBcwaR/YnP5I8qclDYwis4d2m/jHMMc+GR9ZfMTIVyu9uzJra3NFXOyftd5WL7S2z
	 rpHHBUJE6BAtj2BcOSy4vtfrm0BX0A6afVtnVOmcXYjMgbP0GUGxLECa2DvraqdZr4uHO
	 PqvRu6b4xMvha8sRZC52OBfZKqJQvgQC7cTgty4WkyVSBzwcc8N9Kn01WQhiiMdfh7koY
	 2EKgVfZIrUBRmQYSUUyvVuwrOLDwr49ELvpXRTq1/yZcIXMpD3ncalsavQCSU+hGw5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hM7Kdb4C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DBF606A31D;
	Mon,  7 Dec 2026 10:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hM7Kdb4C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B806A1F00936;
	Mon,  7 Dec 2026 10:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637904;
	bh=c/L10J/VumilZHYA0jvMjUT5aRcyuT2tqDZjy3hm0mI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hM7Kdb4C6hVXarZ5oVZxMdFcp5t7s21I7/Ma/cIdEbHY6JtYIfEFVRx1Gj1ElJBJ3
	 dWGngynQjvHfcLlvnYxrniSaabO9ylP+XUhNZGu2O4q3SfZMLZjyBhKReJDcPwoHE9
	 Ne/X3PIS2wxqR1ZbK2M++dsyi8PWnUpaBJpdZ1FkqMDj10A5CRVQS5wP46FJYGyT3D
	 k0fnp5YZfO9sRWeHqzfyl6opHlMZN9nQY77ylwG8FmWEJx+DRntOaF+D2wQkMDzyN+
	 oRA2hFATCvf29ooEpMEYwhHJJvdQju7LwJ/CHSTDHexGDeXGPqxHSt55leRryUIo2K
	 gKWja5mYucmLQ==
Message-ID: <sashiko-outbox-253752@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] PCI: imx6: Add default max link speed to i.MX95
 driver data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207094559.2858121-2-stefan.ghetu@nxp.com>
References: <20261207094559.2858121-1-stefan.ghetu@nxp.com>
 <20261207094559.2858121-2-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:05:03 +0000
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

commit e340386f7f67bfdb454c5c23de13c4074db90e85
Author: Stefan Ghetu <stefan.ghetu@nxp.com>

PCI: imx6: Add default max link speed to i.MX95 driver data

This commit adds a max_link_speed field to struct imx_pcie_drvdata and sets
it to 3 for IMX95 and IMX95_EP, using it as the default when
fsl,max-link-speed is absent from devicetree.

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

[ ... ]

> @@ -2183,6 +2187,7 @@ static const struct imx_pcie_drvdata drvdata[] =3D {
>  	},
>  	[IMX95] =3D {
>  		.variant =3D IMX95,
> +		.max_link_speed =3D 3,
>  		.flags =3D IMX_PCIE_FLAG_HAS_SERDES |
>  			 IMX_PCIE_FLAG_HAS_LUT |
>  			 IMX_PCIE_FLAG_8GT_ECN_ERR051586 |

[ ... ]

> @@ -2243,6 +2248,7 @@ static const struct imx_pcie_drvdata drvdata[] =3D {
>  	},
>  	[IMX95_EP] =3D {
>  		.variant =3D IMX95_EP,
> +		.max_link_speed =3D 3,
>  		.flags =3D IMX_PCIE_FLAG_HAS_SERDES |
>  			 IMX_PCIE_FLAG_8GT_ECN_ERR051586 |
>  			 IMX_PCIE_FLAG_SUPPORT_64BIT,

[Severity: Medium]
Does defaulting max_link_speed to 3 for IMX95 and IMX95_EP contradict the
devicetree binding?

Documentation/devicetree/bindings/pci/fsl,imx6q-pcie-common.yaml
unconditionally declares default: 1 for fsl,max-link-speed, and both
fsl,imx6q-pcie.yaml and fsl,imx6q-pcie-ep.yaml inherit it for i.MX95,
i.MX94, and i.MX943.

Any board devicetree that omits fsl,max-link-speed relying on the
documented Gen1 cap will silently negotiate 8 GT/s (Gen3) instead of
2.5 GT/s (Gen1), leaving the driver out of sync with the schema.  If the
default is changed for i.MX95, the binding should be updated to match.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207094559.2858=
121-1-stefan.ghetu@nxp.com?part=3D1
