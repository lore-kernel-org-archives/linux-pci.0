Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217453;
	b=3CIEFVGDkjgFgZeil9WSZol1Et/8nLaBD8NdKyEoQQQv1w+4ySjrrGQ5zpLfjukfdWgz
	 1v3bf947FdtjPd5+x1JPHzj2D8UWlcLT8shWstftu8oRsmw/vB74VsPpKKpUD/GEKJ7Jm
	 AOQ3G4ZHDKIqOs4bq0T8KdVAK1VcrFrBHS1wSEYTeh5h86TyyF76G4rv4Gq/Q1OI8JaEH
	 eIaupyHzbXS0lpeUo2KizsC8rAgTGJPJJpxNJr/pwhp6/izju+5QQs76uhZNAztdOhz9a
	 yY0vAN0pvITnP9rcvmzAodIQ3WPqRp3bFpa58f4Vi/VfL5JEcgCe9TrdKAQ1qHAEHZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217453;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=J3RvpNDyOPvlo0u7j47MR0T4StW7iZzUJfAMfHtCgrM=;
	b=t5zAUdQyjgY5V9Q6mJXQLfYe7oW7HI/kcAHg7pmhI5km48dnkae172KaYBIED/0h4bwr
	 82j2Q1cWAXJDsJsF+1utegchBMyJH/OngK5HdGJUb+JtGSY42TRc8W6MwqlpvLD2klAof
	 WwLH2AmYagXdYJjAxxf37m/tZYbELDoEW3r2qDvaXKuxE/F6d08ehI/G5AxusJyyFaGjN
	 cgAx4LecLJj4KRgYE3cya6eLt+aDxsmy4+ddPEYVnf0NpDdKEx/t1YZBztJVEt8tyGr83
	 yOASLJEpnRLl6PEvUf76SV6YId09JzGGXnt3cmkCUPkxUO9T1fixi8i5upHFH7G1YMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=H7YngGGQ;
	arc=none smtp.remote-ip=160.236.53.155
Received: from mail-m16023653155.xmail.ntesmail.com (mail-m16023653155.xmail.ntesmail.com [160.236.53.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77480606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 03:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77480606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=H7YngGGQ
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70c6e5c61;
	Mon, 14 Dec 2026 11:03:59 +0800 (GMT+08:00)
Message-ID: <c053a15c-8da4-417d-a6fd-ff1628f3d781@rock-chips.com>
Date: Mon, 14 Dec 2026 11:03:58 +0800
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
 Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
 Qiang Yu <qiang.yu@oss.qualcomm.com>, linux-rockchip@lists.infradead.org,
 Jingoo Han <jingoohan1@gmail.com>
Subject: Re: [PATCH] PCI: dwc: Fix uninitialized pre_pos in
 dw_pcie_remove_ext_capability()
To: Ja Mozart <zhangtao.ma@rock-chips.com>,
 Manivannan Sadhasivam <mani@kernel.org>
References: <20261214025212.1113825-1-zhangtao.ma@rock-chips.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261214025212.1113825-1-zhangtao.ma@rock-chips.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa27281cedb03a4kunm3aa6c9603f05b2
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQ00fVkkYGklCSUkdQhkfQlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=H7YngGGQqJw5LQYfjJuskkmi47kfKQA3Spv26eE1lgu/kHm82ETjlw1gWToMAvaqA75soeur1GnValdY57JjD8a58e0gHj3KEHb3YJvTHwnr5I+bTCDuDaelkLXOtQeiCiCzCbuLgZcYwgdvBqzLpxJvr3WIBQcORvVOZ4kQ1zI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=J3RvpNDyOPvlo0u7j47MR0T4StW7iZzUJfAMfHtCgrM=;
	h=date:mime-version:subject:message-id:from;

Hi Ja,

在 2026/12/14 星期一 10:52, Ja Mozart 写道:
> PCI_FIND_NEXT_EXT_CAP() stores the preceding capability position through a
> u16 pointer:
> 
> 	*(u16 *)prev_ptr = __prev_pos;
> 
> but dw_pcie_remove_ext_capability() declares pre_pos as int.  Only the low
> 16 bits get initialized, the upper 16 bits keep whatever was on the stack,
> and that garbage is later used as a DBI register offset:
> 
> 	pre_header = dw_pcie_readl_dbi(pci, pre_pos);
> 
> which can read from an unmapped address and crash:
> 
>    Unable to handle kernel paging request at virtual address ffff80009bd10148
>    ...
>    dw_pcie_read
>    dw_pcie_remove_ext_capability
>    rockchip_pcie_ep_init
>    dw_pcie_ep_init_registers
> 
> Declare pre_pos (and cap_pos) as u16 so the whole variable is initialized
> by the macro, as already done in dw_pcie_remove_capability() for the
> standard capability path.
> 
> Fixes: 0183562f1e82 ("PCI: dwc: Add new APIs to remove standard and extended Capability")

Thanks for the patch! It fixes the reported problem we saw last week.

Reviewed-by: Shawn Lin <shawn.lin@rock-chips.com>
Tested-by: Shawn Lin <shawn.lin@rock-chips.com>

> Signed-off-by: Ja Mozart <zhangtao.ma@rock-chips.com>
> ---
>   drivers/pci/controller/dwc/pcie-designware.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
> index 44f8125b9251..6099e29cadc0 100644
> --- a/drivers/pci/controller/dwc/pcie-designware.c
> +++ b/drivers/pci/controller/dwc/pcie-designware.c
> @@ -265,7 +265,8 @@ EXPORT_SYMBOL_GPL(dw_pcie_remove_capability);
>   
>   void dw_pcie_remove_ext_capability(struct dw_pcie *pci, u8 cap)
>   {
> -	int cap_pos, next_pos, pre_pos;
> +	u16 cap_pos, pre_pos;
> +	int next_pos;
>   	u32 pre_header, header;
>   
>   	cap_pos = PCI_FIND_NEXT_EXT_CAP(dw_pcie_read_cfg, 0, cap, &pre_pos, pci);

