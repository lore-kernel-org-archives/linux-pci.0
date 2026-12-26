Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.195.17.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798277106;
	b=dDZk+1srVPjcWb+r7VBUZSMyq4r4xf44+i8zxlSZrjuUqP3slatfaQFYNvMgdsoCiMfC
	 QL28W0Tyz2Zn+fQIt0U/S9JrFvnMMwcUSd4MtYhld+WBgWwDzSxatvFNkk3V/uWJlR1TA
	 nMMyrB9aElnR+zC2P3QeG3dA/jAJB4X/eWdlvl2zUuM7zXEe3xAoUbxnmhkfXJ1Drkgbi
	 XgdMH+Dl/HVJtRkIoZdhHhb9i5MVjI55wkMs7woMNuuLO36/IwkaIuWFFfKgvF2RbYDnL
	 ZXUBA9KR3+awo5tU/P68utPbb9Gx7OhFnh0I0e0QrmmbpLYpRMzUq+7B80SDz9HYT4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798277106;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=Rk3bT89XWa/KEK0MY7w/YW8HLCnvyv+A9A5nE3vyuQo=;
	b=K44IDHOV7m8IZY/V4iJypIT4Q5qe4O8dDaQ0EGW3w/AHpzjX4yMboFsE0Irv0OnPbtSc
	 Zn6PB0oNBNePzYAxumcQpwRCZi/xLnlkO0RUjO4VGFeWQKgCXn+7qL7mvpW2dKUYsx99I
	 qukJHyBp+eJCQHNQrFQ3dghi1Z31UNSarXpJ/BmFTQaw38lE3nhUyi5B0qBvsQRWT/p7G
	 2QHatW+mFiSWZLsUDuSsrwyYthKgw3VLHfYeQT4+ulr91/WfFXQdAbHa3Px3M5H7T7Lau
	 gN3RhTXw6TuF9rQVy6/ENbWD8xRF+62WxUrw3XXuz/00/8kF+Tea9iwqbhXPR1cHLQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=CSEEapbp;
	arc=none smtp.remote-ip=45.195.17.230
Received: from mail-m17230.xmail.ntesmail.com (mail-m17230.xmail.ntesmail.com [45.195.17.230])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B24606A31A;
	Sat, 26 Dec 2026 09:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=CSEEapbp
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7250306e3;
	Sat, 26 Dec 2026 17:24:51 +0800 (GMT+08:00)
Message-ID: <550b3022-894d-443d-8fc3-1f6dbf15e5bf@rock-chips.com>
Date: Sat, 26 Dec 2026 17:24:49 +0800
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
Cc: shawn.lin@rock-chips.com, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Rob Herring <robh@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: dw-rockchip: Don't fail suspend if L23 ready times
 out
To: niu xiaolong <n482525715@163.com>, Bjorn Helgaas <bhelgaas@google.com>,
 Manivannan Sadhasivam <mani@kernel.org>
References: <20261226050249.3565-1-n482525715@163.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261226050249.3565-1-n482525715@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2b1aad19103a4kunmc3b5392221ca0d
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGkkYVhhDGBlMS0JKS0xMQlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	tNT01VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=CSEEapbps+oK95kdt0bXh2MymOVLqDDdsj3Xppax3q003VxEcO6Kt9WESCMAMMSd57zukx8Jt3YEvRfRFwjiP10v4j2Sk/efkaLfuA20bl0fqLAr6niEbFfHtELVsvhdqdPdkhLqNVZ29Zsm4ci8NMahapzLwnpzmjpu/pBBqrE=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=Rk3bT89XWa/KEK0MY7w/YW8HLCnvyv+A9A5nE3vyuQo=;
	h=date:mime-version:subject:message-id:from;

在 2026/12/26 星期六 13:02, niu xiaolong 写道:
> Commit 659ec6aafb18 ("PCI: dwc: Fail system suspend if driver PME_Turn_Off
> fails") made .pme_turn_off() return an error that aborts system suspend.
> Its commit log says that Rockchip only returns an error when PME_Turn_Off
> could not be sent, and that the PME_TO_Ack and L23 ready timeouts remain
> non-fatal.
> 
> The code doesn't do that. rockchip_pcie_pme_turn_off() ends with "return
> ret", where ret is the result of polling for L23 ready. If an endpoint does
> not get there in time, -ETIMEDOUT is returned and the whole system suspend
> is aborted.
> 
> Return 0 once PME_Turn_Off has been sent, as documented. This also matches
> dw_pcie_suspend_noirq(), which only warns if the link doesn't enter L2.
> 

LGTM,

Reviewed-by: Shawn Lin <shawn.lin@rock-chips.com>

> Fixes: 659ec6aafb18 ("PCI: dwc: Fail system suspend if driver PME_Turn_Off fails")
> Signed-off-by: niu xiaolong <n482525715@163.com>
> ---
> Tested on an RK3568 board with an NVMe SSD (Gen3 x2), using pm_test=platform
> and a test-only hack that forces the L23 ready poll result to -ETIMEDOUT:
> without this patch suspend is aborted with -110, with it suspend and resume
> complete and the SSD is still readable. The timeout was injected; it was not
> seen naturally on this board.
> 
> An AI coding assistant was used to find this bug, write the fix and commit
> message, and run the tests.
> 
>   drivers/pci/controller/dwc/pcie-dw-rockchip.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> index fbcd89864..246e9ae81 100644
> --- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> +++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> @@ -500,7 +500,7 @@ static int rockchip_pcie_pme_turn_off(struct dw_pcie_rp *pp)
>   	if (ret)
>   		dev_err(dev, "Failed to get ready to enter L23 message\n");
>   
> -	return ret;
> +	return 0;
>   }
>   
>   static const struct dw_pcie_host_ops rockchip_pcie_host_ops = {
> 
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e

