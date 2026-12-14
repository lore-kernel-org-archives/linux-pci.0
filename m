Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241947;
	b=ucv+3sbhsvv/8yYQ0juA8t3+sDq8bVuvGJyC2SqNFPCQx3PnrBjGPLlDKxXdA38G15YC
	 Lse7ul6kgO45nSeSMm/mMyannBj+kejEPunq2qqia5Vzn/2LJ7G8+z2W1Px/eyH0ptthu
	 +DiPk5GOEQvPBoRbdHa4WMMFCK9KK9/MQXRvWCyGxxBqJMdQ5/qOgFYv6tvA/2C7PlUSM
	 yaLUEukJcRjuvHd6g5PPvY3YeONlv4GPnB7Ik/0Ohzf2OwZ4rA4tkApZanhVGLYzPyRgs
	 Agq6dGuvDb1McxkSGAKf4WMhErVFgzslCaj5vS1D28eSLcxT0ANz9SwAdCIJl+rF5dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241947;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f1n0mtK+ToSSSe5774/ly6gD0b+cBOJlWih9UBJ7yfw=;
	b=KZETrrfFtX0G0J21YQCwNMHLwfpJ1Qp+g682aSTqg4SCde9EUxdlXW/4mHXkHXULtPK6
	 gSVmKk/3wl5pQRsAay82NNGjqSJEb0nj3hA45jqx9PRKX5b09nIFPlFP7tgdB8JOIzslO
	 qJoSyBWr2XHsbKkzyS/7vjU/N4AWnCg5kIOAZnon7MknM+siuUNEB0oonSvEoWFqDXiwC
	 JQxBDVrWzmcx3+PfroPKXA3AMuKaZp7PV0VGK/GeBLXOHNmnOYDtIMwwKKQoEaFN6R4OC
	 Yrw1t1qpq6jsBnJ1XccRzYHsZyhv3e0JyVm0Rz2juqvlDpHqGgiSBhvjtAt4ZKjjMkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iu929QDl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F08606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 09:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iu929QDl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 155541F00936;
	Mon, 14 Dec 2026 09:52:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241947;
	bh=f1n0mtK+ToSSSe5774/ly6gD0b+cBOJlWih9UBJ7yfw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Iu929QDl1mi3+DItdTojXKyRysbVRdprv+oXfIF6N34+UOhpnk/DXWlPLNgs+BxiR
	 1FJxlhK0dxGJEuqvdbSqLomwr7EqQoIUPymfXta1bb5rr5AdtwJUV+tHBo6OGgiqUo
	 7LXaYYoGuU3ZOgp9zJir20+45atjr51nOkjBmOrzZgPsVoBNQpeKZ2rzt5TZut2jof
	 ruIcMwF2aVSlw9dcdspzNiKBLWivirkFd9Qfx7N+7ul2dPk8lyZQzxXZGuQ8/P4kZJ
	 NNzmwgGw9KhCqxMRYl5Y8+UY3TUL6WrOjQnjg7Gyswe3VCR+HOCGC0dsIM3F0QH4PT
	 E/GNYOC8pPLcA==
Message-ID: <sashiko-outbox-268227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: Runtime-resume the bridge while rescanning a bus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>, linux-pci@vger.kernel.org
In-Reply-To: <20261214093541.2800-1-kaloz@kernel.org>
References: <20261214093541.2800-1-kaloz@kernel.org>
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
Date: Mon, 14 Dec 2026 09:52:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pci: pci_rescan_bus() ignores pm_runtime_get_sync() failure
  before scanning
--

commit 26f8cd5b2142d7c8f23bb8bf89bacad5b983ee49
Author: Imre Kaloz <kaloz@kernel.org>

PCI: Runtime-resume the bridge while rescanning a bus

This commit takes a runtime PM reference on bus->bridge across
pci_scan_child_bus(), pci_assign_unassigned_bus_resources(), and
pci_bus_add_devices() in pci_rescan_bus().

> diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
> index d46c356871b27..589a4cfec83e2 100644
> --- a/drivers/pci/probe.c
> +++ b/drivers/pci/probe.c
> @@ -3518,9 +3518,18 @@ unsigned int pci_rescan_bus(struct pci_bus *bus)
>  {
>  	unsigned int max;
> =20
> +	/*
> +	 * New devices are added active, which needs an active parent, but
> +	 * the bridge may have runtime-suspended once its last child was
> +	 * removed.  bus->bridge is NULL on an SR-IOV virtual bus.
> +	 */
> +	if (bus->bridge)
> +		pm_runtime_get_sync(bus->bridge);
>  	max =3D pci_scan_child_bus(bus);
>  	pci_assign_unassigned_bus_resources(bus);
>  	pci_bus_add_devices(bus);
> +	if (bus->bridge)
> +		pm_runtime_put(bus->bridge);
> =20
>  	return max;
>  }

[Severity: Medium]
Should pci_rescan_bus() check whether resuming bus->bridge succeeded before
scanning the bus?

If resuming bus->bridge or its parent controller fails (for example, a power
domain callback returns an error), bus->bridge stays suspended.  Continuing
then issues config-space reads through a suspended bridge or unpowered
controller and still hits the inactive-parent failure in pci_pm_init().

Because pm_runtime_get_sync() returns -EACCES when runtime PM is disabled on
bus->bridge, pm_runtime_get_active(bus->bridge, RPM_TRANSPARENT) or
PM_RUNTIME_ACQUIRE() can distinguish disabled runtime PM from resume errors,
drop the usage count on failure, and return bus->busn_res.start.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093541.2800=
-1-kaloz@kernel.org?part=3D1
