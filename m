Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194160;
	b=R9SXTTGXh0zN84jHsZ0JHxlX8Ly5fEmjYjgAYc8lfdQisYYMiM6sqsF+3xxxvxkABUlj
	 eR8q5gVWqdKBBrZi8I560DExUTwsvcnDkGER0lMduMoOsLJywDY3t8IFh1HMi4ejz/Cde
	 n8RIbnQ2Ti8C8nM2INw1dHmu8hTyBXL0w70VuvIJZg7fxnFg4oWtL3EFbw22t6wNchdk2
	 WX7o2cXcc0khjBWLzkHWLlMwp9vIEneE1KvFueBhQNkNKJFI/RJLpW3J2/8aQU0eK7FV2
	 Z819LpN3EJ/cH5Son7ROdBRmxTi6mYMAWUG1MG+zwDjYXLd9KKIi+d/+K8XDdJp1YAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194160;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dqC1eAfj1HIxNTnQA8zKXi7MOEWJi6jHwNM0AOZTeKM=;
	b=CNwVcvoY03lYK+RF2TDT3cGiA31gwJldY9jmpnrhDbQ8fcqBKM88e/ijrdy+3v8BGRrz
	 1GXpkwkamw2e9k1kMkhi5aFBZmxNaCag6yJ7S2UOoB4xsSDE7cpCc0TWZyhZVsXetdw7R
	 lkiKhPUCHM/XL2NVNg8c8X5ETNNPk+eFajZTeXTrSwmiYkiPSW5JKLOhYMidC/Z/zMjND
	 rih0WUhgIEdD5IbonfR62XDfflkIu3PrOLK3TlGO9VCOBIuM6AxN8hl05YGFBwRLbhgwz
	 af6xuGVRlC3fEB8HnFAmTKQt2gPAWKPoQCTBx+t5KQj/cv7Mhm7LpuKONszArJ7QHug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joshtriplett.org;
	spf=pass smtp.mailfrom=joshtriplett.org;
	dkim=temperror header.d=joshtriplett.org header.i=@joshtriplett.org header.a=rsa-sha256 header.s=fm3 header.b=4jXdD05C;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=mYPLzv4Y;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A363A606A335
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 06:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A363A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joshtriplett.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=joshtriplett.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=joshtriplett.org header.i=@joshtriplett.org header.a=rsa-sha256 header.s=fm3 header.b=4jXdD05C;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=mYPLzv4Y
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id B45B514001B0
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 01:49:13 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 02 Dec 2026 01:49:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	joshtriplett.org; h=cc:cc:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796194153;
	 x=1796280553; bh=dqC1eAfj1HIxNTnQA8zKXi7MOEWJi6jHwNM0AOZTeKM=; b=
	4jXdD05Cv+g6BV1qgh1TqoVthzS5RPz3aE9u0Dkg5UereXIIrf4Q+5839UpbvqPd
	7/0VQzyDQmvh3upzfyE6rUKVokhlsbSlWj8sPqK70IPpk6MUdmzCSapJTuASG8U/
	xbBbdkjlofo5ETe/NSm2xfWBAiYwVezs6PPN3bNJTtGj/Hhsbc8em9uumOlAPbkL
	qY9OZg1KQ/cGcICGHUTazO2rfUQRaYu2+3MqJm8u94rJmSDkZJdDRAinGRCaTCtU
	qwECqCjbrL7uJx/pavKA0A9LOqEktt6+j++yET4qZDxsbLvpX2s242koBPcEfK2U
	O3tr0INGF3VHn9p3NOcv7A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796194153; x=1796280553; bh=dqC1eAfj1HIxNTnQA8zKXi7MOEWJi6jHwNM
	0AOZTeKM=; b=mYPLzv4YopG8YIGEGrrhSDzP1h8HvCS4yQzE1ksmAoqEZndX94A
	pd2N+LjDxjT7kPyeouSbIFne+AopLxOlnqXeOpe9URlASyEhAAuvVrEKFmpB6+zz
	J/ctm4TPCEsrD2CRCjGyA49iPiUyw+nSmNqmzN9dRMTLC8YawxquJrtFvzMT+xQo
	ucyYDOq20bx3jcVnt3YeQjdbCY+x7IoQ6PdvRAW9aonQ6ydoDVYtWdsPjIPK2v5w
	DDp6BiI8ovXCC9K7lDD+wAt6MN7Zn/RGp2MpMrutMGUw/DQxqCj/2DaSf4ux7y4c
	kNp/KScf+fk0yvwLSHPFXfQURRdnPV2qUmQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=joshtriplett.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796194153; d=joshtriplett.org;
	mf=PGpvc2hAam9zaHRyaXBsZXR0Lm9yZz4=;
	rt=PGxpbnV4LXBjaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:KwtGMrc+xNQBLzlas/QqQl24bxkES8mLFVHHbKi9kZOClZP
	2uZe0/jtQuqsaozPO52DVffIWNIV4WhF47Hsx+Db65f3bCg6ka+GQBwZQFsZkRXI
	eVwilBp118FdNHiGjOq4wruu5HmXzfMxGPiyg4v37UfEGqyGjt3bIxsT2JLd7TVv
	Enab5iLRevNPae/AU42Wn4cA+rZsYj12fTW6vdxq0pYQkhjL1KHAr2caSsY285kQ
	fWGaDUQyC+Bkf+BUnpcBGARbc3KNUNMm19oh5FkAPNzykExp20LOLnTLonwtPbBc
	yh7YkMf/g1xF0y59LstLp2pli5v5msAEo7uc7hg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4d6y03Uw1dOgQ/6t+YxgZ55wt1djvzqkfvbs7IZXu/A=:5avmYxmnTk79uvaVU9fiqebkIIWAH7lXOC9CZvbzQkY=;
