Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124754;
	b=04n2v/Lo2QoX3EQoECanBsfL551RGLLjqAwrRgfcQXrs7flzq9/BRi51S1wiyv1URQ8F
	 /fjr2JhoZHPjW0NntJUNQ1lY4Ufl8NzBngs2jFL8dcAl0rTSghae8jc5qkXetmnZvB934
	 RA6UowFn+n/E74efAWIHB/JhWOc+s5k0DHL9Eb9wZ4RNCQAdoFU1VzprguDk7Lc3Ru3+f
	 aqmwbrIr+h82dBE6lh3OzW7KxMgicVlf2k4JTWuB+B6zVqBzBlJVUTtA4vSru9bE8K4+w
	 UPrOJWIvDKX0uygFH9TjBYjul8WTjbnSFl4++Zy6l9wJ5bB9Msvxh0IRclw1t2vYbCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124754;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=7q9vH2TII2TyU8klzwEZM9hKSyDfK8LKcY6oyE68FQE=;
	b=dc9jK40Hq7BJQw/LyLJAKw05XAxDSL8ovUe/WzDohFMUMmLa7sKTXzN/1TaxnnLw4H1S
	 iGTMEoqxdNpG7IxrSix62PW/rrL9MM/tkFrVtrZ+jsWOoyV8fFob/5oOFLckwJyyulXrV
	 gEJkMKg/bTtGyPaKFtPwfPxc8W8R2coi4oXx2JnwHgZmLorYtrzLc36YIsKaxObN8p0Ew
	 nVZ2h03ITcu7Yd5PjtVHcTRfsOVKRCNNQFs9ztvQQSazeuQ5G1dpD6vcgo8Wpdy58LI13
	 gORRX5AKDHO2leb3PagMM+yR+KFbFFJ6l3fzI4fnFaewAlEgSEuKVuD2zzl5bAYQfgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=cGhxC2xE;
	arc=none smtp.remote-ip=160.236.52.122
