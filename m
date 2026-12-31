Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745398;
	b=2cLP/KfgzwgpN65+nVFzvH4SBvfq3GGOT0vvb1HwE0z/PJzfmgGa1EsL9XUw/XwEnNch
	 R3DDYeAxpmp2D7ijIDQPxblRYyMUX8FC/KeIKfe+ygpyzLnpAtWNqVqUKTO5SCYN/Hux6
	 yCIWrXm4K/UL7ooGIYChaguG37KatdvcnGaRTzIkfyQiHqknsz9f0oYQch4m1B6Tm6bG4
	 pOiHNhIBWdKfgHvFX1kCv2YEszE/q6vojflhSAyNRgewLHVnGT8zL+1KOsfKuiEwdCJne
	 iYO5WV1ivfnYigeJ7pQD3MnG6tQxMR8gFPQjoZI0+goPGCETyfTao/ZW3PXINXox7cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745398;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2bAY/cgQ8ZBTUoo/9BMtVt4k+DJuYxcayYokAtkFJ1A=;
	b=IzsFXcN10El+HL23a35WizXGz0vWzbXPEtBNSyTgEs+uuUTcw93IMQfBuscBW5SpkF7L
	 hVC92/1ymj+qc/37H4rrz1qqwxungcurqu/9kTEJv7liHIXrIBUQPEzkKQenmlpc0/SkA
	 xM2JoGigxp9+4Zd9mtUbND3BMf303sC0KvLcvpV6XYJjGgfiLQXiNgCK56NYNI/eL0RdO
	 k1RGuVcRBe+2dLAiMf3ur2Ie/VfOs0u2c/OLhvggNgyEzyLWyzy8QbmM35WOpef1Q5Fhy
	 zTQQ2YDRWMtbXM/zXqP/J6b8Ch/EDLFZ3hl76eIYXURDMu1u5MVFzajbRz/6PtDRU5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bt/o5fUO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44049606A31F
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 19:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bt/o5fUO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3F561F000C4;
	Thu, 31 Dec 2026 19:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745397;
	bh=2bAY/cgQ8ZBTUoo/9BMtVt4k+DJuYxcayYokAtkFJ1A=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bt/o5fUOx++2GXB5sbVigeO/e8Ub/W9f8MHZbhedFuk7Nfbql0T2CTsgirZlTD5cX
	 9ii7S7Ng0LcpSm0NYeTjEGNjB4pEUK71jYkY4agyXgwq8dXc/Wi3f/ftMVBEUNdVI0
	 oXP7ArLI5a6XyrhUGbJ0EXoILTFyTqEw6mJKzohiy5tawgPtDPL0jrIUfI/OIFD3ol
	 7Rzu7/HTU46ja3zhfIRtssVxuM+rdDxDlqUtFR4c8xIxVlSHZkEhK7kwpWcP7FLBg4
	 ycBWl96lk+qhI5QwGPflMWj7KCwwjMu1fSvkBY2qo/5/v1ZmXCgXKK8mIYe08QC5S8
	 30ABSlgM2tenw==
Message-ID: <sashiko-outbox-294180@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] PCI/AER: Serialize AER register updates with saved
 state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261231191856.396318-4-rathodpriyank@google.com>
References: <20261231191856.396318-4-rathodpriyank@google.com>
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
Date: Thu, 31 Dec 2026 19:29:57 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231191856.3963=
18-4-rathodpriyank@google.com
