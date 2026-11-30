Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048717;
	b=Sh02Y584bLENQA1lidOfe0H5FwmfgskUkUNm+XYw49PjiqzqCbpuqq8TJ0vk2nDVhXYA
	 GFAnk6GuEgE5uokTaqZY6ZyNhj6sRIwW3ntwuql9OLymWpeMt3ZnO7LVAHo4mmVF4dGDH
	 3JhnArt0Fj/RIx/sxFipoN+pijBm5paNa8OWSGC4BAWQ4v6CjbNCw+GE4N+C5gk74ZBG5
	 8gCgUWpk9lJ/UbPSYabIMOSGsl4Unr2vf9ZsnjzfF1U99OURWT+F4AXomrwm/D2dydnxT
	 IeIZL7drpsUkq5552HoIlsUob7yjb8A4d9VauUpto+vy3/1ZrE8c8lj3f39KsFzMjVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048717;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=tOJZZa8avJFCmOS054E8me023oky73LHv1Gza6l+QpY=;
	b=N2S8lp65jnutRkrFyJC6XloZZfW4aqAu7KFfOcc2VlspTJktxc5HCTCHfiZ32uxPUVjd
	 NT3qsmlPkz3ko41FS1x4K6w1PXLVfNzAg5al1CUrY9/hACSQ6JgO20EsA20Y/7csXbiRM
	 L+TVdw8x+0aSrNqqqBlXjU3+6ihVdpVckDWUN6YZAy6s6KhYcT7Zdwx1iWIpxnpKKiCTS
	 hD2MBoKMrpzhIjG+27kXPxsurfjy+b6k4SVkpC1hh7bAbxAFV4Jqu6k4iTuniLjiXZX+P
	 fHv/YZ/9XPnoGLLl2VZDVF58TYpJWYM5H5Hi4JeBkW/GbfkV0PA4PmhszoGZh63oMbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiOG0Srd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 525BE606A31C
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 14:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiOG0Srd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC00F1F0089B;
	Mon, 30 Nov 2026 14:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796048717;
	bh=tOJZZa8avJFCmOS054E8me023oky73LHv1Gza6l+QpY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LiOG0Srd66Y9GFbkEdU7IzlSHbJTZfmyKNoQ4GgkbRxBX2uRFzEM42Aa3YqVS5dLG
	 Yi4rXXwfXO7vSkSvnG+UmDV2wVOrhNVV36Axvp9eiizwcDOwcYkcP+BVVG1RY8LkOd
	 XT2IjQ5pttLjaW2Vh8/ahmVLtrwPKw9gRhATu3LEgaVMaz5idZqGnbJFHoDvESxSvw
	 KgEtH26ERoGChzZZc3dY6mBR9B72PdFgcc7rplY75l+tuw5NWcP/w41xXrAA0fe51/
	 KqAv/EeW6czzcG7arNv/txFGboK/APaMcoe883cRC5hXETjq7czd7baju4PGPs6Y7B
	 9BBw5OUMJVTAw==
Message-ID: <sashiko-outbox-241380@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] nvme-pci: Ignore StorageD3Enable on Dell XPS 13 7390
Reply-To: sashiko-reviews@lists.linux.dev
To: "Moncef Mechri" <moncef.mechri@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261130-nvme-xps13-7390-quirk-v2-1-fe966855ee42@gmail.com>
References: <20261130-nvme-xps13-7390-quirk-v2-1-fe966855ee42@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 14:25:16 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> From: Moncef Mechri <moncef.mechri@gmail.com>
>=20
> The Dell XPS 13 7390 firmware sets StorageD3Enable for the internal
> NVMe slot. With an Intel 760p in that slot, honoring the hint selects
> simple suspend and puts the controller in D3hot during s2idle. The
> CPU package reaches C10, but the PCH SLP_S0 residency counter does
> not move. The laptop draws roughly 0.8 W in this state.
>=20
> Booting with nvme.noacpi=3D1 restores 556.8 s of S0ix residency over a
> 596.7 s suspend. An Intel 760p-specific override measured 556.5 s of
> S0ix over a 596.5 s suspend and roughly 0.2 W over a 5.8 h suspend.
> These measurements are from a 7390 with BIOS 1.29.0 and an Intel
> SSDPEMKF512G8 (firmware 7002) on Linux 7.3.6.
>=20
> The firmware exposes the same StorageD3Enable value for the internal
> NVMe endpoint regardless of which SSD is installed. Set
> NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND based on the exact Dell system vendor
> and product name. This reuses the existing probe check that skips the
> ACPI hint.
>=20
> With this change, the same laptop resumed successfully on Linux 7.3.6.
> The PCH spent 556.6 s in S0ix during 596.6 s of timekeeping suspension.
>=20
> Fixes: df4f9bc4fb9c ("nvme-pci: add support for ACPI StorageD3Enable prop=
erty")
> Suggested-by: Christoph Hellwig <hch@lst.de>
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Assisted-by: Codex:gpt-6.2-sol
> Signed-off-by: Moncef Mechri <moncef.mechri@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-nvme-xps13=
-7390-quirk-v2-1-fe966855ee42@gmail.com?part=3D1
