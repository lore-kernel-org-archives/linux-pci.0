Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412251;
	b=fHc2bDGWG6uoLxhY4Xyqp0toeO0pTXZw8jZRTK/BTG0X3qcX0n6/TdVgsLe9wcZd5rCK
	 Sb82xOQc8/IcSTNpIFL153PUKfFfe1ORo2f6hN7jI1AP25fabB2gjHKmETUTJ+rnNfuKq
	 HguECRXi8GNi9+FqXMWQZI9xPBOLRBIfRqMP2ZwDMg2VxWjw4IZZKdMFC0yeTk3o3u7EW
	 HRirmXmFWkWd24HCk2SBPfXMWOAUtVnwYR+UpeMM8Jdt/OFnycWoqKe1wC0dC9Am1Go05
	 OB76NXZGhOh6e1Ba3nTBA917XHrzy7+PQDI7HEyjjH7b6CK+1j4NvK4+pSDfeSD74GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412251;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PZID4GhZk6E5yTrlJMu7ZTIOTcFAA5c9pGj41GKLEWw=;
	b=XvU9QhIb4CM36fukEF8hjTixso/bR0DROxGik/ByN/XAAmBJU1Wg7ygQ/bBO3IrNl2mX
	 BH9/MjU3rBW6KCooWjasWHNk1pD17fgIFHacVvn9jPt9S2UD+tweP8nzMJDUqEyi9zZYN
	 cCxiAV38ZvO2bW8cycpbYEDYMHZRoKqaSWfijyGf3N9P6/oQeoDRLw6UjjZkI35pNjCxi
	 xb75mAhj2rPOGTHtS6KEKlNQMQIlPKBWYMmOoPBEH5u/umMOFUIglQz/Qq+/1bmej2Abi
	 bN2PY6VffI8tqxdka1J0AXSbAHwTv+E6/YaYriuzBE17c0qvftEIJCmsae5qzxaNZgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BLejD9/p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844DF606A31F
	for <linux-pci@vger.kernel.org>; Sun, 27 Dec 2026 22:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLejD9/p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 074411F000D9;
	Sun, 27 Dec 2026 22:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798412251;
	bh=PZID4GhZk6E5yTrlJMu7ZTIOTcFAA5c9pGj41GKLEWw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BLejD9/pMzmW5AGYSvWqpPf9DN2CaDVf+mdog4zuNgKutEI3wrzBSnJOEiY8JoCek
	 i0XCtTCwfqApAzTVjePeA/9zIJkc+sFhCuxHdD2ebfBsgqFfyEEw4URnqNiSR29+qE
	 KP4utSi0M/zva6pxiViygSTPZq1wepikl/f2K5x3zqnWxMbBO7SOlQWmGQ5CE0ZXAg
	 PcL9DC1tqhoHrjF3ZdKlgPT6cEziXLI0zL51xuo3uM/n6aKO27sNzXDRcVyLLVHBfc
	 pIVNF/Q5faaFT9F+xRKFcTYR/+XBHAdwd2QgC8sGD9rJRlQdpxbXtdd2PERsEQ9xVD
	 xwX16d7QvK/6A==
Message-ID: <sashiko-outbox-289843@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] PCI: rzg3s-host: Configure RZ/G3E XCFGD10 register
Reply-To: sashiko-reviews@lists.linux.dev
To: Prabhakar <prabhakar.csengg@gmail.com>, linux-pci@vger.kernel.org
Cc: wsa+renesas@sang-engineering.com
In-Reply-To: <20261227224658.152862-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261227224658.152862-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Date: Sun, 27 Dec 2026 22:57:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: rzg3s-host: rzg3e_soc_pcie_init_phy() omits PHYREG_SEL
  write
--

commit 7cd8a8e76c884084e265cc65d5b053eafde387f7
Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

PCI: rzg3s-host: Configure RZ/G3E XCFGD10 register

This commit adds an RZ/G3E init_phy callback that programs the XCFGD10 PHY
register during PHY initialization.

> diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/contr=
oller/pcie-rzg3s-host.c
> index 1edffe0b90fd9..551206bbb1531 100644
> --- a/drivers/pci/controller/pcie-rzg3s-host.c
> +++ b/drivers/pci/controller/pcie-rzg3s-host.c
> @@ -1392,6 +1392,26 @@ static int rzg3s_pcie_resets_prepare_and_get(struc=
t rzg3s_pcie_host *host)
>  							      host->cfg_resets);
>  }
> =20
> +static int rzg3e_soc_pcie_init_phy(struct rzg3s_pcie_host *host)
> +{
> +	/*
> +	 * Enable access permission for physical layer control and status
> +	 * registers.
> +	 */
> +	writel_relaxed(RZG3S_PCI_PERM_PIPE_PHY_REG_EN, host->axi + RZG3S_PCI_PE=
RM);
> +
> +	/* Apply XCFGD10 configuration */
> +	writel_relaxed(0x05dbb800, host->axi + RZG3S_PCI_PHY_XCFGD(10));
> +
> +	/*
> +	 * Disable access permission for physical layer control and status
> +	 * registers.
> +	 */
> +	writel_relaxed(0, host->axi + RZG3S_PCI_PERM);
> +
> +	return 0;
> +}

[Severity: Medium]
Does RZ/G3E need RZG3S_PCI_PHY_XCFG_CTRL_PHYREG_SEL written to
RZG3S_PCI_PHY_XCFG_CTRL before clearing RZG3S_PCI_PERM?

In rzg3s_soc_pcie_init_phy(), setting RZG3S_PCI_PHY_XCFG_CTRL_PHYREG_SEL
selects the programmed RZG3S_PCI_PHY_XCFGD() settings before disabling
register access.  If RZ/G3E gates XCFGD overrides behind the same bit,
omitting that write leaves the XCFGD10 value unselected on probe and resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227224658.1528=
62-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D4
