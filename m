Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376148;
	b=eTcrev8ZJ09J05dgfcaCip/u1Yl0aNXimfWmksfE6lrHC4po9hsV2wRX4VSBsCRN7K12
	 hlafnHJH5l0btde8oIGpqhwkCqFNc8INAHby7Ln+Pa6GSoWKISBLRbmpfurD5WMGbbXO6
	 UC0ik555f/0Jcu9P5BQbNGAfZadn7VM0+/2lRjv7XbpTy+s4f5n6tcr3rV9Aza0DKEuEK
	 lLt3BXuKUhP7nBwWZN6TF9x2TU/lHtB+1R1O1K2/4f5rxKF1FAuBU2VVfI8HE7wz95qEb
	 gZSTpASsgu49RxrPBJxQaNgUy/M3bKB3EzOWBnctnk/h7ZkP0pu9iLFvX/opJJ5BA+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376148;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yB+tjGyIzACvC1K+igcEYu8HewM1kxjSIiDAdqFYVIk=;
	b=M3nM4xrzmEb/v33RY0sETlpMfT8oC0z9A32CUlWOikbygCU5MnANW28M5dqYyze8lcqM
	 tc4k63rSu0/CVMNUiXbElmZSBkxg9YlWIYTTdaCV7udRGExCtDMubFdTNyFf9pjbbHk2m
	 lVJGfz3yASTIOKUGDp5E3Bz4QlZzzmgC5EsVzJNsPGuHTLE4OPuHdGjMN163JOvm7N8g4
	 tTRw3p4S8qKaA+yBdwbkTaBY6kuewTfo1yyIuU8bSlQX7dpSjpQgEQZrgVaHaLMbm1aaL
	 hGeQRsisIJFnQ05BlnhZ9svPMIz0ViwXHkf/DkYPcSfJ2omXiOSYGgzRXTIfiiUsYdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRFlRcuc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C5E606A326;
	Tue, 15 Dec 2026 23:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRFlRcuc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 261FB1F00936;
	Tue, 15 Dec 2026 23:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376148;
	bh=yB+tjGyIzACvC1K+igcEYu8HewM1kxjSIiDAdqFYVIk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GRFlRcucR/m2zIKrkEljC+zncJngUqAkBDrfFTGzPHS7V16CJ0RvPKJ0m5vP8nbHH
	 2wISEIhgTVWDh6Q5kj5pdOv2mE5Hdx9TiRHGCs7ZC5vd7QBd6ZFBXgydpgzH7DEeah
	 Bl03WvQyZNZClApiJuwt1JARa44wiub+1rgGixwfSZBEiXO1AgSB4dW58rl1c/q/yj
	 t36TGqLs2KcXK3EneaO5Pcf1R2xA1EGjXOnCz/dEbD0F5MVSYs6QtumYzr2glWIiWG
	 Y1Ivne/ZtxJ3GH2JF0LUzqMt9oZE5NXSJZaF7sY66DpGg1eFjJjXFQ0YwuRQAYB7XW
	 XpkHbhdzZhbKw==
Message-ID: <sashiko-outbox-271566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] arm64: dts: amlogic: t7: khadas-vim4: enable the
 M.2 slot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261215230037.460215-8-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
 <20261215230037.460215-8-tanure@linux.com>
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
Date: Tue, 15 Dec 2026 23:09:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: meson: silent T7 DMA failure when
  CONFIG_DMA_RESTRICTED_POOL is off
--

commit 7f73f72429c86d46ce4d9267615bbf59bab86bdc
Author: Lucas Tanure <tanure@linux.com>

arm64: dts: amlogic: t7: khadas-vim4: enable the M.2 slot

This commit enables PCIe A and its PHY for the M.2 slot on the Khadas
VIM4, reserving a 64 MiB restricted DMA pool below 4 GiB for it.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dt=
s b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> index 91f81f7949bf8..99f4425997378 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> @@ -43,6 +43,13 @@ secmon_reserved_bl32: secmon@5300000 {
>  			reg =3D <0x0 0x05300000 0x0 0x2000000>;
>  			no-map;
>  		};
> +
> +		pcie_dma_pool: pcie-dma-pool {
> +			compatible =3D "restricted-dma-pool";
> +			size =3D <0x0 0x4000000>;
> +			alignment =3D <0x0 0x400000>;
> +			alloc-ranges =3D <0x0 0x0 0x0 0xe0000000>;
> +		};
>  	};

[ ... ]

> @@ -354,6 +361,16 @@ map {
>  	};
>  };
> =20
> +&pcie_a {
> +	memory-region =3D <&pcie_dma_pool>;
> +	reset-gpios =3D <&gpio GPIOH_3 GPIO_ACTIVE_LOW>;
> +	status =3D "okay";
> +};

[Severity: Medium]
Can PCIe endpoint DMA silently fail here when CONFIG_DMA_RESTRICTED_POOL
is disabled?

PCI_MESON in drivers/pci/controller/dwc/Kconfig does not select or depend
on DMA_RESTRICTED_POOL.  When it is off, fdt_init_reserved_mem_node()
still registers pcie-dma-pool, so meson_pcie_t7_open_dma_window() (from
commit "PCI: meson: add T7 support") succeeds and probe completes.

When endpoints then enumerate, of_dma_set_restricted_buffer() returns
early because CONFIG_DMA_RESTRICTED_POOL is off.  Endpoints use the
unrestricted DMA pool, so DMA outside the 64 MiB firmware window is
silently dropped by the T7 memory controller and commands time out.

Should PCI_MESON select DMA_RESTRICTED_POOL, or should
meson_pcie_t7_open_dma_window() fail probe when restricted DMA pools are
disabled?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215230037.4602=
15-1-tanure@linux.com?part=3D7
