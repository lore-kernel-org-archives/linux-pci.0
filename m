Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265783;
	b=kHT+2iGsX0Xubref3wag4nI4CJ9Qg54uF5iMCrR39EiqnDy8AanJnq3racc0ZM6+Jhs4
	 9AOyiB2/192kxz+BkIgupmHtqwEqdAAE7VnoYOvwOWoaVOl/eQSelCX1Uk4e17+UOFBhM
	 NFC7nTTYWHvOYZuNWPnjgu340Kzn6yGutHobLWW3arvi18OMQHhVyL0OUNgtXbHBTXhgN
	 4t71c7IQO1tP7DjFJpEM3fDTqALnQWC0sprNYfCcQs8AGc2G6euJI0xX9jms2fmhrchpa
	 YMF0kbGkfO83piItrS82Vb0q49KFjztH2+FNEwIk8NZEW/PJWoFtauOWula+as/kB8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265783;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bTGRDAB2LFkyZ8za5EAyxF+bR4pHr3uj/986fYRtTH8=;
	b=RO5lBIMAAFFaKAKXZ/uoi8Pw/NU7YkBhEU2gx6glZFIGpsF4rhoqA7Sd8iqy7ODpEU49
	 CBcKszXpxMKkvia+AknZEyBB4Wx+FERtXSS4m302ORmwf4oc8pB2gY01ts526XQQVtOqn
	 KyepTg/GgjObMf1DIOczQnbzFjJqvStDglLqW8YOE54Xm0xsHXaurgVif1I9BsTihIPpT
	 PVpLsqg18yfj2JgSlIcgH9qWvqkTMB42ygHTvbPqioFnifg4ddIANWuAnAARsbIHNR1w7
	 kbrnWvmrTq4b52MijriW2AC24E+4eNky7VaiZHYGeT3ZFbYI7UDkKAOZg6WmJY9P13A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7+33M7o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B9A606A322
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 02:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7+33M7o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 752961F000C1;
	Thu,  3 Dec 2026 02:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796265783;
	bh=bTGRDAB2LFkyZ8za5EAyxF+bR4pHr3uj/986fYRtTH8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h7+33M7ov0eYtadef04+PpIPXW1kpGsgVBRTXI4Y1BAIdjgUo/0XwIuBn0xMK0f4I
	 SjLhdDa7HOIXwYYB3dZMcITB9XaLMl41p0f8C2n6jYLx/03cUPPp/cau4v49loaGri
	 2VC9CsXUxMszvsmocM5K8eBIAwhJzr1FVTXdaJn6gLJhtN18b3Ub7emTcfYFiqVg31
	 RmssDC11I0BsYq18HsDAvX/9DvVKYh0ldhAHi13V/0MI8jlqqyK4530f7Wm4rw3I0g
	 daAERXDoXlYbgVydm4t5i5Lr21r1PPSZSOIsoqtlIi8WHu6ffeLGh1Jx/txoZY+Zv5
	 akOwjSCkLowxQ==
Message-ID: <sashiko-outbox-247026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: Avoid D3 in rumtime PM for AMD gfx v12 PCIe switch
 upstream port
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Zhang" <yifan1.zhang@amd.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261203021508.3231344-1-yifan1.zhang@amd.com>
References: <20261203021508.3231344-1-yifan1.zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 02:43:03 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> Do not put the upstream link on gfx v12 cards to D3 at runtime due to har=
dware
> limitation. It can still runtime suspend, but then stays in D0.  System
> suspend is not affected and still uses D3.
>=20
> Signed-off-by: Yifan Zhang <yifan1.zhang@amd.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203021508.3231=
344-1-yifan1.zhang@amd.com?part=3D1
