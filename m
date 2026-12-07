Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645636;
	b=5pKZdtSLxxNHKKjLvCpYH2qkUVcpJAygrnYaWZT5vo6ohC0ZyK2DdYJtIwPZTwEwE6Ev
	 2e6uT6+f0hZuR16vyehAWrA6/DvtYVnHF9TbUiL3P1KuwhrAB1H1+1BTs5La5wUdXVb9h
	 IPr1g8jFNiKuOvUyXKSIpJiUced70EBVs6tI+N0Ade6khiJWus2SUkjXBxdN8I4MZkQ9+
	 uEVez3kbO+4ORWRBbS901LzpqKzCJGWo7zo621FVQ3oi18+BzkZsNOnIB9PfiiItZ7MAH
	 87e0MgeovEaIpUnKZ42urRSNVdRUXeLShe91XlGw0konFIGLUWbvjVIfbI0/Uu9noMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645636;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=M3t/0bKT2JPq4TEucC0xv6QV19AwgpwsDBpsl5QM5IQ=;
	b=QyHP5G0CpcNQtJDml7AOGL0EtbZB37Bakxgvm7IzUMCAHqiayvdHX2Rh6aFDH9u1RIQS
	 ULSDiWM+z1AWqG+sFp2RvmxZTU0cWhWws5e/lpqqIVTxJGBe7qPncKaLgjSr7HWjZMYDD
	 HFpEqyxOQoLKory6E3u5oc90QvveBcKngJS2vWYyH7+UqZHCTtRujNFjpSVxlZL5blNC/
	 Kql6MNRbJkTgbX2Gqj/vH/ENdZjzZNCdj9EcmvdPRqEcUghrU7ELJkpVm1vL2URkjdAzj
	 nCQqAC1rLwV/ZHgeAHPk/tmdq8ec6UlRRdWe20m+XMTJ7MLE310ils/SV6rK4b14Vdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RY7Esa0T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DDC606A31D
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 12:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RY7Esa0T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E88681F00936;
	Mon,  7 Dec 2026 12:13:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796645636;
	bh=M3t/0bKT2JPq4TEucC0xv6QV19AwgpwsDBpsl5QM5IQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RY7Esa0TjkJUFLzD2x0Smnu9DJz5mJL9XkFS7QPtoEe6lP8Tn3f2uG7QFzH86+Ays
	 9f9a/z0w/21hR0rgPSuiP8a3NAcZtBPW3CpZoXRt4RiBrUbvojWBwaVCgrWLpDifDX
	 RhdmMlJXkLDmnaKDJjw9haXaRJ7CkHOD5ZwrjeZ7NlK/Ij5mUEjAIILp54yyKAhXbK
	 rsX2rHRpwU5D1DL9t1L/ck8jK661vAIlFuZ1xY03829waA2AshEdkvkrfLi8u2wybs
	 HkdFD2xHb3WMNc8AzdcbsPlvbzJMOR9GCWuynIr/Fx3MyzJs1P8c/1JDQSjnGaFCYG
	 +g9ctoFq5uhDQ==
Message-ID: <sashiko-outbox-253994@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/8] PCI: Avoid underflow when clipping a resource to
 a region
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Siyuan" <hsyysy@163.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261207115504.1682865-2-hsyysy@163.com>
References: <20261207115504.1682865-1-hsyysy@163.com>
 <20261207115504.1682865-2-hsyysy@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:13:55 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] PCI: Missing Fixes trailer for pci_clip_resource_to_region()
  underflow fix
- [Low] PCI: pci_clip_resource_to_region() uses inverted sentinel
  instead of bool
--

commit 9030b32a65c5d12fdff9d04f3318adb058befd4e
Author: Yang Siyuan <hsyysy@163.com>

> PCI: Avoid underflow when clipping a resource to a region
>
> pci_clip_resource_to_region() represents a resource that does not
> intersect the requested region as [start, start - 1].  If start is zero,
> start - 1 underflows to the maximum resource_size_t, and the caller can
> mistake the resource for a huge valid range.
>
> Use an empty range that cannot underflow and skip it in the caller.
>
> Signed-off-by: Yang Siyuan <hsyysy@163.com>

[Severity: Low]
This fixes the unsigned underflow in pci_clip_resource_to_region()
introduced when the helper was added.  Should this include:

  Fixes: f75b99d5a77d ("PCI: Enforce bus address limits in resource allocat=
ion")

> diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
> index 655ed53436d3e..b489aeca2f02e 100644
> --- a/drivers/pci/bus.c
> +++ b/drivers/pci/bus.c
> @@ -181,10 +181,17 @@ static void pci_clip_resource_to_region(struct pci_=
bus *bus,
>  	if (r.end > region->end)
>  		r.end =3D region->end;
> =20
> -	if (r.end < r.start)
> -		res->end =3D res->start - 1;
> -	else
> +	if (r.end < r.start) {
> +		/*
> +		 * The resource does not intersect the region.  Use an
> +		 * empty range that does not underflow when res->start
> +		 * is zero.
> +		 */
> +		res->start =3D 1;
> +		res->end =3D 0;
> +	} else {
>  		pcibios_bus_to_resource(bus, res, &r);
> +	}
>  }
> =20
>  static int pci_bus_alloc_from_region(struct pci_bus *bus, struct resourc=
e *res,
> @@ -221,6 +228,8 @@ static int pci_bus_alloc_from_region(struct pci_bus *=
bus, struct resource *res,
> =20
>  		avail =3D *r;
>  		pci_clip_resource_to_region(bus, &avail, region);
> +		if (avail.end < avail.start)
> +			continue;

[Severity: Low]
Since pci_clip_resource_to_region() is a static helper with only this
caller, could it return bool instead of writing an inverted {1, 0}
sentinel range?

Returning false when r.end < r.start and true otherwise matches
resource_intersection() in include/linux/ioport.h, avoids an invalid
struct resource, and simplifies the call site to
if (!pci_clip_resource_to_region(bus, &avail, region)).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115504.1682=
865-1-hsyysy@163.com?part=3D1
