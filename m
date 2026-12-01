Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122051;
	b=xB5nJ+gSqV1Z8kIZCi5FDUGCaDhtz7umCUCXZHai+FryG7iXbqF0XxLH45uVIU2QP1PC
	 54LNdu//Ttporz8z07hrTXIp0vsUwgCQVQtFBmgEUUm9YSw/JKhQDfDJLMZjrynNMMO22
	 VZviOxB2nJX86vfpqO8bh3dyZeHvbFVRMeUkaOWuYXr/sSHjGJx/vj5dLW6e5+qS7Mnwo
	 J2ARrONybScYHU0cORk1lELMpc1wWXt2LxZRh9DYAeweqI4OYRNw06KBpUdWVuUf3h4rM
	 x5T6god2x1csZIAqbij1QR2CHg0xekIBkCHzekyvdUZH+WfoKv2g8nLYQ3ixQckgZyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zVgynhALSfUj81bKd2/5wPx3mptDpuyqNVDUbLJiiwA=;
	b=WOfCVOnkeVVauLJoFygEIZan+Z8GIx9O7TrNwmgwPWgiHMIzaIOrD81uF09Rp3+GBTKT
	 426/t/kVIfn+LNbinIBeKhKgQDomKhTnuWXMix/ns1iOaLqychZwti6t9mBID7GPSIfyQ
	 MS7+VeJC+ndtnzGZ2MPVCuxmLST2CboaNJwwfLYHVZvdM/r08XrCMvTzCRIQCg4/23vgx
	 oAcK+cIS3Ar0mMh69AZLOcJ9BySQvlC3yGzMP7w+xUrCd0cMfyReqEVTITrBkpphPn40l
	 nvnx6Mlp/+9gsQAd/NxDIixMq/N33dqGmrwdCXtFAkZdJpPfzYLeJOjCLF5hnH9wsqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=SBwI1F1S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C42606A320
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 10:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C42606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=SBwI1F1S
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c516a192844so1365038866b.1
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 02:47:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122049; cv=none;
        d=google.com; s=arc-20260327;
        b=Hg3Hv1c5MLG5+GaE+3a7BBKn3a7x6bYLfxv+ZN2bx4AH6UTl6xsf6lTzMoahjThoeN
         oR8/7TpGlslqLZn08+C+2xgUllsnWFgZWkVGdNBtUJepoogzs4wYvJOufDN+a1iy2FqJ
         hpW+003XYtcgqf2UJtwfvbbKej1xcTIVM12XYtz56qdUUtW6DZhD5zKtIa+q0snGgMqw
         rcnKupwwgNlIB1B+BHKS9+CoSNFbkz2hv0b+34dz7QEMBx6m0ApHJ9v8iQ3ZYqyjxpyb
         3xuM3c7elxHiY+zFUYA/ksoeKUkvXwHfYpUDcyO6QRrXuakcMDcu8Z9VaLOBKqpNsBPi
         QCWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zVgynhALSfUj81bKd2/5wPx3mptDpuyqNVDUbLJiiwA=;
        fh=Ahw6txMnSllvx63fCAXstJlqQbNuTqAphQN8JMymhJI=;
        b=pUWVHg30W6z3deqKmfmJgVslV/xmsxTbJ5XyPTzl2G2eK1lRHeXviw214oPtl/8qlw
         RaFq42m667+r6FeS1mpKQQFJZb8km6stnjSPRr1UHUbQGyEEGtWC7XTzrsIz8FxhKjwt
         +9nQYZA5eVjc9JFzfEHysVAcQdhwdbf6BvZYr5xG/f0Npg9n2IJBu8EobPdDY+p2n95P
         qwggkeHp9jqLlsMmwpST2B7DNMmsi+zH/yve19IADoCe73LTgNVoh2a2Pr8M3RCYQXUL
         Q/U/JZxTwgA+1wGK3vJd4ByHZT19tdMXbvT72tLYb1LDwRcodlloRVff13Q47RoXblDt
         bSWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796122049; x=1796726849; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zVgynhALSfUj81bKd2/5wPx3mptDpuyqNVDUbLJiiwA=;
        b=SBwI1F1SALkmNkFSPdhdK24EyWvfUGjQw0S1SCccDvAWTbAD+gHIo76p4vrZNA4Z1S
         jcKTnCxPZStjHQoZikaH1PHIN2f617dwB7u7Zdls+9DEk4JR2f3LWXX5c609IztDiZkl
         fkvOp24C1vYFQ77C2CDP3ef/p+dvJiuNU4aAuSuqgTsvHDW6cb2XyYu4tuKoL4voEGKM
         /Y+MzGAR30gnlW46wAikpU7qLJ/yrtqu3SdKtckVfSFk+BUvRbYp+EdsvE7SrvDxzt7x
         Z68UQr5lcLN0H4ywFPUixVZzVrBFpNlX6QIyMnvcwU0iD9NFEdXU8fiVxlvUrbUlwL5B
         +g8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122049; x=1796726849;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVgynhALSfUj81bKd2/5wPx3mptDpuyqNVDUbLJiiwA=;
        b=VGNhieDwYpnWrOpyPNlcroQNy+CHEGtbOeuFS5a7dofs0XYqsh2nWsxUw6Wz9AQj1D
         eeu9rGZ5BFenu7D5HCDdI2boDN+8ZvmWwa2MeVXwAGM4yQs6dOA1Aeb2QylK2JkPS+zC
         hfMigX4qFrvEQtBu3Hfk7WwOoZ076j9W9yorKc40P5A71blGVPpDcsQLcMG+6weyGglV
         UxUShN2S6q8GLpD95ofiTEvugSthiVYx+YmfBg0lsftqt+9eg/E2Gw7q50uPcTXkd70V
         MRp6RXI6oKkg80B4SQH/ZLwOKFCexyV1GA9kufb8I55ynmvVeqhdm3xLqIAczNq13zhH
         9Z/w==
