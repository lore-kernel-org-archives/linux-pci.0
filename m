Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412206;
	b=WD8F48xR1lRRe+JGHMh8zT7TrEOeNsCV3XxPWn43+FboCv0lBiW0HyvwH1ldJkfMZD3c
	 raG5dFmYqoXd54VkY2KktVkgk6+HzV7BgKcy0u9EF0xqwM24ql12ZOxAFHKp1XfU71jyD
	 aEohZWoKPwXoXxJmopDMN595Ndt2VeYoZx0+MmUxI1//MMAuKU+/k3NYlOqDXvSUqsDbh
	 MwtesaS1TInzW5Pp1C/dbhWjfil1fLsBry6sF2hgtmKE7+N7hjCEzMxnhvDhtF6z8ceyx
	 WZWdwDujO37SdSz83NDHgfQHDp/9HZ6Mn9kTLo1eG+rpJM2gzZUH3w0AVv8OIOghzpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412206;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/k0BGAcxGCWYYAV3/ybXz1ctHPHKoylEuyvdW/bw+j4=;
	b=EylYN0a4kj4SQ2SUKBL9n1qyUyMpTarwH14tsB0RpPc4W5X3iBH17if4d8AxaO3l3B7B
	 d4ucwHtWyQCXDC1HvY0PF+AcZRfXvW8FjowBB9qqkJJZ0CGuwnY0R4YSYp7iDY/NKuxxB
	 lHWOKNIyx04A5aEVJ7wEqLzjVLrUAjoWFsWIyx70NjoovVJrPWMcGsPrBI0TuGwvcaMIP
	 UPXslPUZygZuwL3Z3QX4ptgOqhCrGxdJ/WhIQApjssgb0ArZ6M8t2SOVLllumYJiUFheH
	 jhV9js2kdtoBjzs/N1wo8XyZ7tSoOARtTfXGhjjmrqqiWlWkFOTR0wYSe2ubuaatsVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agUXiBz5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA80E606A32A
	for <linux-pci@vger.kernel.org>; Sun, 27 Dec 2026 22:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agUXiBz5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61F9C1F000D9;
	Sun, 27 Dec 2026 22:56:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798412205;
	bh=/k0BGAcxGCWYYAV3/ybXz1ctHPHKoylEuyvdW/bw+j4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=agUXiBz5SXIEgoIOaRnwgbrogIyeyqDMnVWlOOF4QRgxc4kEgWlHCDEnJG4aq6fol
	 eWFtmNAdrsvF3NMEOh6uA2mgtDhvEmtft6KARc2CA7TwLk4nHPG0bPJ25HA1vQz15L
	 OGq0yV4GlR5YwygnE+wHWF5PfJ20g1c5SkLByVtdTHc+5jV6uLVq5mmRILYbvtegRO
	 EPFtt11EQLWt9Vb/ZM+l+Vmzdv28206sc3YcCECyQSsyQJINpTES73kP5y38ANyXnj
	 AaFEZwHRMz2fW4rvmyIhfNJj3zOeJAJBq4iMDt4P65cIzQUdJi+V4Axa7CGjZOVzvV
	 OgMVG12IOOFwg==
Message-ID: <sashiko-outbox-289842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] PCI: rzg3s-host: Add LEQCTL configuration support
 for RZ/V2H(P) SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: Prabhakar <prabhakar.csengg@gmail.com>, linux-pci@vger.kernel.org
Cc: wsa+renesas@sang-engineering.com
In-Reply-To: <20261227224658.152862-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261227224658.152862-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Date: Sun, 27 Dec 2026 22:56:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] PCI: rzg3s-host: rzg3s_pcie_config_init() writes 4-lane
  LEQCTL in 2-lane mode
- [Low] PCI: rzg3s-host: rzg3s_pcie_config_init() overwrites LEQCTL RX
  hints and RsvdP
- [Low] PCI: rzg3s-host: raw magic numbers and offset-value table for
  LEQCTL config
--

