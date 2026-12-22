Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910163;
	b=MkCFpneuhFsQrVgiSIn9EKI2F4K9KQWSljWRiUrckRulxtIyyoY88qKoro+DsSkut5wo
	 hK5+VAfKV1g62iWsl/6yJLjShN8GsqXF5X0+u5WJRVgnEzOVlLY+qv1tUmYe6KES3w2Fv
	 7CcB4nCEPYjO/gjyoRZocM8Bg18Y1q6xMoJvvlDTGgtNOgQR5tWMmX0nD4WZOBtS6ox+h
	 LFUK6Ir6Y03FtXYJ0cYkPSEvT076wpWeFdejetBbIKe69LTWAHL7Wj391GMa1pTY7HnN9
	 pyTx3WbipGPKRFsGHuKSitmNYwQaqSYXNWdLMLYofsu94HuBrE28tjQpIou6LqFtTWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910163;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1nJsA4NLn/de4p0j70XddaBTgqaMiapZ3Sj/uUxcZww=;
	b=gYpp+WU/vpR03vogOSnKCmh0gxo1vPR9SefxnmOda1wjJsJnouD5oRN80hByHxUy5iJd
	 tHvDyU2gO+O4f6VD+J8MruJtvCZL9MeoHyxDGPZbnDGIo38UgC0ZF+zrVHglHGr/Or0ej
	 TnYpcwRSLG/aipeLwSiMoQm8XRfV2c1xJ1+u3V4YkTjiKjVrr8vbQaor3YqcTnQJJxfGo
	 G8eoAb3IM0v397nzMNhJM7bip/uBJPcOncELAT+G4tHv81sqI/wmf6XNzisE9QS0egF0p
	 7JZ9L6L/mSP7sW9z4hX6o419ymTOwNJEpXpmavir666i28iIT0kE9afRfmuDxZR3RVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSL0UDWh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D31606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 03:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSL0UDWh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86A161F000DA;
	Tue, 22 Dec 2026 03:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797910162;
	bh=1nJsA4NLn/de4p0j70XddaBTgqaMiapZ3Sj/uUxcZww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MSL0UDWhwLunv5P55ROyYMbthczy49BJXBRPoRSCuOP2gqda3AiUhmltZPiuRptpW
	 ScEPAyoKz9csTq5589TPqS2iTELeGSrStiGI7Zb7WWshW9qEWKCvil1k1WCgzO+5kh
	 OZaMI1cTMQrlZD/bJuWvvIFBXcm5j71d6r4/Gmmw6AWH9Iiy7m8F1157jMRBesKRGG
	 0fSSFNFg9UAfdAYg6UIUzCjJZwALUagIwT9ZdoDRc5ODeUBgVOrpv/qa9Yfa0nseZ7
	 b5EvcUf/j30BF2f+qyj6ZOuxqbit79GjCWqg11yqAl6H3mff2XtP3hcwsgJaoUhhwo
	 zRLTRWzKIOCVg==
Message-ID: <sashiko-outbox-283697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rust: pci: reject non-MMIO BAR mappings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Georgios Androutsopoulos" <georgeandrout13@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261222032316.2324296-1-georgeandrout13@gmail.com>
References: <20261222032316.2324296-1-georgeandrout13@gmail.com>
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
Date: Tue, 22 Dec 2026 03:29:22 +0000

> pci_iomap() can return a port I/O cookie rather than a memory-mapped
> I/O address. Bar::new() unconditionally wraps the returned value in
> MmioRaw, violating its invariant for port I/O BARs.
>=20
> This issue was previously identified in the proposed port I/O support
> series and remains unresolved. On x86, accessing such a BAR through
> safe Rust can cause a kernel page fault in rust_helper_readl().
>=20
> Reject non-MMIO BARs before requesting and mapping them.
>=20
> Verified using QEMU's pci-testdev on 7.4 (c912c0c963de). With this
> change, MMIO accesses continue to succeed while mapping a port I/O
> BAR returns EINVAL.
>=20
> Fixes: bf9651f84b4e ("rust: pci: implement I/O mappable `pci::Bar`")
> Reported-by: Andrew Ballance <andrewjballance@gmail.com>
> Link: https://lore.kernel.org/rust-for-linux/20250509031524.2604087-1-and=
rewjballance@gmail.com/
> Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222032316.2324=
296-1-georgeandrout13@gmail.com?part=3D1
