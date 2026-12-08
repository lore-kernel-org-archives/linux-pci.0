Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706258;
	b=oialPfQssdBaD5xbN2qqIKE8ZYUCotvIiGBshgHCIMgwoVQ8EsKzrGc+0b8gMa+t66tL
	 K6Ae3iMm4NqoMArjvVB3CSDG64GLl5qP735ZU5mZiFT+Udbs3DqeJ9D4hdMVGUR0opPEz
	 BrudT5fSoEBhHv9C7xKP+G3GKj6Dq5JRh76EEwwvdpSZCl7XXbEpFc/Q0QJuVimhXpgzk
	 pb3/LsUFpiOXkVPhyxsk970FHlswAo07RIXcYSueAk7zhh9AtJrvXW4makTsc990mzs1P
	 h/Oj724obaqyijBkWgkxVY6+YeqIpqJTnYaJjpEm4tHqA8khZ6yO6A5/F+o/41LuXQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0pAPNnRp5fr0R+r/q4bvkyJvE0J7wpCxQZucTnAMnd8=;
	b=Gbvxdkulbift/9M4GPtDrEV8GPSaqH8HAhiUSht4uAdYwo0dVeWyBUsKxEFtNa7wrie+
	 fUstqZz3Mx3WLJuQgvtMzeA6jllXmgmkMQ2B31kU3OR7w72FC3ONBzaYzW7UKEcTJ9zAv
	 pQmqez5WcKn1EJrNkweV6zyTjZEd67bJwqstXgh52p4iJaK5lpXSjylZwOA3fRissKnLi
	 y/oxHch+P+Car/MM2NJ9hyUiD41sjC1k20l87wCouFecHXq1ALH6iaYqx/X6+LMbG3DWb
	 N0CNJnfnDBhd6X/roRSiOPlfgGW7ZnVqF+FTkzhFZjvnagXDpyysRJzRUxnujfeC3qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCGxRMbB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA49606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 05:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCGxRMbB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA96A1F0092B;
	Tue,  8 Dec 2026 05:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796706257;
	bh=0pAPNnRp5fr0R+r/q4bvkyJvE0J7wpCxQZucTnAMnd8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kCGxRMbBBjXZwrdgIjhj4Mn2nAknQ1SJCg1Qfe5ZYyUg+lIMMBFysKIPp8jg9zqJh
	 4lI0qyQzySIRfIzM5uqhKt3Vt2WX8nASiLNNjGtfuab3r26Hk6utvVtJNS3QpYdAug
	 03BeXaKtFi+L68g+HByy3QUPVkkDuD2mH+QSKzyTlMo6h6RpiCimBGl93AmRLONDqX
	 uTrucnlK1FIR1NiNEQyDGAnW4JkH6f9nG316nbC/TG56diN/R81Uutlr5nlEl58MbT
	 LZLNFaJglApOBxcIllGfJScfcSUhCQzs0x/v3PTAKpfhVEORmlJtQSbHRpQEqXju7m
	 TugG7DDpQC3oQ==
Message-ID: <sashiko-outbox-255769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/13] x86/PCI: Keep E820 clipping within
 resource_size_t
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Siyuan" <hsyysy@163.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261208035054.2801415-7-hsyysy@163.com>
References: <20261208035054.2801415-1-hsyysy@163.com>
 <20261208035054.2801415-7-hsyysy@163.com>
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
Date: Tue, 08 Dec 2026 05:04:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] x86/PCI: missing Fixes trailer for commit 4dc2287c1805
--

commit 0ac09eb968bed2af9607b86ee5c56c5b5223f45d
Author: Yang Siyuan <hsyysy@163.com>

> x86/PCI: Keep E820 clipping within resource_size_t
>
> On 32-bit non-PAE, resource_size_t is 32 bits while E820 entries are
> u64.  remove_e820_regions() passes a >4GB E820 start/end to
> resource_clip(), truncating it and potentially clipping a low address.
>
> Add e820__range_clip_resource_size_t() to skip entries entirely above
> resource_size_t and clamp an entry that straddles 4GB.  Use it in both
> remove_e820_regions() and pcibios_next_reserved() so the old allocator
> clipping and the new splitter share the same range handling.
>
> Also handle the case where the clamped entry covers the whole candidate
> range.  resource_clip() would compute end + 1 and wrap the start back to
> 0.  Make resource_clip() and arch_remove_reservations() report whether
> any space remains, and have __find_resource_space() skip an empty
> candidate without moving full_avail.start.  This avoids both the wrap
> and moving the search cursor backwards for reallocate_resource().
>
> Signed-off-by: Yang Siyuan <hsyysy@163.com>

[Severity: Low]
This fixes E820 address truncation in remove_e820_regions() and end + 1
wraparound in resource_clip() on 32-bit non-PAE systems.  Should this
include:

Fixes: 4dc2287c1805 ("x86: avoid E820 regions when allocating address space=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208035054.2801=
415-1-hsyysy@163.com?part=3D6
