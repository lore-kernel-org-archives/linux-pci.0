Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268924;
	b=XRAELkrh+XMCLD8WKs0x1oLa7nH06b2YigcCdwDTjn4fpRRCe+ZhMyW5zMn2ZdFaYBHP
	 anBIHOf8aYd1IHDRXDPTe3t22Qqbb6c9CjkmC++Fo5AIjTCy0MdFvApFNzteVn5HY3baT
	 e2OE/KRgi6/h7MZnIBEkj4pttQ9y2RwXrjU85baKPm/zMun59JWMNgdDUzZTFKae54NVf
	 TvRQW7wJ1ICvLNCbZTMgl2JNsLu5D82forEqUT37htuglDml2CaUqC0PpICrUkbeSJ1Od
	 s+wavy4rlSbEUXUxkVdZkABwk59hZRRnLXZlN2bVIr51Kp6cko2UnisOfJFVWyCNkfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268924;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=4EKitWmUnu+mMQZe535drUA430ZYXy4TtmF+t6yv34o=;
	b=pozuU1o2tgBQZ7YUywgTAm9XsyEOhX85kXO5UN3fyFtaYkJG5aDyrTRk98OCjwRVjeUz
	 QcPEhgDfzfWVxCK33KYogIf9t70tMAGrP7pesijiGc3u1bzzZSFeI1wH6ueOaDEVina6f
	 ALrlMG2zxqINVEZIXhwISb1GEquwGCgw3awPaY3Z4NH5XjEUn05DlK/zhj4F7mt+8ZbYE
	 CMzGvfLLWQEKnzrlXEUBYFus7oGS8Jri/VeK8fQBGXaI0FvO+ZrHn2vepcnZhXlSBfbtm
	 uSUgE+ELP+sOd224/VrhqSbkDaDTR87GlfbCA0WuRWxOH9B5ZrPVmxIYWawGDOaKgJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=dClQRVGY;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B3E606A31D;
	Mon, 14 Dec 2026 17:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=dClQRVGY
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jp6Rq3QPDzMlFg;
	Mon, 14 Dec 2026 18:21:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797268919;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4EKitWmUnu+mMQZe535drUA430ZYXy4TtmF+t6yv34o=;
	b=dClQRVGYdcHzDof/w4u2Yk/Ba65nOjHHbovb8ucUvv3XGaT50gsR7y7Q4MVqHI2fhNXGfp
	qCmnvCNOHzZyzVyETveq+Ynic17SCObNliZS82M689li4IeWbll5VrOM8CououiWm4ackN
	wgmmtTfYUvILT5QHrM7/uXhOVwZVLN4tDEGwSME9knLklE5ps7KQvAiYnXQKaTVTW5GmTh
	lB6DF98irVEWujzg08nKLr0uGph7pOUBhxjUshRSt59QYgNi3jaZe39G18W/5r41EVmiVp
	i99bB9JdStBrrp3PjPl2/++d9nxFQiAzfNG9m04Mg1hw8TbMXeNdRycRJCJZEg==
Message-ID: <ff13bf73-f775-4084-9aaa-e8d2a35b6d2e@mailbox.org>
Date: Mon, 14 Dec 2026 18:21:56 +0100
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
Subject: Re: [PATCH v2] dt-bindings: PCI: rcar-gen4-pci-host: Replace sft_ce
 IRQ with AER IRQ on R-Car Gen5
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org,
 Bjorn Helgaas <bhelgaas@google.com>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Koichiro Den <den@valinux.co.jp>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, Rob Herring <robh@kernel.org>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org
References: <20261214164511.GA2436152@bhelgaas>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261214164511.GA2436152@bhelgaas>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: u3wqfdztsxs4bcb4uqq4yemka8tf3buq
X-MBO-RS-ID: 8c13bb1b23ac94fa22c

On 12/14/26 5:45 PM, Bjorn Helgaas wrote:
> On Sat, Dec 12, 2026 at 07:02:59PM +0100, Marek Vasut wrote:
>> On 11/5/26 5:38 PM, Marek Vasut wrote:
>>
>> Hello one more time,
>>
>>>> On Mon, 26 Oct 2026 23:44:18 +0100, Marek Vasut wrote:
>>>>> dt-bindings: PCI: rcar-gen4-pci-host: Replace sft_ce IRQ with
>>>>> AER IRQ on R-Car Gen5
>>>>
>>>> Applied, thanks!
>>>>
>>>> [1/1] dt-bindings: PCI: rcar-gen4-pci-host: Replace sft_ce IRQ with
>>>> AER IRQ on R-Car Gen5
>>>>         commit: d0373ae3a85d8bfe3f2e96f2d8acd2774b079660
>>>
>>> Can you please make sure this lands in 7.4, so the bindings in 7.4 won't
>>> be divergent ?
>>
>> I am a bit worried this didn't make it into 7.4 . Is there still a chance to
>> include it in 7.4 ?
> 
> Yes.  It looks like maybe your request to put it in v7.4 didn't make
> it to the mailing list?

Hmmmmm, odd, I also don't see it in lore.

I also cannot find the aforementioned commit 
d0373ae3a85d8bfe3f2e96f2d8acd2774b079660 in pci.git , but maybe that was 
some intermediate commit . I do see it in next as commit 2fcb7513361b 
("dt-bindings: PCI: rcar-gen4-pci-host: Replace sft_ce IRQ with AER IRQ 
on R-Car Gen5") .

> I'd like to tweak the commit log to connect it more directly with
> 5b555a496160 ("dt-bindings: PCI: rcar-gen4-pci-host: Add R-Car X5H
> PCIe4 compatible") to help explain to non-R-Car experts why it's
> important for v7.4.  For example, something like this?
> 
>    dt-bindings: PCI: rcar-gen4-pci-host: Fix R-Car X5H PCIe4 interrupt-names
> 
>    5b555a496160 ("dt-bindings: PCI: rcar-gen4-pci-host: Add R-Car X5H
>    PCIe4 compatible") added a new renesas,rcar-gen5-pcie4 'compatible'
>    that inherited the (msi, dma, sft_ce, app) interrupt-names used by
>    existing PCIe hosts.
> 
>    But renesas,rcar-gen5-pcie4 does not have a dedicated sft_ce IRQ and
>    does have a dedicated AER interrupt.
> 
>    Correct this so the (msi, dma, sft_ce, app) interrupt-names apply
>    only to renesas,rcar-gen4-pcie, and add (msi, dma, app, aer)
>    interrupt-names to renesas,rcar-gen5-pcie4 (e.g., X5H).

Please do, thank you.
