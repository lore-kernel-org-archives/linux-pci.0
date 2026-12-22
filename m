Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945002;
	b=n1dQ+uGJ+hwezRrVOOCQj+gYNS6a8VweGZWV1r/eS/96CeLXeJw+zy1g7jtNBG87h5Uy
	 WTkngeBSqZciWeA2zdReR+F6o3wFk3Muv5L65yDwrGLZxcXZsAR0jZAenVGHpFIBmWI0g
	 qxHByknd1FEew5g4+sFQ5gv17k/Z0QgNJXpNwztvMW2NkNoteDLLYJqIMFpWbE32WowMl
	 Hi77v7yWNjWxfDfaF9RSlL9sAklUG1tR11rmuPSVMFnTxdwXccJr+Eg8QeKc44oLSzgjX
	 divqvQM463hdtkPJcM9WksLo31nlyfR6Xvjco/300ZWdw9CjHP/tultEObsQm5YaN1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945002;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=fVztejQl9XwNUmURvFFNzcwGNfw+J/RlBGBgpvHCAOU=;
	b=nQH7WuHfWkoK4mVe1kLfe874vg0i+LrV4355he8hmNXEUfV7x1Pd56anpxXvcfcCneJJ
	 olvgcKdaTD37qDLsD7gVj9F5L32kkLTmbpdVw7NDAoB7jH21dHKXGPk5RE3rQrzwYG1H/
	 ij7uMAA0dGaWq+R7Qw+PwSaR31rAXX5MxXHzxGnIgbIIseqHCoL86zQfhhHivA6rH6uHy
	 NmzgaZhHIhleGGW10TYphT8vArp/Axfd+y2tZSN98sq0caN9VtgdmtYLgfhXXwSuMB8u/
	 z6CwDJmNDQvYgsdQh9UnFqbJGcfC1Mu8LSDvwI9rDGdEfQ1+L5hTihxnPLVkcMS+B+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b="Nts75/aY";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PNyWmZiH;
	arc=none smtp.remote-ip=202.12.124.138
