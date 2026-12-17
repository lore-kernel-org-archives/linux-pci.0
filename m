Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.79.60.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473363;
	b=oeVQpE6I3r+zE7482J4XaTcYld7kSN/tYmTEygvrxBS2wPc+W5fkGniOa8mwUfKT88PA
	 5Fbhiy/A39PFVPvoUEN4j4d5vrFw670Sn1n7EVt26SyY8inET4m2bkjlzpOd4TKObJg0+
	 Y2SvlomFxW16p9AB8NfW97uHAiGpmJM6BbNxpTME+2Y+8BxZJsLs21uvnjXhjZdAU8XOm
	 8zbvdzUj5bsxt+bGrbgvBI+/u4eooc+YY+WQQlL4S/iv/pmPuOPCcY06bHQib8hUHcnoQ
	 ahNIreilvYG+iABX5ZPx8F6wBNhQ9e7rDHzC8vG5Up0bwN7ZCpeeCpNJnYMREULE/ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473363;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=NSQkhB48PGtpGPLSDrdE6PkY9Gos+jMezcJ2kiYFm6A=;
	b=yN1yLHbcbXSuLpYgz0irTH7yVVNdWm1YN5+QHIqTH2yR47SxRKJ9UF5HnmMAT39MGMc6
	 ULyZ+pglgBt9+qWyC+Vb0nZ53Z5HEG+FLkHI6Et/lg/SGUCfzjQlcJaCKJCUs2s/7YODx
	 mFFuUNGz94xUcgP7VBU3M3nDTr3nW2h+x7Q4b+bk8ay/wSpKshgocRnp84vQFmX258JU3
	 9haZIKPCP4qg6NFX8xzEKn3QEONGvunhfgTb+MJ6gNEG9Y7OZHMcr5DzoOAqaYqVSXEk2
	 hBCYDYYVLuv8mbZ/3GzqUL3SfdXC+ueXoehMEPH7F27uvsjm2bTyCh66QylwGgGnDKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=RihKh2Fw;
	arc=none smtp.remote-ip=210.79.60.121
Received: from mail-m60121.netease.com (mail-m60121.netease.com [210.79.60.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17731606A31D;
	Thu, 17 Dec 2026 02:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17731606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=RihKh2Fw
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 713962ff6;
	Thu, 17 Dec 2026 10:09:10 +0800 (GMT+08:00)
Message-ID: <a1886f88-1cba-48c2-923e-8576f7f9df6e@rock-chips.com>
Date: Thu, 17 Dec 2026 10:09:09 +0800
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
Cc: shawn.lin@rock-chips.com, Bjorn Helgaas <bhelgaas@google.com>,
 Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org,
 imx@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
 linux-rockchip@lists.infradead.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] PCI: dwc: Check the pme_turn_off callback return value
To: Bjorn Helgaas <helgaas@kernel.org>
References: <20261216220523.GA2712664@bhelgaas>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261216220523.GA2712664@bhelgaas>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa281c2b19a03a4kunm9f13638d5c9d6
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQk1IVhhCHk5NGUJKT0JKGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=RihKh2FwJ3Dwkjg73nfDoaD1/SU3SXzUbMx/UYVSjWyoTT/GBvLkRdfh+2l17+SMs2xfCI+2tmjWAWXdmw9i1VuidzjP5XDOE4JkdrcGtv5zoF5K882mg0mtmuL9M3TnHXGifwgcgWHGqeYkWrlb7jvSx6YgNz53xKJtkzDxDAI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=NSQkhB48PGtpGPLSDrdE6PkY9Gos+jMezcJ2kiYFm6A=;
	h=date:mime-version:subject:message-id:from;

Hi Bjorn

在 2026/12/17 星期四 6:05, Bjorn Helgaas 写道:
> On Wed, Nov 11, 2026 at 12:18:21PM +0800, Shawn Lin wrote:
>> dw_pcie_suspend_noirq() invokes the optional host ->pme_turn_off()
>> callback but ignores its result, so a platform that fails to send
>> PME_Turn_Off still has the link brought down as if the handshake had
>> completed.
>>
>> Turn the callback into an int returning function and propagate its
>> error from dw_pcie_suspend_noirq(), matching how the generic
>> dw_pcie_pme_turn_off() path is already handled.
>> ...
> 
> I think these can be simplified slightly:
> 

Sure, will improve it later on top based on your suggestion.

Thanks.

>> +static int ls_pcie_send_turnoff_msg(struct dw_pcie_rp *pp)
>> ...
>> -	if (ret)
>> +	if (ret) {
>>   		dev_err(pcie->pci->dev, "PME_Turn_off timeout\n");
>> +		return ret;
>> +	}
>> +
>> +	return 0;
>>   }
> 
>    if (ret)
>      dev_err(pcie->pci->dev, "PME_Turn_off timeout\n");
> 
>    return ret;
> 
>> +static int rockchip_pcie_pme_turn_off(struct dw_pcie_rp *pp)
>>   {
>> ...
>> -	if (ret)
>> +	if (ret) {
>>   		dev_err(dev, "Failed to get ready to enter L23 message\n");
>> +		ret = 0;
>> +	}
>> +
>> +	return ret;
>>   }
> 
>    if (ret)
>      dev_err(pcie->pci->dev, "PME_Turn_off timeout\n");
> 
>    return ret;
> 

