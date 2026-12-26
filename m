Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798261687;
	b=Hs8B2tkM9p4FM8HYwePpSfh8bYJO5JEADMdoFQFkZ0gPnjx4UgaxTf+zMwImDDpK3oki
	 5N4CIH1DM3ByEtTvCtmy8tisFtq09UOXvcGHmwg4qzIFmQsrGl4Ef7K1eOfuwJQBd15Un
	 FjB/nCZSO1C1A9Y0eCHzweZxFNWMqUZGhpzxwLNpG6btWr/a4HcTR74DUq9NguL76SsWL
	 wDbsZImgUqMEea9oNWqYNtZ3gqPcat9Cr1NB/E51EHpVvEGuHNUDtjUrOoDnBw7oSdESq
	 7COj7vmldEe6svzFDCoKKI8MJfITupkGN+8trsbGgjuDpZk1cx+HlUlrKxXGud2N6QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798261687;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3pB0KVFzGoamjtDLbZwJ8i6egugUJcKK+BjnEd6xSlk=;
	b=fyjrbt4AfRv6r93CsVS0AkRJUWSGC1HEGW1CI+kZIglaUwpT1+Kl3xz0IikFsAHY56iB
	 a19LYReJ6OZ5wpBTrG4f1THGIAYeKs0DgAcHPMETRSKtP8a4FgGatReNugZ58ZhQqV9j8
	 b7Z6giaBD6UyrNVJ0tOvE4dmmcfHjTQOwzgPGRLi1AMMYg2trUyNViZLYONrWAENN/OWI
	 K6M9Zb7EaIS8jS60BjDLMg0jyqxd/2kxvTqTTB73KWqqGlx7EgONSJFkfzxwQkb5F1eiz
	 j476nympat8M7dYCenS0PaQmZOzly1RqOIP8OFMk8p3ieGV30lG5iGUGSBZHolJAJ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOyhtATJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3777606A31A
	for <linux-pci@vger.kernel.org>; Sat, 26 Dec 2026 05:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOyhtATJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7584E1F000DA;
	Sat, 26 Dec 2026 05:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798261686;
	bh=3pB0KVFzGoamjtDLbZwJ8i6egugUJcKK+BjnEd6xSlk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cOyhtATJNNDgWKTkyt9itwsiG0oI9xtu3HclNx1JwpuD037he0A4T5pepc2jRV6Yj
	 aSohhJtLCtP0b62LqGZGV8Obm3s0OKyDPx49lUx+OnC7hOZoY2hY9bG/T5+SfmgCZC
	 8yj7WZXLchJq6pF6FlHY4nlmyUFSL40HGxT3D17CdoFVvqAhzwhTYn+AQH5EW4LwAT
	 MqpwkGNrSBX1eri3JK6SIO8qFh6g+vZiLZBvVk/DNeD1j4xWkU3zk6FCajf2WmNC8e
	 zaRVve/OZW9OsPHQJMYUUNmVd1uTfx812zROl1Jz1Jsqg35s6Tu1BQA8gkW2vV+NwW
	 PO1cFi36V166w==
Message-ID: <sashiko-outbox-288657@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: dw-rockchip: Don't fail suspend if L23 ready times
 out
Reply-To: sashiko-reviews@lists.linux.dev
To: "niu xiaolong" <n482525715@163.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261226050249.3565-1-n482525715@163.com>
References: <20261226050249.3565-1-n482525715@163.com>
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
Date: Sat, 26 Dec 2026 05:08:06 +0000

> Commit 659ec6aafb18 ("PCI: dwc: Fail system suspend if driver PME_Turn_Off
> fails") made .pme_turn_off() return an error that aborts system suspend.
> Its commit log says that Rockchip only returns an error when PME_Turn_Off
> could not be sent, and that the PME_TO_Ack and L23 ready timeouts remain
> non-fatal.
>=20
> The code doesn't do that. rockchip_pcie_pme_turn_off() ends with "return
> ret", where ret is the result of polling for L23 ready. If an endpoint do=
es
> not get there in time, -ETIMEDOUT is returned and the whole system suspend
> is aborted.
>=20
> Return 0 once PME_Turn_Off has been sent, as documented. This also matches
> dw_pcie_suspend_noirq(), which only warns if the link doesn't enter L2.
>=20
> Fixes: 659ec6aafb18 ("PCI: dwc: Fail system suspend if driver PME_Turn_Of=
f fails")
> Signed-off-by: niu xiaolong <n482525715@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226050249.3565=
-1-n482525715@163.com?part=3D1