commit 276cdc0c86862da70c07dc35b8e6235945a55e03
Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

PCI: rzg3s-host: Add LEQCTL configuration support for RZ/V2H(P) SoC

This commit adds a per-SoC LEQCTL register table to rzg3s_pcie_soc_data
and programs the RZ/V2H(P) Lane Equalization Control registers during
rzg3s_pcie_config_init().

> diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/contr=
oller/pcie-rzg3s-host.c
> index 0be786a987004..313ffea6a57b9 100644
> --- a/drivers/pci/controller/pcie-rzg3s-host.c
> +++ b/drivers/pci/controller/pcie-rzg3s-host.c

[ ... ]

> @@ -1219,6 +1234,13 @@ static int rzg3s_pcie_config_init(struct rzg3s_pci=
e_host *host)
>  						  host->num_lanes));
>  	}
> =20
> +	/* Apply LEQCTL configurations */
> +	for (unsigned int i =3D 0; i < host->data->num_leqctl_entries; i++) {
> +		const struct rzg3s_pcie_leqctl *cfg =3D &host->data->leqctl_config[i];
> +
> +		writel_relaxed(cfg->value, host->pcie + cfg->offset);
> +	}
> +
>  	/* Disable access control to the CFGU */
>  	writel_relaxed(0, host->axi + RZG3S_PCI_PERM);

[Severity: Medium]
Does this loop write Lanes 2 and 3 LEQCTL (offset 0x1c0) even when the
controller is configured for 2 lanes?

Each lane uses a 16-bit Lane Equalization Control register, so 0x1bc
covers Lanes 0-1 and 0x1c0 covers Lanes 2-3.  On RZ/V2H(P),
rzv2h_pcie_setup_lanes() supports 2-lane mode on Controller 0 and
restricts Controller 1 to 2 lanes, and both pcie0 and pcie1 default to
num-lanes =3D 2 in r9a09g057.dtsi.

Writing 0x1c0 while RZG3S_PCI_PERM_CFG_HWINIT_EN is enabled writes past
the Maximum Link Width programmed just above into unimplemented HwInit
space or an adjacent extended capability header.  Bounding the writes by
host->num_lanes would avoid touching unimplemented lanes.

[Severity: Low]
Can writel_relaxed() here clobber the Receiver Preset Hint and RsvdP bits
in the Lane Equalization Control registers?

In the Secondary PCIe Extended Capability (PCI_SECPCI_LE_CTRL), bits
[6:4] and [14:12] of each 16-bit lane entry hold the 8.0 GT/s Receiver
Preset Hints, and bits [7] and [15] are RsvdP.  Writing 0x08080808
directly zeroes those fields instead of updating only the Transmitter
Presets described in the commit message.

Using rzg3s_pcie_update_bits() like the neighboring PCI_CLASS_REVISION
and PCI_EXP_LNKCAP updates would preserve the Receiver Preset Hint and
RsvdP bits.

[ ... ]

> @@ -2139,6 +2161,11 @@ static const struct rzg3s_pcie_soc_data rzg3l_soc_=
data =3D {
>  	},
>  };
> =20
> +static const struct rzg3s_pcie_leqctl rzv2h_leqctl_config[] =3D {
> +	{ .offset =3D 0x1bc, .value =3D 0x08080808 },
> +	{ .offset =3D 0x1c0, .value =3D 0x08080808 },
> +};

[Severity: Low]
Could these raw offsets and values be replaced with named PCIe
definitions and a lane-based loop instead of a static offset-value table?

The other configuration writes in rzg3s_pcie_config_init() use named
register macros and FIELD_PREP(), and include/uapi/linux/pci_regs.h
already defines PCI_SECPCI_LE_CTRL.  Defining the Secondary PCIe
capability base offset and looping over host->num_lanes (2 bytes per
lane) would avoid struct rzg3s_pcie_leqctl, the magic constants
0x1bc/0x1c0/0x08080808, and the 2-lane overwrite above.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227224658.1528=
62-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D2
