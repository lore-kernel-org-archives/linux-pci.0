Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183878;
	b=UnhYZ/2h8WnbyY8Wr16wFOXM4N1ESqAyQbHG/zWP7/kBF51kYbixh5CKZVtkZ+6Q8udt
	 L9pV8UMaVIY5Tp7JZ1phzjyDI6AToKYbOpsd2a8MKc4zSv0G0qdIw4YiE/UA2ZdY68FZL
	 v2UOx6I9JT/phq5u9RyJXkYdo6tmVJN2BTMTjzDImcdVvf5AGMSaqjaY/HWu68BVjJJXG
	 E5u2xq77AorZTGswwLnan70ymCmMwSFKg1DM3wdyVSA7xPJNgQk2kbPni6XItAbRM1wpJ
	 J8BYQgwGFItZJSpc5t36ra/hIpGS13n1BzMT52D2xnVdkAf4FudiBWArOamo55R1C5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183878;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XhFkuzo/EFmvFgSGrt4LvJhA/Ujnr1keZ//sPULNAZ8=;
	b=rWkrkNjwlhyJXczzmUp7GVgHJt+mNq13KdC6RuGfaog5sl59qIB4BZhHGx9RZIt6ra07
	 uEtEFJ5iOJoAia5SrLPoeKVO2r+QFOm50DCvmCQaKw9WSgcwUw1Ll8fu/MUnYf41P0rCq
	 Sfo5GKQ9T3CRbpo1xRZdNh8dp5DWFj2QW249Bg3IuGfw46vZjx0EJoCOzZHnlK7M93Azl
	 Dv6ddfJDjR60OvV8EwudEBR3NDtxUL3W3bqeusl+E2kdkJmi9zo7nVs85yXBbGyII3iYw
	 aMArc/CMUV6R28eojjaAoSSpdpLuQqJO1/TAKEzdkBGLT7If/Kek277xvtBCvx4nlBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcpswppP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F5C606A31A
	for <linux-pci@vger.kernel.org>; Fri, 25 Dec 2026 07:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcpswppP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE5E31F000DA;
	Fri, 25 Dec 2026 07:31:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183878;
	bh=XhFkuzo/EFmvFgSGrt4LvJhA/Ujnr1keZ//sPULNAZ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UcpswppPZSPgloVGv4eHhqJvPVeSOO8lU1ZX1l76MhiqmL3KYu9oGFY0MeMKZ+GGz
	 um3NUqsoHe651KJjmeu4Lr0X6Psk3TTXBTum1Kcy4xJl30lcMWJ7MU0V8adJu3P2Sd
	 qUgI8zb+TjfNv7ia+Eiz2+hKZ+huSbz/yS/V++EkYUY3Q0HWR1AiwAixuKmyKKDjHv
	 LQL3pLauZGWkx85adxE4rjXSlAuOPP3tjxiztvUGqphv4Zkar08nc4kLUaPGFjElAP
	 9QgWEqp4HJvLpvRMIxIxdCfonHHE5KZbuCysJB9st50PsE1JYzmYn6JzC/ViZsbg60
	 vCkD1F553kxRg==
Message-ID: <sashiko-outbox-287984@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/9] PCI: Use cached devcap in more places
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpaC1DaGllbihDQykgQ2hpZW4=?= <cchihchien@google.com>, linux-pci@vger.kernel.org
Cc: media-ci@linuxtv.org
In-Reply-To: <20261224073101.757570-2-cchihchien@google.com>
References: <20261224073101.757570-1-cchihchien@google.com>
 <20261224073101.757570-2-cchihchien@google.com>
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
Date: Fri, 25 Dec 2026 07:31:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: missing Fixes tag for quirk_intel_qat_vf_cap() devcap fix
--

commit 6273ed971bdd34e953f42bbe858ac0f355f74c79
Author: Dongdong Liu <liudongdong3@huawei.com>

> PCI: Use cached devcap in more places
>
> Since commit 691392448065 ("PCI: Cache PCIe Device Capabilities register")
> has already added a new member called devcap in struct pci_dev for
> caching the PCIe Device Capabilities register to avoid reading
> PCI_EXP_DEVCAP multiple times, use devcap in more places.
>
> Also populate pdev->devcap in quirk_intel_qat_vf_cap() so callers using
> the cached devcap do not read 0 on Intel 8086:0443 QAT VFs where
> set_pcie_port_type() did not find the PCIe capability.
>
> Acked-by: Hans Verkuil <hverkuil-cisco@xs4all.nl>
> Signed-off-by: Dongdong Liu <liudongdong3@huawei.com>
> [cchihchien: dropped pcie_aspm_cap_init() hunk already upstream, populated
>  pdev->devcap in quirk_intel_qat_vf_cap(), cleared devcap to 0 on
>  PCI_POSSIBLE_ERROR in set_pcie_port_type()/quirk_intel_qat_vf_cap(),
>  dropped v11 Reviewed-by due to the quirk hunk]
> Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>

[Severity: Low]
The quirk_intel_qat_vf_cap() change fixes a regression where pdev->devcap
remained 0 on Intel 8086:0443 QAT VFs, causing existing devcap consumers
such as pcie_reset_flr() to fail with -ENOTTY.  Should this include:

  Fixes: 691392448065 ("PCI: Cache PCIe Device Capabilities register")

It may also be worth splitting the quirk_intel_qat_vf_cap() fix from the
refactoring hunks so stable trees can backport it cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224073101.7575=
70-1-cchihchien@google.com?part=3D1
