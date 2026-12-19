Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687053;
	b=ai8OZvxdMtpmQSd7zjqLki/VpGiOT1WNhNakXMThDa6MymsoGn2eRLrd2Q64cWKFGmgf
	 w92nhnULe+L7NTpvEqGJj84LjprCb6IMaTdooIRYL3ONx9nIJWAWhadsxsuInDQj+egGb
	 F1J09HTO9tVO/O+osWwOgk2aNPls7IrpLR/o3Cp19i4c8lKLRIoial+1mrN6Fwob4NSx/
	 g3j3dxkAuVt4kWEBF7pWIt4V+6CRMsOIZEzaWitwJqsJAEKjzfQe8hcOmvi2FOL1KMHiw
	 N8ds92CE7zq4n18ca22dxxDuOpmOseSTebk9c4bVfeh5vpgxw3DHGgRK2Lj/z8H6n3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687053;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nCmJwRvOMdL8J3k/QkivV3rzyPmCHooXfSSe9GE9PeI=;
	b=Ufx5Rf6+xGTU+LbCgvqM2B5Ioxs+0zIuUAcJdXjTkY/TlE8Ntc/CyrV9oy2vw5mOiS3j
	 fsgsOJYMpaixmhOzvZlpziYvSDYzfV/wBsupVvaDG9oANSvHpsl4POxaBxRN5lm9Zz+LT
	 Xpyyi2zpEFv2ADnBHjmdsJX+bjLWvSteq1O/ekeKdBMVxmcsQhAl2PbEJzCOxgv+JHO2g
	 qNhaGDx7ICkogbxb21CTzROuxb98s555gP6zrQVdtiU6AFMQeS4YSGxPjOD9vTOUDlNE5
	 o7V1VuD7CXtA8mBjncIwhZsTupVJ3wMqjnK0IyWByyWF/Q4Gge81GV6JUrg+oJBSJnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D07psVtT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF58606A32F
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 13:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D07psVtT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CCD51F000D9;
	Sat, 19 Dec 2026 13:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797687053;
	bh=nCmJwRvOMdL8J3k/QkivV3rzyPmCHooXfSSe9GE9PeI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=D07psVtTqTLbwzidn0Qr/TdhWiMObeLmbDOqrPpA9csn8rYus4g0XakIZ2u82f290
	 x6xRTnXFpTSv17+Q8Pkkqt85486DBZGuqR/Giu3rOhBlIMvnMZ8Nmwv6+xLW7MIr/D
	 Lfy+T4VkQf9jDFSTH2rHOzUxetAa2Ndr3TO93tTBfmf6JNbLMs4g+ikx3sSjpfnG3c
	 KZDdlpo6HnyLgG+J2vnHs2RXcSLuDUwpMPOVelMnjzSfNMJOtAO/QwI+YtOjT1mltz
	 yAn0415OUKI2ezudDtHHweLuZ4kpKMzmZKhzv5wb49rjJW4AWvHv6/RTl826bERPqW
	 m9yHu/pe9vdRA==
Message-ID: <sashiko-outbox-279483@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/P2PDMA: Reject allocations from pool-less providers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiahao Luo" <luojiahao.fs@bytedance.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261219132230.1787146-1-luojiahao.fs@bytedance.com>
References: <20261219132230.1787146-1-luojiahao.fs@bytedance.com>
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
Date: Sat, 19 Dec 2026 13:30:52 +0000

> pcim_p2pdma_init() sets pdev->p2pdma without creating a gen_pool; only
> pci_p2pdma_add_resource() creates the pool.  pci_alloc_p2pmem() and
> pci_p2pmem_virt_to_bus() only test pdev->p2pdma for NULL before they
> dereference p2pdma->pool, so a pool-less provider causes a NULL pointer
> dereference.  For example, pci_alloc_p2pmem() calls
> gen_pool_alloc_owner(p2pdma->pool, ...), which evaluates pool->algo and
> pool->data on the NULL pool.
>=20
> Drivers that only need P2P mapping call pcim_p2pdma_init() and leave
> the provider without a pool: vfio-pci and mlx5_ib.  A caller can hold a
> reference to a device that was a pool-backed provider earlier and is
> later rebound to one of these drivers.
>=20
> This is reachable through the NVMe target over the RDMA transport:
> nvmet_rdma sets req->p2p_client, so nvmet_p2pmem_ns_add_p2p() stores
> a struct pci_dev reference in ctrl->p2p_ns_map, and nothing drops it
> when the provider device is unbound.  If that device is then rebound to
> vfio-pci, the next I/O on the namespace runs
> nvmet_req_alloc_p2pmem_sgls() -> pci_p2pmem_alloc_sgl() ->
> pci_alloc_p2pmem() on the pool-less provider.
>=20
> pci_has_p2pmem() already requires a pool for the same reason, so that
> pci_p2pmem_find_many() never returns a pool-less provider.  Apply the
> same test to the allocation path so both helpers fail gracefully.
>=20
> Fixes: 372d6d1b8ae3 ("PCI/P2PDMA: Refactor to separate core P2P functiona=
lity from memory allocation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jiahao Luo <luojiahao.fs@bytedance.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219132230.1787=
146-1-luojiahao.fs@bytedance.com?part=3D1
