Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884267;
	b=XfMBrqdqJUffVWr14gbH5XtdEeJnYS0uE7YzcDpSjR49O+HDFmvLTcas9WhjIgFnPOKM
	 5IwHz/x8K/CxEiAdLchY38pXULxICBlVF2ESDN+aVqpqdN94jieK++DRyYAFkvK6nurNZ
	 bSpSGwkFVdPrt1InpPbpbNcAMqQQJgbEHvkgqSXwUcDopI88t7cOPFsGj7ucYwHfB6d4z
	 JeDFaYDYuiY2Sl4p3P5wAv8ysZD2Og8FB+cLegeVGyoWhCfmaVSLZ6xgoHzdk1jBwYlxW
	 U4ql/8ec89Qj16VBpLtpsGzVDVLIgraAhCEtjdDzXWVZWHRJeZgdD5XCJvTBoLt+JwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884267;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=knYTb+AQUyOaaozXm3rG5c2T/7j/nYasC4F4xJqUvWM=;
	b=Y5LJDhq5GM2UEzAMAHj7p83rn9HXDsr+fFOtWopHB0OJk9ep6OH51G/eliWYdW07Pkd9
	 +9kIH/1DKtJZXM4HbXw40SatjUgoKnYYndSSaVAnn+gZix0cuSJrAircIdomP91EyIVnC
	 Hg3MChWVOxKy1IJKWl/PIyzTzATcvo/DpAgXM3Cav3uVkEQZ1I/vbTT5FBQy6+foTzR4H
	 /7h+uFaVBytESu2deQ/cuk0DdTjAqTy/Xg/UZ4jFCRlNHCXp7b1wfVAsVFjR1X+Va1G2s
	 hwkrgc0PdMrF1sbgeo5uls9HDQuUvSvl3q0KjxgnXdRbIGrDL6Mt++P6ucIN+nMmn1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWAf3iOn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B48D2606A31A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 20:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWAf3iOn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 613081F000D9;
	Mon, 21 Dec 2026 20:17:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884267;
	bh=knYTb+AQUyOaaozXm3rG5c2T/7j/nYasC4F4xJqUvWM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bWAf3iOn5oYEcw33q69JFQEPoNpI01/W53l7gGGwQAhR/QvDOwp4UhVbX+OdtEqP/
	 4Dr3/20Lv3EFu1zIx+g1PjXewH7yXHCIUuyG0TR3pScI5NX29aRpthi0CRsHllPy1X
	 QzMt+b65awRcnBbugwaE9+bVHr2NKbfOr7HqijvI7bD7L0TF6RCp/9N3ttoKhcVlrW
	 mItZruyqlNDCOwlDfe4aCujkTA6aljOu4ethNqYWv+1NFbbBiMMzT/ZDWAEyDGNq2m
	 r3dEJzmEhDxD98uIs2WSSTRBTw4iz07/PZ3q7zw1qQKmWFG2X6HyvxDE6AtTwMf+vu
	 RtlwBSSBA73MA==
Message-ID: <sashiko-outbox-283218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: meson: Raise N_FTS and advertise the matching
 L0s exit latency
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261221-b4-pci-meson-n-fts-v2-1-55d95465c3c9@iav.lv>
References: <20261221-b4-pci-meson-n-fts-v2-1-55d95465c3c9@iav.lv>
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
Date: Mon, 21 Dec 2026 20:17:47 +0000

> From: Igor Velkov <iav@iav.lv>
>=20
> The driver leaves N_FTS, the number of Fast Training Sequences the Root
> Port needs to get out of L0s, at the hardware default of 44.  On
> ODROID-HC4 (SM1, ASM1061 SATA behind the port, 5 GT/s x1) the link then
> drops when ASPM L0s and L1 are both on: rebinding ahci, which resets the
> SATA ports, loses the ASM1061 after 2 to 17 rounds, and it stays lost
> until PERST#.
> Since v6.18 the ASPM core turns both states on by default on devicetree
> platforms if both ends of the link support them.
>=20
> More FTS make the loss rarer: it came in rounds 6 and 11 with 128, in
> round 101 with 192, and not at all in 1700 rounds with 255.  Set 255, the
> maximum, as pcie-dw-rockchip does.
>=20
> 255 FTS take 4.08 us at 2.5 GT/s, but the Root Port advertises an L0s
> exit latency of 512 ns to 1 us.  Advertise more than 4 us, so that the
> ASPM core leaves L0s towards the Root Port off for any endpoint that sets
> a limit.  The ASM1061 accepts at most 1 us; ODROID-HC4 now runs with L1
> only.
>=20
> Keep both values in match data, so that a controller that needs other
> ones can have them.
>=20
> Fixes: 9c0ef6d34fdb ("PCI: amlogic: Add the Amlogic Meson PCIe controller=
 driver")
> Cc: stable@vger.kernel.org # 6.18.x
> Signed-off-by: Igor Velkov <iav@iav.lv>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-pci-mes=
on-n-fts-v2-1-55d95465c3c9@iav.lv?part=3D1