X-Forwarded-Encrypted: i=1; AL+hErFFIjkGXP30iKnnrRRts7aRzuWk59GPvrteu4fD9gqL4Btfmu9rHBeoKoirabug19ihrN+5ZtGqQjQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WQe1MMQ1VrCsjTR9j/YsiF+tqv9XnzcQ6+c55/Z6WyCYHXwbl
	fKvvvT3eo2/b0ARSNTJs+PKXd0TUIQcjAGcymE8SKCZr3j+mP4yJ+mc/KYJVnRZvzm2/kLyEN/T
	/WlEhVrl0mnBEUl88NgyYwt2ocLe8Rseyrdn5h+qWpw==
X-Gm-Gg: AZFdTZe2iQhUfkG0BYtbRSPJoUCP1zY/8TQ3oV/v3szgnwHXqCSVqmr7dgtjKSX0hpf
	7v1VajA8r1RhfjaqjQH19KqBwraE/xiG3KoqfqaKCKO8NgxNP8L+NiIvqBpgSyyZeYibs/GZdiw
	PDsMHC5/blHfGmTFdb1bDH42mc4w4Y1wKsC6vDZx6C5w5IUIW2GOMzQ9lP4t9R5qHw2VAkOCg8U
	gPywyNjwwD8nexn0eJ0d6Q2bsG8xhMKvlvpjRBSXqpo2bdXmUSjbXCmNIS+iN9skf2W+4Jbfp2l
	ugciJiQC92/KxrBYYtrxvb5MqTvD5BuHYSdfTX7A9JByCI5el7RXD3eL6eTT1j6GveULzrhOG/7
	Jr5yyG5psR0XJ1D4AhRracSrp5mfb/RUx1Q9zqdWvNm5q0dVM78+vSiczLfd8qjQqavFsYsZ3iz
	sAPlDq9w/5xaMWDyk=
X-Received: by 2002:a17:907:8e88:b0:c40:80eb:c543 with SMTP id
 a640c23a62f3a-c513a4347famr3069542666b.4.1796122049245; Tue, 01 Dec 2026
 02:47:29 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <1766560210-100883-1-git-send-email-shawn.lin@rock-chips.com>
 <1766560210-100883-5-git-send-email-shawn.lin@rock-chips.com>
 <CAKTNdwFfQyMGJQnFU5cwQyOsXvEx4NowOT6n-jPkM4b0zGX50w@mail.gmail.com> <ef863bf1-8a74-4034-a3fe-15cdd4ca5a7f@rock-chips.com>
In-Reply-To: <ef863bf1-8a74-4034-a3fe-15cdd4ca5a7f@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 1 Dec 2026 14:47:10 +0400
X-Gm-Features: Aa3M54or1ozOCGBSVxzLq6mQuDAnzdD9Dd2DaVRXQioz4_BWzQ4vT1gF1ZSjvaw
Message-ID: <CAKTNdwFwJ+8VM2LOsoG3U3xrk5sOYA02atV5dPK0StQZzn-oxA@mail.gmail.com>
Subject: Re: [PATCH 4/5] phy: rockchip-snps-pcie3: Check more sram init status
 for RK3588
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Vinod Koul <vkoul@kernel.org>, 
	linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-phy@lists.infradead.org, Heiko Stuebner <heiko@sntech.de>, 
	Neil Armstrong <neil.armstrong@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Shawn,

