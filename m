Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213193;
	b=2dvv6BxmsMsnl6EUagC7Gy4p5yF6Sq0eC0ELj2bFeVBkYttSiqWVAUgIjvtctQdPfa+z
	 KyJ4YFQD5QLcbKItp7LEw2XJANnvR1xvAXcs9SkRLAbnT1pMoUdcuiVhYUl+CBRmWs6Hi
	 DtPUCLN2qx/4vTkrzM4Ax/sWQarPwBYDRebgVaSO/dBE1lJTtG3CqkfmS5uScYFRwNsHq
	 Nch7rr+jMVIYVqc4lvAlSqM57WyZwYP9Y8iCpD1rsbM3EMjofQKBgK+QfZ6+gJfjLQGQg
	 dCURFYjGK0XGCipuSZ3Q19Oy+aRQZ0WNzl/TtN6H0XaHniEG/jN5BV2lw0w7DFMNphg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213193;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+8IjM5ZS4hsE8n/HcgVwHPgkCV5lG8YfTdbz7xh+7uM=;
	b=svxxxytAZJQA74VShPjaeD2AggoWlou3qwXbz2pgOZEKDVuCv0sbk4IhN/+Rz/3AOPMB
	 vIWWqFZcIhjmZifl+d7EH6HIyDtsMZi5in4Ovaa+LEzwL0VUnlccQII9zYr/F3nOasP+W
	 XcI2Dbod2DGoLLQh+UUI4eTseNwzNMuxKxImNp5dZx0ay/THyud2ehm1yQYvzPhE9a70f
	 MwZnny3o4e6XC3Tszq45k7ll0Z7PrLp5023WP253I7+FAqCgS4RzB2zy1sVTo1jlrM08m
	 umFykxzk5QJM6i0Jp/+QxrfpmzvpBwNNJHgWzQFAh9FTy4gAHyR1WL8yBZEyhcYHc0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxOum14i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDE4606A333
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 12:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxOum14i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2B31F00897;
	Wed,  2 Dec 2026 12:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796213192;
	bh=+8IjM5ZS4hsE8n/HcgVwHPgkCV5lG8YfTdbz7xh+7uM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=HxOum14i1aFFyAMSNaMQ+zk8NPsit6igfEe9O9VIZCw49HupeeV0v7xZiYztYNZtD
	 eS2A0IVUFyUZ+0RJLdqZkZN/MzBIjjz2xOrqB/44dytvkZFdxTxcFwM/KS6oXB+fGd
	 fFsHiPKUNc7yTLzw9I0W5UpWBiZ/szMgyZtfCaboyIvhbQVS6JN5HXlDf4ERTTzV//
	 Xan8fxFBh1Ahftb5M6xFBrMwuILEdzigWVY3J6hh57AaAp/baRbTCN9T8x7vlCT84K
	 /1MXeBvrW5Wxt+yIW+5bC2ZScLsa8n3b4Yl32/KY6hEDzKAqmLEa3qrtzeGz3rmmLI
	 u5eA+LleB+RTA==
Message-ID: <sashiko-outbox-245663@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/DPC: Document spec update on Surprise Down errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lukas Wunner" <lukas@wunner.de>, linux-pci@vger.kernel.org
In-Reply-To: <b52d25c02c4268d2f832b74c1abbcb20a01691f3.1796212287.git.lukas@wunner.de>
References: <b52d25c02c4268d2f832b74c1abbcb20a01691f3.1796212287.git.lukas@wunner.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 12:06:32 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> When PCIe r1.1 introduced hotplug support in 2005, sec 3.2.1 was amended
> to state that a transition from DL_Active to DL_Inactive must not cause a
> Surprise Down error on hotplug ports capable of surprise removal.
>=20
> But when PCIe r3.1 introduced DPC support in 2014, sec 6.7.6 was added
> which states that:
>=20
>    "Async removal may result in a transition from DL_Active to DL_Down in
>     the Downstream Port. This transition may result in a Surprise Down
>     error."
>=20
> I raised this contradiction with our representative at the PCISIG Protocol
> Working Group.  He noted that DL_Down is likewise nonsensical because it
> is a Status Output, not a State (sec 3.2).  The PWG recently approved the
> following new language for sec 6.7.6 as erratum B157, which will appear in
> [ ... ]
> binds to such ports and handles removal on Surprise Down.  It makes sense
> for the DPC driver not to interfere with pciehp in such cases.
>=20
> Fixes: 2ae8fbbe1cd4 ("PCI/DPC: Ignore Surprise Down error on hot removal")
> Signed-off-by: Lukas Wunner <lukas@wunner.de>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/b52d25c02c4268d2f83=
2b74c1abbcb20a01691f3.1796212287.git.lukas@wunner.de?part=3D1