Received: from mail-m16023652122.xmail.ntesmail.com (mail-m16023652122.xmail.ntesmail.com [160.236.52.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01539606A31A
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 11:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01539606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=cGhxC2xE
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56adb7a77;
	Tue, 1 Dec 2026 19:32:27 +0800 (GMT+08:00)
Message-ID: <cd9700fa-82b5-40be-ac70-d8b6be0114de@rock-chips.com>
Date: Tue, 1 Dec 2026 19:32:26 +0800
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
Cc: shawn.lin@rock-chips.com,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas
 <bhelgaas@google.com>, Vinod Koul <vkoul@kernel.org>,
 linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-phy@lists.infradead.org, Heiko Stuebner <heiko@sntech.de>,
 Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 4/5] phy: rockchip-snps-pcie3: Check more sram init status
 for RK3588
To: Alexey Charkov <alchark@flipper.net>
References: <1766560210-100883-1-git-send-email-shawn.lin@rock-chips.com>
 <1766560210-100883-5-git-send-email-shawn.lin@rock-chips.com>
 <CAKTNdwFfQyMGJQnFU5cwQyOsXvEx4NowOT6n-jPkM4b0zGX50w@mail.gmail.com>
 <ef863bf1-8a74-4034-a3fe-15cdd4ca5a7f@rock-chips.com>
 <CAKTNdwFwJ+8VM2LOsoG3U3xrk5sOYA02atV5dPK0StQZzn-oxA@mail.gmail.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <CAKTNdwFwJ+8VM2LOsoG3U3xrk5sOYA02atV5dPK0StQZzn-oxA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa23160a53c03a4kunm3351260fc24b
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHhlPVk0dGR9PSRhKSE8dSFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=cGhxC2xEIeQuGoTvWtGg225AkhUu2B0dgOYQz2nQRPUCO8oMarDxXVzO0Bh4Oit2YaBU4lWeLrCYMMAF43naQTwHNtTc2LyUnqLzuzBdsIHubgrafFUS2mljqUs0fYGpZr/Zhfe7o4T1wW31iU6F+FP1gUUxHlIGTfT8dhIb4Ko=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=7q9vH2TII2TyU8klzwEZM9hKSyDfK8LKcY6oyE68FQE=;
	h=date:mime-version:subject:message-id:from;

在 2026/12/01 星期二 18:47, Alexey Charkov 写道:
> Hi Shawn,
> 
> On Tue, Dec 1, 2026 at 1:51 PM Shawn Lin <shawn.lin@rock-chips.com> wrote:
>>
>> 在 2026/11/13 星期五 16:46, Alexey Charkov 写道:
>>> Hi Shawn,
>>>
>>> On Wed, Dec 24, 2025 at 11:10 AM Shawn Lin <shawn.lin@rock-chips.com> wrote:
>>>>
>>>> All the lower 4 bits should be checked which shows the mpllx_state.
>>>>
>>>> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
>>>> ---
>>>>
>>>>    drivers/phy/rockchip/phy-rockchip-snps-pcie3.c | 2 +-
>>>>    1 file changed, 1 insertion(+), 1 deletion(-)
>>>>
>>>> diff --git a/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c b/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
>>>> index f5a5d0af..6cc38e3 100644
>>>> --- a/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
>>>> +++ b/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
>>>> @@ -43,7 +43,7 @@
>>>>    #define RK3588_PCIE3PHY_GRF_PHY0_LN1_CON1      0x1104
>>>>    #define RK3588_PCIE3PHY_GRF_PHY1_LN0_CON1      0x2004
>>>>    #define RK3588_PCIE3PHY_GRF_PHY1_LN1_CON1      0x2104
>>>> -#define RK3588_SRAM_INIT_DONE(reg)             (reg & BIT(0))
>>>> +#define RK3588_SRAM_INIT_DONE(reg)              ((reg & 0xf) == 0xf)
>>>
>>> This breaks PCIe3x4 on my Radxa ROCK 5B, which then cannot find its
>>> NVMe root filesystem. Sebastian's rockchip-devel branch carries this
>>> series, and kernels built from it fail with:
>>>
>>>     phy phy-fee80000.phy.13: lock failed 0x7, check input refclk and power supply
>>>     rockchip-dw-pcie a40000000.pcie: phy lock failed
>>>     rockchip-dw-pcie a40000000.pcie: probe with driver rockchip-dw-pcie
>>> failed with error -110
>>>
>>> The RK3588 TRM (V1.0, Part 1) describes PCIe3PHY_GRF_PHY{0,1}_STATUS1
>>> as follows:
>>>
>>>     bit 0     sram_init_done
>>>     bit 1     pcs_pwr_en     (reset value 1)
>>>     bit 2     pma_pwr_en     (reset value 1)
>>>     bit 3     mplla_state
>>>     bits 5:4  reserved
>>>     bit 6     mpllb_state
>>>
>>> So the lower four bits are not all PLL states: bits 1 and 2 are power
>>> switch enables, and the only PLL among them is MPLLA, while MPLLB is
>>> bit 6.
>>>
>>> On this board MPLLA is off even on a working link. With this patch
>>> reverted, PHY0_STATUS1 and PHY1_STATUS1 both read 0x47 once the link
>>> has trained at 8 GT/s x4: SRAM initialised, MPLLB running, MPLLA off.
>>> When the check fails they read 0x7, so neither PLL is running yet at
>>> that point, and checking for MPLLB instead would fail too.
>>
>>
>> Sorry for late response. mplla is for Gen1 and Gen2, and mpllb is for
>> Gen3. So you observed mplla off on a working link because the link
>> is in Gen3. Otherwise, in Gen1 or Gen2 link, mplla should work instead
>> of mpllb. So before initializing link, mplla should be checked in
>> general. Could mplla_state = 1 if we allow more timeout here, or it
>> never happened?
> 
> MPLLA never sets in the calibrate window: polling PHY{0,1}_STATUS1 for
> 2s there reads 0x07 throughout. It comes up about 1ms after calibrate
> returns, when rockchip_pcie_probe() goes on to
> rockchip_pcie_clk_init() and the RC setup. During training both PLLs
> are briefly on (0x4f), then MPLLA only (0x0f) for about 100 ms, then
> MPLLB only (0x47) once the link reaches Gen3 x4.
> 
> The BSP kernel enables the controller clocks before phy_init() and
> phy_calibrate(), while patch 1/5 calls phy_calibrate() before
> rockchip_pcie_clk_init(). Is that why MPLLA is set in the vendor
> kernel but not here?

AFAITC, mplla only need 100MHz refclk input, which should be ready
before phy init. You could hava a try that moving, otherwise, I could
try to modify the vendor kernel to see it makes any different the next
week.

> 
> Best regards,
> Alexey
> 

