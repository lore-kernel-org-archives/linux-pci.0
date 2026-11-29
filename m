Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960064;
	b=wnC47C7E16YJqvJuleEgaVNW2hMXDN16fnTCWhmZbv1SrbI3zGbLzebundYAA+opZUwU
	 fjA8g1yyoBErsfP/ThwWjeiEti5RHdlUUyjW173rA9NxqWrXhtAdZ2SQfLcYUJeHJOqmv
	 b6JYhkLKa5UkkBHQulh5cXaBdll0FrQQguP/nBzKa34krxUN/q2mrCrX+/7jGVAnjA1RK
	 wUKXQJuL5wGlMjEWKq+U+lbsQOfU1JeD/XrE4CH/rHFnEt6tqczEL5kuASh3W6iMdvGRx
	 CWk4BVbJqdhAK0A2MeVlAtxi+4sl5OjusfN7aHL1BY+mF0qkwgFPcdtFQrr3StTcbbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960064;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qotbxJYmXcAqjyErUhbpb5ZsU1n71+8s4Htt9dX/l78=;
	b=a5G+b6zQvD8tXsFf9v7a+Bk/lwuNQTiy5u8D2k1OMgIFy1RyYdbW1A/q1ZshpIKza0mC
	 pwNld9xJVw4l7exB9M6c9a5lGJbA64GTMrZdX1wc/Xj2RBdCrCcqcMVR24kpXrbqGDLSi
	 KivSKYR4kuGRF0PaSbCHD/dHY59Roz6akxQxA9uI5TO9TCZY9C5zRYICWpe9+juHzQOog
	 iahnzvvZEwL6UfhPqpwxTXnVlqDnismqFT8dBZRSWkMcoAPJ2I6NIRCahet3bqDRkHh0a
	 bXRzzDv6fL2rb/inTuXj+pD8uoZdi+8tFJ+YVKSvrKqBvd+qKbWj0wxFjwIgXpQ/oIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJN8cBKi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B4F606A323
	for <linux-pci@vger.kernel.org>; Sun, 29 Nov 2026 13:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJN8cBKi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2D511F00896;
	Sun, 29 Nov 2026 13:47:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795960063;
	bh=qotbxJYmXcAqjyErUhbpb5ZsU1n71+8s4Htt9dX/l78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TJN8cBKipaRDlHaawzJNHPgNNAgZ+af86G1udwQUWPZIstyjDn9rQo+LNaderJhXq
	 hvlg2wR2TyBGwKQS1FT7ElFRhO8pmlq2Cjd0Oqw74txTYZuXsEhb/LW9ErIXeh5pf/
	 BdFSDEunxtttNu0l/GSFW49Q26tKczBKKcLNLGr37UtXo0NDObWDETVSH+XuBUUYpI
	 woCoOXhDO+klJKw2gDlnCA8cayPdeQXckhfwuhIqsmBnBhXQWL+6dpo1pgfdlGJqBT
	 3t6VaLe5CKv6m0OzpHIgwXKgp51JVWeSqMxjnQgEZWp/fsYhHbSThJX7on7zCrxndh
	 r1b0lr3/e8Bww==
Message-ID: <sashiko-outbox-239646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: microchip: handle clock cleanup registration
 failures
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <1298662399@qq.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <tencent_06BA22104833DD66A70640855FE04AFC7A07@qq.com>
References: <tencent_06BA22104833DD66A70640855FE04AFC7A07@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 13:47:43 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> mc_pcie_init_clk() enables a FIC clock and registers a devres action to
> disable it. If registering that action fails, the reset helper disables
> the clock immediately, but the ignored error makes mc_pcie_init_clk()
> return a valid clock pointer. Probe can then continue without retaining
> the required clock enable.
>=20
> Return the registration error before proceeding with PCI host setup.
>=20
> Fixes: 6f15a9c9f941 ("PCI: microchip: Add Microchip PolarFire PCIe contro=
ller driver")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_06BA2210483=
3DD66A70640855FE04AFC7A07@qq.com?part=3D1
