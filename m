Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118667;
	b=e6vO1048eoZg9+AsAwHEUxBfJSnhROYEb4OboITlpug4WZ4cRENa/3+XK4jE+uNqIQ5E
	 HZGCOahkKjYZHTOQFiRQl4y/K4w/rFMVKiUhpu+/609po2tk6DWvTwEfW2e3VBP+m1UlH
	 q+m7uWGrSW+0qsyvsVeWIjiuCmy724ZFIif9eOkNs6RWRUmCx5GBe8lV/Txl8iRkyO2+P
	 shIfF+zxF9GNL9MkqihFmXi6td7ezjz0TcWyyReHrvXu2c2eu4whjThpB3AfrSLL7M5zQ
	 Ll3oFCGhSS9s/INRfijf9T/VV5tMp5Y73kVWGK/Av79nOCAkPFwe1QypAYaLuHi9/4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118667;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=oX8SU9UvL166qdm03/iekn+xRbQpcXOzvyDl8oCgEvM=;
	b=iKod4EF+seuzjy6m7Gs9yVeF8thIfWH8QQK1m7nMtiIke9+BnmOwXn/7Dfgv5pYb9an1
	 MHM9+phK/rDPPMX9BBBw1fsteq9J3/9gR/crC/Vd31brRe4JBjJwTJAK/Kn12//LcjPz5
	 dHIkR5QA6Ee6XBerxZe9XiPLgU2IxL+rk2VJaN5IbA+nNxpvfqGxNtJVedQFfPvpM1Teu
	 QYFWcrtQSDJKeTg6U+Snsub1CXrLLWAVN04iQj7Rihd6olf2xUAtVY0QtjrjPXskD6t1p
	 t8olGzeA4aQr38Qvnv1spoYCq0UucyPL7XPZA47+EeXZA+Hft4WK6vqULsHn2NL0EIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=ReWLpxoM;
	arc=none smtp.remote-ip=103.209.128.121
Received: from mail-m128121.netease.com (mail-m128121.netease.com [103.209.128.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AD0606A329
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 09:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0AD0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=ReWLpxoM
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56aab6f55;
	Tue, 1 Dec 2026 17:50:55 +0800 (GMT+08:00)
Message-ID: <ef863bf1-8a74-4034-a3fe-15cdd4ca5a7f@rock-chips.com>
Date: Tue, 1 Dec 2026 17:50:50 +0800
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>, Vinod Koul <vkoul@kernel.org>,
 linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-phy@lists.infradead.org, Heiko Stuebner <heiko@sntech.de>,
 Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 4/5] phy: rockchip-snps-pcie3: Check more sram init status
 for RK3588
To: Alexey Charkov <alchark@flipper.net>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
References: <1766560210-100883-1-git-send-email-shawn.lin@rock-chips.com>
 <1766560210-100883-5-git-send-email-shawn.lin@rock-chips.com>
 <CAKTNdwFfQyMGJQnFU5cwQyOsXvEx4NowOT6n-jPkM4b0zGX50w@mail.gmail.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <CAKTNdwFfQyMGJQnFU5cwQyOsXvEx4NowOT6n-jPkM4b0zGX50w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa23103b23203a4kunmee5e4233102361a
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGk4dHlZJQhpLSk0dGk
	pISk1WFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUJCSU5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=ReWLpxoMduJHXkfAa5SeDRMX8ooJHR65kTwBI2en359fzJ8mQw3MCicUBd5KN7XkW5Nqj30wV4/qp4EFZY6eQYibvOAcf+AFao4dD9jQEoJzmkaKw25cdRHKQRejb00aZusBC2sQOOBMTeHY/BldoCWcJxJRUHTqojiF4LnDZOU=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=oX8SU9UvL166qdm03/iekn+xRbQpcXOzvyDl8oCgEvM=;
	h=date:mime-version:subject:message-id:from;

在 2026/11/13 星期五 16:46, Alexey Charkov 写道:
> Hi Shawn,
> 
> On Wed, Dec 24, 2025 at 11:10 AM Shawn Lin <shawn.lin@rock-chips.com> wrote:
>>
>> All the lower 4 bits should be checked which shows the mpllx_state.
>>
>> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
>> ---
>>
>>   drivers/phy/rockchip/phy-rockchip-snps-pcie3.c | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c b/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
>> index f5a5d0af..6cc38e3 100644
>> --- a/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
>> +++ b/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
>> @@ -43,7 +43,7 @@
>>   #define RK3588_PCIE3PHY_GRF_PHY0_LN1_CON1      0x1104
>>   #define RK3588_PCIE3PHY_GRF_PHY1_LN0_CON1      0x2004
>>   #define RK3588_PCIE3PHY_GRF_PHY1_LN1_CON1      0x2104
>> -#define RK3588_SRAM_INIT_DONE(reg)             (reg & BIT(0))
>> +#define RK3588_SRAM_INIT_DONE(reg)              ((reg & 0xf) == 0xf)
> 
> This breaks PCIe3x4 on my Radxa ROCK 5B, which then cannot find its
> NVMe root filesystem. Sebastian's rockchip-devel branch carries this
> series, and kernels built from it fail with:
> 
>    phy phy-fee80000.phy.13: lock failed 0x7, check input refclk and power supply
>    rockchip-dw-pcie a40000000.pcie: phy lock failed
>    rockchip-dw-pcie a40000000.pcie: probe with driver rockchip-dw-pcie
> failed with error -110
> 
> The RK3588 TRM (V1.0, Part 1) describes PCIe3PHY_GRF_PHY{0,1}_STATUS1
> as follows:
> 
>    bit 0     sram_init_done
>    bit 1     pcs_pwr_en     (reset value 1)
>    bit 2     pma_pwr_en     (reset value 1)
>    bit 3     mplla_state
>    bits 5:4  reserved
>    bit 6     mpllb_state
> 
> So the lower four bits are not all PLL states: bits 1 and 2 are power
> switch enables, and the only PLL among them is MPLLA, while MPLLB is
> bit 6.
> 
> On this board MPLLA is off even on a working link. With this patch
> reverted, PHY0_STATUS1 and PHY1_STATUS1 both read 0x47 once the link
> has trained at 8 GT/s x4: SRAM initialised, MPLLB running, MPLLA off.
> When the check fails they read 0x7, so neither PLL is running yet at
> that point, and checking for MPLLB instead would fail too.


Sorry for late response. mplla is for Gen1 and Gen2, and mpllb is for
Gen3. So you observed mplla off on a working link because the link
is in Gen3. Otherwise, in Gen1 or Gen2 link, mplla should work instead
of mpllb. So before initializing link, mplla should be checked in 
general. Could mplla_state = 1 if we allow more timeout here, or it
never happened?



> Reverting only this patch, with the rest of the series applied
> (rockchip-devel at d7436346fc31, v7.4-rc2), brings PCIe3x4 and the
> NVMe back.
> 
> What is the check meant to catch? If it is PLL lock, which bits, and
> at what point, would be right for a link that runs on MPLLB?
> Otherwise, sram_init_done (bit 0) alone looks like the right condition
> here.
> 
> Best regards,
> Alexey
> 

