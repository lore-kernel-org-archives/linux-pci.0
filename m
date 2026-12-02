Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178793;
	b=N3v2EMa98eJKATvLcgdssZfQirONtbQAU//j3PNHN3ozKWe5GOik8VXdZsfP0cboTG8t
	 K9xrO4usXaabwQCPYOIqbwHMMZ7op8cABDnyRbAvvNzReNFRYq+we+XH7Qtzlzvs5+hjV
	 V/Eh/u4Cd6Q8CQF+Up2WpHKJLRxMtyFBCvcT8bnJqzPq1De+l5x+w12uifE9iliQHy24Y
	 dG2l/RGnvUmZzXsL7ZtPnw5TQGC3R1BqtDoJllWP1iDXsdlV15LzYs5yKzYy1Rpz4xEL4
	 6B7MDaGDDhfKQpNhmFP8osmHA63XN8xMbN9BW/kwbnyryI5JlYxsOKdJ4p82A+AYqvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178793;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KFOA+4WRYdj0DxtswOLw9ikyu21wGdolDs2Zvg4ZJ9A=;
	b=SxjCN7WdkeSRgbM8jcyVnwHvLkU0uydjw7j1qqcPg1h/5v1UmixJZSJcQkGx2znu8xHQ
	 nDmDE6RFf3WEnyvR6LL/wPYnOYxb4bnWwL/uvUYZM/fCc8tIwRf0MKpQC5PuSR6OeHTQH
	 wYvYyEtFVX+xZvgctKCaDmHIad3Y6EzbH3yNPertpOnNmsjwsMdUN+QtTcyiTWojdEhJC
	 LRS7O4GHQy+sR9+2ZTmDKJwtDmtGaWHuu03u5TZHn1ZmVwkWJRhC/Nl1qRSAD5W3l2Zpb
	 yJBz1aciOsGFTjkr0ix8GMd910IpKHxRJetg1ONBOvbDJ3Npi2mh54/6FwrFOtaGKjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5QiTV5u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6BD606A323
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 02:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5QiTV5u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC9C81F00893;
	Wed,  2 Dec 2026 02:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796178793;
	bh=KFOA+4WRYdj0DxtswOLw9ikyu21wGdolDs2Zvg4ZJ9A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M5QiTV5uD6QcyfdzbJWWh41tyBMiKRq4ZQx1umqtBBeDhOXPGq4IoQIFc0J6P6Peb
	 VGg2czua9v/rMexu0+4V+GjHXHp07L7jCwRiXdT2N1x7eH6h0+K/C7uR8E1AC2hO3g
	 PRoAdsZbeQFZama8/35bE0e8vb/0zRqgzUduUblBBURW7NbeanBaL7zT/o170xFa3h
	 1pXqma833OzzleoNwx56/k0ohIYdDNYEgc5lL9YqypxUCPeRzB6JGKLXGynk7QGKt1
	 l4ftEmGqorFgjMCV8fB3MlCf41YdcNkKwO4Db9W2WIRzkQqPgEHbpEknLwPG9xSo3H
	 fq4GO4Io59O7w==
Message-ID: <sashiko-outbox-244655@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] PCI: cpqphp: Fix one-time setup and module cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoxiang Li" <haoxiang_li2024@163.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261202022452.3910006-1-haoxiang_li2024@163.com>
References: <20261202022452.3910006-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 02:33:13 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202022452.3910=
006-1-haoxiang_li2024@163.com
