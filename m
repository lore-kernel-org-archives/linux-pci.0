Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999089;
	b=zqEzJQPTy76/H67fLSN/5Oz0ZdEcB/kjFN+AZSy3DG6V0xEuf3vIB+iC7JNpmOo/TE6A
	 78jOXH8oVyVfuUB0We0wE4oWDxgcz2LqbZsFU3TpOhExmEBqzU4hwsP00C3BPVwqV+30M
	 hmbevGHWd7hTf63w5Zri0eW2lKzQhoHhfFF8f8XxnxdgZfyEEwh1esg2vjPv9SfOW46jH
	 lGZgc+l6MZ/i7o3y5PeJfYWPgnDyvWeR+lat5iZ/MEgEWU3/90RHunoi0f1DPBY3pc/XL
	 3TX0JV0ETXJlNO2/2iDwUgt44KVkqq6U7l+QXJcI9ssp+Ylui+2QXd9trV/VVg2QQcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999089;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DKbvlVxCOkaa65qU8CvjqSl7HF8yMtjhWOQjboEJLQA=;
	b=5qfZVSrA+lU0ZjY+oLuQC+rxl+rVMuoic717z6VyiNEh2OP6JLSuRyj57dYqFsgO/1Yg
	 SDKmNq9f2XpGlbBV8pIpakIj4sQTW+mDNb8Fqd3KhfhK+KloAhHuaL1LT9ugzhDi2pWLh
	 tAbnibz3L3kDzRXsHKO4gD+R7RMI7i7SwgGnj6A/Xq1bCVo73JLmP7euQuwmq6KIRI3K/
	 4bsdZl4Zt7TIdmPoA+/Laz3vhum/MHz63QrVPw5L3XrqEdt1Vjvv6r2Qnz9wmKItYUgzm
	 QMrHfuvfmBQPt0WiXEpJsMXozTSQ0URqMPe5fmGbozncMT6up6x47R28GIy3RwuU/Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a5JzAM/d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED644606A31A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 14:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5JzAM/d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8A7D1F01563;
	Fri, 11 Dec 2026 14:24:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999088;
	bh=DKbvlVxCOkaa65qU8CvjqSl7HF8yMtjhWOQjboEJLQA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a5JzAM/dXUSqw90JAKiDHTK9ILTz/++qTiE8Buvy59yoVezKisazZ76QhXhILWko1
	 pnU9VJvMI4VjX1wuGE8XVD3qAO8DTUBaLFDcdHQMCT/YeThM19XkraG/YIlBOVXLTI
	 N1LPdA5+RL0OHD8LRMmINFqci63NWzTBEZAPLCeNE+VxWQzJieV7P8Ffl+sBczxc+h
	 y1Fjn2q85ObiIFeHXUeMKn/TXVy/JKE+k9nNRCVBHlvFdK7kPdBEgx76BP3bC2aZNy
	 uQxFLWsgmauNThH25G2eppchMX9eWl+l7igvADZ/YqoRXiTJtWvbCN2pmsUYbwMwA2
	 mhAe6opi2Ooaw==
Message-ID: <sashiko-outbox-263665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] iommu/vt-d: Don't unassign cache tags for real DMA
 subdevices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Laurence Oberman" <loberman@redhat.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261211141132.635286-1-loberman@redhat.com>
References: <20261211141132.635286-1-loberman@redhat.com>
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
Date: Fri, 11 Dec 2026 14:24:48 +0000

> Devices behind Intel VMD are real DMA subdevices: their DMA carries the
> requester ID of the VMD endpoint, so they share the VMD endpoint's
> context entry and domain ID. dmar_domain_attach_device() returns early
> for them, before context and PASID setup. Since commit 041be2717b19
> ("iommu/vt-d: Fix missed device TLB cache tag") moved
> cache_tag_assign_domain() after ATS enabling, the assignment also sits
> after that early return, so a subdevice never holds a cache tag
> reference of its own.
>=20
> device_block_translation() however calls cache_tag_unassign_domain()
> for every device, subdevices included. IOTLB cache tags are matched on
> domain ID, IOMMU and PASID only, not on the device. When a VMD subdevice
> is detached, for example on hot-remove where the blocking release domain
> is attached, the unassign matches the IOTLB tag taken by the VMD endpoint
> and drops its only reference. The tag is freed, and from then on
> [ ... ]
> An LLM was used to assist with troubeshooting and patch validation.
>=20
> Fixes: 041be2717b19 ("iommu/vt-d: Fix missed device TLB cache tag")
> Cc: stable@vger.kernel.org # v6.10+
> Signed-off-by: Laurence Oberman <loberman@redhat.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141132.6352=
86-1-loberman@redhat.com?part=3D1
