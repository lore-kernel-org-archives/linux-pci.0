Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882551;
	b=AkDvY9aDe51Itl0nl0GQhxRpOA7eyYEXYtX3MVId+nXPV4nKTwY3M56pbAw/RPjYTsEw
	 Ih1v5WjmBRw6koRPvXVsrT0zYskIILXnRISav58ZRxO5T9qxVpu5ouGCvFPBCRsNYSzAU
	 Kcwh4BauDQCuTtXq5hAhuNUiGjVOCLv0IzLm7491omUdBTZicTnk31yaVn1C9rCjE1Qs3
	 l3C/Rzpk2fuFzdwRB8RYhrO6eufCBn96YU//eRS2Fxqk/gheVxh8HLHLcuuGmYwHeK2DQ
	 l4kwVVrqpuktaAlmZ0zj5O1c0zpS046WmTFZ97i0rUH492XwQCchvsyRA/dnhC6Q9zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882551;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ePjg9T2NF4hnykUo0dM5aRMua6Jo9h0J4cIFjl9rKVk=;
	b=duz/f/pHY/9KHOrH6Zh75d0scFUzQV7PycPWspOZMnPdQ3PRbYvOAmJ41MoDsd0ogfaB
	 6jm3mSTZJ5/ZTlmNmCXqFWD++TmfiwsX7+czhCAwUnYAJVuF4IK0lv3AEozDAEB/SUEXi
	 EpLs+LRtn62ojCdOOwtmZYoR/yv9wWR6vMpLGGcKLw5nmBfn/mAL9HRzi71plAvu9eAST
	 +RIT+ikQzSBZ6EybFmay/AUXFXnFwN5la9hYn+F0N3unF25Xz+oEOL8YOd9Iku5E5VUVM
	 ni16+0SRHV+dbGytQuTo71eqMnWDCnYunf1pQ6lU2PVCBOkZZjKS+uLjeHtlxjhixgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyI6itQV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9945D606A330
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 19:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyI6itQV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 213EC1F000D9;
	Mon, 21 Dec 2026 19:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882551;
	bh=ePjg9T2NF4hnykUo0dM5aRMua6Jo9h0J4cIFjl9rKVk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TyI6itQVGW5q8VqI3BI36KXkPpj+sXWQ4+xcIx+klxesASILtFnT0s52xBc8N+Yiq
	 XzVrgY+unZbUvCrh1FCKgBpMe+8b+/7TulCbmAWKCSOvzrmiEVjEfQJu8RUX4cgpFX
	 1HiTs50hzaT9+xtq7vTkezryZBp27beTRBG5f0Rbr/vKCuiFM4gXuqqvR9n92NZSuC
	 opTWhLuEi6gU3bDuGMuWSIRTcMMraLL8B6Yt0qkxXMiZFUjBn5j+BnBktZQaJunXVB
	 xgEe+L46Rq6eeBbuoRuKY+8J0xoQat+U/zBqfFV8QUsPnH7rFiDqKobTlkksbkW0dT
	 VfinG9n27SnVg==
Message-ID: <sashiko-outbox-283027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] PCI/P2PDMA: Add Intel Xeon E3 v4/E5
 v4/E7 v4 host bridge to allowlist
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261221171316.1184659-1088-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1088-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:49:10 +0000

> From: kai zhang <zhangkai.cool@gmail.com>
>=20
> [ Upstream commit e7b44579a6b4495c03720da49f2eeaf13a94ba69 ]
>=20
> For P2P paths routed through a host bridge, the P2PDMA core consults an
> allowlist of known-good hardware. Add Intel 8086:6f00 with
> REQ_SAME_HOST_BRIDGE so the entry permits peers only below the same host
> bridge.
>=20
> The bridge was tested on a single-socket Intel Xeon E5-2697A v4 system
> with two PCIe GPUs below different Root Ports of the same host bridge.
> Without the allowlist entry, peer access was rejected before a transfer
> was issued. With the entry, 64 MiB peer transfers completed in both
> directions with data integrity verified while the IOMMU used translated
> mode.
>=20
> Assisted-by: LLM
> Signed-off-by: kai zhang <zhangkai.cool@gmail.com>
> Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
> Link: https://patch.msgid.link/20261007141558.59852-1-zhangkai.cool@gmail=
.com
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1088-sashal@kernel.org?part=3D1
