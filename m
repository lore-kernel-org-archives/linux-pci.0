Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180681;
	b=ldshKzQfmbHwqPaYkeBJclcbE/tOygGJJaU6ENZMVvqgWISp4PtLIFl0dz0JiBW0f1HP
	 kIknQHYJStSgIjUcflZtsYJ1VU/exA5PFdFRNU0zWuih99nQk/zfNxaA4HNpFXOr44qX+
	 g/fdyabDBOWMMTmm81XaXV4VMOjvnwNpyCYfxyut4gRsXvlnX02aWOgJICGPWMNdapx8U
	 aQ0iZmml36hGEv4A4bArWuz90A+QzSJYaVAFpn7/lu04RUmpIQmL/nZc6xn3ZxH621W4W
	 QtNhQCTuIepyqC2Yomsoyhzy1FagCLUX1fATiIPGE7UNyf7CnZnH76WxSP47SZTbE1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180681;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=7EktGFoOajx4FvoojR3IYi/cv4mieFxxr+p2rTdpNK8=;
	b=jaJNcz4aIxdDrN2i16PoCUfEOA2TDIFgc3g4Jsuwj9SnNx6dp7NNvtKhCeBJ2r6UklAL
	 fBTTIrSS3nltM7WdGkgIeMoEjBxyMsaKTvzaCy6GIHFcmKMtIxdjpgbBa/4/7hrIJpTP5
	 mHXCwNvpR9rNtEH07W1LxN8jqna/g+nYJ0ImGwEP/weXwIhiZqXTURQ/DcuUK9KCNpgNG
	 OCsC1jbcCoSE/NJRlV0euHCmESR5tQHcv5d4UvtEiiQlV1txkd/yr/QM9kBKPiuUgdu2C
	 H5rNGYAPEaCd6Q+9lJx5MuQoFxPHBWK24uxvjFkz2wRKo1KpFt70T1/YRYOM56JdDPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=FWacrcd4;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF8B606A31A;
	Wed,  2 Dec 2026 03:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=FWacrcd4
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jfN055Wbwz8vY5;
	Wed, 02 Dec 2026 04:04:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796180677;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7EktGFoOajx4FvoojR3IYi/cv4mieFxxr+p2rTdpNK8=;
	b=FWacrcd4vQXumo7MZJ3iqk7d9J5+JWPUn776QHYD9PkVq9Nh11jVFhiShZJhyYHtqbhghu
	m3OyEnBy0S/sSsfz06RmzH0O2kbztj12qWKkxvaWYcgXmnNgVGhTKbbMc/4HYhjsJ8BBee
	XUChux1tF+5/uqM9GAFIR7VuRi4ZBnZZ/JyfTwk6F+E6juF26wWsEGeMgcJhuIjLjoG/xu
	f+O0dXKBtndG1m3LNYEglSXmWD/6IlkWXUFCcjsYzDoSptA6GzUx5JgrpW3FQAkPqfvtup
	pLAe6HUavPcA8aKcbN0YO7MRK/F7XsXkDlCjs/vF05Y4hKT4fW8tDEEZ6k/NjQ==
Message-ID: <cfe2ae3f-36d3-45dd-8f1d-3c7d9d152782@mailbox.org>
Date: Wed, 2 Dec 2026 04:04:34 +0100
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
Subject: Re: [PATCH] PCI: rcar-gen4: Use maximum link width from driver data
To: Koichiro Den <den@valinux.co.jp>
Cc: linux-pci@vger.kernel.org, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Magnus Damm <magnus.damm@gmail.com>, Manivannan Sadhasivam
 <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
 linux-renesas-soc@vger.kernel.org
References: <20261129154412.278616-1-marek.vasut+renesas@mailbox.org>
 <aw1U2PGV_BPVb_j1@z790sl>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <aw1U2PGV_BPVb_j1@z790sl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: e44e971bcb1d04b4457
X-MBO-RS-META: bxxq8irgpypqej615xxbae4ggsjrs3th

On 11/30/26 12:14 PM, Koichiro Den wrote:
> On Sun, Nov 29, 2026 at 04:43:58PM +0100, Marek Vasut wrote:
>> Stop hard-coding comparison with a magic number, instead use maximum
>> link width from newly introduced .max_link_width driver data field.
>> Note that it is not possible to invoke dw_pcie_link_get_max_link_width()
>> to read out the maximum link width out of the controller registers,
>> because the controller is not yet initialized enough for that to pass
>> in rcar_gen4_pcie_common_init(), therefore the driver data approach.
>> No functional change.

[...]

>> @@ -263,7 +264,7 @@ static int rcar_gen4_pcie_common_init(struct rcar_gen4_pcie *rcar)
>>   		goto err_unprepare;
>>   	}
>>   
>> -	if (dw->num_lanes < 4)
>> +	if (dw->num_lanes < rcar->drvdata->max_link_width)
>>   		val |= BIFUR_MOD_SET_ON;
> 
> I just noticed that bits[1:0] of PCIEMSR0 are reserved on X5H, per 90.2.2 of the
> X5H UM (both for 1.0 and 2.0), which says "These bits are read as 0. The write
> value must be 0."
> 
> X5H has used rcar_gen4_pcie_common_init() since 3283c4db6009, so it looks like
> we already write 1 to bit 0 when dw->num_lanes < 4. This patch would do that
> for x4 too. If my concern is valid, perhaps we should skip setting
> BIFUR_MOD_SET_ON on X5H in some way, perhaps as a prereq fix for this patch?
> Please correct me if I'm missing something.

This is indeed a valid point, and I have now posted a fix [1].
PCI: rcar-gen4: Configure bifurcation only on R-Car Gen4 SoC PCIe controller

Thank you !

[1] 
https://lore.kernel.org/linux-pci/20261202030253.135982-1-marek.vasut+renesas@mailbox.org/

-- 
Best regards,
Marek Vasut
