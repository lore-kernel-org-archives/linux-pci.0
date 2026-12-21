Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879814;
	b=OWeE8BgN6B3Exzn1sT1znTGY5UBDcwmSxT/X7duigQ3KGVMJY3IpPY9yNIz3+YMbkb81
	 LFza1cwVAPaL6ty5lG2wiGE6WtTZ50vSPRQMFK2Qn2dzlx2791o7Hn1Ece+6iQ5K8Cy7R
	 Bmu8comoVWlZeRuKK4KtFwjIHpu+utCsxYjoPjPTv+GVaReQ/P7KN8gV60N8Io0xU9KT3
	 xWb2t5X3581udqjfAFNSlZGw5ESmYPOidof9/e7A+dVqnNd9pSgrxJlzWzrnWanS+nSEM
	 k8yEb55PYxXUpfrNMkVp4nNBFCZ4ndadXFIy8WWS6W/AbzEhRhAF7yQQH03j9DDwHCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879814;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NVRholL3t+GttC7T7FC/UyyGMjohKTGtpH7uWnr4LbU=;
	b=BrCNFtlJCdrPfywYOItELDfYX2mMlh3943QJBc+qXs6PTx1Essodeju67rifWxyEHT/v
	 ax5ziG4RvNDit0IbVpLdCH8Eor2CS/QvnCAODoTMhjTqYxdVr/JHrqhbbR+NHUPxoZZSg
	 CotsA0Im9yIxKBm9mC8jTQTWfMh7hh2U0zGhWzBJcc6s4mvlQVH6fOKrXzpPotcRtOVGo
	 J8k7NS7mYTJWc6AmAWkFEYosVCyHgbGrLIUdmBhJ/NABSL2hy+IRJcUsvLBepeT2g0Sl8
	 Zu7v3iPKIoIog5NCMzMlv7YXkxLvBqXoQtx4aWtOjQDVtGH/CLZpF1VPVhNv4e0lEGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKmsRaiZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E94606AB39
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 19:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKmsRaiZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DBF71F000DA;
	Mon, 21 Dec 2026 19:03:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879814;
	bh=NVRholL3t+GttC7T7FC/UyyGMjohKTGtpH7uWnr4LbU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dKmsRaiZKi5cNqYGtcLGR6Grg2hUqO/XWyp8B6ESXXdyN3HjmH7SQ+aMiBxDkP2O3
	 fM1GBcX+F1fqkXchwrm9K4Jpanc/GpprcO+4esOHvfjOVeOfPbTmYGs4JzSW9QXLB7
	 q27PJOTHH65lNn2kAbJbtcGtaCHBaevW8GK8tVUCDOgxQlHYHoIa+CbKl97LyWJ/ti
	 +pJDjFfsSDFYlgaikaC3JB6HB828BacJkdpGbnLPUjclgcf5xwQ2GYNF/uebApxIEr
	 9CT135Fvg0IHF6q1lvisPUBqahOaEAmja06C4Xo3M7JYuchBqduejfTt6KU7FGoWwv
	 /Jw0oyn4OMhsA==
Message-ID: <sashiko-outbox-282686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] PCI/P2PDMA: Add Zhaoxin host bridges to
 allowlist
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261221171316.1184659-721-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-721-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:03:33 +0000

> From: LeoLiu-oc <leoliu-oc@zhaoxin.com>
>=20
> [ Upstream commit f7c2204047009dd488ef05288c8cc9a8d70c058a ]
>=20
> Zhaoxin host bridges support peer-to-peer DMA. Add their device IDs
> (0x1003, 0x1005-0x1008) to the allowlist so p2pdma works on these
> platforms.
>=20
> The entries cover the KX-6000, KH-40000, KX-6000G, KX-7000 and KH-50000
> families.
>=20
> Mark the KX-6000/KH-40000/KX-6000G/KX-7000 entries REQ_SAME_HOST_BRIDGE
> because P2P requests are only supported between devices below the same ho=
st
> bridge.  KH-50000 doesn't have this restriction.
>=20
> Signed-off-by: LeoLiu-oc <leoliu-oc@zhaoxin.com>
> Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
> Link: https://patch.msgid.link/20260901083653.48890-1-leoliu-oc@zhaoxin.c=
om
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-721-sashal@kernel.org?part=3D1