X-ME-Sender: <xms:aL8Pa8jVgmr1Yt2NjEMNfhZGloxcaCJjxuU0vqoBV46X0CWSozhXxA>
    <xme:aL8Pa4up7Ae0R8XQEpbGIDIKXm2fjVB2JhxNtGxM8Evd-MQ4jpu_gh5qOqBidxOHr
    QqrhaohOzF51U6l1X4oqDmW-oFxB3Prs5LLtpA7fTqTSMgjP5wQrHtv>
X-ME-Received: <xmr:aL8Pa8tfsp08wsuObFhQuPVQkkSTWZyJeDf_AiUOfWR8JJfjX1pyRtxhCA>
X-ME-Proxy-Cause: dmFkZTGd1/VJx31etKuNpVJ9X6oK7p8Ufj8+21MdIQadCN0Gjs5gR6oejMLiTC3XA7ztzf
    N4b/5iVHZVxUWfCmN9ldWtKpsCh623iS5dKEV8RqeHF6NwAD5oKtrux4flx3dISXZw1wyr
    pWk3mtFP47w9HvE+2HTLkzN2vTRF9LiU+C580oetvWTzxpDJc1u7ESElKoX/3EbU25reK0
    g/lCikjzWmLWYmy3PE6p1x3s6dQdVNDxjJsLMV2xFuePRkGSEr6nRy9m5KHEvb2LmJ5P4l
    SowpDJdfFnJXiPE/khigvauFC0OsiJtGtwn8hrEr+cEtrk3MDbkuhAR6KwRQUR298OrMAx
    04ZzZ0Cimgo55BWdRhnRTCqQmcdRNU8GfS4aAKUXKuYVpSYs01E2xYvFnhCnEKcktE5N2i
    ctKyNonZXHIu9LzdnO2Y5y1kTg1bap2KCJNbia1+pfbjtxNxwEIFVT8d2O6EthbTkwHZyG
    hCmYDJHEECvyNHOxwoOg//wRj681O2Xe5piXkDqP5za7HznPuh5wihGdNk173OtHPt06s7
    auB1M3bOrOo5XpmJkEypZHXXVCgiBAMxIRt4KkQ/mYWj8O1UTfxlivZuErAFAAdqt0KrrC
    o5ZgaQmwvf24fV8UHHoqwhfrZFuf1syh16NIK6I2U+aa7/RTDOh+CQGoJSAw
X-ME-Proxy: <xmx:aL8Pa-pyp_DEmLBWX-dJIyQKHmNC5hYQUNB3yMOd4UsLm7mCpcm9Xw>
    <xmx:aL8Pa7KxrOODtGYjvztGO6vNenkLCNPJ35Hy2Owk7y-aQGbanRj9ZQ>
    <xmx:aL8Pa-vTY-LRmLfOaD2kP4gFlGGntGKp_U4SkO9OGqZn2vfbLiLeHA>
    <xmx:aL8Pa4DwBR7GGEiAUnHK0SqNeJ3MDjnM5NISKXGrn0sA7Veu6b56Qw>
    <xmx:ab8Pa3XpEIVfG-I_8wItSGwqF8LTX6ZxVg2Q9ldH51oPMB6cnbzsG_ZX>
Feedback-ID: i83e94755:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 01:49:10 -0500 (EST)
Date: Tue, 1 Dec 2026 22:49:10 -0800
From: Josh Triplett <josh@joshtriplett.org>
To: Matthew Wilcox <willy@infradead.org>
Cc: Borislav Petkov <bp@alien8.de>, Bjorn Helgaas <bhelgaas@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org,
	x86@kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] pci: Prefer MMCONFIG for all config space accesses if
 available
Message-ID: <aw-_Znnqcrv53WKd@localhost>
References: <4b37c09a330f78db0ac3265a9b8e278d1d7d6f1c.1796103197.git.josh@joshtriplett.org>
 <aw9vbgMPcrTMU2Uh@casper.infradead.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw9vbgMPcrTMU2Uh@casper.infradead.org>

On Wed, Dec 02, 2026 at 01:07:58AM +0000, Matthew Wilcox wrote:
> On Mon, Nov 30, 2026 at 09:35:51PM -0800, Josh Triplett wrote:
> > Even when MMCONFIG is available, PCIe currently defaults to IO-based
> > accesses for the first 256 bytes of config space.
> 
> Yes; did we fail to document why?  It's been 20 years since I looked at
> it, but there was always funkiness on Intel systems when the MMCONFIG
> regin aliased the builtin GFX BAR, which happens during BAR sizing.
> I recall we tried a lot of different things, and just gave up on
> MMCONFIG for the low 256 bytes.

On which systems, specifically? We have systems with a lot more devices
than we did 20 years ago, and accessing them via IO and a lock is a
bottleneck. I'd be happy to either extend the denylist (if you can
characterize the systems where it was a problem) or if we *have* to, we
can make it a broad allowlist.
