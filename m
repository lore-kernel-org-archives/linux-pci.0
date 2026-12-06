Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585897;
	b=LCkcy4H0dzcQx+jXPfam3vCr1gnib4Trq20ykJOdYy3qrLITdZblTP7+fsYsZ16BTYu5
	 ilL9nZhTJv8B/c0ZjIO0Rcc5TxzjQwlJWSjuSD9EQBePHWExW00fezosAhAYxl8Gv7BHu
	 QrkSzUm3bJhEpelNLtFRYuoFWZxuwpDvKqph/7/3hbu9e9MmhzQOHyZVmG8ILyNUrOxBF
	 hxoWpeAPOPtOBG0KEVgC8W1nQg6JPzCl0iZfgd/VgqZJx4FWJN2Oswr/Yr/8YMlhWpYUq
	 mE1dvwxntJS1fCZvhNE8dBj++P68h+qdm1b8d9g7/z5iTY6LICnZVxAErhdlry+XicQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585897;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=g0ZaPwNIOr2VqXNvwBnMU1LEdTN+lkvr+Cl96QvH8r8=;
	b=2Hc2gdOYuE4E1zLCaSjSaVInRzYu529SYcpfVLSeKWE26Vi/UCtNT8Sxm03Em14ekowF
	 ++AFLj0vafyOGgA3wjeJC5KI7RBbmWuBAxREFnysbXF4VvsQsMdZ+8o43IZvjfei+JhVx
	 wJNUnifBIm3thIeDdKb3+2NL889CGDAGd0PUMRFiqRgInckICYiNn3qcSlq1x0T/rFLsw
	 OZQSuedOf3TrolCkg7Bq8iXbL0RulxMbDYXN+cv24AYxILio3bXH/+i1bGMuJ9H65wxpY
	 T/ApFf7jkLez84BBNBWmShL94+sktae05Bkp1xo8+LJ4csiH4E8RpqgugIcvpQfP5MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lk+n4WZm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8400D606A32F
	for <linux-pci@vger.kernel.org>; Sun,  6 Dec 2026 19:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lk+n4WZm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1701F1F0092B;
	Sun,  6 Dec 2026 19:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585897;
	bh=g0ZaPwNIOr2VqXNvwBnMU1LEdTN+lkvr+Cl96QvH8r8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lk+n4WZmr2bVa2NiJsYuSAZWhcFAF6VF8AfcYjDM4Kqsi7korXTR4yc0fdLEB2TVM
	 PF0R0aCICuu2WXV5iCrJuxxcynvV0DGu4nEHy9NROswFBqnhg0s8j/LFyovr+xSZYZ
	 deyZizLtFtN6FdULG3FI8VWjocgvqxaChAlHf+bY4D5rlP1wcsdB/BwVouBGGdxQ54
	 bLr5vzQDZcu877ShZJb0nzXjGj5fe85ujeCrRCiVFimr/EVzk6MEaO33QVVLtzOzH+
	 RiShh3xjQaZ8Aj4dPP+bMvvXWSagmgjr9tcYDtpnr7u04EIajmu2sgDjKbNRtC6EDr
	 UYeRKyXAiytOg==
Message-ID: <sashiko-outbox-252793@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rust: pci: let drivers opt in to driver_override
Reply-To: sashiko-reviews@lists.linux.dev
To: "Danilo Krummrich" <dakr@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261206193147.618146-1-dakr@kernel.org>
References: <20261206193147.618146-1-dakr@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:38:16 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> Expose SUPPORT_DRIVER_OVERRIDE on pci::Driver, defaulting to false.
>=20
> Commit 9472d33e3998 ("driver core: Disable driver overriding by
> default") introduced the support_driver_override flag for drivers to opt
> in to matching through driver_override.
>=20
> Upcoming VFIO drivers such as nova-vgpu will need this support to bind
> PCI devices through driver_override.
>=20
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206193147.6181=
46-1-dakr@kernel.org?part=3D1
