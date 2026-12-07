Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676696;
	b=aDIq8LwwcZh36CxpAcLymRtnQk6u8mf6aGdQbPRefuM3oKv0dtVz/rBu5VJ4ARXGJXf0
	 CKbk4Sp8pwnHAp0fkU78PhzNY7Rz0Wfx+ICVJm2Yd3v5ZtXZoVvuiuOAeuDo7UC9SAj88
	 809sgLmCCgsftPQ19k0DsnKl1e384VW72nZJad2aF1f7uxJgJbCu7U9OVh+xJMoZI1JMJ
	 h8bKyIAPCSBRrEgDJx2vCIkM9uLmwy1+WzFNHhPluCUXMps0gCRjjGjhLCyIlCblyf0kK
	 lrJezo4dqy6+Afd37P7GRAUfEjOP3E0EalM+87ElsLQTpjHu1EPjvjWzCXYWdTAn0RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676696;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=fNj5XNxKjkkA3oh4EV2QxlaupzquadrPMg83wBX2Mhk=;
	b=LLSXP0QQ4ASFeOs/gdWwO+qg20vhXvVj2vzyFuvtTzNhW1eWfLanbJzPDCzpdf2K6ODd
	 XnmZD+c8dmJdOUPnUc7VMvZLZz1n4608H64fNl99qNDklkTQQVLlM5atf71Mfi9uRci8d
	 hdj8wmYD93+wgQFzyYAVo+WpijIA3ArJ1Aqx47kZaFrRK7LDs5Uxvs1/IDjhAlBcYk6Ob
	 5OdZ4dOLtuKI+3kriu1oQ3XNU4RaE3F4HikUJF+vaYN1R229HDSxLFuzU0gXBXDMUIDIZ
	 aiRXu00H+G1ZiFeMfHkFefgJGUIcFdIyk2OBe7IKG2J2s4alCMWTHdsw10UPe8qES2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=AHpjOXkp;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5427606A31C;
	Mon,  7 Dec 2026 20:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5427606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=AHpjOXkp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=fNj5XNxKjkkA3oh4EV2QxlaupzquadrPMg83wBX2Mhk=; b=AHpjOXkpCJm4lV9hXxbwbEwKJF
	HVKXqn0ctQ4w/yh1b461TmEsRTGJSb9GeeX3hwYSXo1q8x4XV5yfB2k6KVSJtVMUJ2pCwVRJu/BoD
	191eGnCT5LJxMFsYN7Eo2bZx7+SCT/o68G0epfjMHxCvScbxKjDGAMFVGa1NgRUlTdzPit2bw8biz
	iDSRpz82DjSfnKpezpm3QTA/n4Q5NKp6m3DL/19Ql9cwmKDigpTH3IJ0odMDe5SxnoIgc56dr0pZH
	MCqf5o8nb2uLIoW02XN2nyRbpaGzrGTSbkygPxyZBFi7AOgXvfZnHt6ZIxgPebuBPjuuYX3BW++54
	a8OUnnnw==;
Received: from willy by casper.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafgH-0000000BudD-0Uh7;
	Mon, 07 Dec 2026 20:51:29 +0000
Date: Mon, 7 Dec 2026 20:51:28 +0000
From: Matthew Wilcox <willy@infradead.org>
To: Josh Triplett <josh@joshtriplett.org>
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
Message-ID: <axccUHKPUs4Lf5Us@casper.infradead.org>
References: <4b37c09a330f78db0ac3265a9b8e278d1d7d6f1c.1796103197.git.josh@joshtriplett.org>
 <aw9vbgMPcrTMU2Uh@casper.infradead.org>
 <aw-_Znnqcrv53WKd@localhost>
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
In-Reply-To: <aw-_Znnqcrv53WKd@localhost>

On Tue, Dec 01, 2026 at 10:49:10PM -0800, Josh Triplett wrote:
> On Wed, Dec 02, 2026 at 01:07:58AM +0000, Matthew Wilcox wrote:
> > On Mon, Nov 30, 2026 at 09:35:51PM -0800, Josh Triplett wrote:
> > > Even when MMCONFIG is available, PCIe currently defaults to IO-based
> > > accesses for the first 256 bytes of config space.
> > 
> > Yes; did we fail to document why?  It's been 20 years since I looked at
> > it, but there was always funkiness on Intel systems when the MMCONFIG
> > regin aliased the builtin GFX BAR, which happens during BAR sizing.
> > I recall we tried a lot of different things, and just gave up on
> > MMCONFIG for the low 256 bytes.
> 
> On which systems, specifically? We have systems with a lot more devices
> than we did 20 years ago, and accessing them via IO and a lock is a
> bottleneck. I'd be happy to either extend the denylist (if you can
> characterize the systems where it was a problem) or if we *have* to, we
> can make it a broad allowlist.

G33 era of Intel chipsets were affected by this.  Which you might say
is ancient, but it's a popular qemu target.  I don't know if the
fidelity of the qemu implementation extends to emulating this problem.
