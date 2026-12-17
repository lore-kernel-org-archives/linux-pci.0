Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.26.158.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540092;
	b=34i+1NDGCSzJMkIz3wuVdbGJchmX/kGKXAkUYdU15DIgzBVIj2rywwPCadWdLisi0ASx
	 B3Opk1+FYAHp4z9EMO78qOLp0CyJbr0tYp3pAGmxLXatbcAZkDvExQkAneigdU4hGX6om
	 q/aLEXeSluqQw9RvvQw7cVK/tFTAGLj/C6n0EegknS/8oUUvE8hdJ21n1ZhZe5hwYC1Jm
	 6SX2KU+moihnO3Z2y8SlEPtRgDHEyC+gefLJyyw0PiJpGGKlPnV22ZstjohadYiUNLCpN
	 H/Lfn87/9BNFbnlPmrul20snbqzWwb9pMjNfrbMQfQve9uLm6YEzAvIEo9EMCkwHkQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540092;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=NgBT1u9aUlhLGUPUPR6Zl/ZE2AX3YrYw1ZEBNGBEOfo=;
	b=n+SAGeikYLVZnwlXO4qDXICJM/Z3dwHF4lzWJV00CVz6JDWAZcnyO28zhUUPOMZC4j3g
	 59EUd+9dETmSS/FQKd6vOmMzLTu0nXNSDboDqSelkK4dVeH16mLi/F/rV6ppF6/Q/ptQg
	 0Ku0q7hB2/kSFqDyQGCWFucxh9Tn5/zCz+0knCRIoZj5ZJYthU1OEBA3Dzdtsl4DKAUy3
	 LbWvWaO/93NKgG7iFBJVOEbGTWs39EV8y/w817lY6lkxVvF8Ju2C3WS3o5Md4/ri0cUrJ
	 +EkfJehQCsMC8b97gckE7EH+OV4171RMhw2AqWrf6MDTYO6fyLHL4Q9V2rQEClwJQVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=delta4.net;
	spf=pass smtp.mailfrom=delta4.net;
	dkim=pass header.d=delta4.net header.i=@delta4.net header.a=rsa-sha256 header.s=dkim header.b=SXmou2ux;
	arc=none smtp.remote-ip=193.26.158.167
Received: from mail.delta4.net (mail.delta4.net [193.26.158.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F484606A31D;
	Thu, 17 Dec 2026 20:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F484606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=delta4.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=delta4.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=delta4.net header.i=@delta4.net header.a=rsa-sha256 header.s=dkim header.b=SXmou2ux
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A0EB960E1F;
	Thu, 17 Dec 2026 21:41:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=delta4.net; s=dkim;
	t=1797540083; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=NgBT1u9aUlhLGUPUPR6Zl/ZE2AX3YrYw1ZEBNGBEOfo=;
	b=SXmou2uxVdtD5kdKP7JzliwtqSFRg2YGl/H29DaVqbNdmptZlrO/KPb26SJdn7lkwbASvQ
	Epfhyo7JE6on9/uj9hczUGHk0Sb3LlRacqtENgaxoeL85Mm9bLdZjJFCAZ73e0yzZpsGrn
	kX/7JM0fdMYvxc92pCEt4cRreDjkQrpK9bl5Xu59roGdx4Pj2xXcyPbWMhS1fowVpZG7IP
	UZvOOrVaCDuFtIuNIe9Sn1CNMl5QFtm+q6txZ/0cx4iss9Tdt1rejKJ783qtvANM/XiWCn
	DSSlXhKCKPouN9ON7f/8BAAP/xmBywOor2mZYMomlQoPkSxXK2WQ5g1hIUy4aA==
Message-ID: <19e4468b-2a54-42f4-be26-b32d0120d6ab@delta4.net>
Date: Thu, 17 Dec 2026 21:41:19 +0100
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
To: Mario Limonciello <superm1@kernel.org>,
 Michal Pecio <michal.pecio@gmail.com>
Cc: "Neronin, Niklas" <niklas.neronin@linux.intel.com>,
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
 <f117610d-b06b-4973-884e-2d63798a3470@delta4.net>
 <fe4aee42-9251-4c74-9687-c215f38fe10b@kernel.org>
Content-Language: en-US
From: Philipp Plocke <philipp.plocke@delta4.net>
In-Reply-To: <fe4aee42-9251-4c74-9687-c215f38fe10b@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Mario,

 > Does this work?

No, 2 of 2 warm reboots on top of v7.4-rc6, back after about 30 s,
same as without it.

As far as I can see the call can't take effect at that point:
device_shutdown() does pm_runtime_get_noresume(dev) ("Don't allow any
more runtime suspends") before it calls the bus shutdown callback, so
pm_runtime_suspend() returns -EAGAIN. I added a print after the call,
the output was the same in both runs:

xhci_hcd 0000:06:00.4: pm_runtime_suspend() = -11, usage_count 1, D0
xhci_hcd 0000:06:00.3: pm_runtime_suspend() = -11, usage_count 1, D0
ccp 0000:06:00.2: pm_runtime_suspend() = -11, usage_count 2, D0
amdgpu 0000:06:00.0: pm_runtime_suspend() = -11, usage_count 2, D0

The line for 01:00.0 didn't reach netconsole, as in the earlier
tests.

One earlier result that may matter here: xhci_hcd.quirks=0x40000
(XHCI_SPURIOUS_WAKEUP), which makes xhci_pci_shutdown() end with
pci_set_power_state(pdev, PCI_D3hot), also gave 2 of 2 warm reboots
on v7.4-rc6.

If you want to try a version that drops the usage count first, I can
test that.

Thanks,
Philipp
