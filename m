Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128497;
	b=GJR4w6ta+dT2F0g2zNJgePcVypab9+oWamDKcR/x3w8AwPDmL8UfO8snKVVW3lq+cEzv
	 v4QLeWEeeaSx6Xggvop0yudnP+qhHx55Zg9DEfYyBMI6Nv/yknTQfMZhO6cd8ceDSQ6xU
	 wxHidhWnyr6USwjsKEEX/XbquGYeL9aXLKCzDv2ifpZSBo6oOZxPfnSn/ZLIxUOPPPSLS
	 rlKgfq8fR4DrZNC8uloawKgZqPD+OyYKAka6TOPSpXFgn3CV2N8ibZBasCp3YPts8r8wp
	 FoNWJo+V0zmyVYtJb1shAR6gRYilosSnxJ7JFi+/wCiaur7i8I0zGXM1OelDx5hhiPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2Ayvllx6QZHjJyqmX5yNeVNZq1/wwGjlUmeZS5WKx+4=;
	b=nvR4Tvx/y3c4treL7I1G5m8owAnhcIub6z8w2d9inM0mfAmeChOYvDpZGYqp1AKwo8Os
	 luf281jCiX8YVzOIOf0Y8dcQSm3GascChj8OKKW6pyXjgxVHxhRHSrVKsVH9GygYRvwiJ
	 3vk2Rpi7GEfiPFrtbtnucyTG253oufufXHZ0qL2KVDrSiY0eg8uLbM5oVwpiDZOovgrQv
	 MV5fboG4QU4Du5nfBZC5lPWZFOyF9KLahP3gQL4m78IXeAK6p8VzdxJUz7bNRycB2nbgl
	 SUeTfAG5inBv1pKWUTzzA2CfCRcl2hL6CwTXULzSb2srH7rtdvq8Nq3Ht9exUAqCKxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtOBjGTv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7CB606A320
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 12:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtOBjGTv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CE291F00893;
	Tue,  1 Dec 2026 12:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128496;
	bh=2Ayvllx6QZHjJyqmX5yNeVNZq1/wwGjlUmeZS5WKx+4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NtOBjGTvoNL6tWh738ht3/8uK07P5x+4zS00uIR4Hm38IES0tiEV9Am86VKEvjWdR
	 fxN4qw648PGhnZU1qV8c81MwJ3gCQY0kfZmzkriRNSFKKGzKxzG5wDNUH8g2GMWVO8
	 rBjzOFeuwdFjKwBgHtpBs/pbNWahScTYv8iMib02YCVnUQAxPDDI1kHNcgbpWgTYuX
	 qDOtXMTfQAL4VhaRgXj5HQ3Kw7c1FdjCbc7YL/NEWQ6M9SRhP3F2zUqYlibso4xuzP
	 84uALxi3WI4BYmABwkwyyXiwyQzll0clG+4ditoFyBHYEeF5S+JYtWb0ChQQNYBNDA
	 AuW5htny8s4RA==
Message-ID: <sashiko-outbox-243274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: rockchip-dw: Fix potential stale INTx handler on
 probe failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261201-52610d65e6-pci-rockchip@mail.sdu.edu.cn>
References: <20261201-52610d65e6-pci-rockchip@mail.sdu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 12:34:56 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> If host initialization fails, probe cleanup releases the Rockchip
> controller but leaves the chained INTx handler and its domain
> registered. Both retain pointers to the freed controller.
>=20
> Clear the chained handler and remove the unused domain before returning
> the host initialization error.
>=20
> This issue was found by our static analysis tool under development.
>=20
> Fixes: e8aae154df61 ("PCI: rockchip-dwc: Add legacy interrupt support")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-52610d65e6=
-pci-rockchip@mail.sdu.edu.cn?part=3D1
