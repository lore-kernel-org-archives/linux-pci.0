Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889641;
	b=FbMuLz03NNJcuHwiFREtUFL+uagbfyFDnciYAeIuN567IF0JIIkxVL2de4Fd4z5Q+VWP
	 G1tz8qg33zZkVaihVIRhPDqXWHfLautoP4Ywwj7iQMnkDMCd0LX1b5D9lyYe60fY/s5yA
	 tedeVTqpo/JWGqe3SnNWQtNtwleyJGXk4IoNWatEMI/Ta4Eir+LXJIo1//e2ygeKwITI8
	 RJxg0+DYZmdSZKUgoK1ORXt17kAmOPcDnnDsSpYK0ycFc1naQBUtxUBQWFYdBfCVkTMtd
	 rtidm2IijJ1xd+TYwOM1W+48VdeWAYzr1Dtk3iznJrFogamWkGuweFxM6AQlalqUAIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889641;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tff5LejaSnfxeCa1+N0XkP3CypI2LFtyXUPuJRW42So=;
	b=A7Kj+yk0wNp7aTGv6rV9c2LOzD1sh6nYj1j+oXUiKG9ynE5q+WYcHm+hqmyQBrz7fRSr
	 AX3Jtmm7nQQhBDJyPExHNX40kWO2Iec6W3mpfLV2o1Nq4WHFPzLYXIknH/C472qQdgWGs
	 2eDaZ3OmqYyqvdxqt1YgpoJGyeb7SvtFP7AHVQhRt68MKJk7L4pRCvbTWsb38bLOLH909
	 y4W/fFnTQp2qfPCI6c80g4NqK1N8+sOo4BjErWecYBsScuotJ+itUBvj7ZuCT3LKRNhPI
	 RJRfP8L5p2KDaQOLXshxvwCacn+bg/KqhFybyPQqQXTfcsWMNVunkPg2S82x3nbI3XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSPXbMbu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2831606A32E
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 08:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSPXbMbu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D40D1F0092B;
	Thu, 10 Dec 2026 08:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889641;
	bh=tff5LejaSnfxeCa1+N0XkP3CypI2LFtyXUPuJRW42So=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fSPXbMbuZ4AtQl99reb/CxV9F1LYAH7XmCEm7v70ldhq1NUe81Xlq5MRZU/zpMMpc
	 cYY+0puZLM6PtVvMtZdSj6uoA93fFbec/hiA8VH9F+WP1BGmljeNF2FmlBrifwzh6p
	 SFOD7RYSG2d0qMozrZecn4Dht7HAawfg9Y4hN0avhRXBhoZ1rnZuOSrWpVbzhKOxNg
	 Lh8thqV3puVmxSAPNjIzWQOzRE2YFjNoypLAvLNHUVBBGPidXK1cIEi3OlnKwp6oLt
	 NKDVEuz7HD6yHrloPDAzfeVrUo8XeUz2MyzZ/9i29Ew5VgU7YKfrvjpwINDaknYYAr
	 uLq9WmStu2yGw==
Message-ID: <sashiko-outbox-260459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 00/17] PCI: rcar-gen4: Recover from link down and
 route Root Port interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Koichiro Den" <den@valinux.co.jp>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261210072951.3662349-1-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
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
Date: Thu, 10 Dec 2026 08:00:40 +0000

Sashiko has finished reviewing this 17-patch series:

- Patches 1-8, 10, 11, and 15-17: no issues found.
- Patch 9 ("PCI: rcar-gen4: Add Root Port reset support"): 8 potential
  issues (3 High, 4 Medium, 1 Low)
- Patch 12 ("PCI: rcar-gen4: Recover the Root Port on link down"): 4
  potential issues (1 High, 2 Medium, 1 Low)
- Patch 13 ("PCI: rcar-gen4: Route Root Port AER to a virtual Roo..."):
  2 potential issues (1 High, 1 Medium)
- Patch 14 ("PCI: rcar-gen4: Route Root Port PME and bandwidth no..."):
  1 potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 9 and
12-14.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210072951.3662=
349-1-den@valinux.co.jp
