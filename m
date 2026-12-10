Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866922;
	b=EUa91x6qQECK0zwqa0ru3kiaa831LCZ+ll1wze2xrlw40u23wK1rKMv7Bsvfw/BbqAr6
	 jXfwQ3dt7Bx8mP2gwAauRzFDv3rIH1xNB+KBU5W+GouJN6a99GoMH1q5zfeoPVsDxFI1k
	 UGbgc01JvCjdSMHZ72iarPKvXZDC9+2cDvs/SZHh2K3OfyQhsEqEFM1oGGWa/V80NOQBh
	 9K3lq0Hk7esXo/Kcd7X+8/6dfji8hfvu7iEZbR8b6fKYyLjsrLMzRa5HAMs+oujMUNZCJ
	 kumqtVW2uRIifkMTLrpwU+LUKFDed/lm2iDLlLA74+yTUGYVnZx0CNVGTKTiBY7Jl8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866922;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=ieMplnS5HrY39vxoqK7Zrfrvge0oZSjt4eirxOSm8ds=;
	b=nOUwbpLwjNX9DPR4DTvufVish7unruJayVxEB0eI/wUduuHX2oFQwkUbZyzFfqmjkcNo
	 VY125uZ0+uopVfXDhWgbBnkLejFsi0eTEFJM3+8820/tygI7Q8ch7KyYb9TWRU22duroG
	 9btNauGT9o+qN4T+p9tdtcSwO63SxmxGfICJ0F2yttIXp9rII8C7tMm+pZdeF7yCIkHqg
	 r5y6hwoBPOkRB5//z/DtTCBQJkBT2W/pDFhvdnSZS7FQ9T2CaTRw22OwqlkmFg850IWwV
	 1J9juHTXs04sWyDr3AEouuf5HV+zR35QokRYECYVhiqAuAdoGcF+W1sqsiL4ffk/AiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b="keeEy/UH";
	arc=none smtp.remote-ip=220.197.32.73
Received: from mail-m3273.qiye.163.com (mail-m3273.qiye.163.com [220.197.32.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA48606A31A;
	Thu, 10 Dec 2026 01:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBA48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=keeEy/UH
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 705f39562;
	Thu, 10 Dec 2026 09:41:51 +0800 (GMT+08:00)
Message-ID: <88b1fa1d-7ad3-4ad0-9cc1-06ce6b6166d8@rock-chips.com>
Date: Thu, 10 Dec 2026 09:41:47 +0800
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
Cc: shawn.lin@rock-chips.com, linux-pci@vger.kernel.org,
 devicetree@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Damien Le Moal <dlemoal@kernel.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Koichiro Den <den@valinux.co.jp>, Heiko Stuebner <heiko@sntech.de>,
 linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 5/5] arm64: dts: rockchip: Set refclk-mode in the ROCK 5B
 PCIe overlays
To: Niklas Cassel <cassel@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
References: <20261206222606.2922399-7-cassel@kernel.org>
 <20261206222606.2922399-12-cassel@kernel.org>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261206222606.2922399-12-cassel@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25d9d299003a4kunmf7ef9b2f112a3c
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSx8ZVk8ZT0lDGB4eS0xDSFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=keeEy/UHRDmK21DNQFmMqm0c4JZggmf4WnvOSsg4ocO533c0aFirU9itQ3NBOKSIAVlSeqQ/iH3X5EGpzKPnz9MRTyV74QFxq3hfPvxLrWmBfT6V2Zy8/Y3kU7bTiM3L/u5LvcIGiK/JUTFZJSm7Fvx6GBl/ktA17/TR52Zau0g=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=ieMplnS5HrY39vxoqK7Zrfrvge0oZSjt4eirxOSm8ds=;
	h=date:mime-version:subject:message-id:from;

Hi Niklas,

在 2026/12/07 星期一 6:26, Niklas Cassel 写道:
> Both overlays configure the PCIe3_4L controller for SRNS, but only for
> the PHY, using the vendor specific rockchip,rx-common-refclk-mode
> property. Also describe the Link with the generic refclk-mode property,
> so that e.g. the Slot Clock Configuration bit gets cleared.
> 
> Keep rockchip,rx-common-refclk-mode until the PHY driver can derive the
> receiver mode from refclk-mode.
> r

Just another flaw I noticed for pcie30phy in supporting SRNS.
For this mode, there is two common structures.

1.  RC<-- 100MHz external OSC,     whatever 100MHz source for EP --> EP
2.  RC<-- internal 100MHz from PLL,whatever 100MHz source for EP --> EP

Currently, rockchip,rx-common-refclk-mode only implies structure 1. For
structure 2, ref_use_pad(bit 2) of PCIE30PHY_GRF_PHY0_CON6 and
PCIE30PHY_GRF_PHY1_CON6 should be set to zero.

> Signed-off-by: Niklas Cassel <cassel@kernel.org>
> ---
>   arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtso   | 1 +
>   arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtso | 4 ++++
>   2 files changed, 5 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtso b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtso
> index f229cb49da68..8e3df994a40c 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtso
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtso
> @@ -20,6 +20,7 @@ &pcie3x4 {
>   };
>   
>   &pcie3x4_ep {
> +	refclk-mode = "srns";
>   	vpcie3v3-supply = <&vcc3v3_pcie30>;
>   	status = "okay";
>   };
> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtso b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtso
> index 1a0f1af65c43..f2a82a323322 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtso
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtso
> @@ -14,3 +14,7 @@
>   &pcie30phy {
>   	rockchip,rx-common-refclk-mode = <0 0 0 0>;
>   };
> +
> +&pcie3x4 {
> +	refclk-mode = "srns";
> +};

