Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701562;
	b=aDj4OKJgCxGPH8Kg+d1ZSRio33HPtQxkkaDsl497TLqVUquB2sVkzwj9/3aJyDMFcJe8
	 +iFlJ+dc3RLf4CqAOSnehSd8XyfHeawc8xlsKlL2teVyB0RTenAaM1t1kf0z/wWor0HhD
	 1mb5dIoZgCcMMnjhE+U2kEFxgF9j4CHamb6fYobwcOPG7O4IPah1xZWznEl2Mquf3NCOv
	 /0aKXfjgfDcP9kTSaQBoRd1nrJYm6zAXeRb2r/5KcYLg7aFBN4LRUF1B6AymTJlkruOas
	 F/p3RF4TmycrTyTXKa1dS9GTHAD1Etxwn55pXTc0+CGgjt1kGOAx9l3kmFkOGZsY8Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701562;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SLnzfdSCuH4fBihRLfqO3GCSymQkbiqhRHHVCk0BDN8=;
	b=OoU4XD/ZK9qHNvt3+3NoxHwFmrxVTEgZgNw0bcObCmS3CCWnkGq9sCwrM4isFswN7n0K
	 AOxSfElEhMfR5ihXJ9mgU1XbRX0vK39LLrunffKCkgwoONKh8GP1sZQFI57oeXQtza10Z
	 4qqDBG8QgHBA6FM9N8ssYZRe1OvejjhR3sbtHVwNrxOsoPWQaCWVzAiKeTaHgzTEBKRIS
	 LGq5ixHhSL5E1ymFaPVpR+vVt9sq6AWy+o6D0DYt5klMaiEMrdsia26ZPno48ACd9FQaT
	 zavnfnZSBOL5GK3HmDtk3RdzhbFlsvYgszYdQbhvgba4XzccJoyWMTbbFG7lNluOlTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDLtymqC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E078C606A32D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 03:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDLtymqC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 683AE1F00936;
	Tue,  8 Dec 2026 03:46:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796701561;
	bh=SLnzfdSCuH4fBihRLfqO3GCSymQkbiqhRHHVCk0BDN8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YDLtymqCKHr/5hg4w/K51kV3U2uUzzWNDaXPtb34pUdmVMTpeO2CSWqzu4k0XAXAC
	 WSPskHXIvVPHBHr/4NWHv2kDWkh51pGvoaP0ulWE6GlPzpo/M41VuXev4qE9DHX+zj
	 Rz06HXzIXbBDveoQdB3Linzhfr7D4QVNA3XrIrlQhSxocHcPSvH8OSJWp3zQeMY7MK
	 o96Zu8XjgrHgqB+e6c49fkK653bpYDmwU1MF0CjjwtbYyKOg6Qfyau87MPPXBylFpb
	 bIW0eTrkmVrI09o2I1RJ5J4zbu56R9YposIGlNHueSnwkGGezNDGpUtApi4f0SSzH7
	 5lD9PjSzrjOJQ==
Message-ID: <sashiko-outbox-255705@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: endpoint: check epf->epc and epf->sec_epc under
 locks in pci_epc_add_epf()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261208032959.50429-1-zihengw03@163.com>
References: <20261208032959.50429-1-zihengw03@163.com>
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
Date: Tue, 08 Dec 2026 03:46:01 +0000

> pci_epc_add_epf() checks epf->epc and epf->sec_epc before acquiring
> epc->list_lock or epf->lock.  Concurrent calls binding the same EPF via
> configfs can both pass the unlocked check, allocate two function numbers,
> and call list_add_tail() twice on the same list_head, corrupting
> epc->pci_epf.
>=20
> Acquire epc->list_lock followed by epf->lock using guard(mutex) (matching
> the lock order in pci_epc_linkup() and the other EPC notification helpers)
> before checking and updating epf->epc and epf->sec_epc, and hold epf->lock
> symmetrically in pci_epc_remove_epf().
>=20
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
>=20
> Fixes: 5e8cb4033807 ("PCI: endpoint: Add EP core layer to enable EP contr=
oller and EP functions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208032959.5042=
9-1-zihengw03@163.com?part=3D1
