Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306038;
	b=dTPF0xKmz5bE9Jnmo/WQ7ff/kg7ceYYkiiKunLtpdUTDBVbnO3E7RZO4Q9pJCpXO36XZ
	 cloff7Trw/qzJdKgE0RRV2hTdwNzGyM31u5lNy1LCBG/emCnb3KkEatx8PjcF767A1ZYz
	 NcwsCud9WktGjUurA0wdamTXwcsd2x0l/KWmwUuE6Lw6hK2ifJ72ZRw0pGQAu2wEXTcwD
	 Z5EGrl7iWc3wjoJtiPAU+uI4JN4VHljxcmAeNEcTIAySnBd9STzh7xVgt+OMgyip+Tiv5
	 9LNXc+o5NkTtwcnFCozAHU4vla88URlNLoeILO6v5R0/zIe+Pe5HeVBt/eARH9zza0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306038;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3ZZG5YRGTxE9OylK52B3DXsfOAdeQMGZFP2V/9rsPPE=;
	b=MDCsX1Cb+rU5xwsc8B6sET5LXBnjlrZ10XUFD14tHGvB4rgmcOoKmZ9zieyeZY67c90d
	 3kiKYhV5DpQTE1PUj+oEqbLNKwaEHIM0SOT+8FqUBEoz0Umq0GdhoUu4LhwfuOfLu841O
	 WruTIjsi1wXGUxZUa530y4ffA7ZZF15KwNleiFvTCjR/XSGiNo7Kd10HyMb9mgz//Fr6B
	 VnUcr19iikTHmnrYkVZOqOG0ASXiyhsQeFJnG1LjZHYdsjrLIsgio6Jyvqoz9gUOq79U2
	 1iUx8sNdh1owj0Zizy4LIrGXIcOOMYNvBzrIIm+M9JCNrjLKFJfAB+dW5TGyFTgbxLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+ZJnWb+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A03AF606A32F;
	Thu,  3 Dec 2026 13:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+ZJnWb+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 425071F000C1;
	Thu,  3 Dec 2026 13:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796306038;
	bh=3ZZG5YRGTxE9OylK52B3DXsfOAdeQMGZFP2V/9rsPPE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b+ZJnWb+dmTM2yPFJ1OETUoQMo/S4JNxzDX1UboR6pCyqSdJ9GVFuij/5HxtKe6T6
	 2b7twJD4uHm4Ak+3rQ2+Jd3v+e20N3VYOrjMi/6IfNpAW4wlgLaBFVGvXw4Iq6QlyV
	 vb4BUrWx88E4uctHlxQRNCaBfMiMiheo8qTTsVNfXUFbjbWKakHtpZOA2kGt1YzN0E
	 AId+JUtVNdPPnSelhqDqZPy0UPsC3mdU+dn/byPCygq8LqyEFAtzPkhg4IR5qvxPF0
	 jiRQuz/EeMh1uy8WRitRcHwh2BVPzQxEW7L5iJiB6aYb4SQaLQ6H5Rh1pAkbFKkMqU
	 Mdz4qAOJWggCw==
Message-ID: <sashiko-outbox-247899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 07/22] ACPI: APEI: GHES: free an estatus cache entry
 when no slot is found
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ahmed Tiba" <ahmed.tiba@arm.com>
Cc: linux-cxl@vger.kernel.org, linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-7-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
 <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-7-157aac88560b@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 13:53:57 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ACPI: APEI: GHES: missing Fixes trailer for
  ghes_estatus_cache_add() leak
--

commit 78b96b37def9b63b1e236f00b86d334b82efda8d
Author: Ahmed Tiba <ahmed.tiba@arm.com>

> ACPI: APEI: GHES: free an estatus cache entry when no slot is found
>
> ghes_estatus_cache_add() allocates a new cache entry before looking for a
> slot. If every populated slot has a zero average period, the selection lo=
op
> can leave slot at -1. The unpublished entry and its allocation counter are
> then leaked.
>
> Return the entry to ghes_estatus_pool and balance the allocation counter
> when no slot is selected.
>
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260617141000.8392A1F000E9%40smtp.ke=
rnel.org
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>

[Severity: Low]
This fixes a leak introduced when the else branch freeing new_cache was
dropped while replacing cmpxchg() with xchg_release().  Should this include:

  Fixes: dd3fa54b2eee ("apei/ghes: Use xchg_release() for updating new cach=
e slot instead of cmpxchg()")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-topics-ahm=
tib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com?part=3D7
