Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969947;
	b=q4BT2DOWJx8rBQbTPFkAK+YK/spqrQ87dYcsSs+wKSHnPSUBmoezfCBsGSRTsYFTKiqX
	 f4Bhh0usa0JGFDK4QFPKYds5u2jGUJEnvbs2Fj8myhyEXJZSkmlWnHukWic+exHEx9h2B
	 E6nHzxIurs3LteKyZ54JcJ3qz2AvZ8pAeRrBbHq4Uh4uyxy5PGmSsRde4rmsUnV1ylNoQ
	 bh9ZJZHTMCD83dH5ciP/HM4gyiPxaVHfrNdSBTwR0zKSMl+RSPof76FBj9hp/qGuHF70r
	 vM7SrhsbplgoeSkiNGRDXfrSSsoKrdYvwfQZ2TrpkTxO9pPBNVKIHgI/l5acboFUgrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969947;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p/ffXBb4KpPLSMGn8ngf73a2epq3eA7WS3FIZVorGik=;
	b=Oa/xw5OCmYgGr8DEWl4btWK/ubr3I9uqvLqunNDroh8ldw6CO81A5mg2aqadcThnUn2F
	 Ypzx3CfJHMa9roULlz2Dek7UQInId7HpKUWDgM9ijtre7zYdq0kkVtZhuFYtfhGQJqBFK
	 apNd/KKkUNP31AMChob1oaqc5ViPICLE4GGHPzlPibfjlSZKJJWw7Ztx/2FfKID5GU5Ib
	 PS5iUjXe+ehM4gbmFM6G5f050CnVRGndV+f6GeoQToe5JJ8zAG8E1UbFPCXUFVjSAVLMt
	 RLMgmXMvROArT6i5GDw3TsgerqmmXKcaxJgM7ob9tV9T9nx/dKmYziaoXqtv3EOpjXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ho4A7Xve;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA529606A682;
	Fri, 11 Dec 2026 06:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ho4A7Xve
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25F3E1F00A04;
	Fri, 11 Dec 2026 06:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969947;
	bh=p/ffXBb4KpPLSMGn8ngf73a2epq3eA7WS3FIZVorGik=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ho4A7Xve4Gebau+TxNvyQdg/1wG6jKutQFIvsWRWx2iVgGanoLr0wpwcPjsHUujtV
	 LP089Mw16+JZ6ZXIISCs/c/JRRZgAfzxPa3v4MHF2AjkJCCX/6jz/W9J8VvEDjFLyc
	 heoFd7JqYpmvL3/rp4FqpKHj/fpcuT/jZ7b9uxkO9a/5WSh4uYJKV7EU4snCFyNadg
	 P2BTnBaB+D4m/TPvma2Ub/E0BwLjbqVuSoiyfxSSGtT+AE2f1RtrtIdnXkudLTf19B
	 bCB/33Wy2P8HpkcUXxjvrPlC+2sOvZKQdum28ORKN6MlQL0DLYwphpfv4Q5vvQ6xhZ
	 OQHlHqicvsUIA==
Message-ID: <sashiko-outbox-262659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] arm64: dts: marvell: cn9131-db: Fix PCI reset-gpios
 property
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shailesh Rokade" <srokade@marvell.com>, linux-pci@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211060925.1324058-3-srokade@marvell.com>
References: <20261211060925.1324058-1-srokade@marvell.com>
 <20261211060925.1324058-3-srokade@marvell.com>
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
Date: Fri, 11 Dec 2026 06:19:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: marvell: missing Fixes trailer for cp1_pcie0
  reset-gpios fix
--

commit 7138a9ae9b4d1cd6c53fd11e97922281f0d295f7
Author: Shailesh Rokade <srokade@marvell.com>

> arm64: dts: marvell: cn9131-db: Fix PCI reset-gpios property
>
> Use the standard PCI 'reset-gpios' property name instead of the
> vendor-specific 'marvell,reset-gpio'.
>
> Since the reset GPIO is used for #PERST, the GPIO flag should
> be set to GPIO_ACTIVE_LOW.
>
> Co-developed-by: Wilson Ding <dingwei@marvell.com>
> Signed-off-by: Wilson Ding <dingwei@marvell.com>
> Signed-off-by: Shailesh Rokade <srokade@marvell.com>

[Severity: Low]
This fixes the cp1_pcie0 reset GPIO property originally introduced in
fe5e610f16a3 ("arm64: dts: marvell: Add support for Marvell CN9131-DB")
and later moved into cn9131-db.dtsi by 4c43a41e5b8c ("arm64: dts:
cn913x: add device trees for topology B boards").  Should this include:

  Fixes: fe5e610f16a3 ("arm64: dts: marvell: Add support for Marvell CN9131=
-DB")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211060925.1324=
058-1-srokade@marvell.com?part=3D2
