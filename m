Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974167;
	b=bEuX2xyO4r/tQs270FEcBjIVhUNKTYOHVaXB9590uJcrGA73h7Db3JAM1pHQPypv7vU0
	 iSqTwL6jO/BT/Tl8hgKO4MvpNJRyYVMldM4cwM48dLXPGMY8wDlpHm8dg091sq6uYAmrO
	 q5PjyURWTHRsJBiBUM6IXpWmVvJ3h0dhyfMOAXDzeakbQKvDSByKiDgWFscNFFKOKeYyj
	 TtJUVLQrrmuYhM4f9VQvB5z3p7sIuC75GDBVtBu0r1wje0I89oF5PMjyDgHJFGPh/tMei
	 GQx9vKjSiD1O7S3wzaPKo32A4MexNYNQD2LtpAM/nhiM2v1TC3bWAiBagBSN/mze0hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974167;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rVcq74ogWqJaJ7te0FjmGBUoMW0QPFtpZmjCP1wv98g=;
	b=wRvP6gQeMdCL1VOSdZm/soLgcL+Iz375EcuHPTswn2jDEwdsQODB+ilfM/QJbN3P6pDf
	 +ySqESGoLtSo6imoPxgmYGEaZf2U8CGRfuDXRADwoVQPfz4h91B/wBY2m9GFC2/7hpYFa
	 cFQQnDeM68C3J3DzAYOocVuQq5ZKjVFsJsGIzzzEm9QOuTHX6UZHUX+YxFQ76OZMGDMzg
	 8XYlaHhrwuNjiSdb+rfjb9b4U74tfJz0B6fdIjXOhKDq3jprALN0qFr4YnffJC4P63mcm
	 1idv4lMPBsaOQU6cqxAlN5zvreJUvusipl/dhVlCmb8MdUFu6IN7IFoEgd6oegEuhQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfoPXcTk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78C0606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 21:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfoPXcTk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79DFF1F000D9;
	Tue, 22 Dec 2026 21:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974167;
	bh=rVcq74ogWqJaJ7te0FjmGBUoMW0QPFtpZmjCP1wv98g=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AfoPXcTk7L8/AZDQNdB90gDhD9ntfdYT1xghaJc4NSlxz0RnRyv5t0jmzizotqNRb
	 gwCNU66L8uMVJ9y6XvNlWhKxhsxiGak6/kc6pyJU6ngSOnoAKMAyU222Z4Z6X/BgP6
	 cAtM+N3wutU4EznKocOQPB5sCSE/n6Sfqa0HZ+3M2isWmqUM9RzgokZWA4aLmADdu5
	 +K7ZXAFpQ43stEhkspDPKawd3M0fsuI24OnqgynLZcjsR7v8+3b2vr1qeTA0gJoxLN
	 hda8tJ/Sx2RrU1fxQe1E4BFM1H51ux1hKf5wt/6D9rbnjN3bo1cuX7Jtd0luSYQHF5
	 +n3QQ6inyeRbg==
Message-ID: <sashiko-outbox-285025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: Have Apple firmware power off the BCM43602 Wi-Fi
 in D3
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Betz" <dnlbtz@gmail.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261222210502.1191624-1-dnlbtz@gmail.com>
References: <20261222210502.1191624-1-dnlbtz@gmail.com>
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
Date: Tue, 22 Dec 2026 21:16:07 +0000

> On Apple machines the _PS3 and _PS0 methods of the Wi-Fi's root port
> take one of two paths, chosen by an ACPI variable that the Wi-Fi
> device's method PDEN sets. Linux never calls PDEN, so the variable
> stays 0: _PS3 then only asserts PERST#, and _PS0 releases it and
> returns after 100 ms without waiting for the link. PERST# alone
> resets the PCIe core of the BCM43602 while the rest of the chip runs
> on, and the chip does not always come back from S3 or s2idle. Either
> its config space reads all ones, or config space answers and every
> memory read ends in a Completer Abort, and brcmfmac's commands time
> out. The PCI core then saves the all-ones config space at the next
> suspend and restores it, so the Wi-Fi stays gone until a restart:
>=20
>   brcmfmac 0000:03:00.0: Unable to change power state from D3cold to D0, =
device inaccessible
>   brcmfmac: brcmf_chip_recognition: MMIO read failed: 0xffffffff
>   brcmfmac: brcmf_pcie_probe: failed 14e4:43ba
> [ ... ]
> the same machine on 7.3.7 lost the chip in 5 of over 100 S3 cycles
> with brcmfmac loaded, and in 3 of 3 s2idle cycles with brcmfmac
> unloaded.
>=20
> Signed-off-by: Daniel Betz <dnlbtz@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222210502.1191=
624-1-dnlbtz@gmail.com?part=3D1
