Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440214;
	b=30ZR/NSXAszaZhxagbpw8mo7jAzAkbIIKymBbFAycH+0oGMmYhHRM/GZjDe2UbJ9y82o
	 V7lHhNs1RX5TDv6j+t95hHeOQqrXK2nlijpbDyCHH2PkQVYK6tnf5NVJ4TveB3WAmvMiF
	 eKWSV2WehDQhpHIdAGgKi1fOq/VqnKvYXJiupaiWx+7+pM3Ihxg4sC8gG3dRzhdBjaDt4
	 k5wOwKcs7x8/6GMSUj8OrIh5hBhXVG2au4xUYMovTwe375QzHeLQV8cTbPn/vptzMwLPf
	 sOmUbM4A1pjegYj0nrzFKgrvkJVVf6v+sfKGQ5izxRqFh64ndjW9/tVhcSf3tCAM7Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440214;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5PN7oOmz0lZcycPFB7+fEtiHbDO5doRjnhiIGX1NCW4=;
	b=1xQ/As1t5px7qOBRXgLiu+HC9IQQo/JkCAF+AbCFdLoyeAIoyeb99IjxtGEqxTctxfSf
	 CID6mAsoacrBO/oHqC/x5yGkNeI6tlHFZzAENwi4mrzavhLH/9LRvFv8YNJD4D4a4m6xC
	 ns12eE/ZGLf8acFz59AlrhhT7juDJvAJeuzKX4ylN1A6+KtBB/iBltgfs3YkSoL+02JoF
	 pi/pGoxnK+XufcA11GynSLZAo0iu3dhV0RbNrI0oDaw7UtIrAH5z87HDB76q02oG8+zBh
	 fOV9+yCDEm17Zo0KCdVP6/hA+Cq9pYaDeIjmfifnEalUmyJYb2EW/2nZOjz+VAPsUkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hI477HfN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E9E606A31F;
	Mon, 28 Dec 2026 06:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hI477HfN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB3D41F000DA;
	Mon, 28 Dec 2026 06:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798440213;
	bh=5PN7oOmz0lZcycPFB7+fEtiHbDO5doRjnhiIGX1NCW4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hI477HfNUP6JB+/4V4+1RsonFABtSH+n0SVtvYPMqp3sQIf3JqlmvmQjk4DNO2aoy
	 Z66WK9mp2+ElsLaKRPfreLUryY1n7gi2/EevhPnzGBRYdZo4VT/cD3sFh28OPfy7Sw
	 N6abXA8iCYcecmSFBWNlAQzawrZef6JmuN8N5ZDa83p/yPiIAOnTZGfpltWzm1hlse
	 ZEMGdPfwq5ZuBUa0w3WsAiRnwjxT4UYrFX6CXle1UpXAd0YX1jPJwOgt7+Jscnj5sM
	 zwpclPNHwj6DqPFJKb9jgnQJxPga3cfrF4XqxHHKzIpOsdanfRJKrEyf2k2zBMu21S
	 kVOvOkGzfRoTg==
Message-ID: <sashiko-outbox-290067@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] PCI: imx6: Make enable_ref_clk() a void API
Reply-To: sashiko-reviews@lists.linux.dev
To: hongxing.zhu@oss.nxp.com
Cc: linux-pci@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261228064211.1087073-2-hongxing.zhu@oss.nxp.com>
References: <20261228064211.1087073-1-hongxing.zhu@oss.nxp.com>
 <20261228064211.1087073-2-hongxing.zhu@oss.nxp.com>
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
Date: Mon, 28 Dec 2026 06:43:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: imx6: unused variables dev and pci in
  imx_pcie_clk_enable()
--

commit 21828bd2f3aa6596a0ad440230e1dda9edad45cd
Author: Richard Zhu <hongxing.zhu@nxp.com>

PCI: imx6: Make enable_ref_clk() a void API

This commit changes the enable_ref_clk() callback in struct imx_pcie_drvdata
and its SoC implementations to return void, and removes the error handling =
at
its call sites.

> diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controll=
er/dwc/pci-imx6.c
> index 31d386ad919a6..01decceed3668 100644
> --- a/drivers/pci/controller/dwc/pci-imx6.c
> +++ b/drivers/pci/controller/dwc/pci-imx6.c

[ ... ]

> @@ -853,22 +847,12 @@ static int imx_pcie_clk_enable(struct imx_pcie *imx=
_pcie)
>  	if (ret)
>  		return ret;
> =20
> -	if (imx_pcie->drvdata->enable_ref_clk) {
> -		ret =3D imx_pcie->drvdata->enable_ref_clk(imx_pcie, true);
> -		if (ret) {
> -			dev_err(dev, "Failed to enable PCIe REFCLK\n");
> -			goto err_ref_clk;
> -		}
> -	}
> +	if (imx_pcie->drvdata->enable_ref_clk)
> +		imx_pcie->drvdata->enable_ref_clk(imx_pcie, true);
> =20
>  	/* allow the clocks to stabilize */
>  	usleep_range(200, 500);
>  	return 0;
> -
> -err_ref_clk:
> -	clk_bulk_disable_unprepare(imx_pcie->num_clks, imx_pcie->clks);
> -
> -	return ret;
>  }

[Severity: Medium]
Does removing dev_err() here leave dev unused in imx_pcie_clk_enable()?

Both pci and dev are declared at the top of imx_pcie_clk_enable() solely for
that dev_err() call, so dev triggers a -Wunused-variable warning and fails
the build with CONFIG_WERROR=3Dy.

Although commit "PCI: imx6: Enable clocks before COLD reset on i.MX95" later
removes both variables, dropping them here keeps the series bisectable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228064211.1087=
073-1-hongxing.zhu@oss.nxp.com?part=3D1
