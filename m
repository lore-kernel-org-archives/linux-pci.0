Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181069;
	b=vllbGlThUGEfaeUFo6XKVPRfrQiNxyb9RyO4fFop/ivJc5oeXI35Q/l8+wQ7ItT8cKIi
	 rH4VxhHAsXBgokNU6Jw5l3npmsvpCKYgf7wPxk6Pt1pyT/R8JubVz8NDtaOVMFINd7I96
	 AW25whnBpcMcCeDyJMV/kOKJxWKWaH8OXPwXCeoxk4flOUnkh1p0QXyk3mS8WXXLg0Org
	 jymQo4WKTzjQz56Wv8PXZXMHSh8dI7dzXhieb+gpqGtZbxYGpSGoU0jKcjzXkjg0Bru1m
	 fr7fdj0W7Qoh5oweoBMaOeBmwwQ7AV6LhrM6lBECcFjAhyK4c3Dv8GD+RP3g0tckpVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181069;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=6K6YOuFv1sHLMr8UqDU2zcfX54UIY6FkHyaoygUdZXM=;
	b=P3bNhm0GFP0eTXUxzLtVrQ+Gb0PUJjZu9z/RyJfUljkL3UFeIE7XE8r7+JlgWfa9zvMj
	 1j2+X8HBfi06kgHyymogsMuF82akqDlRmziEbNTxsdzmVSZ73JSWcbU4w9OqyvM5c2S1L
	 ko0Y6ux6EsUCp6JdhDlOuahb7++djqEkTkRyevGy1r5Nyp7C+d9/Ngyz6jWY1P/pHP46I
	 ZUNXciQGc6Wfs3ftEAFsF27y7qrh6Dj1cJpYfJNQ38G7F2/Pk+2GAJateJtzMzoYD3DAN
	 9AhzdCKh+P3aqNYfyq+kwssaslBFDy8o8xF3JltymD5acAzA2j0IV1KrwNCzeoBsN9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=lljksOcx;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC88C606A322;
	Wed,  2 Dec 2026 03:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC88C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=lljksOcx
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jfN7R3W3HzMlvl;
	Wed, 02 Dec 2026 04:10:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796181059;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6K6YOuFv1sHLMr8UqDU2zcfX54UIY6FkHyaoygUdZXM=;
	b=lljksOcxY4jzP5UJr/y3YW3lQA269Y+shChqQzqCIwmAKLvh9SmPGBpN8z8VHsddTDcSHu
	WNekdlGItJEXbGNu6imdhLXBqdqUZ4ZXKfScm10lhu6yqgjmVVjC0Azhl3RzQZD+6zTUb0
	ok6rK3+TIwy2smQ6cCyJS63vbARMAc90akR1nf1NgFOjEucoHxo5XiiP1j+wMeBdMtq2WV
	/htZoBVRzdpobVTyw0fGMCTNjaW0M0J0IZ0kvV6mq9aZBnmcFB9cPhNTYYL0WC8mDkZLvD
	4OFvMSnLfgNmyvAXPJOUBrxrHCLien8uE75v12iXNnOD6vE0dyxyn/2i+Xe1oQ==
Message-ID: <acc0d399-cb0f-4dc0-833f-ec64315266aa@mailbox.org>
Date: Wed, 2 Dec 2026 04:10:57 +0100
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
 <aw0wuZd7GEyuH6R1@z790sl>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <aw0wuZd7GEyuH6R1@z790sl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 89666b2cc5bc7a55e36
X-MBO-RS-META: m9r1k1a76y4w85bfu6k698otjt1z5dfp

On 11/30/26 9:34 AM, Koichiro Den wrote:
> Hi Marek, thanks for informing me via cc.

Hello Den-san, gladly, thank you for your good feedback.

> On Sun, Nov 29, 2026 at 04:40:52PM +0100, Marek Vasut wrote:
>> Except for R-Car S4 variant of this controller, all other variants of
>> this PCIe controller set PCIEMSR0 APP_SRIS_MODE bit as part of their
>> .link_up callback. Simplify this, introduce .sris_mode flag in driver
>    ^^^^^^^^
> nit: is this a typo for .ltssm_control?

This should have been .start_link , which yes, invokes ->ltssm_control .

>> data and set it for all but R-Car S4 controller, and then set PCIEMSR0
>> APP_SRIS_MODE bit based on this flag in rcar_gen4_pcie_common_init()
>> already. Removes one read-modify-write round. No functional change.
> 
> For R-Car Gen5 PCIe4, is this really no functional change? If not, would it be
> better to split the Gen5 change into a separate patch?
Looking at the input from Niklas, I think this entire patch will be 
superseded by something even better.

-- 
Best regards,
Marek Vasut
