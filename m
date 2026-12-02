Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245773;
	b=ZJqxRbUITonAuIEw+7x16EtVWAyTVb+IYJr24Ty53Wq4jcnoOrwwvxuPuEBf5zK4mjFO
	 1TuzCTro/045rjZLMZanpw5RkPB+WklvutR0GAvbk7ZKPyMOEKgM8bt/m+8YkarUzf5xx
	 E9++66+UOGYHXI1qKaXpzBT7tVBKGguW5ubIP/oIBmsaeTLCOEpnQc9O1OUsa6zezqOpq
	 I1VtoPx53GhRUtWGv1vWEDQN+Dkp0iZJwZEswWzCrOOFB204tf6a2S1VHjx++lWT+lvc6
	 bpff0UihvE8+Ha6O7ve2rjhgmfSf7lW9nD26pFa3GSbDPr6ulDbq9sdHgd3mJhNYWJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245773;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=CmOKdKbnM3tygXUmn7X28HzBWcIjA1Cdd2aF37k2bPw=;
	b=ChaPCQh+wpu98aXsEoGZX89fgSfC8rm6wVpN/aQzVEXNWqsGrDnzSPnAFIfUX9Rtud8N
	 +9VJv7ciNbr2vgcPzpk3RA1oe33B5iXP/q1MaJQ8xJzuO5MqoWM787YMyifkj519E7fcN
	 tedxTrolhoV+g088g0xdRKnnGd2kPpgTJqJWzIOl5FYZqYCcxGmctrFCCRmLwcLtVoeDz
	 +VYHW3Qf0Q36DXPnm25XCpicZ678V8VykZYIq2y5EqLzChZtF8HlAZJ04XLJ9LcoJPCqH
	 owAUJrHqTLFz3diLuQMKzuuxqZWVwNORgHGFE/KqATel8+JS46iVcsTnazWOaYdVpdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=MASOl0++;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C658606A32C;
	Wed,  2 Dec 2026 21:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C658606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=MASOl0++
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jfr3s4fc9z8swK;
	Wed, 02 Dec 2026 22:09:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796245769;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CmOKdKbnM3tygXUmn7X28HzBWcIjA1Cdd2aF37k2bPw=;
	b=MASOl0++Qs4bPnIvoyOK7l5Xa4xdg1hzAGRVSySNzn7nB2aP6+gxThSOmUkHImw49A0Hpr
	Fpu4ZDGnYZ4HHGiQQEFwvwIY/JsuZs1pUWMApNkp9vlSRc72HJNukpj5jlf4DYdY1hN/FQ
	Nx2lKL2s++J7KN4GF9D7lOZZcCR5UZ7GPohyvfBuBkF9Ft7xPCemhhwojNPZpt63/2QOWS
	gWwiRt+dVPIK1qSY/qkO2SlHM5UVdv9WrQPLCSQFRm7mNp/bT7Orh7V/4UuefdDUHWsBl8
	oe1zXbMBv6Qa2+iZeOsLG8ZDSm90f0zm83v8G9NsuYuHsqAFePk84nsVi6nwpw==
Message-ID: <50c4e389-1664-4fc1-9034-f59b8351aa64@mailbox.org>
Date: Wed, 2 Dec 2026 21:12:41 +0100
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
Subject: Re: [PATCH] PCI: rcar-gen4: Set SRIS mode in
 rcar_gen4_pcie_common_init()
To: Koichiro Den <den@valinux.co.jp>
Cc: linux-pci@vger.kernel.org, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Magnus Damm <magnus.damm@gmail.com>, Manivannan Sadhasivam
 <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
 linux-renesas-soc@vger.kernel.org
References: <20261129154135.277882-1-marek.vasut+renesas@mailbox.org>
 <aw0wuZd7GEyuH6R1@z790sl> <acc0d399-cb0f-4dc0-833f-ec64315266aa@mailbox.org>
 <aw_hWjIxZp3WoNhw@z790sl>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <aw_hWjIxZp3WoNhw@z790sl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: d6n63hgadrczuzm7kea37co3wqhrbj3e
X-MBO-RS-ID: 81808cceaa46c814957

On 12/2/26 3:54 PM, Koichiro Den wrote:
> On Wed, Dec 02, 2026 at 04:10:57AM +0100, Marek Vasut wrote:
>> On 11/30/26 9:34 AM, Koichiro Den wrote:
>>> Hi Marek, thanks for informing me via cc.
>>
>> Hello Den-san, gladly, thank you for your good feedback.
>>
>>> On Sun, Nov 29, 2026 at 04:40:52PM +0100, Marek Vasut wrote:
>>>> Except for R-Car S4 variant of this controller, all other variants of
>>>> this PCIe controller set PCIEMSR0 APP_SRIS_MODE bit as part of their
>>>> .link_up callback. Simplify this, introduce .sris_mode flag in driver
>>>     ^^^^^^^^
>>> nit: is this a typo for .ltssm_control?
>>
>> This should have been .start_link , which yes, invokes ->ltssm_control .
>>
>>>> data and set it for all but R-Car S4 controller, and then set PCIEMSR0
>>>> APP_SRIS_MODE bit based on this flag in rcar_gen4_pcie_common_init()
>>>> already. Removes one read-modify-write round. No functional change.
>>>
>>> For R-Car Gen5 PCIe4, is this really no functional change? If not, would it be
>>> better to split the Gen5 change into a separate patch?
>> Looking at the input from Niklas, I think this entire patch will be
>> superseded by something even better.
> 
> Since I believe this was meant as a clean-up, I agree we can wait for the
> generic binding to settle. Thanks!

Likewise, thank you for keeping an eye on these patches!

> P.S. Just thinking out loud about S4 and Niklas's RFC v2...
> As you might remember, I've got two Spiders connected at a remote site, one as
> RC and the other as EP. Going by the schematic (around R377/R378 marked "Do not
> stuff"), I'd expect each board to use its own REFCLK in the stock configuration.

I was always wondering whether you modified those S4 Spiders somehow, or 
whether you simply connected them with an Oculink cable. I have multiple 
M.2-to-Oculink adapters here now, but I never got around to figuring out 
what to do about the clock lane, especially on the EP end.

> The link still comes up with the S4 driver effectively following the "Common
> REFCLK" branch in Figure 104.5 of the S4 UM. The same figure shows a single
> "Separate REFCLK" branch for both SRNS and SRIS. The host can supply REFCLK at
> the OcuLink connector (pls see c588e1c9846b for the GPIO control). Since a
> different endpoint may use that clock, I'd imagine we'd leave refclk-mode
> unspecified in the stock Spider host DTS with the binding as proposed in v2.

For Spider, I agree. Also, I think we might need to model the oculink 
connector in DT, with its clock (control) property to enable/disable the 
PCIe clock on the connector ?

[...]

-- 
Best regards,
Marek Vasut
