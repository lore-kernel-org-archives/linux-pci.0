Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799182;
	b=B2gQRHH39tUVHWEc7O4n2td5sKdMN6lU4HI8BoVJCPf02vBsgTHr6z4FnvjQQdVvBqbc
	 GGFKZ3SCr8PihOX2ry36QfaxlCeEL+ZH3ZFMGEbNyYc0SnyGRfnVjMFaEowSSNfLj2E+5
	 3BRI5/yvMsfqX0gtx46NzdkJFp6qpNokIu4tUo59VniGdwNpoUe2E35eYzWt0r/eYVaR7
	 6xhZXwxMcdPTrUI0c80zLjPCQlNj2qzOVgQOjdcchVqIJSxp/+OH8mYVmtQcizjoeCVsE
	 XyAk1TAiL0D7eMc+lVsMnnG8egA/4yPJY8Rrkou2LzmgyDhXPJTJub4sho0mUtpdk8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799182;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U/j7jGY5RyeeVvBvBl/9OXR3FgN9SBq1l4M905z2ufs=;
	b=OvGXtNITdZkGVcvAsmYgq4aNYwl9kZnjiJEItvEGlhEYFvBraJmrJCpdyPvCcxNTu+ay
	 PW/rHspBvLFYD3e6FHGUWSgLqQgRbFipeDFlTYRb5yuDiRSmxrWxhnZp3TxjpX0+Wcfsk
	 HzoiqKgqMYB4L/oe9nQcwAtarZNsbTrRQbobRf6PG8juTbrdlp7GS02Iw99lyl/ruqtSJ
	 vEWGXi1uKsDrUWHE8nR59FwiWCi3D4/E+6lDgXbqWeeUJY3UAUde+YHWvIQ2LWvuaUExT
	 wiZ94jIkcaQGHZ8fmPSjhqpzvb3voFaeqznMg6JlF8Zc/FKjdVQ+m9mQMWk1rVsMhIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVbKucYr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC66606A31D
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 06:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVbKucYr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D636E1F0092B;
	Wed,  9 Dec 2026 06:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799181;
	bh=U/j7jGY5RyeeVvBvBl/9OXR3FgN9SBq1l4M905z2ufs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AVbKucYrZdxUc95F7E1UUWPwBJTyq6FlkCXAkOIZxMrPQmE3mR33biXYxbFsYUYjz
	 b6kc4Lu1p9vFa8+2jiSXL3Wy5mdGQuTRWy1MekLdP8XJJYQPjBC47Ji2k/CNCTHF2R
	 oaLlb3pSbzy4Dw0/bjTCEJFrKEwKPLztSwpbxF73O+caHPryG4o7P58g391zX05Xjg
	 qyyJf/3eS2jMQRdJeJKNVnfxwxgjBe/qrp18vaSyL/QpxWlfXNtUoD9plxZMPXymrM
	 7C3e7ppun3+QtiL/BOtFzFyJzYUV98zhXxTRgwjNpbHOtSNWv5wg+oNUpqouylaDLS
	 w4COe1vyPOtWQ==
Message-ID: <sashiko-outbox-258173@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] PCI/ACPI: Initialize the handle in
 acpi_get_rc_resources()
Reply-To: sashiko-reviews@lists.linux.dev
To: lirongqing <lirongqing@baidu.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261209064657.2127-1-lirongqing@baidu.com>
References: <20261209064657.2127-1-lirongqing@baidu.com>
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
Date: Wed, 09 Dec 2026 06:53:01 +0000

> From: Li RongQing <lirongqing@baidu.com>
>=20
> The ARM64 host bridge drivers for Cavium PEM, HiSilicon and Annapurna
> Labs use acpi_get_rc_resources() to find the ACPI device describing the
> host bridge registers that MCFG does not cover.  It matches by vendor
> _HID and by _UID =3D=3D the segment from the host bridge _SEG.
>=20
> If firmware provides no such device, or one without a matching _UID,
> acpi_get_devices() completes the walk without a match, returns AE_OK and
> leaves handle untouched.  acpi_fetch_acpi_dev() then passes the
> uninitialized handle to acpi_get_data_full(), and it is dereferenced in
> acpi_ns_validate_handle() while the host bridge is enumerated.
>=20
> This is an expected failure path, not just a firmware defect: Cavium
> falls back to computing the PEM resources on old firmware, and the
> HiSilicon and Annapurna drivers should just fail probe.  With the stale
> handle all three crash instead.
>=20
> Initialize handle to NULL so a missing match is rejected by
> acpi_get_data_full() and cleanly turns into -ENODEV.
>=20
> Found by inspection; a zero handle is rejected by acpi_get_data_full(),
> so builds with CONFIG_INIT_STACK_ALL_ZERO never hit this.  With the
> default CONFIG_INIT_STACK_NONE the slot keeps its old value, and with
> CONFIG_INIT_STACK_ALL_PATTERN the oops is deterministic on affected
> machines.
>=20
> Fixes: 169de969c018 ("PCI/ACPI: Provide acpi_get_rc_resources() for ARM64=
 platform")
> Signed-off-by: Li RongQing <lirongqing@baidu.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209064657.2127=
-1-lirongqing@baidu.com?part=3D1
