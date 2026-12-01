Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130365;
	b=Y85t09b+4/YQtWUoRcoiFRUkZe3HG61+LSIDNYBGaAiFIwqFKCrZF42vJW2AOjr86ngx
	 8WIBHskQ5WW5T41wMU3geoSbTw4WZzKU/JyNDdqRKRKI8Kzz0RrOEFGX8YCJoxJsi0bIb
	 61eEjEGEjdQdTtYVuNZyKJBpboMPz1CJSkjghapdGJJAiEB5OI4af9hDxDFy8x4IdGnga
	 5ZYHppcz6bk+RWOO3Xw4SRmVIfk6KWnmZUR2+5n6BIZnQxkIkOELOGbJhB38YOgrco/hr
	 cVp2luWFsG9Yv9iOZJ40tzaLckMspMMvbpfEraudGJfr48ETXs65XperobMoR8TgozQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130365;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=rUQ0Zd4YxTdINqOszZyXtqoXxmbc/rdcdrCF901HeI0=;
	b=eTLgQiwGh7QPmJgsg+visqJ1j0yuHVZk96JMMakuJutwvv/no8OPc8oTtLg66YfqUkaT
	 jFjutPjmUxgqiP9fMYLTUPCIrvS79qHEOZI6Z+bvel1fEw+3uYnbwVPomcqj2mg87Szza
	 orW3O3Tx5V+3lu4bYdrx+4Deswk2MiwWxBkSY1VGProo6Q/wHbPeZBQiHkFQqyn8LpnQs
	 F7w5ygvM3jfsjMeqNREsudeD+8EeUodBB7tEpq1ltvJQQnAQIWmpkl/etTyce8xMiIZxl
	 Kj9fU2O8EUH7tX2t0NdcyzMuGagc5HKAcnTc42/8WkM6J2tUWxfKG7oKJMTwjoYVKOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=EuLMneDy;
	arc=none smtp.remote-ip=160.236.53.74
Received: from mail-m1602365374.xmail.ntesmail.com (mail-m1602365374.xmail.ntesmail.com [160.236.53.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F11606A31A
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 13:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=EuLMneDy
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56afb6577;
	Tue, 1 Dec 2026 21:05:52 +0800 (GMT+08:00)
Message-ID: <04986d10-87f2-40ba-aeb4-486c1d39ac72@rock-chips.com>
Date: Tue, 1 Dec 2026 21:05:51 +0800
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
Cc: shawn.lin@rock-chips.com, robh@kernel.org, maz@kernel.org,
 pgwipeout@gmail.com, linux-pci@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] PCI: rockchip-dw: Fix potential stale INTx handler on
 probe failure
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, lpieralisi@kernel.org,
 kwilczynski@kernel.org, mani@kernel.org, bhelgaas@google.com, heiko@sntech.de
References: <20261201-52610d65e6-pci-rockchip@mail.sdu.edu.cn>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261201-52610d65e6-pci-rockchip@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa231b62d1c03a4kunmaea2941f1babc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSBlCVkgZGU8dS04eGkMZQ1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=EuLMneDyanNwyra5XguVPKP3L8Axh/UHrWKbIC1K+6dQ7gxYt3N2BYpe0HMWzNamDD3QMIB+fD0mZg3BfWVqLxHHy/7iYG76IP7UhdoYSopufduGRsLV7FAaNqQ2Z2t6yaJLWMRFHYRtS6/K7fnW2C/f0z3vDBdtZolpSR6+tUI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=rUQ0Zd4YxTdINqOszZyXtqoXxmbc/rdcdrCF901HeI0=;
	h=date:mime-version:subject:message-id:from;

在 2026/12/01 星期二 20:29, Guangshuo Li 写道:
> If host initialization fails, probe cleanup releases the Rockchip
> controller but leaves the chained INTx handler and its domain
> registered. Both retain pointers to the freed controller.
> 
> Clear the chained handler and remove the unused domain before returning
> the host initialization error.
> 

Reviewed-by: Shawn Lin <shawn.lin@rock-chips.com>

> This issue was found by our static analysis tool under development.
> 
> Fixes: e8aae154df61 ("PCI: rockchip-dwc: Add legacy interrupt support")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>   drivers/pci/controller/dwc/pcie-dw-rockchip.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> index ab2e26699409..138f69d0a18c 100644
> --- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> +++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> @@ -736,6 +736,8 @@ static int rockchip_pcie_configure_rc(struct platform_device *pdev,
>   	ret = dw_pcie_host_init(pp);
>   	if (ret) {
>   		dev_err(dev, "failed to initialize host\n");
> +		irq_set_chained_handler_and_data(irq, NULL, NULL);
> +		irq_domain_remove(rockchip->irq_domain);
>   		return ret;
>   	}
>   
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> 
> 

