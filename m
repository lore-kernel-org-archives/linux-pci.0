Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881320;
	b=0s91tpCxjeOdDUngmNXRlMm7qNxWe1NEF0+CsZT3t5s9zHE2VU/rLW0IX8hgqmddnm08
	 uF8UWACd946XJBR5EM5+KCobSWyPEd6gt8/c66oHcB6fRbNkR+rLrx2658VoC3+kIHujZ
	 ZU+dkxlGX9g6kP8rJ/DBKjnx3GBIR8ocHhiK+XIrD0tVqtTFEOL8Vv3YwemJdxflh0iIw
	 2hJd+KqjbZhf5HybdhI+n+Vx++6bL9YQxmEBijF1daW5Bom8TX/5nYL7X6MnW0TJ++hoI
	 3DXszn7wB5lF1VPumbE+Hp+i8O5f20ZTSkj8C8Zp2oCUq63edj4YJI/y7l+BEuhbe3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881320;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YSFWbDkdY8K6JjYRbrHL+9d0XpWb7EpOek6Fy4gS6vM=;
	b=Sv6YDfksQJGxu5/66s2Foz7ND+/8l2bkqAXKIWF/f/yqQlfSKloc0dtisii0y66+1oCc
	 iXjhBxlLdVMAsDF06zqpPvpSYs6VYg+TchhAs8Z0ybpybo2wsWyeQAYv4sy5XO0pK0YWK
	 uPomZMlrFJiyss6YwJtE74sGL1K3gHHZC7xCA52hyNfrtgOZ66ZEl7O/U+vYi+z8d9F6h
	 NxwLQkkfZoDCyUIFfUNtjQBkow33jvvwKpPfzTwL3gfqcy1ZL6rvlbZhLkealGexSmCnw
	 GYnCu4zmPosMBjEytIWYInZS7G8O7VAoE6ZUoZPXQPRHg7BBCJqoIya5YfE7C+pAmGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=leTLBO14;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A5B606A31A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 19:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=leTLBO14
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73DA31F000DA;
	Mon, 21 Dec 2026 19:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881319;
	bh=YSFWbDkdY8K6JjYRbrHL+9d0XpWb7EpOek6Fy4gS6vM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=leTLBO1406pkbzpRKiyEp0MuPxqurfczaYo5JqdfSDtPlW7MdCUjd19u16OQlAtxc
	 a5+Qk8uC8eimQTJazCSSiKCxjjiEG2/yVpKd8woy9L7iFCnvDSFMtu7FxfM/xUWWQ8
	 ZXKe/BqhrOripejSxXTypQyg3nY62YNYuH8QEy06zqC20hLJeAeWKhfND3ImDYOx7T
	 23cl69X4jwXzQ83HPdVQEOZuYM/vTZsbwrRQr7VyPdVWPxbn/aR3u9w7iB0/G4Sm26
	 otnzCPANP7A0CGds1dGRvl4UuE/m6FQTD6G/++93tFTxa1K9O1b6F4u5v3NsxjLmj4
	 oKqNl707w3h5Q==
Message-ID: <sashiko-outbox-282873@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.18] PCI: keystone: Remove device links to
 PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261221171316.1184659-919-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-919-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:28:39 +0000

> From: "vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>
>=20
> [ Upstream commit 0e279797d044f1afc962bff4a76a02711525c3bc ]
>=20
> This is a partial revert of the device link pieces from commit
> 49229238ab47 ("PCI: keystone: Cleanup PHY handling").
>=20
> The trouble with this is that a PHY consumer driver dereferences fields
> from struct phy, which will become no longer possible.
>=20
> Since commit 987351e1ea77 ("phy: core: Add consumer device link support")
> from 2019, the PHY core also adds a device link to order PHY provider and
> consumer suspend/resume operations. The reverted functionality is from
> 2018 and is redundant with the PHY core now.
>=20
> Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com>
> Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
> Reviewed-by: Aksh Garg <a-garg7@ti.com>
> Link: https://patch.msgid.link/20260912161440.1032188-4-vladimir.oltean@n=
xp.com
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-919-sashal@kernel.org?part=3D1