Received: from flow-b3-smtp.messagingengine.com (flow-b3-smtp.messagingengine.com [202.12.124.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F343E606A338
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 13:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F343E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=Nts75/aY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PNyWmZiH
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id C733713008DB
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 08:10:00 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Tue, 22 Dec 2026 08:10:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797944985;
	 x=1797948585; bh=fVztejQl9XwNUmURvFFNzcwGNfw+J/RlBGBgpvHCAOU=; b=
	Nts75/aYZcPPmCQlGhqC+HqySgZIfGi3NBWGb+wgwQScrhfvPUFQMiLaRgjWCC0f
	l71XSYvTKC7n/nxe9Z4zlc0B2JeNkHvA2vKs1QV7soV80MC6Y2NkLc9aTP+huOlm
	xPyxDfpdMBUnTWLMyA1TZcmH/gnKVxeybSifekE1mq6dQ7LWnBSk7A2eCw8y2TuQ
	OrZ1Ydaz3gH+TXFBEPPmYvLVmpQqCKlqe5+EdaXKISs3Le3iPUIA4fMDx6yx9sYi
	v8iayzR8IBLK4zROyQ0Cpz9Sb7tw2EdC8Gvyulp80rbKEVdOJVjjpRzpXe/KIgzm
	OFUApQF8gIphPCb+pBJE3w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797944985; x=
	1797948585; bh=fVztejQl9XwNUmURvFFNzcwGNfw+J/RlBGBgpvHCAOU=; b=P
	NyWmZiHsipG0hYxxTAEnhT9hFBMfDCTHeArsOviC1XuJo3AFvp45otkVys64g/fs
	Yqx9CeYbCavk8qXM0R4hrERxWtIWnQRymCjv9RYu1WWCvn+EWITlfqnyPt+vOEKm
	j5ZAMIClOc4XCnD3G5G+WI2KWSeHi2eoKss/fNHbazhgmU4HVTXzDsvM3Q8LVDEU
	Mw4MzdF3MsESADDoQk3Twdrp8mi1fDjfpXAqGUzOesNnunxXibQlZtQa9bFypD8e
	SAfoNe9vqqBK2GaUSL5SA/6/8/gTMOGsE9LvLl+iMSepQhESi7BTXnEELJ8VaDIN
	ne1AsZDW40RK6h9Zyf7dw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797944985; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXBjaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:XBstyia2f+yY/IMCNr5aG6l9PNWgaxYykJva8Dbio/OTAmx
	WPjl+3ZyHp1PDZsP2FqAzLsw2p4/L2LNudwZXwUHWCVSkorQL6413LSPNTAdP2jQ
	H+bioyWqYXHAWJTXBy+2I1qbIGaFc8VeX1LEi5xGmJZ3njCr7ofNzp1mUnFgbcOn
	kZPlR+wZlS+kugW7we7Q+ykfseAn/xDwnyYCsXU253ZB9/67RqMFfRx8i4Sib9FJ
	os7rHPQnCya3IlzpcxhNhBP573idGNYBf1CDnERggbqpxwm2JCneJneZcdOPSQk0
	WnYP7dTFCyiKu0dVSmdqtUJ0NIVDEh6u4aXcSHg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:SzVZ5LomCLrGnR+fRJ28cUMR1toIJ5b3kSraK+c2Ytg=:5PrPOQESngV0tsJaXzuSnYWkvdMTSEBfXzfnwz5V7uQ=;
X-ME-Sender: <xms:jnYqayFw13byrZf4kaipTiifPPxHN6bmkKSo5P4fiHdf99IRPcz3Kg>
    <xme:jnYqa-I3cwCUHVHfxSwNlAPUYli9szfg54CEFRv34pSlUVKs8ySTE-13N51VNAd8L
    AhnwlFxIhsYsCV03f3JmJ7V6US87zffsb9wL_hchDdyF0Z1wAi3gA>
X-ME-Proxy-Cause: dmFkZTFxmtPlf8eMs6yXm0x4Ye/W/3cyq2RnFk+9hBoeVIvNyoBs+HJ/n+vMDY8ModaFmE
    cllHf4Ud98FuXBoCa5jDVo1+D7OpBOedtNSNWfA5n1STp+cD2O2tUt1EgsypCwFc8jZWdD
    PevfPMrJb/+s4quQTUYP9+djfBUh8xJA3JU6RgFyTFlrjUOGt9/0MOk0vtneQMBOF1an2Y
    4ZlPRNgtFUzl1hF/unQaAMpFJ5WJ89Klv3N9M/kVE2tcY+1gCjDI/u0WlQff4o35acy4SH
    GrNcbw6K6HiF0yCkfkElgY4/GK6JtNeNlatDrUL4hC+p5xx2/tqISTqfCFiZfu9OkOJzQ7
    JZZBV3KoEnGD0h9nabA2bltr0BgmrMmnm+5GhIkhRCcQihbxLm+AvfI8u6FIR72jHdmDnl
    IuE3/irBbJJ8rnmIrWKDd9L9N04+w2K99PbAufNIHD6WiLNKwZ4LFEFGNvpnUoedCJwZso
    JWjc/el+xCSNy0imLUadBrcpuqyrg6K0W1T0FGfU7lRUucwwPFq/Z+ky8CpBz4Qr6ejHad
    16FB7AbuFAL3a9ZVG39VSJtE/+xY0tqDYP2cyDro973E3gXQ9pWZYP+OlOmBWMbgpSVfJM
    RtWOkHkYQaPys0PZiVMVfzlCSKUQaVNpzYiF9JFbAGchVIDIPrIzS9aG0aGg
X-ME-Proxy: <xmx:knYqa22TUPQKFpIWLE6uPvvjJzmmSPsTTAu7S2FRDSr2kinRQd2yzw>
    <xmx:knYqaxdMg0NoCPrz5zw33LflhJEfmZm3I-ENt4Yw7SdyYVtCrh49Zw>
    <xmx:knYqaxFoPPdean5cw3mpbOXiYjSBV42bbx0M0HeS2b7MPWEcSLjA7g>
    <xmx:knYqa_rGQSmVJQKtR8mZ1weTNm1Ks7wNwI9iuFxsuPtIxzQ6S40JfQ>
    <xmx:mHYqa5YOlVB5hS-g3ysWMngPK7qxiAlIyO7fJe_eZcnhjt4-0iZGcC4_>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 9698FF8009C; Tue, 22 Dec 2026 08:09:34 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AlSFCt_DZt2J
Date: Tue, 22 Dec 2026 14:08:52 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Kai-Heng Feng" <kaihengf@nvidia.com>
Cc: "Shuah Khan" <skhan@linuxfoundation.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, "H. Peter Anvin" <hpa@zytor.com>,
 "Rob Herring" <robh@kernel.org>, "Jon Mason" <mason@myri.com>,
 "Jesse Barnes" <jbarnes@virtuousgeek.org>,
 "Benjamin Herrenschmidt" <benh@kernel.crashing.org>,
 linux-doc@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 mochs@nvidia.com, "Jonathan Corbet" <corbet@lwn.net>,
 "Bjorn Helgaas" <bhelgaas@google.com>, "Thomas Gleixner" <tglx@kernel.org>,
 "Ingo Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "Lorenzo Pieralisi" <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 "Manivannan Sadhasivam" <mani@kernel.org>,
 "Marek Vasut" <marek.vasut+renesas@mailbox.org>,
 "Yoshihiro Shimoda" <yoshihiro.shimoda.uh@renesas.com>,
 "Magnus Damm" <magnus.damm@gmail.com>
Message-Id: <a5e69860-940c-4e0a-998b-a3c2c323813e@app.fastmail.com>
In-Reply-To: <20261222081254.35582-4-kaihengf@nvidia.com>
References: <20261222081254.35582-1-kaihengf@nvidia.com>
 <20261222081254.35582-4-kaihengf@nvidia.com>
Subject: Re: [PATCH v2 4/4] PCI: Test pcie_bus_perf MRRS tuning with KUnit
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Kai-Heng,

On Tue, Dec 22, 2026, at 09:12, Kai-Heng Feng wrote:
> Exercise bus configuration and later driver requests using synthetic
> PCI configuration space. Start with a 512-byte MRRS and a 128-byte
> MPS below a 256-byte Root Port. Check that performance mode raises
> MRRS to 4096 and that other policies preserve the firmware MRRS.
>
> Pass the bus policy explicitly to private helpers so the tests can
> exercise all five modes without changing the system-wide policy.
> Use the public interfaces for the actual boot policy.
>
> Cover VMD-like domains, switch and Function limits, a conventional
> Host Bridge sharing a Root Port slot, SR-IOV, partial hotplug passes
> and failed configuration accesses. Isolate the effect of Mixed MPS
> with a Root Port configured below its maximum supported payload.
> Test the ARI Function 0 setting independently of the requester's
> supported payload size. Cover stale and reserved local MPS values,
> the smaller driver fallback and contention with a smaller sibling
> Function. Combine an unreadable or reserved MPS with a device that
> rejects all requests above 128 bytes. Check that a missing PCIe
> capability cannot be mistaken for a valid 128-byte setting.
>
> Exercise both rejected and silently ignored MRRS writes through
> enumeration and later driver calls. Check that a failure at the
> original MPS cap still reaches the driver.
>
> On hosts that forbid MRRS increases, check both a prohibited
> increase and an ARI request that succeeds at the requesting
> Function's own MPS. Model the BCM5719 chip revision register to
> test the A0 workaround, later revisions and recovery after a
> failed revision read.
>
> Signed-off-by: Kai-Heng Feng <kaihengf@nvidia.com>

Thanks for your patch!

Where can I find v1? What has changed? No cover letter?

> --- a/drivers/pci/Kconfig
> +++ b/drivers/pci/Kconfig
> @@ -271,6 +271,17 @@ config VGA_ARB_MAX_GPUS
>  	  Reserves space in the kernel to maintain resource locking for
>  	  multiple GPUS.  The overhead for each GPU is very small.
> 
> +config PCI_MRRS_KUNIT_TEST
> +	bool "KUnit tests for PCIe MRRS limits" if !KUNIT_ALL_TESTS

Any specific reason this cannot be tristate?

> +	depends on KUNIT=y
> +	default KUNIT_ALL_TESTS
> +	help
> +	  Use the KUnit kernel unit testing framework to check PCIe Maximum
> +	  Read Request Size during enumeration and driver requests on
> +	  synthetic PCI hierarchies, including performance mode.
> +
> +	  If unsure, say N.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
