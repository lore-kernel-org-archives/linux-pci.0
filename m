Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173686;
	b=U3ZtlpO108LmbSzsmf87Klah7adoPgfze9pTVWN78kswOGURIjVWvHi9audBvDKy/6l4
	 WDf6kf9D9EJU0WYssdZeI9Uut5ERidyXz3W2uEFm5elkL9QM+AziFUi5wE5Ed/lbHw44F
	 kdQzH8zMCcZNCH5nWTQHVWHAltsX548ROPWdZMezqdLtKaZorKz5aTlOR50Rhj7zqP5NA
	 EtlIptAoc3NDb/T72zrAySPkZt39iZPiVAUvOXDU0xw9IAdJdfPasnaPf3EdMBdQRIM9k
	 y7szaX7B5pCCWNrBbJQeTcwLs0zLDJJUFKOGaKh0qX4Hqygm+xFl9KxkOc9QkM/w+nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173686;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=6XSyTyw1yfRs4yxOgNxo6Z1s11fnfBoJPdiMuk6TuUg=;
	b=2tQztG6fEloEx8Ro+8xsowklhbZe/idk12Jo77Yg1v+ey337X07ysmQMOMwVykJHq3dY
	 l+FScEh0ScPl0+xFHGBCLRk3ZMKBCf7k5ue25ZYsmxzWncC9GXq+OVYQeUD7xA63/7ZuP
	 ZTtkbbl7QEHTwhGh/qSWGbX+UTPSQ8XbFMzUDT5JvMTtnBbYhk7iIyUYGjgxGB8RPBd25
	 5k2AypIt4PgMIg2ouXVAOqsYro2BWIk1tD71vWinGQ4qkGSrYt1YGkTS+cDhgi6awdJJ7
	 V53wSqyrjsCbeM6PVz6iFQK/cU+2zn2MQVX7pNwPiAnbkQAAvV8uLltM3BpeTu7g5Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=PL+jXv1u;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF6C606A335;
	Wed,  2 Dec 2026 01:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF6C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=PL+jXv1u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=6XSyTyw1yfRs4yxOgNxo6Z1s11fnfBoJPdiMuk6TuUg=; b=PL+jXv1u9/Z9v5msQtY27Rtdt9
	wRWCjrZ4HPZ82DoM+1mKpDqO2/X2zloZF0X79MdylHbvOdjk9p4J9GibYMUjGs/2yky9Ow16Rtu2G
	03atgK1HUS3pE/7AS15alALpowgZCRsqOT96WSageb5dT3+AVA3L1AheqFhf4Ug0yM+7VF3LHxyIY
	d328fcdY5vpUGV13GnbMsslpX167tWon9W+WFDHmsgmIVXqjCLyQYPsiWR1wIjmGzibsYpY3MIOQT
	9H6mfVnmGpVA2/cnXHgJtpgMUZONIlJMFD7OpcriR/Mw5KcxHf+QoHdBZ9oNgP/epro98dPdN1Loz
	A9y5Ro7Q==;
Received: from willy by casper.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYpC-0000000HVjO-27DB;
	Wed, 02 Dec 2026 01:07:58 +0000
Date: Wed, 2 Dec 2026 01:07:58 +0000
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
Message-ID: <aw9vbgMPcrTMU2Uh@casper.infradead.org>
References: <4b37c09a330f78db0ac3265a9b8e278d1d7d6f1c.1796103197.git.josh@joshtriplett.org>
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
In-Reply-To: <4b37c09a330f78db0ac3265a9b8e278d1d7d6f1c.1796103197.git.josh@joshtriplett.org>

On Mon, Nov 30, 2026 at 09:35:51PM -0800, Josh Triplett wrote:
> Even when MMCONFIG is available, PCIe currently defaults to IO-based
> accesses for the first 256 bytes of config space.

Yes; did we fail to document why?  It's been 20 years since I looked at
it, but there was always funkiness on Intel systems when the MMCONFIG
regin aliased the builtin GFX BAR, which happens during BAR sizing.
I recall we tried a lot of different things, and just gave up on
MMCONFIG for the low 256 bytes.

