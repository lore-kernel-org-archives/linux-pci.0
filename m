Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=204.191.154.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349486;
	b=1i+cIgPjuA05vQ/9ev1iXuVbYvoA8sIcnDnvZhQZzamyENxgI6HjDGk9kQ5o1nrvolTg
	 47CnALjqgLvWU0V7Exrf4nBkxDAHtBdfxFFXJV7UvzXGk18ducOmP0MGLbkW/1+pw7QPv
	 pV9+mrPTJKQaZ1sUgHL5maRaoB41Vi6+817/fNa6MceWE1cr7GBZoBBrB3UMv25KSto2j
	 DANodtVLNbcPCNGDxJcV+cWz0ntjUlZx8SSepCN0gobne8bTy5315p4BAKSGgv95XY5ps
	 c9xlBaifpMc5Dy2Q9B3EveMpVxBdk7qXwNbb3sJPK/kL+LPwZICI8wsE/w0kFrA4y6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349486;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-SA-Exim-Connect-IP:
	 X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:Subject:X-SA-Exim-Version:
	 X-SA-Exim-Scanned;
	bh=UGi+9J7uYEYEWR9Vs+za78UbImuntnQvaAtZOngH6YA=;
	b=KxzErz2nRKAX4X0FnuW0noJwt8o3x20RQhd6vrIbQSoF8dwq6zu4zgANdqx7OQh8Cn8k
	 tVob64OaIJmi4VoF5ObJmfADgzcgILBZk0eNJSfN+nuMDlES4y0/QDCOvTTP2szaZI156
	 4gXvt8ehQD5lZSRBHKdkLlHUlaw/7FMx4qsktTHHashtCStHE339kXkK7yKPJ34gS3ePW
	 cfkl7gpA+kyvVKo9r6pzyjoBzmfY2YbwprP5DSorvpOwNfHWUmU/yjaLkNvtdw3Oq4Fls
	 IuesLXTdQmCGW6d3UpyN8IUw6M9n3UFPbFg+LCfMbPyaURt+4+u1q5c+baeJthjsTKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deltatee.com;
	spf=pass smtp.mailfrom=deltatee.com;
	dkim=pass header.d=deltatee.com header.i=@deltatee.com header.a=rsa-sha256 header.s=20200525 header.b=TCHmaGW7;
	arc=none smtp.remote-ip=204.191.154.188
Received: from ale.deltatee.com (ale.deltatee.com [204.191.154.188])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A84760A260F;
	Tue, 15 Dec 2026 15:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A84760A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=deltatee.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deltatee.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=deltatee.com header.i=@deltatee.com header.a=rsa-sha256 header.s=20200525 header.b=TCHmaGW7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=deltatee.com; s=20200525; h=Subject:In-Reply-To:From:References:Cc:To:
	MIME-Version:Date:Message-ID:content-disposition;
	bh=UGi+9J7uYEYEWR9Vs+za78UbImuntnQvaAtZOngH6YA=; b=TCHmaGW7d/yqe6db3ShGt9w3MQ
	65fXcwHsPa4+MjSAKHANgpVuB35WBpUgoXSv34eSqVSL5ntizCWpGQlvAnZBTTiHucT0QXsrKIGYm
	isY+/PDa7Oqa37bX8LsFapnUs1DQxNZ2WBGxUluRYUD6d0RfsogeKTVC7lMg4Z/ZY0AIEbSjyIkxx
	FfyaIyI8DBRIAPFSENJAE6sq4rGHmWb3+WmYQXrBsAiCaB2Z/Msrq9ixEFx+ntrdO68B4iE042O+h
	CBtQeVL/oUonSbNnNsowkuqlj01i5d09eHe1AqgBAMmNRtbWkqe6Fg16pzvMruAz9qDQxoGHGCzYa
	CRuxtafw==;
Received: from guinness.priv.deltatee.com ([172.16.1.162])
	by ale.deltatee.com with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.98.2)
	(envelope-from <logang@deltatee.com>)
	id 1xdUhi-00000000kxg-0GPb;
	Tue, 15 Dec 2026 09:44:39 -0600
Message-ID: <3ef98c9a-5518-421e-a3b7-26e4eab5a16f@deltatee.com>
Date: Tue, 15 Dec 2026 09:44:36 -0600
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
To: Vinod Koul <vkoul@kernel.org>, linux-kernel@vger.kernel.org,
 linux-pci@vger.kernel.org, dmaengine@vger.kernel.org,
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Frank Li <Frank.li@nxp.com>, Kelvin Cao <kelvin.cao@microchip.com>
References: <20261103170033.471034-1-logang@deltatee.com>
 <179733827188.276377.8279442563344514766.b4-ty@kernel.org>
Content-Language: en-CA
From: Logan Gunthorpe <logang@deltatee.com>
In-Reply-To: <179733827188.276377.8279442563344514766.b4-ty@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-SA-Exim-Connect-IP: 172.16.1.162
X-SA-Exim-Rcpt-To: vkoul@kernel.org, linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org, dmaengine@vger.kernel.org, bhelgaas@google.com, Frank.li@nxp.com, kelvin.cao@microchip.com
X-SA-Exim-Mail-From: logang@deltatee.com
X-Spam-Level: 
Subject: Re: [PATCH 0/2] More switchtec device IDs
X-SA-Exim-Version: 4.2.1 (built Sun, 23 Feb 2025 07:57:16 +0000)
X-SA-Exim-Scanned: Yes (on ale.deltatee.com)



On 2026-12-15 06:37, Vinod Koul wrote:
> 
> On Tue, 03 Nov 2026 11:00:31 -0600, Logan Gunthorpe wrote:
>> These patches add some missing device IDs to the PCI quirk and the
>> dmaengine driver. The same device ID was added to the main PCI driver
>> back in commit 5e6c21c56998 ("PCI: switchtec: Add Gen6 Device IDs").
>>
>> As, like last time, these patches touch both the PCI and
>> the dmaengine tree so I'll humbly suggest that they
>> go through the PCI tree again.
>>
>> [...]
> 
> Applied, thanks!
> 
> [1/2] dmaengine: switchtec-dma: Add Gen6 secure device IDs
>       commit: dc7738e34f33bf2b9388004b2ae86ca87a2e0c6d
> [2/2] PCI: switchtec: Add Gen6 secure switches to NTB DMA alias quirk
>       (no commit info)
Sorry for the confusion but I'm pretty sure these already were accepted
in through the PCI tree.

Logan
