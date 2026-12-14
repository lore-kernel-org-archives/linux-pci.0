Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240681;
	b=YUKpGX5uY2TjJP5sz0NiI5GYkB5Z81olNYRzJ0dVcootRIPsgyReT92qOZdfpCd3ILYo
	 uEMEktPCffzClWhGmYnjpdFrpBhHliD6JB5Bn94/4mL7FK+Evrz23SXpU8sQs19M6z5BO
	 ixyQICa9wqlA2bMikpW56l/qQujY0MzWtZAid3PDZ6YtazcwqKL568H9jyyidSGDBOSDD
	 xKgZUbx4t5Vf1tJjAsUDjMFzKVgwS2gVnFvUAEckC9l6JYmX6dGJykl4UY6JQmw7Lnc0e
	 bXPL7uY86366E4AAI0B4j5/rNzVQaAhgv/hUC+H8oEscXPF9+iJIj1pU1ZtJPrNPrnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240681;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KrtVz4YC2AX+lzUJyvgZyk/mFuAxqIQB67+iRSgnfrQ=;
	b=YIu7rljBs4PCozMMwXh22ZvynPY12isygcf9OJAJ0F+ql+KSGi63VBHh6Rduz/jA398m
	 Lw68Dpb377jJ6ps5e4LaUrjZAcWgmHXEsSFaE9UFjD3bEgdBxPp+ky1e8aK+g4/Ubtrlo
	 qhLFlJt9xn5en1SbY4ENR6KBwMfLxSyK8q223XPKZq0XS2L8lcAWpbbCQwamkizZ4ZdNO
	 I76pGiq3ndo2g0pPV57Hz6qD3LICi/3PBXzUK6ZtadhCAfYbMZXnUHUL6mQ1ZvJVxWTtC
	 0XrLnubdY9JBvqoNfI/qbcFQ2TG/EPrCQHo0dCuIzRZYzxJnOMtLqmfJ8oZLIYAsSYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UVpVq/1O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3107606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 09:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVpVq/1O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 869631F00936;
	Mon, 14 Dec 2026 09:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240680;
	bh=KrtVz4YC2AX+lzUJyvgZyk/mFuAxqIQB67+iRSgnfrQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UVpVq/1OwF31Uv0EzbYPXXzBOnTYxS9i+oAMN/WbObaMb9sdZn0dlrx03psiUlYEd
	 CPVoWD5pNZNT9WWdW6slaC2KnpSV8my1iVQMi971pS0rzsg1OHhZ3tkQwRZz986AJP
	 vLz2KAQb9/LCeUKt+9koi8h3LWshxKounsQ9Cl7rwweUCPOMJD4THftLms8oaQvbSz
	 rPk0bdullx1N2+BBHEmd6aLyyF6U4NBHM+uuZeNang4Gw8dQkivj49+yBHhCAWBBOu
	 +0MD1tU1Sa+uC5TwysMI31TIBnz2FLywv3M9IMFEoSit6CbM/NSwoo0vA99OyohvfU
	 3QPR2K74Ia9Sg==
Message-ID: <sashiko-outbox-268184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] PCI: j721e: Check the error of the ACSPCIE syscon
 lookup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anton Protopopov" <a.s.protopopov@gmail.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261214093849.3877-1-a.s.protopopov@gmail.com>
References: <20261214093849.3877-1-a.s.protopopov@gmail.com>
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
Date: Mon, 14 Dec 2026 09:31:20 +0000

> The syscon_regmap_lookup_by_phandle_optional() function returns NULL
> only when the property is missing (-ENODEV). On other errors it
> returns an error pointer. The j721e_pcie_ctrl_init() function checks
> only for NULL and passes an error pointer to j721e_enable_acspcie_refclk(=
),
> which uses it as a regmap. This leads to an oops.
>=20
> The lookup may fail with a correct device tree too: it returns
> -EPROBE_DEFER when the hwspinlock of the syscon or the driver which
> registers its regmap is not probed yet. Propagate the error, so that
> the probe is retried.
>=20
> Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acs=
pcie-proxy-ctrl" exists")
> Reviewed-by: Aksh Garg <a-garg7@ti.com>
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093849.3877=
-1-a.s.protopopov@gmail.com?part=3D1
