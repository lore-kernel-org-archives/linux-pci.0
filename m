Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427480;
	b=Df5ZYhPcGKxCHFShdFkscHevBtAtt3I2bZjgSKjpV/VwogiHjfmCRkbqWI2PKU+12wF3
	 eKrOYFNoNTmpC0bgG3TJhFjb6Uks+vGWpPGyNJUec17d1d5QzEjKH+6GMvrXCbI0XLP9+
	 pBQQeyxvh/vlV97fZrhWRy5yxlwtswDpr5RLenasp02FTKuMo11qWqxMFRz/ysosL2XGs
	 r2eLnOFVDt5eh+azQiqbd8r974/UgTL999KytUl87BzYCR3yYgMYDAm7DWya1NiYEsoHc
	 JzlJxZIy0WHBkJwxJNXp64hn1EHbnvXmOUBFAIUbHOQ1jEZMvz8tOFqRv4+y/jhJjyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427480;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FKlSmXc3gJQRUZFCes3fgIzBkY3XFmv1bV0VGUoVqbM=;
	b=flBoZFnQaU2pFEHN4CVYg+5OxUG5lgWEw5GD8Y6iHqGk+ANbO8Phqq0mBThBQhNlyuSS
	 lUXeg1iRSZ/drILZHUCwIGQ4f8sf86sMetj/wZWFM6VaQJ+laGA7hSRWB1Hswnacxzb1k
	 Xu7HDE4wOV77A7Dgb5ZH1h26ivykakSHdbz0faa7k8Vqrpao1Mx1kuL6xk7Dkzy8KXG0g
	 CSMWNWABfHkTycWdfDqcY9A5yJkvRTTG2GKHzvIBT+3VU45ooAmrbuppTJjIVBf+vpDf0
	 iaXbsADPrJTV8nOahPyXTnjT3ZktH3+k8obV4kvLGeCWSjUMvclBK0RLbkIMC9lY71w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=itWHIf3K;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pvVhnmvS;
	arc=none smtp.remote-ip=202.12.124.138
