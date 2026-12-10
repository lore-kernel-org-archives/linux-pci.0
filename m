Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865258;
	b=tx0od7E3t9YMl2nBqPfT1Eyfh9pK+GXDhzEC9jWEFq5w6tZEWi13uY8lyHGhEXxgnw5P
	 MwlHMLq125I6j0xqNjTRT8bJxPidk2SVhRWgoTnCeYODB6tABoLveWrQ3Qpw+tUUCQb6+
	 c0jZzU0hbEUACnTlNQLD14ph6oYGIHBH4gCLhkk///btCcqiL5az0MFWdT447mxAUrPpy
	 7/Pf7wpSbrTLtEo7wvchNGTyNsvtLw0imrM4fJLkF5k5y/SutphOydN32gebFjfC7ExPv
	 Rwpxgyk/2hN7V9FklnCeFc2Wpw/EUy2e54q1JYkQQHuEj12BK9kFvKjypkdYekyXN5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865258;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=7myx53k8zXO+Cx0qdxje73d3MXG9iYDW33YY9wWuCrA=;
	b=1G2Wjn6iFRztqxtplGxu5kWl6cSXZlR9QTlXcjBm9gjqM4g3FlC1MQ3mgDQ4Bppp2K1w
	 jyTLJa6zQGRUdj+mQJv9B/+YYb0eSYOXZWqLcSprWD3Q6ZslTBxbm/ws0n0pR3F644R3A
	 dp5OOPp7DWfHT1VWF0v7NAH5UjEIf42sL6KHqosb21wA6ub7hzg4P4Euw2vln2E1AZ/8m
	 YI44UFZbUqE9lj+DvAazzRqmT5yPdLVuQZ+OPoPkld9gVgIhGTql/MGgTNefDPp5fPpoR
	 YenpdXz4nZH8zFm7DX4IMlNMKZaq0PUdaDVDOjYME2/3/+bAPO+UMOEP7qG4aJMY0mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=MEVJ2WJ8;
	arc=none smtp.remote-ip=160.236.52.138
Received: from mail-m16023652138.xmail.ntesmail.com (mail-m16023652138.xmail.ntesmail.com [160.236.52.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73744606A323;
	Thu, 10 Dec 2026 01:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73744606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=MEVJ2WJ8
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 705e24cbd;
	Thu, 10 Dec 2026 09:14:05 +0800 (GMT+08:00)
Message-ID: <9e980b9d-5f94-40d7-96bc-9d7751f958c9@rock-chips.com>
Date: Thu, 10 Dec 2026 09:14:01 +0800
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
References: <20261209235701.GA1694774@bhelgaas>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261209235701.GA1694774@bhelgaas>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25d83c09d03a4kunm7d08732d10db9f
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQ04ZSlYYTU4aTRpOQk
	pKQ0JWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUJCSU5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=MEVJ2WJ8MBGGoSDiI0df5+rUujV2Q85MkPIDtC+fhX6NT/Bw/aQQJDgNR9RLcr2EAYuZJsXax9Ox1dFcotbbvHITne+o2kVoPO7qDZL0BAMkJuBxo6cXq8K3f1h9gVATWtV7r4GEjaqSOOtmr/ObLO2Meco7y2A3Nsk5vra2xJc=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=7myx53k8zXO+Cx0qdxje73d3MXG9iYDW33YY9wWuCrA=;
	h=date:mime-version:subject:message-id:from;

Hi Bjorn,

在 2026/12/10 星期四 7:57, Bjorn Helgaas 写道:
> On Wed, Nov 11, 2026 at 12:18:21PM +0800, Shawn Lin wrote:
>> dw_pcie_suspend_noirq() invokes the optional host ->pme_turn_off()
>> callback but ignores its result, so a platform that fails to send
>> PME_Turn_Off still has the link brought down as if the handshake had
>> completed.
>>
>> Turn the callback into an int returning function and propagate its
>> error from dw_pcie_suspend_noirq(), matching how the generic
>> dw_pcie_pme_turn_off() path is already handled.
> 
> This tells me what the C code does (propagates errors).  What is it
> telling me in practical terms?  How will a user notice this change?
> 
> If the PME_Turn_Off handshake fails, we previously ignored the failure
> and brought down the link?  And something bad happened because of
> that?
> 
> And now we don't ignore it, so when the handshake fails we *don't*
> bring down the link?  And what does that mean to a user?  System still
> suspends but uses more power while suspended because the link remains
> up?
> 

"handshake fails" here doesn't mean "the endpoint didn't ack".
The callback only reports whether the controller managed to *send*
PME_Turn_Off at all (Rockchip step 1; Layerscape PF_MCR_PTOMR never
self-clearing).  A missing PME_TO_Ack or L23-ready is separate and still
non-fatal, just logged, per PCIe r7.0 5.3.3.2.1.

Old behaviour: the result was ignored, so we still did
dw_pcie_stop_link() and completed the suspend.  The bad part is that we
then power down the RC/link without ever notifying the endpoints.  On
these platforms the RC may lose power during suspend, so endpoints that
never got PME_Turn_Off see an abnormal link-down and may not come back
correctly on resume.  The user got a "successful" suspend and a broken
device afterwards.

New behaviour: the error is returned before stop_link/deinit, so the
controller is left untouched (pci->suspended stays false, and the PM
core skips resume_noirq since is_noirq_suspended was never set).  Since
this is .suspend_noirq, the error aborts the whole system suspend: the
machine stays awake. It does not suspend with the link up and burn
more power.  The user just sees suspend fail.

This also matches the generic dw_pcie_pme_turn_off() path, which already
aborts on failure (-ENOSPC/-ENOMEM).  Happy path is unchanged, and
endpoint timeouts keep the log-and-continue behaviour.


