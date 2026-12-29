Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513637;
	b=ZaiwhR/2IqDuKHPzeAJ11wOmobUldWFfkxw3HAcIL9mmOESI4IW6uivRg2mMjvN8VDt1
	 ltpbQG6liggoA6UOMWL7Q7YGC58sPMyS94GSkEWwme46otqFcP9DQZwmjBbJsLhMp8pgD
	 9K0KuwVCkM3G0CsxoxwIrsJSAQL9IqNy6096Ss5eq5Zf4k0w/a4XUlDn9zu5NCs5xDqmm
	 odsAn8UrDVQpJKqRNvNXG+DrxV8YNdyg76iQznTkYFXA16EltX76Q0lRrg11LJH26k1l5
	 w4EAZW05UhRZC6q/uowsoghTIjhZqLhruSAbTRb4k7nGxexHpcRBYdhr19WG0oEZX9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513637;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=jug40rm7qeHrZmTZRsRSj84W7hSTmy3nWKg0/iU78gM=;
	b=AKVNhJxzYYhTZaXPj/WL1cLZEJRBI+uOT/Dgk1UnH/BdgykcVFloGmMkajujsswAasZ/
	 3h8VOUPgASahzhlTnT/e2Iq/p5Lb2D6NR8D5I8UnmrZ4iggGMpJO4RSfpVmDLL1PkZ6ak
	 oaXOAft2oWoaB/HgrHTglEIXh9M61jZeqLySh0N7U02RKn0COfosQWJfDZW0wu2JILldR
	 EPtmXvrXOtEpqT+eGDLGHp2xIP1QXN7Mj3JGATtL/22Wrj336DqgWJQFDqgFfqeZ8iEXY
	 E5YUZlsa6+xHsF0SDrbfcidgeTrijkh3KD7CGHimPUoNtYMlz7gLsAYbGlQqNbHv2lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vgpu.io;
	spf=pass smtp.mailfrom=vgpu.io;
	arc=none smtp.remote-ip=185.70.43.18
