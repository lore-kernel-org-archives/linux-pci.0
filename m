Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640827;
	b=LKoSpEztv3oNTJ0zr04PwTEA0vGDXCzcvjNYECwny2mmjBUyDGLpV8Mu9kmDBVPgYbzV
	 XtnZ3XTughrDBKywGv3xxCjilkXXkRQbX3vPV2/eJOaa6hXA1XaI6vUnhqX94C8oUd8kj
	 uUg8ui25dLyHCtx2tkl+gD31AjB1aYX+yaPvKqmhuTDZbDdiRUbGnsY75+F4pI7kre9SP
	 /DE06+ZKuJ3YTzLoVWVq6323rr6UiCw7AxZbQhe3cmn5LYZk4jBfN3weeXSKcilSVmJOl
	 xjBaVWKTenBzorEQGFEJZRRhnAGr9gQyyxWzdougYAVi10gfHdL/k+eoJJ/a8LAr3wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640827;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=av6QNFpsufcgAVptYY5nE3z6q8/ryFnu02NbEKzTxZA=;
	b=M5UWrABNeL3PZac4lSPuUBWfI9cOC3TjvDHnp1obT9XuKpQAGNX/fK9tSFRT++0yDVbV
	 GQ0LxxpwZ+g6Jx8Bexz7Mx61HU1hXzD8Gd/L3sAP36q+9oAWgXaGvgYTT2gNJ7MpR2nGn
	 VGa2jvWi/d0MJpSEV8T4QDWK+Ix0/hbKscCDfFaOi/rbeGxwD50d4SL7haTYxvvbEuHmu
	 BkAPyiEYxg9GuqBlUnkG6lvtYEf19ZtB5Buqzrj5ca/9AVR+rYm5+zY27aJUNnoBr/8KI
	 S0x0spp3EO1baNGMq43oghRm/qGaG3fIYYEF85OgVVSshJnxSKJEG3ReXn7fFQsoF3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIZYxC89;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D8C606A32D
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 00:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIZYxC89
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22991F000D9;
	Sat, 19 Dec 2026 00:40:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797640826;
	bh=av6QNFpsufcgAVptYY5nE3z6q8/ryFnu02NbEKzTxZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DIZYxC893BcO7heR9jh0t9LUxrLlcwL9xLKRBSF+99vu1Lu3vU9YsazF/l1ZG9R8V
	 eFYnRsr9dfzcJnJV93GKtzfPMNJq8yKPTdmCi1B33zAb26OYTvmt0YhiTd+KK8nrCu
	 7v73b+RrZ+jh+mjM8i8QX7Frl9CURPcmvnk9rnzWxN+o37eueoh1wXjMcefJujJZnm
	 pDQauVt3dTO1df6+dpF1HPpSeHs6ect85pEclDtazAKRtfHyXkgCmWWd9mGsIaa2JD
	 lwOAeyzbkzxdfFMbQ63+JAfHoqdkk9DicEMN9m/a1Syi5oY4YE82kUCMVFOqjxRscX
	 v0izQA4CPH/fw==
Message-ID: <sashiko-outbox-278865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/P2PDMA: Reset failed mmap page count before pool
 reuse
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrea Parri" <parri.andrea@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261219003149.13259-1-parri.andrea@gmail.com>
References: <20261219003149.13259-1-parri.andrea@gmail.com>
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
Date: Sat, 19 Dec 2026 00:40:24 +0000

> When vm_insert_page() fails, p2pmem_alloc_mmap() returns the page to
> the genalloc pool before resetting its refcount to zero.  In between,
> an mmap() through another open file of p2pmem/allocate can allocate
> and map the same page with count one, which the reset then overwrites
> with zero.  After that mapping is unmapped, the page never returns to
> the pool and removing the device hangs in memunmap_pages().
>=20
> Reset the count before gen_pool_free() makes the page available again.
>=20
> Tested under QEMU/KVM with an NVMe CMB as P2P provider, using debug-only
> instrumentation that forces -ENOMEM at the vm_insert_page() call site
> and pauses to hold the window open: on v7.4-rc7, the second mapping's
> count was reset to zero, and removing the device after munmap() hung in
> memunmap_pages(); with this patch, the page returned to the pool on
> munmap() and the removal completed.
>=20
> The bug was found with the help of an LLM, which was also used to write
> the fix, the changelog and the tests.
>=20
> Fixes: 83014d82a110 ("PCI/P2PDMA: Reset page reference count when page ma=
pping fails")
> Signed-off-by: Andrea Parri <parri.andrea@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219003149.1325=
9-1-parri.andrea@gmail.com?part=3D1
