Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.236.127.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884139;
	b=iLSf0IfKg8rLukaQx7AWUvfnarwt+eaPVE+JxMbqpKUCBxfkRdjF5N8aOkWrJt+VXIct
	 7EosfyJX2PZUNUNEcCXQsDp5dWT9OS82Y53ECbp02oCSLzxHKaICvYjjt+KmWkgCNF7Dy
	 d9zA2bpPEatStaO+nMKb/lkcwPT7IUXwky3J+4ryyqlXR6CKjf8kmDYsOTx27VhFmAssx
	 KiQXa4NBQP4+/YTKCkqP1ozGBSvM+GPhjvZ/l+5vyCsaVUCpes8WSnC0w1BjZr4Zk6x9M
	 WI38ng1NrCIjdt/Fj5aPTNWIFGnQUjJmDdnYTAVinvXEIFPtd6XaXOjCmwFpdAatwCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884139;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=TxzQNZz1bXbi5kkkDmuTTuw8upe3AWbHs46SN4bD17M=;
	b=zHdzHr3bdN94RlV5udYIi+Kmu2fDSR3QwvfCB0kXGtO8vNot+VqqgcpELiKee6NYD0P0
	 diKp2RL3UY6R9NNZLhPwtnaWmZrNi2lmUKkbCJxTA2/A5Ik90gG9xnij20Z6bxfDbVZvY
	 gz26YDSZC38WyazE9FYqAM59Pxw5eC+e9E4g+kHe+Y96qNL/EeTG8nLJ+xPMiAA/U+LMe
	 L19xgaZ7VDhzo7xG5cU2n5TeCChVOY/pM2lZ1gMzglE1dMo6/MvCelO6gjnzvp0Ihuyq4
	 42y+8TIjfsK4NaAv/YOvFoW0YzyJVp8gmfV/0HGxGNUeoHu+ItR+8e4ammTPebGHMag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=RPGPQCyG;
	arc=none smtp.remote-ip=115.236.127.70
Received: from mail-m12770.qiye.163.com (mail-m12770.qiye.163.com [115.236.127.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3733606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 06:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3733606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=RPGPQCyG
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7069375ba;
	Thu, 10 Dec 2026 14:28:47 +0800 (GMT+08:00)
Message-ID: <412547ed-2ac6-4aa9-937c-ff2a27c7d654@rock-chips.com>
Date: Thu, 10 Dec 2026 14:28:46 +0800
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
 linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2 0/2] Manage the PCIe supplies with pwrctrl
To: Bjorn Helgaas <bhelgaas@google.com>,
 Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>
References: <20261029024006.3483210-1-shawn.lin@rock-chips.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261029024006.3483210-1-shawn.lin@rock-chips.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25ea3de6d03a4kunme000263f141e20
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGE4eVkJCT0pOGE8eQkIYHlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSU
	9PT0hVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=RPGPQCyGskwBEH6IESiNOOPic66wE1LF6P6VRc4zFYsGk+MgQEfYDElTHY3d+/JLjr7mcurTMM8fi/2ujIp6KH3R3ySeClnDW6CuYggYqYjGBR+ZeqHXpeOiPquBw5VWSR66W2FBcIY6S7n6vZvzPHVCZHjkh/UcRuLu1fpsfnA=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=TxzQNZz1bXbi5kkkDmuTTuw8upe3AWbHs46SN4bD17M=;
	h=date:mime-version:subject:message-id:from;

在 2026/10/29 星期四 10:40, Shawn Lin 写道:
> 
> The Rockchip PCIe host controller describes a single vpcie3v3 supply on
> the controller node to power whatever is plugged into the slot. That is
> enough for a board that only ever has one device there, but it cannot
> express per-device supplies, and it does not fit boards where the slot
> power is owned by a separate power sequencing or switch device.
> 
> This series switches the pcie-dw-rockchip driver to the generic PCI
> pwrctrl framework, which lets the supplies of the devices below a host
> controller be described in their own DT nodes and be enabled before the
> PHY is initialized.
> 
> Patch 1 makes the driver create and power on the pwrctrl devices below
> the controller ahead of the PHY init. The controller level vpcie3v3 supply
> is kept for backward compatibility, so existing boards keep working unchanged.
> 
> Patch 2 moves the supply of the RK3588 EVB1 slot into a child node that
> describes the slot as a PCI bridge.
> 

Ping... :)

> 
> Changes in v2:
> - Select PCI_PWRCTRL_GENERIC from PCIE_ROCKCHIP_DW, so that the
>    built-in controller driver cannot end up with undefined
>    pci_pwrctrl_* references when the pwrctrl core is a module(sashiko)
> - Do not destroy the pwrctrl devices on -EPROBE_DEFER, so that the
>    deferred child devices can still bind and retrigger the
>    probe(sashiko)
> 
> Shawn Lin (2):
>    PCI: dw-rockchip: Power on devices below the RC using pwrctrl
>    arm64: dts: rockchip: rk3588-evb1: describe the PCIe3x4 slot supply
> 
>   .../boot/dts/rockchip/rk3588-evb1-v10.dts     | 14 +++++++-
>   drivers/pci/controller/dwc/Kconfig            |  1 +
>   drivers/pci/controller/dwc/pcie-dw-rockchip.c | 32 ++++++++++++++++---
>   3 files changed, 42 insertions(+), 5 deletions(-)
> 

