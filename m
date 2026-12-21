Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815499;
	b=uXeL3ISJaoHo3R2A2StjGK9mBxyv+NzbOGEU7XNhxbUSuXVRjRvKDuPmzUQFiUQmsMr1
	 EAZ5Sou+Wh3lhWwVij6REFEBp3/+B6PutyjKyYxCDo1S0YP/wfG1Yu4nYfqWaeD7k2ltz
	 fZygZOwFV8QNgXUe5YQZVrGCWQ+DA9fxatwPtqdtQt3DWPV56hAuNl231vp5Gwf8fyDrQ
	 XA6FZgfrEktJBmXFdjRNsSbg21xAsE4INDdPinMcZhOQ/0ThGAiKoZy/Smpf+x3gAqZe/
	 5oIEEOUooDfcsY0+hEjEBNfr5LNAnP0lIQHj4B8VDSoDqOboI4/h404rk+mqb4dyioQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815499;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fuaFmzQZkg93HB0u6tejLW15r9w5DsyJHn+hZaMW2mo=;
	b=fDsUi9yILAJ0IDpjeZ7R/gc48AdVpJVYwdR8UTzT9FYnSpu4CGdAyj2k63sp8W0pzWeg
	 eMWTwdbiT2PXe2fVyLlIVTYXAfCNrRvw2LKUWZz04rwTvP0cKLc+Tc2Gcd2jVm7/EF00v
	 eQYV/3gbtuVpmwJbTYFkiRvarII2/u2I4knibXkNhN3SDsqoQFjzeoqVrZCm9ld3OIOgR
	 5eQqD5CjLcZ42ueXMomYeqaRCwb59HAu2qmUwqmkwyLXcEcU9i/FvgKfQyZKOYrNkT4yx
	 Yn+IJpIAX/5mei9A25w5Wqj5hjzCQnlIXij1eUK1jkX7z8Ay168Q4lnsmK1/b6DVAsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IH5z3HMw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D75606A31A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 01:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IH5z3HMw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33DD21F000D9;
	Mon, 21 Dec 2026 01:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797815499;
	bh=fuaFmzQZkg93HB0u6tejLW15r9w5DsyJHn+hZaMW2mo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=IH5z3HMw+0rDErvfhFO2RVHm0ngMPgeekiGDvQmSFZOTggGC47a/ohPoJpmC33pcA
	 pMStkqJvMbISYm1ndOw9r8etxNEzMqJ4jkX09162ugLhuxagZ92gTHw4Obb2c0S/C7
	 +bXSNH84PQuoTIjVKAMhrk6FEnIampV7WXv0kcWuTCvOD6xvYr+jBYAj2M9DtYGLW0
	 BQYwaJdFDleFIW8WPpRGr7aqMlLkLCw4o8Peh63YOJLDJYwpjeMSQNBwfp+rduuYEZ
	 EhgJTmLfPFDW/opa4gnD3rScnDvCGr+mHsbfvMjLuD0NvZAW5han7r/VCLTwT+XPJe
	 AU+hiuG8EHACw==
Message-ID: <sashiko-outbox-280798@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] PCI: Add KUnit tests for slot and bus reset IOMMU
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261221010351.2458971-2-jiangtianfeng@linux.alibaba.com>
References: <20261221010351.2458971-1-jiangtianfeng@linux.alibaba.com>
 <20261221010351.2458971-2-jiangtianfeng@linux.alibaba.com>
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
Date: Mon, 21 Dec 2026 01:11:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: PCI_KUNIT_TEST missing if !KUNIT_ALL_TESTS prompt condition
--

commit 57af74c7f3555f6dabfc15bf1fe080b5cdbb80f3
Author: Jiangtian Feng <fengjiangtian.fjt@alibaba-inc.com>

PCI: Add KUnit tests for slot and bus reset IOMMU handling

This commit adds KUnit tests for the recursive IOMMU prepare and done
helpers used during PCI slot and bus resets, using KUnit static stubs to
record call order and inject failures.

> diff --git a/drivers/pci/Kconfig b/drivers/pci/Kconfig
> index 0c7408509ba24..fe019a646a68e 100644
> --- a/drivers/pci/Kconfig
> +++ b/drivers/pci/Kconfig
> @@ -271,6 +271,16 @@ config VGA_ARB_MAX_GPUS
>  	  Reserves space in the kernel to maintain resource locking for
>  	  multiple GPUS.  The overhead for each GPU is very small.
> =20
> +config PCI_KUNIT_TEST
> +	bool "PCI core KUnit tests"
> +	depends on KUNIT=3Dy && IOMMU_API
> +	default KUNIT_ALL_TESTS

[Severity: Low]
Should this prompt be conditional on !KUNIT_ALL_TESTS?

Because the symbol stays visible when CONFIG_KUNIT_ALL_TESTS is enabled,
an existing .config that already has CONFIG_PCI_KUNIT_TEST unset will
keep that user value and ignore default KUNIT_ALL_TESTS.  Per
Documentation/dev-tools/kunit/style.rst, KUnit options that default to
KUNIT_ALL_TESTS should use "if !KUNIT_ALL_TESTS" on the prompt.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221010351.2458=
971-1-jiangtianfeng@linux.alibaba.com?part=3D2