Received: from flow-b3-smtp.messagingengine.com (flow-b3-smtp.messagingengine.com [202.12.124.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CC6606A332
	for <linux-pci@vger.kernel.org>; Fri,  4 Dec 2026 23:38:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43CC6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=itWHIf3K;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pvVhnmvS
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailflow.stl.internal (Postfix) with ESMTP id C7524130050A
	for <linux-pci@vger.kernel.org>; Fri,  4 Dec 2026 18:37:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Fri, 04 Dec 2026 18:37:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796427478;
	 x=1796434678; bh=FKlSmXc3gJQRUZFCes3fgIzBkY3XFmv1bV0VGUoVqbM=; b=
	itWHIf3KSf/KNNXoOSUZaATOEbyMlhn7hjDgK0dlGdlb09rt2Y4Jl/IMAKNrAj5X
	IQN0cH9tsacRJTz2lpdMRfikohMlhZVq7gE1U+epsafDgg0K1ZTfX3TLG+HV/V/I
	5umImN8ssnkwQP4na6lpZnE+2j11+BHGPAc5maz46DCC4yEm4rCCv5RNH8BTFQyy
	97PZbyaeBXdtJVCQJYtqKB53uhWdgUhqbjQY/No/YWyEUOFCOMnB0yZzhgLY7DiA
	b9XI04dwz++DZBsHjENEM+HOBJvsd2z84ek7mjp2+hDo9HK4ZlvG3oZhc6+nnm+r
	6Ahj8rKMZlGpb3XXOpS4eA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796427478; x=
	1796434678; bh=FKlSmXc3gJQRUZFCes3fgIzBkY3XFmv1bV0VGUoVqbM=; b=p
	vVhnmvSDM+MpTAMkZ6oo/ExgmZjxrGT02abu3BIueojsE/+BVRqMi7olRvf+ZRCe
	CDkgeBC24HksS9iudwqokVwqIwBCVfKw0euYf/XanJS2LC3M/GzXcslWFuQzf8c3
	M8oaDNH0UoO6hqsY7l1hn6PeXf/qTbcOk6Zf9g0l36kJiX9OmfmlmdNU+twDS4Fy
	bxGF3071AHN1dhVN7PLBhTKi1NLCK9n4ZgS1Fqi1W+L+466y731sRrcdUv3rn/l4
	Nwdf3BEkA+VOnWmRbWBZZruMu84djXXc/JZhAHQX8P3HPzYAqspeFT6woKR2iFQ3
	GWQaP3VfioEdgdBnPldAw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796427478; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PGxpbnV4LXBjaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Ic6jJcdGIhYy82GbmD4esHaEKcd35hArcf3GnfOWdBFbPT+
	/h7vptvGdF16bB2OgkcxEzQK44AIyBCmTW0ISrsc2j8qlzNoy+/kTjLQzcY6vSWV
	y0+g/TiOIQAZBiBHBIknyVPZyz00hOnePNXhqfCMHIcq4yCRY1iB2ZwWAVOeyvyj
	ywG5Wzv+Rz0BjxTuEiDiXiljQSua03TfmOSMgeMU3ojomDGgBcEiknknFL+2fv+6
	8KcZvqELiGLfCh4cm6M82DY4scguEKZstDR+4XV7uSS5sPaaw612XXcQ7F4gT6PY
	J9ys2Ckd1U17nN3YwCcnyHs13Wb4WNGsOkLbxsg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:98YG/fG62j6HECiiAku0UZ7BBzE2KGrPPy5yUbCXFxM=:Mr+CintTRC7OkVNZVwU29XsB2S61VxhN7bd7fIH8m/I=;
X-ME-Sender: <xms:1k4Tayx5ZcuOwP1iyZCloYmqHRXeNXzrl4cRxDZAnUcq6L325hkz7w>
    <xme:1k4Ta4ceiJFX1QTYezuEJGzRP0U4NE7EkELHMwsZY9TlDg9wkSRCAlZbw_5abdce1
    CaaQxhTuajpnczHcAuiv-SoM3IHmrDIawzt0ysfuuwdnL7KDsE1oGnA>
X-ME-Received: <xmr:1k4Ta49nuAFxpGXwaMh0sXXrKbbhzPi91MOEWZ0hC_Jkcbfu9fNdinczTBRWYA>
X-ME-Proxy-Cause: dmFkZTFS2qnVtvFrbz2gEnYNW/9FdFahgXkakY4kU3y+ydv8jEsiOIkrwchPVeLIOVCQSj
    tYJSEwmoY+WSZnveAM9zJOezqvFYZp8Dlr/QUyRE72MbdMo6xqFyifh6PK3U0LggxUJtqd
    HRwk8cOHXcaXr1UFyAFovqgC7hNabVIQA27I6HjOJc3L/nI/Lm9cE8ajQrSph/CXDcrjE6
    7k8H8fKgzyVigSQsOGo3mxhXxhapyMHqT9LAR1HDa/zFinWKuCqKTN2JTI5x/KRj6hVtJw
    TZHkKVGVZfj0qr9Zl8NUJlp0pkmNYtbTX7Ht9MOqgqC93GVe+PQp/lqU35YeH6gLXvG9aK
    YRUmngdtcIX9swB/Iy3/2RKET7RJQIvAQZmu+aETWCKb/LKtHizZvYHg8nbYWQd4qIfZqg
    uAYw5KTj9pidiYC+jc6mC0JVAvX9lEXHNWxJ70afrLCLgMxUXTs0OBCUW4Y0eBcWfsZhZx
    fyMYTWN+HTfEGF0UrR27nN7li/XjhP0YamV6qfckDTwJBTNKjpwb+/bLXNoC0fv/OOOctS
    K/jA8j2liGgY6tc4XXouxY3ZX7baPGTdWhOqKYqxOFcYXmyYLHGOTPWc4NUKDvLo4LCnYH
    DHjAfzzQqKJg90zkQyt/1WZsgp/4XC0FQSkmjd1JpYUjuidusIZBDofRnByw
X-ME-Proxy: <xmx:1k4Ta5EawOfajchyvuJ8yZESqpkByaufJOEVqgRuisjN7FpYtMpZMw>
    <xmx:1k4Ta4TbjCFeUS6PuUHD_BMTLOZJUlSOYIx20A9fHU6d-H8kpf5QuA>
    <xmx:1k4Ta9AYwcOXbjcQ82nA5GOJym6wLnNhzAbb22dU6EMjoBWcyYvf_Q>
    <xmx:1k4Ta6jvSesD_1vS0WA1YdwC4lXunjDa_yR8UgSUpJALuwJFgz4EtA>
    <xmx:1k4Ta0VSZwOEUS2BwQu3EcCkaqlRlZ0Hs5Z4woY3idI5uqKr4QWraNKj>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 18:37:54 -0500 (EST)
Date: Fri, 4 Dec 2026 16:37:53 -0700
From: Alex Williamson <alex@shazbot.org>
To: "Danilo Krummrich" <dakr@kernel.org>
Cc: "Simon Song" <xinmengs@nvidia.com>, <acourbot@nvidia.com>,
 <kvm@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <linux-pci@vger.kernel.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Manish Honap"
 <mhonap@nvidia.com>, alex@shazbot.org
Subject: Re: [PATCH v5 2/2] vfio/nova-vgpu: add the Rust VFIO variant driver
Message-ID: <20261204163753.4b4a9df8@shazbot.org>
In-Reply-To: <DNCC79MFJ5XJ.1SSP2B0CI7AYK@kernel.org>
References: <20261204144900.286240-1-xinmengs@nvidia.com>
	<20261204144900.286240-3-xinmengs@nvidia.com>
	<20261204161200.59447621@shazbot.org>
	<DNCC79MFJ5XJ.1SSP2B0CI7AYK@kernel.org>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 05 Dec 2026 00:28:56 +0100
"Danilo Krummrich" <dakr@kernel.org> wrote:

> On Sat Dec 5, 2026 at 12:12 AM CET, Alex Williamson wrote:
> > Why do we require VFIO_PCI_CORE is builtin?  This is not really an
> > acceptable requirement.  
> 
> This requirement does not come from the driver, but from the VFIO Rust core
> code. It is an existing build system limitation that exists for all subsystems
> that have Rust code in the kernel.

Suggestions for where we can make a RUST_VFIO_PCI_ABSTRACTIONS Kconfig
that depends on VFIO_PCI_CORE=y, allowing NOVA_VGPU_VFIO_PCI to depend
on that and moving the requirement into Rust space?  Thanks,

Alex
