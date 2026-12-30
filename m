Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656293;
	b=otUYWj6SXTAWzBKub4GR59Q00bCk5x0MoynJSHWPxG4n+y3c6SWodtmvg73uvN1PRHh1
	 Mo/FeKB+zUqFIMd2ULusbavHZWtyp9Mz58ffwqAGJMRgOGljU868U+f7kSFpb3IOl55S5
	 2EOmdrdRZFHz2Y/iLCbgINPipTpczFmovOlNA2D7bdTMGYe3ajyRzNxpPk4QQxEBzNKxZ
	 z/PKpZoGbguUuM2yZ8e0SAorxGQYEqMV56ySH3X8Z0SvOw+MeSG31U8wqcQb9aIQ+FFlJ
	 q5/YB7mt20DV+qR8saq0F2bLjiMO/3AuEV9uJwM+GFGhpb95SxLPYC5ZKkLWpxIQeZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656293;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bCvOeCaWzrEWXmjorsWmSTK8TC87ipekmfLzMibspwU=;
	b=M42xpGh0xUbjXMnCa8etjwOE7iKHpjiRXAkKqxrTkZLllnvqMbQvTv5mIDjqTIdMqNNW
	 esFX8F5dFzHF4ZLAk84I81m2WRDw6PAu0VDrz77ziYH4SxsMA6wxvZAYRi0ToiOob7Tt0
	 AEd9Yc9uGCAn9JBb6Zbq+gpuZmWmq0hBH8H0i9wyNYLWCNAUFjtXTwd6bbukBLFcFHzUY
	 emH0R9VjNdE+6lwiv4CuQum3MGOScyzHE42Fevy1Ye6YVtTpH8Ay9tmRr9RLFB1DB1y7/
	 6MGEUYdXD7hJcU+PXVm2Ffu5fNN0CihiFUSQ0/Ylwe1u9OnuF53CQ8SBmfFev6r6hWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvC62vxS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C781F606A31F
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 18:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvC62vxS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 468991F000DA;
	Wed, 30 Dec 2026 18:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656293;
	bh=bCvOeCaWzrEWXmjorsWmSTK8TC87ipekmfLzMibspwU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DvC62vxSsLtUMoc7XLuc/9r3wocVTOiMlPZJRA6MoFpfOfsaB+0oI/gvtq2Q37Gqq
	 CuqpEloeWGRrPz5bx1yJfTyNfvI8yYq28RN6FAXk9NirZGqsQdYwGYTPA/ZLpKljOD
	 YKYhcXUZecpAz0w4TflZ0m2M3HQ63bwQVbFQg4CQcGNXjuCAhzok4mLnNPOy0PH4rI
	 izzoIPHPGinisk53Q3/7lJGmB2FbUrlX5plwJTZxuLjDjqBDeWiR7sR3GN1yX3Pz5k
	 RQ1Gja3mkXvg+NcmyDZwOVZsNLNGj0C/eSJX6x4H/S0TrxhUsdkVX8pKwThS9Pb6o5
	 GVfmcQOVqkvyA==
Message-ID: <sashiko-outbox-293198@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] PCI: Don't release windows outside the reassigned
 hierarchy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christoph Loy" <loy.christoph@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261230183704.20702-2-loy.christoph@gmail.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com>
 <20261230183704.20702-1-loy.christoph@gmail.com>
 <20261230183704.20702-2-loy.christoph@gmail.com>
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
Date: Wed, 30 Dec 2026 18:44:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: missing Fixes trailer for pci_prepare_next_assign_round()
  bug fix
--

commit ba8d238a64e7a69d7c8e86c8ca3a3c1b186def3f
Author: Christoph Loy <loy.christoph@gmail.com>

> PCI: Don't release windows outside the reassigned hierarchy
>
> pci_prepare_next_assign_round() releases bridge windows so a failed
> resource assignment can be retried with a larger window.  It selected
> the window on fail_res->dev->bus unconditionally.
>
> For pci_assign_unassigned_bridge_resources(), the next round only
> reassigns resources below the bridge being assigned.  If the bridge's
> own window fails to fit in its parent bus, fail_res->dev is the bridge
> itself, so the current code releases the parent bridge's window with
> whole_subtree.  That also disables unrelated sibling subtrees below
> the parent bridge, which the next round never reassigns.
>
> Pass the root bus of the hierarchy that will be reassigned (the bus
> for pci_assign_unassigned_root_bus_resources(), and
> bridge->subordinate for pci_assign_unassigned_bridge_resources()) to
> pci_prepare_next_assign_round() and skip releasing bridge windows on
> buses outside that hierarchy.
>
> This is a prerequisite for assigning the bridge's own windows from
> acpiphp_native_scan_bridge(); without it, a failure to fit a
> non-hotplug bridge's window in its parent could tear down sibling
> subtrees.
>
> Signed-off-by: Christoph Loy <loy.christoph@gmail.com>

[Severity: Low]
This fixes a pre-existing bug in pci_assign_unassigned_bridge_resources()
for existing callers (such as pciehp), introduced when the retry loop was
added.  Should this include:

  Fixes: 32180e402f9f ("PCI: pciehp: second try to get big range for pcie d=
evices")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230183704.2070=
2-1-loy.christoph@gmail.com?part=3D1
