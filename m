Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708637;
	b=dcaOXHkcMTEYgKddQWkMoDPjdfMf+gkCk7gvY0SAhnUJfKCZ7RP0OKCfz6pDb+BKaF1x
	 plW5mkoI6EgVeQIVAUHpSfBl4uChBAy/qZiPbgArMIQzfxTrP5X6euC9OFY8Wj/ieORme
	 sGSvR0VlXA5EO1qB5fKnGvf6xUzEIXMi1PcvM0L7wA1t2JEiKGTMwJIu+ZZB3P6kIrX2K
	 K8SWhuiYKTiEQzplgei7jLiAIsYHN9oKeIi5CUnYeH7FWdJGhU4dMjgd+4efLPuvIzHBd
	 Q35IGSra1DvqzCfSNBiJH4S3jmNBKpTY/7e27l3IrHdidpO9nbHevT5CL693fASD41g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708637;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JTSwu2O2uGRKa1nZro9tg7+aO4U/sUIW2/VBXY/IGDo=;
	b=Gpi5uJsCj0OqXKuXf7FNoGtrlKDQhR9Y9Ugmh7MP6K3AYcK6FsLW0KpNnXTwbJQmjU5U
	 YueLIzj/IETeinJeZKrdvL9U1rhYzL2zO31adbZ/vjtbgl4piPWB17JcwJwcCWt1JA1zE
	 7U3H6GR23ML1nMQ2+TNZMboaOA46qjjq/qGFnz7PyUFtZ1q2PB0O/k4bQLHtb8FBzxDme
	 ++4UeHr19kDPzLs8WBXkqrgOqU5OdrAQLNYzL7ESVsRmdEXNJMAcMfmOywt85UF8nfOoz
	 +AjL9vbf9bJ7LXtmTjgsXcShcPCHtN2Q0UP0XjOgrNmYGbUm11UBzDz5isUokrkgodg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBT0Hy5L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EF7606A330
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 05:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBT0Hy5L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DCF81F0092B;
	Tue,  8 Dec 2026 05:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708637;
	bh=JTSwu2O2uGRKa1nZro9tg7+aO4U/sUIW2/VBXY/IGDo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=aBT0Hy5LRnOatPKJ0Pe/lEPXkLtylOzhKJZSofhukTGww8g2kzUJpDHmbL8tRTEaa
	 L+4LwheRPfd2TV4IThhT6+/M7hdPXFOqAVzH3VnIYDQUq2PJVQ757uDxu7GqlKLN9p
	 fjgSFO9UcpCYhoMusP+9oDOJYxGiorMN4rE0eIFI6vDL/t8HW2IpLLCUG6BzJaYfTx
	 RYJ98/8t0Pm7q0pIAOf0rfRzxcsthiYTAXJ/AZ5A7+Zfi3O9VkfH+3KUTWoK31YqEp
	 cDSFMOuwDBVk7Cc2Yty0dOyadEz/3EEJONXJYPbRabHjb56sLAQpdTq6GYc5UYrRRN
	 LaRweSKNzX1Xg==
Message-ID: <sashiko-outbox-255820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/13] x86/PCI: Keep ECAM out of the MMIO allocator
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Siyuan" <hsyysy@163.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261208035054.2801415-1-hsyysy@163.com>
References: <20261208035054.2801415-1-hsyysy@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:43:56 +0000

Sashiko has finished reviewing this 13-patch series:

- Patches 1, 2, 7, and 9-11: no issues found.
- Patch 3 ("x86/PCI: Sync ECAM resource after bus number fixup"): 1
  potential issue (1 Low)
- Patch 4 ("PCI: Add pcibios_request_resource() hook"): 1 potential
  issue (1 Medium)
- Patch 5 ("x86/PCI: Avoid ECAM when allocating MMIO"): 6 potential
  issues (5 Medium, 1 Low)
- Patch 6 ("x86/PCI: Keep E820 clipping within resource_size_t"): 1
  potential issue (1 Low)
- Patch 8 ("x86/PCI: Warn when BARs overlap ECAM"): 1 potential issue (1
  Medium)
- Patch 12 ("PCI/ACPI: Fix host bridge removal lifetime and ECAM..."): 6
  potential issues (1 High, 3 Medium, 2 Low)
- Patch 13 ("PCI: Serialize ECAM registration with BAR resize"): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 3-6, 8,
12, and 13.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208035054.2801=
415-1-hsyysy@163.com
