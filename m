Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.26.158.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528190;
	b=xnWt73NGM1yqnGgAgqDaM79lYwiqyYPZkIhYrLP4eVWlpFafRSFWulXkXOV9u4Q4GKfF
	 IxsgMYZwbQJCpxZaGAJirQ8oh+qBllLB9mLBdq7mRggGQ4PW6XFowa1+dtx/okI0toLzm
	 T3ySQsPwwc8taVzmdRNOX8vYuofX8rlZjxWoPZgN2blnMNCiKqMNyT5VFuSdlZZp49NI/
	 OtA+unOgvF8CGdbWYTI/N17Uecvtxt0huSV2h7mfZLb3WU2phMgKtDiAxGfXC9yGoSJ3G
	 eyPYAcvE1FUhMC4NuNF89cK0D867SOnDBfT3KVRUyLp9YbqqDsPJgFOnATfWoG1aplA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528190;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=9h20mix06ISMRRCD3Ok65p8VLc/ibOWEpzmzuqFE2i0=;
	b=wmZfTid8oqs8+eL7Eo5aaBfk0iGrPduOrywW2EDAD88anpOP8uAn1t8MAFk3TyefKzwn
	 VbS5OJtB76CV6pbABA2Heb3P0UKmHJ4m+SR2uZBVSJJatMqrClmltagSruMkG9Z1Pr13v
	 tHG90wgnKcRgpT4lStc7RrMiUvplNMWOUmn9ashdfX6qCeQLGL0uZazO8zP7C8pibMB/a
	 7iTByNOeWf+YGypDaua4ndu8epOyNOFebdMJiDAs7J8yo4tqI6TdKwryXTDa8M0X5XyQI
	 qXZ/liuGoqIJdqNEdXe4EGgpg97uUajZ37+7PbfJwvU4av8TBLCgj/McaOWvSb3pE8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=delta4.net;
	spf=pass smtp.mailfrom=delta4.net;
	dkim=pass header.d=delta4.net header.i=@delta4.net header.a=rsa-sha256 header.s=dkim header.b=O0skHgp8;
	arc=none smtp.remote-ip=193.26.158.167
Received: from mail.delta4.net (mail.delta4.net [193.26.158.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83967606A339;
	Thu, 17 Dec 2026 17:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83967606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=delta4.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=delta4.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=delta4.net header.i=@delta4.net header.a=rsa-sha256 header.s=dkim header.b=O0skHgp8
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BDC34608E7;
	Thu, 17 Dec 2026 18:23:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=delta4.net; s=dkim;
	t=1797528186; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references:autocrypt;
	bh=9h20mix06ISMRRCD3Ok65p8VLc/ibOWEpzmzuqFE2i0=;
	b=O0skHgp8qMu73P8ABpI7ux+nZ9sKe2q9W+LVV9sXppqbcjjXMdYCcLY2f3m8kSLJ1hXzHZ
	vA/8kqq1WF1ertqQzkacVPA+kAImK+jwvvKIdxH865aRPi5N39uVzFOwsKInyx+JyCTYbL
	uXSsL/r+xwb4mL2cCJjqkoC1zIzpbuprZ2IsQEBDcOWvGRuYW51yEK4yt3LTMd1Rq7SNL1
	Z/wO3ep41A5KffdVppu3haTCTIxRCqdN5wOYtJQH5n64fBoCl37P6KoDoAzp4jjADIVjH+
	yOZV9jjkRnQDjFyO/cgv2Hie+kUc6vop8a1yzhvVDQG6hM3q4oZq0K58HmPCEg==
Message-ID: <f117610d-b06b-4973-884e-2d63798a3470@delta4.net>
Date: Thu, 17 Dec 2026 18:23:03 +0100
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
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
To: Michal Pecio <michal.pecio@gmail.com>
Cc: Mario Limonciello <superm1@kernel.org>,
 "Neronin, Niklas" <niklas.neronin@linux.intel.com>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Mathias Nyman <mathias.nyman@linux.intel.com>,
 Augusto Caringi <acaringi@redhat.com>, linux-usb@vger.kernel.org,
 rishabh.jain1198@gmail.com, gregkh@linuxfoundation.org,
 "open list:PCI SUBSYSTEM" <linux-pci@vger.kernel.org>
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
 <20261211194613.1558106-1-acaringi@redhat.com>
 <e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
 <4e8058ec-8e92-416a-a253-22b1835f79ae@delta4.net>
 <01d8b575-51d8-4783-b5bb-27a5e40422c8@kernel.org>
 <32b7eebd-df52-42d3-9edd-c01ced6ad5ea@delta4.net>
 <45971b55-6e2f-4f9c-9abd-d3911777fa76@kernel.org>
 <b423eeb5-c8c4-4c48-806f-29b5a2a5a76d@delta4.net>
 <83d130ff-0bdb-4961-821d-5c70cf126282@linux.intel.com>
 <c915206b-8c5d-4059-9191-5e4dfc9f4c5d@delta4.net>
 <5163ddbe-9578-410f-b187-a2a4e8ee8ff2@linux.intel.com>
 <eabf6d9b-4c77-4562-909a-86bba1cc41a3@delta4.net>
 <cb2bc04d-0536-4569-86d9-7b985e87c64b@linux.intel.com>
 <20261217122801.636af6bb.michal.pecio@gmail.com>
 <600c561f-74e9-45b6-a085-4a5e372b8fb0@kernel.org>
 <62c4fc91-c104-4e30-9342-18ae4f9b916e@delta4.net>
 <20261217181101.62faeb4e.michal.pecio@gmail.com>
Content-Language: en-US
From: Philipp Plocke <philipp.plocke@delta4.net>
Autocrypt: addr=philipp.plocke@delta4.net; keydata=
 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
 u3N7n07B
In-Reply-To: <20261217181101.62faeb4e.michal.pecio@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Michal, Mario,

 > What's the runtime PM state of this controller when bound and
 > unbound?

On Debian 6.12.122 (OS owned commit included):

   bound:    control=auto runtime_status=suspended power_state=D3hot
   unbound:  control=auto runtime_status=suspended power_state=D0
   rebound:  control=auto runtime_status=suspended power_state=D3hot

So with the driver unbound the controller is in D0, and unbinding it
before poweroff avoids the warm reboot. In an earlier test, keeping
it bound with power/control=on did not.

 > In such case we could try setting the bit on suspend and clearing
 > it on resume

This machine is a KVM host, so I can't easily run suspend cycles on
it. I'll leave that one to someone else.

Mario, your series fixes it here. Both patches applied cleanly on
top of v7.4-rc6 with the OS owned commit still in place,
CONFIG_HIBERNATE_CALLBACKS=y, and my local workaround (unbinding
xhci_hcd from a shutdown hook) disabled. Same kernel image for all
runs:

- default (hibernation callbacks): 2 of 2 clean power-offs, the
   machine stayed off until woken via WOL. Reboot is normal.
- shutdown=legacy: 2 of 2 warm reboots, back after about 30 s.

Since the fallback path behaves like shutdown=legacy, the clean runs
did use the hibernation callbacks.

I didn't combine it with Niklas' patch: with your series
device_shutdown() is skipped, so xhci_pci_shutdown() and the code
Niklas added there never run.

Tested-by: Philipp Plocke <philipp.plocke@delta4.net>

Thanks,
Philipp
