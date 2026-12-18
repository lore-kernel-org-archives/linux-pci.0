Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606451;
	b=qAXXroHu7E+CBC/eL9JcJCwsezyK3UmlrNC6ym4BBMv7Bl8qsJnNsWYIbdnZg+fVHKwJ
	 dalj9ZVCdprz89QPdX+BPmCOxGzZ3eFWF+M9xHBQJ8jz+hqxuH9k+IZV3DZ/MjihO8r1Z
	 NyUJgN1g6C6K07oQ0Agn8DqHDpEl0TVP3jRQsGcp3sMB2+U+lVcMXtFIFunpy4DRWUCrK
	 79rDMBsmwxKwzZpgcQqf+HZwcp7FjHTjzqxmx6P2vsWSllRbyQ5s+E6PR8mJF+oc6Mv+B
	 IDx199xOGoloAS+p+WOdpl+pYE5sDZOz4vvM2FBtNm1pUo2WU8pvrbrp6samVh6qb/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606451;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wbP9n0s4irxCefL5tBtWMIWXrWOEmSKtTTtxEfQA1Jk=;
	b=XUfndAxPS3OURVsYQpjf0646IKyimRtemXt7xCAiJcLcRKuD/KqXVVOLGgQ8+IkDZJYA
	 54Ul/Chpg7KGk+yUb5P804cKuCcDKsVyrpc3A1LxzpTMMITUxK16DpZOsrzXeltH3pDff
	 6wo5NiXM26LLqklrhuGvkubAPQLBkeE5YE0maYlaFZmlsrG80Fb4qWuAkim1leAIV/IvP
	 ZaKqvimArw+nMSYkgx8ENNOIS32D7BDHsbxfnA47V+6lekeXonG3EENPbTLGcYLdnTEL6
	 xt8IdqOf9cl5tI9WaqosS31BVX6G3KS7D6aYFRmuUugXwyPc++zwPWz6ZR3wxxSrQqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLRg4SQW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA09606A32D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 15:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLRg4SQW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD6751F000DB;
	Fri, 18 Dec 2026 15:07:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606451;
	bh=wbP9n0s4irxCefL5tBtWMIWXrWOEmSKtTTtxEfQA1Jk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GLRg4SQWLRJOFQNYihndS8eKmY2OpMbw4bHXObU3iKD+WuHtdiFNGrlRYUSsf2xj6
	 skr+9XncO4qO8a/ycqg+LbUF/FYwB8d9rm2hFooo3/mf8cAu+Ptfozq/uiY7h63Bm2
	 c3/TLr4K3QzZpVlMwvYuLbiGfp8WXH9V4HqAPxq0g5UvtDX8QXLrPo3bFu8Ps7leWz
	 X9scZgDDr8pDC0BebNm7GYMDcsN1va7RcsiL/XkNYDYQ8Qe8SoihRIijjSZ6n8NiP1
	 BMofWce1PIc6FEpbYTh51cqM3gg14XGJpChyIm3+23VNuhW2p5k764ltKUw+YETYXg
	 r7ds+aDjBoYNA==
Message-ID: <sashiko-outbox-277988@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: j721e: Fix runtime PM usage counter underflow in
 ctrl_init
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yiwei Lin" <s921975628@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261218145747.13760-1-s921975628@gmail.com>
References: <20261218145747.13760-1-s921975628@gmail.com>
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
Date: Fri, 18 Dec 2026 15:07:30 +0000

> j721e_pcie_ctrl_init() drops the runtime PM reference before programming
> the strap settings and takes it back afterwards. The error paths in
> between return without retaking it, so the caller's put underflows the
> usage counter.
>=20
> Retake the reference on these error paths.
>=20
> Fixes: f842d3313ba1 ("PCI: j721e: Fix programming sequence of "strap" set=
tings")
> Signed-off-by: Yiwei Lin <s921975628@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218145747.1376=
0-1-s921975628@gmail.com?part=3D1