On Tue, Dec 1, 2026 at 1:51=E2=80=AFPM Shawn Lin <shawn.lin@rock-chips.com>=
 wrote:
>
> =E5=9C=A8 2026/11/13 =E6=98=9F=E6=9C=9F=E4=BA=94 16:46, Alexey Charkov =
=E5=86=99=E9=81=93:
> > Hi Shawn,
> >
> > On Wed, Dec 24, 2025 at 11:10=E2=80=AFAM Shawn Lin <shawn.lin@rock-chip=
s.com> wrote:
> >>
> >> All the lower 4 bits should be checked which shows the mpllx_state.
> >>
> >> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
> >> ---
> >>
> >>   drivers/phy/rockchip/phy-rockchip-snps-pcie3.c | 2 +-
> >>   1 file changed, 1 insertion(+), 1 deletion(-)
> >>
> >> diff --git a/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c b/drivers/=
phy/rockchip/phy-rockchip-snps-pcie3.c
> >> index f5a5d0af..6cc38e3 100644
> >> --- a/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
> >> +++ b/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
> >> @@ -43,7 +43,7 @@
> >>   #define RK3588_PCIE3PHY_GRF_PHY0_LN1_CON1      0x1104
> >>   #define RK3588_PCIE3PHY_GRF_PHY1_LN0_CON1      0x2004
> >>   #define RK3588_PCIE3PHY_GRF_PHY1_LN1_CON1      0x2104
> >> -#define RK3588_SRAM_INIT_DONE(reg)             (reg & BIT(0))
> >> +#define RK3588_SRAM_INIT_DONE(reg)              ((reg & 0xf) =3D=3D 0=
xf)
> >
> > This breaks PCIe3x4 on my Radxa ROCK 5B, which then cannot find its
> > NVMe root filesystem. Sebastian's rockchip-devel branch carries this
> > series, and kernels built from it fail with:
> >
> >    phy phy-fee80000.phy.13: lock failed 0x7, check input refclk and pow=
er supply
> >    rockchip-dw-pcie a40000000.pcie: phy lock failed
> >    rockchip-dw-pcie a40000000.pcie: probe with driver rockchip-dw-pcie
> > failed with error -110
> >
> > The RK3588 TRM (V1.0, Part 1) describes PCIe3PHY_GRF_PHY{0,1}_STATUS1
> > as follows:
> >
> >    bit 0     sram_init_done
> >    bit 1     pcs_pwr_en     (reset value 1)
> >    bit 2     pma_pwr_en     (reset value 1)
> >    bit 3     mplla_state
> >    bits 5:4  reserved
> >    bit 6     mpllb_state
> >
> > So the lower four bits are not all PLL states: bits 1 and 2 are power
> > switch enables, and the only PLL among them is MPLLA, while MPLLB is
> > bit 6.
> >
> > On this board MPLLA is off even on a working link. With this patch
> > reverted, PHY0_STATUS1 and PHY1_STATUS1 both read 0x47 once the link
> > has trained at 8 GT/s x4: SRAM initialised, MPLLB running, MPLLA off.
> > When the check fails they read 0x7, so neither PLL is running yet at
> > that point, and checking for MPLLB instead would fail too.
>
>
> Sorry for late response. mplla is for Gen1 and Gen2, and mpllb is for
> Gen3. So you observed mplla off on a working link because the link
> is in Gen3. Otherwise, in Gen1 or Gen2 link, mplla should work instead
> of mpllb. So before initializing link, mplla should be checked in
> general. Could mplla_state =3D 1 if we allow more timeout here, or it
> never happened?

MPLLA never sets in the calibrate window: polling PHY{0,1}_STATUS1 for
2s there reads 0x07 throughout. It comes up about 1ms after calibrate
returns, when rockchip_pcie_probe() goes on to
rockchip_pcie_clk_init() and the RC setup. During training both PLLs
are briefly on (0x4f), then MPLLA only (0x0f) for about 100 ms, then
MPLLB only (0x47) once the link reaches Gen3 x4.

The BSP kernel enables the controller clocks before phy_init() and
phy_calibrate(), while patch 1/5 calls phy_calibrate() before
rockchip_pcie_clk_init(). Is that why MPLLA is set in the vendor
kernel but not here?

Best regards,
Alexey
