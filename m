Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537798;
	b=Wq0sB6KUA/B/5q2W7g4/2j70tcSHQQGgz0G7HiikTO2vrxGE4dYLHEcDzbQtFpe9hnrh
	 QNpRMVgvXrC3psP1oWgNCeCUE3TDCgDvhr2xCyXxT3b3EkjG+kn89MHVMZDqQvMuqDll1
	 YK8Kixy9CPhf8hfmHy3OKpUbDlnLDJTZ5ftnwz1WQlpfepln2488fDZ8IUQBCc8TANNwt
	 MpaWhrmLsGsv66F3+ar9WAY9wEHdlgAKMpkZVa/wIcEGYT+p+aMPUqFlfO/DZ24g3mXxk
	 +ci9gJFT0OBRst6OeX072HtzU0nZbSJAf0wCapjZRCwbdLdCktgT+3MmA4osdFnv0LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537798;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=haJc0z5pu6v3LATxSSulzSMpMAlJYSNoXOsiRmn6koU=;
	b=JubWvuhmwqVa853zke6+KeoiLelTmS8EE0tVfoKuZpy8GaOiVduaNIcr3EZidEerEDxi
	 zmEzY4sOrdsgSSeSt9qCUbwRoMhP7yY27DdTYMx/m+4RYE4L0prMBY1cKRP2ZOKKG1v1z
	 ffMnfI82PEJeyVuZ8mZLgge7hkZzW4qDO12+CXRbrzerMP7AaWZTM2FKTQUhr+JWKFd9h
	 v8cTu05mxbL4W1Kxk0qe9pZnaL2AZL0XR7eFw0/EPA8YuYgQ4+3FHFzrv2mio89iMZA23
	 gx0tw07HCASJW3viIdUnWoyY9ZJL5GdFCAwO/AfEEYPm+VWNEKdI2FY3sN87/G0oI0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8pNleJG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B034B606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 20:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8pNleJG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 350791F000DA;
	Thu, 17 Dec 2026 20:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537798;
	bh=haJc0z5pu6v3LATxSSulzSMpMAlJYSNoXOsiRmn6koU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=m8pNleJGDZOFEhYCZ3Komjp6jgWq/W0ueP7dSu53JT+YT/x4Wos/J1h8MUUNjU0x3
	 pmjrwHy37//tTg9BR+pzq1etbvXITOzUMQz76m++R9vaybg9fAodGxx9jmZGr9PqeD
	 0GG9v0Iv6m64mvbJh2D15otzH9IRJdP0sO7kFjFpq9eBD+cFHSxF0zqcS+6IwN9WZi
	 YBipeEtJE099Upds7Mf57ovubabSnRyaBrLa2psX3fUKnvedE4R0LZhxuI433Sg/5k
	 VlK1k5Xkv5F/Zw8zZO7vBbprlAjAKF9NABWn+OZGUQ4CTKLj1u4jjHX3K4IljVpeVn
	 J1oGtlGRe1dMw==
Message-ID: <sashiko-outbox-276109@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] PCI: Fix too low head alignment due to remainder
 leftover
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261217195004.1541-1-ilpo.jarvinen@linux.intel.com>
References: <20261217195004.1541-1-ilpo.jarvinen@linux.intel.com>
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
Date: Thu, 17 Dec 2026 20:03:17 +0000

> calculate_head_align() may return 1M alignment when any aligns[] order
> smaller than max_order has more resources than its natural size. The
> head fill loop first lowers head_align down to the current order's
> alignment. If the remainder is not consumed completely, any remainder
> leftover at that point is at least the current order's natural size
> (the resources in aligns[] are always power-of-two sized). The
> subsequent iterations then always find enough remainder to reduce
> head_align one step further while leaving enough remainder for the
> next step to do the same. This results in returning the lowest possible
> alignment, 1M.
>=20
> The remainder cannot be used to fill gaps smaller than its own
> alignment. Therefore, zero the leftover when head_align has reached the
> alignment of the current order.
>=20
> Fixes: bc75c8e50711 ("PCI: Rewrite bridge window head alignment function")
> Reported-by: Claude:claude-opus-5-5 <noreply@anthropic.com>
> Signed-off-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217195004.1541=
-1-ilpo.jarvinen@linux.intel.com?part=3D1
