Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898741;
	b=Mv7BmK4vxQi+25AKumu1QGpJFcepiyLFZL1ZJ9breB/qG0mZ0ykTOQAYPirJJN7N3XRI
	 ImU5zkjEq/mRifqnHTuisfyEVlciTtLcYs+KgNCMX3TmmdmEVm87l5OfXHPrsDgiwCjJI
	 zJfBlmFRY96jP4Q/f2tHISAnpFgeR/FwzaHb/E28AobVSdeUvYT6rhj9ryS/ULb2gOK2A
	 n+fHyJGAfivikyxNI4Mrlr5fml0zdeLYSgz9/E/KYr8JNZIp2QY2ntBs07KJgxU+9sTrQ
	 IE5ri5N0idJrQfKxZS5+e5Ktb+APtdD2o99WktJXuJ7YyaEPIdytAnlDbeijYgpu70A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898741;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rwYarMTWaNajIqjA5lANcsn1fbFDQ5KZGfPea8MS28Q=;
	b=vS9bzzo27/5yQYmGMxRVKJlY7y72xoEVfTpRewfzu6nSaJDCMIsq4FDbwfBSqB1wJVIh
	 Q/okV4oy0BR/DU5v7+zRSly7N2zzJODQHujE3DeqfWvZV8Jhzm75usCdVAppbkjiCunRp
	 rQauuZxhlcR84g78DV4dAQmw5Bi8GDXiKBECCTQTFG/45ii0pXYBUH/vyJHI2OeHCrRl8
	 Wk0d+s3811VORMToD2hSmoIjJ0bsAnfSwWcKOddpoTZszYH80LADi2IwwlKY2fU1etgW7
	 RrEhcTECnmU9duGkog/2zpqtPAvPMMmUGUYwylfbua1ZrbmUGUMbvuM1YlN6dlwTtug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O6Om/qia";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868D0606A32D
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 10:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6Om/qia
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 364A71F00936;
	Thu, 10 Dec 2026 10:32:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796898741;
	bh=rwYarMTWaNajIqjA5lANcsn1fbFDQ5KZGfPea8MS28Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O6Om/qiaKNyn+fv539dMvZK64tuLI4jKbPo8nITWFQXXk3CRMFN3sZWLK52roI8Fe
	 mmXqt0p7MZxB3WSasJ7b7isqn6vnWVLxH3tZLj1EHMd0EQ/et9g1dWgqdeW+jePdf6
	 aLZdqMVdOs2MbSuqQu9w5I49PfedeCpVS68OryGppBA7fAdX8LpSVNR2+5wkMGzbHd
	 L7wch+w1+QEyUwjeSiqu3y6IqhW+orBBLaFaIBitDEqSxs9lJ1U2rrAEYRX59YzX4a
	 /D+gVXVuXux7rEkK8Yy0/Ez10Qe3ewZ4xToLvae8vQSYkBJdL58a6CnQVxeoaWT6G1
	 bNwGX5xUYyLGA==
Message-ID: <sashiko-outbox-260815@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: j721e: Fix runtime PM reference imbalance in
 j721e_pcie_ctrl_init()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hans Zhang" <18255117159@163.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261210101806.1932694-1-18255117159@163.com>
References: <20261210101806.1932694-1-18255117159@163.com>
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
Date: Thu, 10 Dec 2026 10:32:20 +0000

> j721e_pcie_ctrl_init() uses pm_runtime_put_sync() to power the controller
> off before programming the strap settings, and pm_runtime_get_sync() to
> power it back on afterwards. If any of the strap programming steps fails,
> the function returns without re-acquiring the reference dropped by
> pm_runtime_put_sync(), leaving the runtime PM usage counter unbalanced and
> the controller powered off. The caller's error path then calls
> pm_runtime_put() again, underflowing the usage counter.
>=20
> Restore the dropped reference with pm_runtime_get_noresume() on the error
> paths, and use pm_runtime_resume_and_get() to power the controller back o=
n,
> which also replaces the deprecated pm_runtime_get_sync().
>=20
> Fixes: f842d3313ba1 ("PCI: j721e: Fix programming sequence of "strap" set=
tings")
> Co-developed-by: Nianlei Jiang <nl@viewing.cc>
> Signed-off-by: Nianlei Jiang <nl@viewing.cc>
> Signed-off-by: Hans Zhang <18255117159@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210101806.1932=
694-1-18255117159@163.com?part=3D1
