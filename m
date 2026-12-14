Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287966;
	b=RuXII8iGlQs0QuhCzXILM8faylNI7JdAtKJLTsUcMYqNspra6S/6pLZiTHRRbi4VUt3B
	 37F5uF+sXtgt8x7DiblqmZqb+oM0/J2GM+gj8Y7Jjo5k+9B+zRR1aK2vcqkHMfuRMkVlL
	 VWKpr26Cs47evwlr42+V0xrj2pQVTRmWYvryCg7U+C7L+qlh5F9NpmSY2LQ7AQGPz7vbZ
	 BSTzGIU8NwbHuCxATvg4ah+SWNGgYHnwJxOhD8Eos8y19OQZXyRzTvFUTQeGZ0RhU4Dj6
	 cXYb0gby7BhpPsbyy82oBGvtq5e6EPndQwQKyrx28rVxvdY60s+bcGJPiDr/HB9Tw/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vhg1m1iCbhGsoTSydljWOlr1e4Jk5hU+IbpzolfpZhE=;
	b=3298xGdQMA5qm9q5807zYmqwOj1vEceTJav6YK5fsNBTS7U3DPBKJCzGgtAVAbVFSX2t
	 s3sdLcue41BRQgFpgxdAiVYP3toHrjhn/dk12MQlsszFZ9+SSCIS93cO3KgtMMJoLRMMP
	 Csu9+bFoNW11iJRIvHP5vF/DrjGVGaeiw99xzGcz+khvY0hFvJBZ0OFlaq1AnHYSev/1I
	 DWKqrzG+ZqBvRNIh5ghc2W2SXWHxYYB65kss/6suhiu4E+gVV7J47kPR4IgpKEEgRg5tK
	 7GyNbiZ3REud/t7Ue3ohWg4TVBQUUaWYY943HufWCSaTwyZd+1eIxnKCb3Vu4N4lwPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fjFKDlvT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62866606A32C
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 22:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fjFKDlvT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22C681F01564;
	Mon, 14 Dec 2026 22:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287966;
	bh=vhg1m1iCbhGsoTSydljWOlr1e4Jk5hU+IbpzolfpZhE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fjFKDlvTEz7UG4CUKMW2ZS+5P6LxqNofveu7io2EfgtYZk8RzHb9ox53yY/2Cm6Ke
	 sl3lmLtGIawyF+0X9h8ckJkce24b4sOvUeCioVZQFVLuAdPkKmfAzrmdDfc1IW/mYn
	 /k9DsJVKY5ekHid19h/AGSsw1/mE1Ur+mLU3aSZcI3uw381Q5RfCauRj1l5H9Nnwnf
	 S9caSTRaofzob6VfTlPgqdSIao6tvxaSN/Y9FIXk7bIQ2ryNZfLiFr8ywRhxRXEmLu
	 gmZWHH4zzTuMpOb+XPLWXk/+wsf6gCSBR3Pj/XO4UrQhPajA/KL3wfOzZA8hlaaiMH
	 Yw1WXZtyoJ+yQ==
Message-ID: <sashiko-outbox-269560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: j721e: Check IS_ERR() on optional acspcie syscon
 lookup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Elkin Cruz" <elkin@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261214222953.2480329-1-elkin@google.com>
References: <20261214222953.2480329-1-elkin@google.com>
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
Date: Mon, 14 Dec 2026 22:39:24 +0000

> syscon_regmap_lookup_by_phandle_optional() returns NULL only when the
> optional property is absent (-ENODEV), and returns an ERR_PTR on other
> lookup failures (such as -EPROBE_DEFER, -EINVAL, or -ENOMEM).
> j721e_pcie_ctrl_init() only checks if (!syscon), passing an ERR_PTR into
> j721e_enable_acspcie_refclk() and regmap_update_bits().
>=20
> Check IS_ERR(syscon) and return PTR_ERR(syscon) to avoid passing an
> error pointer to regmap operations.
>=20
> Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acs=
pcie-proxy-ctrl" exists")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elkin Cruz <elkin@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214222953.2480=
329-1-elkin@google.com?part=3D1