Received: from mail-4318.protonmail.ch (mail-4318.protonmail.ch [185.70.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA3D606A31F
	for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 03:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CA3D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=vgpu.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vgpu.io
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vgpu.io;
	s=protonmail2; t=1798513627; x=1798772827;
	bh=jug40rm7qeHrZmTZRsRSj84W7hSTmy3nWKg0/iU78gM=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ILfrde5Prj7aSNvQi2wAIM2vDqUHeMWreqStYhsriEHgCcajEMEKpaY1q+2+NRhrs
	 HUW6P4Q8XHQ53MMn3nHZYMBR+M5AwDO+uovuPclpH1DERxp8551zJjPqTUNkKvcT2t
	 Qzkh5pzNrzBJ3GuaOdC4OBbLvTi1ETAeydBaJ6kOAJ7/T/MkFg7MBWyzJ+B1CJUx3G
	 L2o/EEx/SQRRf6fAV5tk6l6wgEdpniuuhJ2VbfpGnzFJIpIogV/EV5DYSQvE4zyuMp
	 lY3qmkJJxQwrEpij5jEACT0/X+tAmnSb+9S2hu20VdKuhTPelijCDQ3XW/0WaGF8sD
	 80NXCvXiKO1Qg==
Date: Tue, 29 Dec 2026 03:07:00 +0000
To: Danilo Krummrich <dakr@kernel.org>
From: Arthur Rasmusson <arthur@vgpu.io>
Cc: Alexandre Courbot <acourbot@nvidia.com>, =?utf-8?Q?Silas_M=C3=BCller?= <github@silasmueller.de>, "alex@shazbot.org" <alex@shazbot.org>, "jgg@nvidia.com" <jgg@nvidia.com>, "kevin.tian@intel.com" <kevin.tian@intel.com>, "kwankhede@nvidia.com" <kwankhede@nvidia.com>, "airlied@redhat.com" <airlied@redhat.com>, "simona.vetter@ffwll.ch" <simona.vetter@ffwll.ch>, "aliceryhl@google.com" <aliceryhl@google.com>, "lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>, "bhelgaas@google.com" <bhelgaas@google.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "nova-gpu@lists.linux.dev" <nova-gpu@lists.linux.dev>, "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, "nouveau@lists.freedesktop.org" <nouveau@lists.freedesktop.org>, "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "zhiw@nvidia.com" <zhiw@nvidia.com>
Subject: Re: [RFC] vfio/vgsp: mediated vGPU driver for GSP-capable NVIDIA GPUs
Message-ID: <dKydYbLWQa9tn2WZc2TXi_gDkSnxfrlHKdQqKCCNnfta7dMhT2cgrrTormsBTOjL839X2RXKCzALnyGj4OMGgb-b3wHHxTPLoSEXVWtzEsg=@vgpu.io>
In-Reply-To: <DNVV8HI4CQ1P.1W0P51QHXOF91@kernel.org>
References: <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io> <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org> <wREQpYucUfOqJ8m_J8-lQrhQFNlpXLgtfJal3ORcqH3x_MnPOK4bGVO5RcOq57emhOhLjns5E16SsfDOOcx1b-6jaIQoQOEiKLcz2nW1-qA=@vgpu.io> <1725902202.211188.1798014227305@webmail.strato.de> <dJvMI4I5o5J2-6pnZQMOriQjOIDf7YnXqItGHJVC9rqrQ4UFUq6xu58W_-fWZItSWdRtI3R0F3ajAFnrXJOMM1Fj6iIanCX0ktjK7xIGpfM=@vgpu.io> <DNSK6003BFIG.FBZX2NJH6V8L@nvidia.com> <FF7qWc06EUKtNuXR4Zg5oDfwS4JpH2HAEkxBUZKeaDXawI-32JyjfK9BGzysZ_B8UDV0SwnhY71FiQqRIdDwRxo_lJrwgf9zNmIRlb24ORs=@vgpu.io> <DNVV8HI4CQ1P.1W0P51QHXOF91@kernel.org>
Feedback-ID: 83849675:user:proton
X-Pm-Message-ID: 5ee1742c5a75541ce19a8b68d2f7bdd055a83a51
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------016ee76840bededd252f7796bbf7db3c1514b2c3373d0b145c81a7a0035f31a5"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------016ee76840bededd252f7796bbf7db3c1514b2c3373d0b145c81a7a0035f31a5
Content-Type: multipart/mixed;boundary=---------------------5f4d8aceb32aa62625a5ab19456f4d73

-----------------------5f4d8aceb32aa62625a5ab19456f4d73
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

Danilo, no desire to cause friction. I have spent an enormous amount of
time and energy working on this project which has spanned more than half
a decade. I would be happy to contribute in whatever way is aligned to the
present goals of the Nova project, in parts that are presently planned.

Arthur



On Sun, Dec 27, 2026 at 5:24 PM, Danilo Krummrich <dakr@kernel.org> wrote:

> On Thu Dec 24, 2026 at 7:09 AM CET, Arthur Rasmusson wrote:
> > Kernel governance calls for judging architecture on technical merit an=
d
> > community benefit (Documentation/process/code-of-conduct.rst,
> > Documentation/process/3.Early-stage.rst), not vendor SKU boundaries. A
> > blanket refusal from an employee of the vendor enforcing that restrict=
ion
> > warrants open technical review by the broader DRM, VFIO, and Nova
> > maintainership.
> =


> I do not plan to engage with this any further. For the reasons below, I =
don't
> think this is a good use of time.
> =


> However, since this is going in a questionable direction, I want to say =
a few
> words from a broader kernel maintainer perspective that also goes beyond=
 the
> Nova project.
> =


> There seems to be an expectation that maintainers, reviewers, contributo=
rs and
> the broader community (have to) engage with, technically evaluate or eve=
n
> eventually accept proposals or code.
> =


> Maintainers have to consider many aspects beyond pure technical evaluati=
on. For
> instance, it is important to consider whether a contribution fits the st=
atus of
> a project, and whether the maintainers and core contributors find a cont=
ribution
> valuable enough, have the capacity to guide it, and are willing to take
> responsibility for its integration and long-term maintenance.
> =


> Especially when a contribution reaches a certain size and complexity, tr=
ust
> becomes increasingly important, as maintainers might not even have the c=
apacity
> to maintain the proposed code themselves.
> =


> The obligation to convince maintainers, contributors and the community t=
hat
> something is worth spending their time on is on the contributor.
> =


> It is their responsibility to prove that they can produce something that=
 is
> considered valuable for the project and that they are capable and willin=
g to do
> the necessary work to earn the trust of the maintainers and the communit=
y.
> =


> In this case, we are talking about a proposal to consider inclusion of a=
 project
> which is neither aligned with the Nova project nor _anywhere close_ to t=
he
> standards the kernel and the Nova project expect. It is presented in wha=
t reads
> like an LLM-generated mail from an author who, AFAICT, has not previousl=
y
> participated in the kernel community.
> =


> Considering the above, none of this is convincing in any way. And immedi=
ately
> following up by questioning the integrity of maintainers and contributor=
s - who
> have spent many years growing and improving the driver, the ecosystem an=
d the
> kernel in general - after receiving pushback is a good way to burn trust=
 for
> good.
> =


> One of the reasons I asked Alexandre to step up as co-maintainer back th=
en was
> that I trust him to help steer the project towards becoming a gold-stand=
ard
> upstream driver, with the upstream community's interests in mind. His NA=
K is
> entirely consistent with those goals.
> =


> Thanks,
> Danilo
-----------------------5f4d8aceb32aa62625a5ab19456f4d73--

--------016ee76840bededd252f7796bbf7db3c1514b2c3373d0b145c81a7a0035f31a5
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmszI8UJEJZwgIvQZNQcRRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmcBz5mA6wNuUEx8OO//gbDG0WT6f0u0Nv31iIC/
y/VOuhYhBJ78HALm50On/E8sR5ZwgIvQZNQcAAC3kwEA65AnCg87LWUbCxdu
C1nqCJAfHBS7aFbqA5TH049h/WgBAIAzq4tIduGM88IGTOx9uySVErHn6cmf
FkZD7fy3rccF
=zazg
-----END PGP SIGNATURE-----


--------016ee76840bededd252f7796bbf7db3c1514b2c3373d0b145c81a7a0035f31a5--

