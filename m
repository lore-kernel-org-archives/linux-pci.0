Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511799;
	b=g/UgFAHp7Pjg07cyR5xOU4PQmfm7FhTPcPEwNzgRyPI7OEEwrV6vhoj1DmGmm9joYPcm
	 kfmcIeAJNrh0QlgGZmnD+Qy3rNA611cyCFr2k/Zd8AZKposVJeRr/PWdUTPj3pqI8GIcs
	 oOOZLUXqmqQ8ZFx8noZ6k2mXuDbQP914w0/eNJy96ZbDSgJ7oQPfP4tVTCPDjyJDjrJ7J
	 kiZJYw9qApxp0rux1byNxQhcxlnVudOUEvjvqpc95FGFjzV3zmmTDbZ8Y4ypi8Cz1TFCc
	 Xu+hPMKtblDZfk4Ls4v7bwwu3RAVIbTBd6o1fXlrmUYG+07AjXikH8gUEg7TOwC2A3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I3BDjJ6OZgnlSu+S6x7Tp78kBfiRzxGirbPoH310lkw=;
	b=nj9sRy42vr7Fd9eBw606I9AkZWIgMs6t2J/IWJjkAp4jRQ6QVTntmA9LW5u0eQ4hjtod
	 wmqSyZP8pEcHW+77p7PHtpbcWVzC3YVUYW0/j/y7s7o63t388GNALE1+v1dytq/K4unfV
	 AUj1ftl+e/ENIA/q+dGx1RBpa4TV46T0+l4TIZebwqAQ+KEZmSygzpvcsMjt86Rq1fUK1
	 ayJE2y5EOlvOjTIJLXt5UqFGC8fOUv96s4mPFhN5f5uizkyMb6IeytByqUEAoD/+Yhhjb
	 WMnUD8UkE2vIquN6JHfHwR+wuFX0hB2H6Uf6FvUQXDOcqNDouivuuja1T0kQ023WXUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIh1Cpcn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172BD606A32D;
	Thu, 17 Dec 2026 12:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIh1Cpcn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65D821F0156D;
	Thu, 17 Dec 2026 12:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511798;
	bh=I3BDjJ6OZgnlSu+S6x7Tp78kBfiRzxGirbPoH310lkw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HIh1CpcnKN5VQDDI635QgN8bwV91P/Ijc1gvn15XA/uA589/mJ9qi4m7KdgGpKsOa
	 BLGG0ZvVdEk0thoCn89l0h9FrQtD9kkU1veJO1fS8F1+jBpaEm/IFnlzH71DMQIc//
	 JFWXlxBLQFrokiKOtkPLe64arZp5C+xOMlYuyD3ZboU1XjRMV2EuhhQgb2vVjAZhFQ
	 HO5y4kFm8Ip7gYMxiNxzCjOwxc9Nf1Z+wjJ8E8APFs16pjK4GY9VrtvnlC78d0L/+7
	 Czlmcnh4lG4BO5DgwIVaK+rjUZhxlaGddMZzCk38Gw+OngYiD/xTCEsmM+ZLjc3+lY
	 oBuIy4DV4XMRw==
Message-ID: <sashiko-outbox-275265@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/12] riscv: dts: sophgo: Add the Sophgo SG2042 Pisces
 board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, linux-pci@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-sg2042-pisces-v1-11-f0466c2bda53@iscas.ac.cn>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-11-f0466c2bda53@iscas.ac.cn>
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
Date: Thu, 17 Dec 2026 12:49:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] riscv: dts: sophgo: pisces: sd and sd1 omit wp-inverted or
  disable-wp
--

commit d6bb0532a892954449cd38dd0487443aac66a6cd
Author: Han Gao <gaohan@iscas.ac.cn>

riscv: dts: sophgo: Add the Sophgo SG2042 Pisces board

This commit adds the device tree for the dual-socket Sophgo SG2042 Pisces
board, enabling the eMMC, SD, PCIe root ports, SPI NOR flash, UART, and
GPIO power/restart controls across both sockets.

> diff --git a/arch/riscv/boot/dts/sophgo/sg2042-sophgo-pisces.dts b/arch/r=
iscv/boot/dts/sophgo/sg2042-sophgo-pisces.dts
> new file mode 100644
> index 0000000000000..2b61526849568
> --- /dev/null
> +++ b/arch/riscv/boot/dts/sophgo/sg2042-sophgo-pisces.dts

[ ... ]

> +&sd {
> +	pinctrl-0 =3D <&sd_cfg>;
> +	pinctrl-names =3D "default";
> +	bus-width =3D <4>;
> +	no-sdio;
> +	no-mmc;
> +	status =3D "okay";
> +};
> +
> +&sd1 {
> +	pinctrl-0 =3D <&sd1_cfg>;
> +	pinctrl-names =3D "default";
> +	bus-width =3D <4>;
> +	no-sdio;
> +	no-mmc;
> +	status =3D "okay";
> +};

[Severity: Medium]
Should &sd and &sd1 specify wp-inverted or disable-wp?

Both nodes enable PIN_SDIO_WP with bias-pull-up via sd_cfg and sd1_cfg,
matching the other SG2042 boards (sg2042-milkv-pioneer.dts,
sg2042-evb-v1.dts, and sg2042-evb-v2.dts), all of which set wp-inverted.

Because sdhci_dwcmshc_sg2042_pdata does not set
SDHCI_QUIRK_INVERTED_WRITE_PROTECT, sdhci_get_ro() reads the write-protect
state without inversion unless wp-inverted is present in DT.  If Pisces
shares that polarity, SD cards on both sockets will appear read-only.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-sg2042-pis=
ces-v1-0-f0466c2bda53@iscas.ac.cn?part=3D11
