Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877190;
	b=iJd+ZXwqgpMeR5wNRpUWVHuCynHbEhZ5Fp/d6X6bNEAp/ZBdnlPoV/AaLg6WHjv9++3y
	 7XOyijx1xfAgzmmUrg6izcDE/odY9aTaoUYwXoSufIoPRyLX8j4G68NOsqB0gYUNOs5uW
	 3n+0s7oP4URHshVjDQHwfkxi9hXcvbBcKCbbDJ4I9d953R0OJc2FD7oeyPBH3nIEaouQ3
	 hsN3UryXiASAP8WVnWIQrd/IuQQ4V4I0w59tQbmM9JXg5l1ADJ1sW450bIyTc1p6gPveY
	 C7CtM3fdzXsiwbF/QdRDhIpcY2At9GGBe1GtytWDfJFnmWF5d+ad6DR2sV8gx/XpIKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877190;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qZj2lWKmZVU4rszoNcUNyJEleqs0XsawZ7PdY9msx3U=;
	b=y7FYlRP5DSsKKEa2x3fi83dh6W9HTL/3QV7yVvuSzdMznaih8QeActZJnus7FAryIdMh
	 +nU8OaDBttVOlbS6+vE1n9RfkpAy/2TddsucHjagkcr3gjuLgrCrJ+RLtJHPyrRglIous
	 rB19mC3HSzBwUX/+2ZSpEabX12l9pAiB0D0ZqAw1IFtRuIz9+LJjQ9Hdu6CP7J+CORJzt
	 kSCp3if8KG8Zbj/qZ3osccmFoTH+28gQSgUFS40N2xffVknfISpJEJWfuwW7RbdOMivb+
	 98zJN249FEqyvNzbOSgSxGSByTQBBd28PKoHNSsCsT6n8YYLtetSsfKRr90bUcYahng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZmMMu/Or";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7574606A604
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 18:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmMMu/Or
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 539EE1F000D9;
	Mon, 21 Dec 2026 18:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877190;
	bh=qZj2lWKmZVU4rszoNcUNyJEleqs0XsawZ7PdY9msx3U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZmMMu/OrkOmIWP87KfiRpSGUKnp/uYRfgBibreOIe6+j3/knuXgMER7VT7FnhM1gj
	 Z+RCw/1Xu1iwMdZmbXkfGmLqaKqhuQXJCkJ2r7AQ5CkLNfeog11D60KMty+OyO5DrD
	 dA4FUW3qkODRbUCFSL8tVdLOoHVxoAdDcA26xp8JwXwlO36qfI6sWjbOPmWRiGr8/S
	 00kPI6emw00keJm9jB9cxLGDQ7+9El3IMaOT1zoFb+zkDu08acA6WBU9FWeBPkHCu1
	 UnE7W2pFMUP9o9l1qq5B+aPRzec2AM/4FUJS2JFj/pyyu2i16692FK9I5QZFhQaNUY
	 CXVSh5OGcLKcw==
Message-ID: <sashiko-outbox-282373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.12] PCI: mediatek-gen3: Fix 64-bit type
 truncation in mtk_pcie_set_trans_table()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261221171316.1184659-398-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-398-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:19:49 +0000

> From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
>=20
> [ Upstream commit 13335fca4c23b1a6736ec9c7efc3750154a2ca24 ]
>=20
> The variables cpu_addr, pci_addr, and remaining in
> mtk_pcie_set_trans_table() are of type resource_size_t, which is 64-bit
> on 64-bit architectures.
>=20
> Using 32-bit helpers fls(), ffs(), and BIT() causes 64-bit integer
> truncation when computing window sizes and address alignments above 4GB.
>=20
> Fix this by switching to fls64(), __ffs64(), and BIT_ULL(). Note that
> __ffs64() uses 0-based indexing, so the '- 1' offset is removed.
> Additionally, return -ENOMEM when translation tables are exhausted to
> prevent silent failure.
>=20
> Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>
> Link: https://patch.msgid.link/20260728122810.3475-1-sreekuttan2156239@gm=
ail.com
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-398-sashal@kernel.org?part=3D1
