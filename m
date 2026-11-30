Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048492;
	b=mLbyG4AWA3tthj+4B3MeQykm7oqHi9XwaCDlLRnwbJ03TazIziuSp6M2KOXYnyX1XbQa
	 GRrb3SVgGuh8NM06eJuY6IjuOYNE9ds0zPqPstVDXB0Wc3yIiKyQR/6FVF+JZ+JJ+M86F
	 +KHJhG/XHzgvXuSmM1n9H1bCYvqNgZcGLQAyszdW2UMGQV2Lb3wDjT1Tiz/vO02M/5d/o
	 OHHIC9DdBjeBgeW2/z9Dr/VQdo8YgCyrzgEYQE56SL24y0n0Qspb238LgdOAhWVpue9Pj
	 wEfq7iBTtymSS3bTf0ZGOQmlvxNDCdoTUN6+RFOgrZF+8Yzv2Adu3WEKWRcJhjjHvWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048492;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=oe6T8pysmL3BiUBWin6to0MKsdU/zCD+ZI9pILunF98=;
	b=doFx2CIqAfcxqyn45LH1K9fuKz3ZZJ73itwdCqSqFPaRbany8utYeg2iCtjPf3VYLaO+
	 dU8IDnV1nXC91jZZvr9NVnnnEIUkB/El7Z91FG2qHayRMCjV/lTYJJBvo9Fo4DNFHY5Nz
	 k35dfmL1IGvOiprznAUGtnC4lOlScD3ogz9hv924cjV7ism7qY4QUC39R9qbC2KC3LWrg
	 b7cZo4pFMzU9ZwP6KmjMmFFTRDXmAgKH4/MTbmuCyrJ8z7byvgGOA3Eg0xvlfwuz/ZIL0
	 8LXybe8M29s3XW7xOp5+WXx44LMwregIWJKr6vsbohfVsdUCjGcXfCzyIk22ld0/BJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xp2gts+4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDBB606A31C
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 14:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xp2gts+4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1688A1F00932;
	Mon, 30 Nov 2026 14:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796048492;
	bh=oe6T8pysmL3BiUBWin6to0MKsdU/zCD+ZI9pILunF98=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xp2gts+4qJ5PfNXsAc4+tEKZF74NOxKO0yLjiHyORyJ9D32H8iYGcChHsm7YsimBg
	 Mv+p2jgwR6hLwS8+Jak0QFgS4j7p+cJ8N9eUHlFIgEeUB/L7hNZaoZuuP3/W/RlZQj
	 fXPxZXC0uNLLzk+YcVA7OlkHtuZXNmxXKL/diAscvnZ6WlYo3rSrlD3jegmixLX3pu
	 tOJtcSc5iNt81hELMi8NyicC1oy2uQdUJdNaU24JpmTnEe4kKDcz8tpqdA5Qs7sLBg
	 qpWiKwEVhAhHGfr+t/Krn4VoF+slDpdiLLvepIRaUT7rBi2Qg/ABMP57ciP1/Sgtov
	 0zX3Lh0Fn5pxQ==
Message-ID: <sashiko-outbox-241373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rust: num: remove narrowing `uX_into_uY` functions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gary Guo" <gary@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261130-dev-num-v1-1-a1b907bfd440@garyguo.net>
References: <20261130-dev-num-v1-1-a1b907bfd440@garyguo.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 14:21:31 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> From: Gary Guo <gary@garyguo.net>
>=20
> Their functionality has been superseded by the `cv!` macro. Thus remove
> them.
>=20
> Signed-off-by: Gary Guo <gary@garyguo.net>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-dev-num-v1=
-1-a1b907bfd440@garyguo.net?part=3D1
