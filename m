Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451974;
	b=DUvVYZlpJZD2+ptcVcJ1rwRofDTQIy6Xkan+6aS7yQIfm8RlZ2FCCdcvsbLgBkV8zjG8
	 sTNsxvcvZEaQ47D+q89rqdtY+pnYsjbdgdtZb3GiLRrrsOkhfWac4Pd4zJANWxnnAS6WM
	 rm2XmrvNNRdv41YuKOwxrl3FziNDtk4dyJeW64IjWXJJxjk7i1bWW3f7UghOtmrfIWOdq
	 u6EVuI5lew4MVz99XXxnmLJJsSxR3ZfwHLdCDcaMmF3j6bUXVggonCT/6JhstDmYxpW99
	 eZel1zXhv4aAZhRu/rf7mw+ph0sCJ9AgUyfXLz5C1v3wXllpdRo9Hx10Vp7qPgCeOyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451974;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cjImtUR5JG36rVrBhFD0JztlOiFdDOKxEEDF1HYI3NU=;
	b=ACB3gGSSFMbVpmq1rSNiaEpseDB05qmLmni4XQt+QMau+S8o7aVhi2y31f980NF4kWL5
	 5aq+KP4ryusakAumxl3gjOrIdApPVl5IXfA5+kTvpjMQ0sx3gT+oY4RLCSPfxqsTbEkMe
	 nwhm0cEfp301UwNk75XlW9mlwzBYnsBbEh1hAZ1x8mrh/Kaj1ZJDkcDfqDLNgIKwOZiX4
	 nKArvlHHlRdyKDdflVIBvuToAHBuzufFottllwFCUQiaWvNtndEHv8UhVyc/wRj891fdF
	 FHBIoCeyWXMA1l/NKPpcpRb4tznWEwETfj8kAmxx+ptLY9gBC1tH75nSNV2ry4Z0Q9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UORGuKrY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5FE606A683;
	Wed, 16 Dec 2026 20:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UORGuKrY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11AB21F01562;
	Wed, 16 Dec 2026 20:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451974;
	bh=cjImtUR5JG36rVrBhFD0JztlOiFdDOKxEEDF1HYI3NU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UORGuKrYZYMPtgDrbIbjPcA+c7hZG8CKLmN6LqzH2xjwkbwZFCiO5hV9CDirhHM0F
	 P7wTBHba4ebhLankAiMPrmtuWoOsxEo7R3bv95HnqCX68Sd2gc8ju20qm9oHC5Q3BF
	 qAuAbJ9+iw3gSQbtXoP5uPkPN187KO61UqeHExk+P1immvgzDnwdcUBGw/CNYhVC4N
	 MZuhRK8AAAmOXYDgsWdeDDjWeY1F2N/HZh3AAMGR+wEjgAWWA1MGTLIkDsoP3z3N/M
	 DI/4c2f50TGPyUtrbVmo/27/k87syD/W+0W7G6q8FbsSyFDSbcpLnP6HdR6WaGEpS1
	 ooj9AK1PGBC0A==
Message-ID: <sashiko-outbox-273805@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rust: doc: fix incorrect rustdoc indentation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gary Guo" <gary@garyguo.net>
Cc: linux-pci@vger.kernel.org, linux-pwm@vger.kernel.org, linux-serial@vger.kernel.org, linux-usb@vger.kernel.org
In-Reply-To: <20261216200806.1110049-1-gary@garyguo.net>
References: <20261216200806.1110049-1-gary@garyguo.net>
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
Date: Wed, 16 Dec 2026 20:12:53 +0000

> Rustdoc strips shared common indentation from code blocks. These code
> blocks have a "///```" instead of "/// ```", causing the common indentati=
on
> to be zero and thus the leading space of code block is not stripped. As a
> result, the rendered docs have a spurious leading space. Fix it by adding
> the missing space.
>=20
> Signed-off-by: Gary Guo <gary@garyguo.net>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216200806.1110=
049-1-gary@garyguo.net?part=3D1
