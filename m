Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217157;
	b=ysBh2ok3B6ElndTJ8VSRveZnQ/KXeaqecIGNwUnZk4IWEycODog5M7Ke3GhvsKHzi2MO
	 Wehor92NU44bwBQVV5Pq2RbH4yI+fpxXaLXRoJSgQFvIkYkFjzuMg6eNiUrOOwtfKIdhF
	 eT1STFlAKp/d8JuGdnHpJA8ED7Rg+XMbMYWSX3L6suu/nqdysgqK3rsmd+1qOC0zImstp
	 e95FtchRAHNASf9ubxMsdM55Rv2nDw2xUJX7jkVxegnICk28oN7ZTeZvRd0T2SVv21IGm
	 xgp6uzfEKnCNNMAr0gHhOKauIOE9jTKjvapezV6CYpOL5RSxkOdeMlTO4OfiSi0dJoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217157;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=090/DALa8EQ/ZsQJUYxUsFHKwquO77sgjW8dbNSARlY=;
	b=jZL23gep0GlzyjYwZF9wmLKWGGel1lFD/1qQu5SdJdGm4XuR9xnKyvobjpWkdl6NDdDu
	 r4iNngCCy5FJE27oiwmSM/DNbV1jf053ssyzi4AiGoIVXniZkS3eYf/tt26BRKPTOFV4w
	 oQ0OD/EdhhGUmwSFnrOxFN7qjxnva+fEyeWPlonly6pA2B0DCRWF/RFCVX/pZ302vFN6U
	 8DkkiIYk8BHMbz8KCGJ80oJnPW/dmX0RKJU0I5ujJH2xDWV7UDuiRSOUixzqBZfQVxVK7
	 BOMOKuMUTF9D5tGbqP7tFtV9hKt7HMLvZxTEv5GX24F4r/+OXano4QhQ+w2p5vJ2xoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MYJu476l;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19239606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 02:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19239606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MYJu476l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=090/DALa8EQ/ZsQJUYxUsFHKwquO77sgjW8dbNSARlY=;
	b=MYJu476lKsQ/vtjg0/o+I7NYPiMFaiyyjuqRBWIOGgGr//jcLbcJuWJRG2XIL7
	IbEPIhR9DsWil5yHsF8v28eriaIPWxtcdj1cx9pU3WwRy4s3O77kSTLrkB/IAYYr
	QdlGmoj0ofR5ToepWxxwN/F4BIkzMpU2RvJ9F3SWbA5To=
Message-ID: <a7763b1f-af1f-40c4-af8b-be1c55f711b1@163.com>
Date: Mon, 14 Dec 2026 10:58:44 +0800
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
Subject: Re: [PATCH] PCI: dwc: Fix uninitialized pre_pos in
 dw_pcie_remove_ext_capability()
To: Ja Mozart <zhangtao.ma@rock-chips.com>, Jingoo Han
 <jingoohan1@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
 Qiang Yu <qiang.yu@oss.qualcomm.com>, linux-rockchip@lists.infradead.org
References: <20261214025212.1113825-1-zhangtao.ma@rock-chips.com>
Content-Language: en-US
From: Hans Zhang <18255117159@163.com>
In-Reply-To: <20261214025212.1113825-1-zhangtao.ma@rock-chips.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wAnK5BlWx9rHm1sOg--.51496S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WryfXF17AF1DZF48XFW3trb_yoW8Cr18pa
	yYyFWYkFy8Ja1aqanrZ3Z8uF1UXF98AFy3Gas7CF12gFy2kryI9ryIkFy3tFy7tr4I9F13
	Ar48JaykGryrJa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zR5xhJUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6wWSNmsfW2WLBwAA3M



On 12/14/26 10:52, Ja Mozart wrote:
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
> Signed-off-by: Ja Mozart <zhangtao.ma@rock-chips.com>

Reviewed-by: Hans Zhang <18255117159@163.com>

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

