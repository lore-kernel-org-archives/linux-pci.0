Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279373;
	b=kTarIv0htf4Siw089ihW9yQHqi5JZc/mCeQxmBM0lG6H97XZeYo+EP60yvUpb6XI6KlJ
	 Xu8NhFUeDo5MrwRampkGi8kbBp0FJptErb7E0l9r9MyJ1XV6OsJ0IPVxE5ewdt3ycdpBk
	 bo6UmmEyhZmwyMvdmiIZEQIsCP3uwpwqQiSZ3QnCHoLXeYN7aA3qkrtDhmLtJ/wmF5xjs
	 ybHRQUzchOz5+JCCEVqZUJAj946woQZ7dDatAdaRgRNlDD9+mCBu84oOfQPAnxkTvg9z1
	 SeKwfcX5xRT5Dnyb+ElsmB0HctxlgmHG+zTpUe9RB8SQfvDTWx28dk4mPZAmqWZqtjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GXUVGkuOU1M1xfupL0G5eksfm9zoj1u+NpXPQ94kLCE=;
	b=D8A0Me8WPqLqWNLfls1dSQqxY4atAoeaOoNGD5RKajbjmhBRTZAckMo+tolf3rYIw/+5
	 aslNrf50fSxk2ZJWTxx+DYdbanZNU2rN+2Yeg/18snqQMSGdzlaAgHnSnKYDwwHrhjRYi
	 9ecq/UScwfmGicalqU0Nv6Jp8vx4oHBHR6KG1X2l/kdy0k4OoObFxAxsaG6QzpOT2OtG0
	 wSJkZzYFtqsWj0WebXpaPKwF+ETsJF5urvOkSf3E5PjewBNx/vka7yPgP0YC9UZYaKaiz
	 uHh6ZsmUktq8wMVJZARnM9XoqnyNffdNDFZ/+YJSRmRzZKf8nHIIt2nS6lQEZxDltkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xm+R1PtS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2B2606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 20:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xm+R1PtS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 363931F00936;
	Mon, 14 Dec 2026 20:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279373;
	bh=GXUVGkuOU1M1xfupL0G5eksfm9zoj1u+NpXPQ94kLCE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Xm+R1PtSVgepb3Zho2I3C0MSK0Qiaa7txtJ8QkgY+vfVmpVk2OMabNXcF7wrlunHn
	 AqgCD67Bxyi1wyafRJ8k9aEHbrE7PyOtmxwTtA+SKHx8TS1IUz/yFiqzVSgHqow2Fe
	 dx7DHqT48VbDmE7DeDsmivi3oxb78MmW/97QhcZqX+/kh8nOUsSK1HuxWFpjOUxDem
	 /QJ8Zj53w33eD20rR8x8RgYKvYKufiDIuDSe7sOaBCS0jv9lXBu95/Vqsw3CYVQGXH
	 RI/jueapdF8iKvnsyxm0UW9wcQ4cdg3/vtwX0a/bwsblOsiG0gBKOH4VCdT27YN8eZ
	 P4/qCf1hJzJHw==
Message-ID: <sashiko-outbox-269417@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 17/18] selftests/liveupdate: pci: Test ARI Forwarding
 with pci=noari
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Matlack" <dmatlack@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261214182938.3188494-18-dmatlack@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-18-dmatlack@google.com>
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
Date: Mon, 14 Dec 2026 20:16:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/liveupdate: fail-open -x option handling in
  luo_pci_test.c
--

commit f734cd9861d98afdfbd67f8f62986c1bef71388d
Author: David Matlack <dmatlack@google.com>

selftests/liveupdate: pci: Test ARI Forwarding with pci=3Dnoari

This commit adds a PCI Live Update selftest that boots the first kernel
with pci=3Dnoari and adds a -x option to luo_pci_test.c to verify that ARI
Forwarding changes on the root port above the control endpoint.

> diff --git a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c b/tool=
s/testing/selftests/liveupdate/pci/luo_pci_test.c
> index acbc8b3ba8164..56cf7ac228e8d 100644
> --- a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
> +++ b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c

[ ... ]

> @@ -112,7 +116,7 @@ static int parse_args(int argc, char *argv[])
>  	int stage =3D 1;
>  	int opt;
> =20
> -	while ((opt =3D getopt(argc, argv, "s:p:c:m:")) !=3D -1) {
> +	while ((opt =3D getopt(argc, argv, "s:p:c:x:m:")) !=3D -1) {
>  		switch (opt) {
>  		case 's':
>  			stage =3D atoi(optarg);
> @@ -123,6 +127,9 @@ static int parse_args(int argc, char *argv[])
>  		case 'c':
>  			opt_control =3D optarg;
>  			break;
> +		case 'x':
> +			opt_control_changes =3D optarg;
> +			break;
>  		case 'm':
>  			opt_marker =3D optarg;
>  			break;

[Severity: Low]
Can passing -x more than once or with a bad register name cause the
positive-control check to silently pass?

pci_vmtest_expect_control_changes() appends a new -x argument on each call,
so calling it more than once overwrites opt_control_changes and silently
drops earlier expectations.

Unknown or misspelled register names never match in control_changes() and
silently skip the assertion.  Similarly, check_devices() only evaluates -x
on ROLE_CONTROL bridges, so passing -x without -c or without an unshared
control bridge passes vacuously.

Parsing -x into a bitmask in parse_args() to accumulate repeated flags and
reject unknown names, and failing if no ROLE_CONTROL bridge was checked,
would make the option fail closed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182938.3188=
494-1-dmatlack@google.com?part=3D17
