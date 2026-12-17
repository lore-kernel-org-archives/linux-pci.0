Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530378;
	b=Aw0J5tonB8GQyP/aHNm2cnSg1T4yEef4TwwJmr57BNFQaAIx7jpU+sc3bXnB/G0KuXLi
	 bnOKx7zsPKWyfPCqjG7oIQwB9m0XThtzJEPJ6MyVuypLPo77uH4a3JUdl0KCs94baZ8au
	 dXyrD2NyatckGlqHwwDir0IN9KCxEPI+0N//3hcnl8OQjpV3ZondzaKpuIJQi62cfyuJA
	 WRSHKL9CS9fxGVAjudQPp/XK94sthQltGyw4UbDDeQz8SnMkhiEhB9otM4LPrKircrvdE
	 2g0hFigwqNICHjj9uL/Z0o1AiRggPLTr6cMCbopQ3ujXMmGRvuZ3u61Owc39WRVfFRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=78tFVioPr5EBoVa8zVaA5rOoDPa2tEX44LYcZ9bNxcQ=;
	b=2qbWZBoZyvkjeWW3p2zGgpGWv0SooeiPVW3qshgGQTV26a48Jz9rdMoF7bOC9dGyL0dr
	 GgKHNej/R+fcMToIXs3Q95nNUuIr3YzZMRgLugD0xpi5fO+Ex/Hfu1/ICSiOQjT/SzRIY
	 vy1g1atZ0gsjgiwn7EZ0fZTKbP9XtocT23HHXe5Wo9SNJoh/pLP+UHwaZIozw72vpdeE+
	 9lBbReKR5tPmjQpyeLxy9ks4lwH9AV076uRoMIpVL9t+KDhBTdl2X2PQM+hR4QICSrqQU
	 NghJD11GagJfSM+bkui66i3wcvQ66PLrpdh/jw6o8l4R3f3ZDktSDwRnU1NuijW03uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojBj9yao;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E17606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 17:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojBj9yao
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C341B1F000D9;
	Thu, 17 Dec 2026 17:59:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530377;
	bh=78tFVioPr5EBoVa8zVaA5rOoDPa2tEX44LYcZ9bNxcQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ojBj9yaoQGfOW0GKEgvrSo8x3dTDibNA7c32bJjvA9FSmutFfxHr1UHmsMgeCLAwK
	 XRPyC7S+vG7kzAO/6gcwvQJWdSsyT9oqnFoO5/IK7E6SNo+lu61yznzKUnIdjXpY5a
	 iA/Kq6wSRXDu1oT7VaIV9O7o2BQhkmnQRUZ3CHbdyFl6UtsTaGg4ZURBXAZSPi3saL
	 zeqc2y5LxMvkUDl914zUl25dMUQl2V80c1A/UKTTDSU4gg7oTnne/R6VfabLvRzsP1
	 vNdPbLDE3NWAhyXZ7aLYFlrOFKpLS7xYYwDY/DmG6eqrTRZJ4gna3Z8kbNqghXO3Oc
	 DJi726HRa+n3g==
Message-ID: <sashiko-outbox-275847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: Disconnect SR-IOV VFs on virtual buses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261217174338.1012986-1-rathodpriyank@google.com>
References: <20261217174338.1012986-1-rathodpriyank@google.com>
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
Date: Thu, 17 Dec 2026 17:59:37 +0000

> Callers that mark a disconnected subtree via pci_dev_set_disconnected()
> (pciehp_resume_noirq(), pciehp_unconfigure_device(),
> trim_stale_devices(), and pci_pm_bridge_power_up_actions()) walk the
> hierarchy with pci_walk_bus(), which only descends through
> dev->subordinate.  SR-IOV VFs whose bus number differs from their PF's
> reside on bridgeless virtual buses created by virtfn_add_bus(); these
> have a NULL bus->self and are only linked on the parent bus's ->children
> list.
>=20
> As a result, surprise hot-unplug, device replacement across system
> sleep, ACPI stale-device trimming, and failed downstream link resume
> leave virtual-bus VFs in pci_channel_io_normal with active DOE tasks.
> Driver unbind, removal, and concurrent callers then continue issuing
> config accesses and waiting on DOE mailboxes for VFs that are already
> gone.
> [ ... ]
> Fixes: 89ee9f768003 ("PCI: Add device disconnected state")
> Fixes: 8f004f4a34fd ("ACPI / hotplug / PCI: Mark stale PCI devices discon=
nected")
> Fixes: c82458101d54 ("PCI/PM: Mark devices disconnected if upstream PCIe =
link is down on resume")
> Fixes: 9d573d19547b ("PCI: pciehp: Detect device replacement during syste=
m sleep")
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217174338.1012=
986-1-rathodpriyank@google.com?part=3D1
