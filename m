Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878232;
	b=XoqyOGaynh8+D/971LY+LX+EV/GxRzTvK1nmGLtUaHkHok2EZvzN0rp0hu0IaCosZUyb
	 Exp4nOylyPHgFHM2aSKx8PG/taG9H6JIx/n8LpMr9+2eqUNZQcTZoVss/jR3wmYReb6Xq
	 td4UmfSCcgKYI38ORDu81W6BjUZM/NMvyNRcmnHy+AMkpW5e0EjYR1LbPqYfKmA17jJQc
	 A7yYl1lh/fpasj52qrsI1tbqhsOgCPDYP1VQ3XEHBPT5MGpuwN3SNWNL7QIFcrlromXsZ
	 54aE09gH069iP0CRPQmyC2poLjjDXV+7yLu1YF9Js3s7WCuSe+/yU1tqyrzF1uc9STA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878232;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PCvWX6057uf1Oaw5/ToBmEu4muPoWyne8i3kEYwQ+u0=;
	b=IwPVySo+OMQf3DI9aK9zYqe1NV0JhdF04Ppt24zziphzw6W7TccyYmrGKErlKUVJXwSU
	 TCSwn2v7PM02XYXHOrz94Om+siC834s2yC2/76JeqwzO4QreE1hyGnPrXE9zd2c5hjohI
	 7Nh0oLIKeJTh0xS/nqDTg39AnzF0GUXz9t0SF7FTBqaNQjV8rEvwYQkVqK7Qdl4OmXn7c
	 o1bOkvyp2diMF5Ol1GHCDvGArw6y6/qFDubZmCLffDhu7dnbOmGzNwhJlQwFu9Q+Lfp2u
	 v4cG2DC5Vq3z+NK6RTTyHqJj89UpbCIfxkmJbhmURjVPacEPcTNlNLDvaGf2pFvMd2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAx6Ndyz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB74606A337
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 18:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAx6Ndyz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92B221F000D9;
	Mon, 21 Dec 2026 18:37:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878231;
	bh=PCvWX6057uf1Oaw5/ToBmEu4muPoWyne8i3kEYwQ+u0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oAx6NdyzsYYgEUeY2mDm6cK9YBMiiw7QIpMSr0HedYJP1fic/7+manvN8k4O1xQFH
	 J9XXDfThMlbYrT05BiTOfmeRqqdKnWpXoGIS7SmWKOpAPBVVxYpC8qtDtVaf3m4QVV
	 jjXPTuG+cldKOW2Uk8P5ifPAqm1AIEn1+lUSI+kS0OrgZkf0bS9UfKzJA+YIrNCg44
	 j0G+lN5fljH32Ad3dw0a8liljVfixAuqeP5BprojplxrjPnA9MsYPhDyQOw+R/7wOo
	 2yuqaVCCKDQNPAhcBT1ACVOLTxL6QmROCCwwD73foee6MpudE5xtmjgf3eZPdTFrDg
	 TNrnDKVg/uWBA==
Message-ID: <sashiko-outbox-282489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] PCI/sysfs: Reject unaligned resource
 I/O port accesses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261221171316.1184659-512-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-512-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:37:11 +0000

> From: Deepanshu Kartikey <kartikey406@gmail.com>
>=20
> [ Upstream commit c6479aac4f877d2c64b0eb3553ddd529423a9074 ]
>=20
> pci_resource_io() validates that off+count stays within the BAR's range b=
ut
> never checks that the resulting port is aligned to the access size. A
> pwrite64()/pread64() on a resourceN file with an odd offset and count=3D2=
 or
> count=3D4 reaches outw()/outl() with a misaligned address. On arm64 this
> becomes a store/load to a Device-memory mapping (PCI_IOBASE + port), which
> architecturally requires natural alignment, causing an alignment fault and
> kernel oops.
>=20
> Reject misaligned accesses before they reach the low-level accessor.
>=20
> Reported-by: syzbot+7134530b25073b4ef373@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D7134530b25073b4ef373
> Signed-off-by: Deepanshu Kartikey <kartikey406@gmail.com>
> Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
> Tested-by: Rihyeon Kim <rihyeon8648@gmail.com>
> Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> Link: https://patch.msgid.link/20260809045946.15638-1-kartikey406@gmail.c=
om
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-512-sashal@kernel.org?part=3D1
