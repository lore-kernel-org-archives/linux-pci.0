Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=47.88.81.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606514;
	b=odgOzGwQzzcKqnuf5wstuoTWz/hsi2Vx2iHeri5cx60HB9TeMwGnhoOQZjvTxRUbawEg
	 XMeOXdx76iptuWW8S6jWOEvx68Bv9FiqblcJDsLfXxzlw3WrzWG+rrTvKH97zEt86i7uV
	 Zguo6AnRsCJ7XQLANaf1nmG8k+nfOF6tItr6LJMvTf0dIJaN3EEuoZHVo9x16a/x+gLpX
	 Wg0jHMWGxydx10XAAZb0/ETDS6L+UAIkscTcEST4KsLhynq+yP2QwVlAEbmJyaPArZdJW
	 3+5eO6xaMHPczda2JjrcztwPUQPx2EPmETuRDMbWu41bK4oOy66pkqlQCU2DTh+VEiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606514;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=qup2tJz237HlIlNgw7fExD9enLFtSYEWS+vnUs39Yic=;
	b=eJty43mXRv1e022vcInCtF/lSgpuIKSskBG71emKtehRi8XVkn9OcQeX8+9PbvRhqV74
	 igOaa6/XJCqqHoynHuiYwnEoekgbvoyblsVrlWaQUqe+RjKFadxiynkrSUcAET6TVVjWa
	 3F61e8xGsteiiGMQso0xV1oURFAolNlDIr7aLvtC9yPkSig4sD3ekfj9JwIhrdLyCm72w
	 YReNUh17YppKss4bkzJbRfz+VECUCZ2i1K5ltLdCYX6YvXTb7dq4AVhGBxV2ty5S4t06W
	 O9VdtbRHzo75AHENe0h6Ep/awNIhitc+nfaomfQKKhkduZrkgd9RfiDA2mpUusUuvfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=U2a6UE3e;
	arc=none smtp.remote-ip=47.88.81.167
Received: from mail-m81167.netease.com (mail-m81167.netease.com [47.88.81.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C7E606A339;
	Mon,  7 Dec 2026 01:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C7E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=U2a6UE3e
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fe957f33;
	Mon, 7 Dec 2026 09:21:42 +0800 (GMT+08:00)
Message-ID: <77a2fa49-8404-4408-a0ca-c6f3548d39e9@rock-chips.com>
Date: Mon, 7 Dec 2026 09:21:41 +0800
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
X-HM-Tid: 0aa24e17a50f03a4kunmacfbd1172fdf84
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGUxKHlZCTUsdTU4ZH0
	4aHklWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=U2a6UE3eb9oaZqy9Rqf1k1wkMz2TIxTD+QyLIxxcT8Cys55OWMG7SrZ4VRcfMk+ZiFjFFBE1m+Fm0YCgp+JiIjwYrUGssYMkXRhMsIT5w+pz9Hantundxi/HAvcXaBzwiciNlZbXWCX8srviSb7VMfjrDpNL0OgKgoN71Goh6qI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=qup2tJz237HlIlNgw7fExD9enLFtSYEWS+vnUs39Yic=;
	h=date:mime-version:subject:message-id:from;

Hi Nikals,

在 2026/12/07 星期一 6:26, Niklas Cassel 写道:
> Both overlays configure the PCIe3_4L controller for SRNS, but only for
> the PHY, using the vendor specific rockchip,rx-common-refclk-mode
> property. Also describe the Link with the generic refclk-mode property,
> so that e.g. the Slot Clock Configuration bit gets cleared.
> 
> Keep rockchip,rx-common-refclk-mode until the PHY driver can derive the
> receiver mode from refclk-mode.
> 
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

Now, controller or phy has its own reclk mode property, which
BSP need to check both to make it right.
Couldn't we use phy_set_mode or something similar for controller
driver to configure the PHY?


