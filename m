Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679271;
	b=DbA9QUp0hW0H6MxCF/FRp4eLBilJuOiVvtf7IbI4m04vgSauwxLbSVv8y2FWuJX3FV3N
	 +7WWgCUQhfh5DX/ozl2s0UmSjMUiAKFP9JBMNuKinhMqJ0mSCQ6jRos2iXSRlvpDxvxho
	 /heu2juxMkwSCqZauFNf9qi0pQNaaQ/N01z3jRh8OkWE45QBWRvHyjupZvHizGXeek3R2
	 Lf1r1Hht1nvtCvEZi4yKnStzz5dOD0sgjs8+YRFGYUqSCZhOKk0hMBZRq5XbkrLk2IuBD
	 6AdhAMMR2kYAelVPXHxosX9DqftDeIz2U7sBZoPUr4OW9tXL8aUlxX41HO0/orK42Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679271;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=B8UR35KHxfLrGp/O0k6J9RysKElizxbTgk1chCEwt2M=;
	b=E1w9O7Uvy1Tl2wJniy2DvOUxUJtDIjHWhr4/hsrmlheOwAHCNh5VkGqKdIOqSceOWLGO
	 H7qTfyeORyhV/cYrShHXMxfR3uLE5oRwyfju3UWsR7RycGz1CATHId6dV1C0fDkoTwE7U
	 HTbN+3Eo3a2VfEqF9hZN7+cYfzwNtr984zuDqVjNz5O89SNJPmeY5KJWLoVxk1bS+wLGL
	 kogkJAlf8GKUTsapyqpJ3vGATHFmg0iw8o2iq95cvqOp2yAjRX7JehPKc0feEVCghohbx
	 oQby3Z4wtm3O96djwP4x1b7wqQ+lsGh757Ghd4TEhtAJ7IQXnPor4X6PKdF0szOna9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKAYMLif;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746C3606A31C
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 21:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKAYMLif
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E35C1F00936;
	Mon,  7 Dec 2026 21:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679271;
	bh=B8UR35KHxfLrGp/O0k6J9RysKElizxbTgk1chCEwt2M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LKAYMLif9+iwFiAv2M4+5ozlY38ag94XViTGJsni2zCg+omieHPY3QD8ua744HDmy
	 LO8tb8dKftH5So/StpB0TcN9LFqNS0Gc+7sQl9ofMFQb72FYISfIE/OxcaTnZ0xBgr
	 SFHm/XFrWWMT+yU7VR9XXbeJ4lLNHhduXWVfs/fWpI0jaxrOdJiK4siw1JMPgEwcMS
	 ATPd/hRjXGCxUnHjbpJEbzuVNjAAq7f3EUCJw3VP/FMxAeSjMCiwwipXJ4zsk45s3a
	 1YtVh84BQuvgihfV2p+og1h1ip7xu9S/llPjg7sbLv1kJN2qxJ5sDg21yFHMCoMke6
	 JlB10Con9htJg==
Message-ID: <sashiko-outbox-255176@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] PCI/MSI: Enforce power of two allocations for MSI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thomas Gleixner" <tglx@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <87ik14kdrf.ffs@fw13>
References: <CAFg7d9becn9_=ZzNwQ7bSBBNid28t_RnofL-Vb1cZVHVHxS9fw@mail.gmail.com>
 <20261013160612.GA1522005@bhelgaas>
 <CAFg7d9a2p2jtGyThS1M=2ZFDX0y5rpSK3H34ZuTz09R5r_ff0A@mail.gmail.com>
 <87h5i3xael.ffs@fw13> <87fqxbwla2.ffs@fw13>
 <CAFg7d9bXZEy78HqxyJ9J103FvRZLQ_jyDWUimDrHfEAQtNWDfw@mail.gmail.com>
 <87qzg2r6vg.ffs@fw13>
 <CAFg7d9bGPzqJ94rAaWMG+ianvWiWyrDRkQyJP9O-TAMwKKqpBw@mail.gmail.com>
 <87jylrnu2x.ffs@fw13> <87wlpljfcw.ffs@fw13> <87o6awkdw7.ffs@fw13>
 <87ik14kdrf.ffs@fw13>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:34:23 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: hv: hv_compose_msi_msg() uses nvec_used instead of
  nvec_alloc
--

commit 33b2d4ab3b94150d3ac8ca929770810bb99f34e0
Author: Thomas Gleixner <tglx@kernel.org>

PCI/MSI: Enforce power of two allocations for MSI

This commit rounds multi-MSI vector allocations up to a power of two in
struct msi_desc, extends affinity arrays to match, and frees MSI domain
interrupts in bulk.

> diff --git a/kernel/irq/msi.c b/kernel/irq/msi.c
> index e1d85035dbc83..42fbad3a74fea 100644
> --- a/kernel/irq/msi.c
> +++ b/kernel/irq/msi.c

[ ... ]

> @@ -1334,20 +1357,25 @@ static int __msi_domain_alloc_irqs(struct device =
*dev, struct irq_domain *domain
> =20
>  		ops->set_desc(&arg, desc);
> =20
> -		virq =3D __irq_domain_alloc_irqs(domain, -1, desc->nvec_used,
> +		virq =3D __irq_domain_alloc_irqs(domain, -1, desc->nvec_alloc,
>  					       dev_to_node(dev), &arg, false,
>  					       desc->affinity);
>  		if (virq < 0)
>  			return msi_handle_pci_fail(domain, desc, allocated);
> =20
> -		for (i =3D 0; i < desc->nvec_used; i++) {
> +		for (i =3D 0; i < desc->nvec_alloc; i++) {
>  			irq_set_msi_desc_off(virq, i, desc);
>  			irq_debugfs_copy_devname(virq + i, dev);
>  			ret =3D msi_init_virq(domain, virq + i, vflags);
>  			if (ret)
>  				return ret;
>  		}

[Severity: Medium]
Should hv_compose_msi_msg() in drivers/pci/controller/pci-hyperv.c also be
updated to use msi_desc->nvec_alloc instead of msi_desc->nvec_used?

When a Hyper-V vPCI device requests a non-power-of-two multi-MSI count (for
example 3 vectors), __msi_domain_alloc_irqs() now allocates and activates
desc->nvec_alloc (4) vectors while PCI_MSI_FLAGS_QSIZE enables 4 vectors on
the device.

hv_compose_msi_msg() still passes vector_count =3D msi_desc->nvec_used to t=
he
Hyper-V host, and for each subsequent vector (including over-allocated ones)
computes int_desc->data past the requested host entries.

If the Hyper-V host rejects the non-power-of-two vector_count,
hv_compose_msi_msg() fails and returns a zero MSI message.  If the host
accepts it, over-allocated vectors point past the host allocation instead of
targeting the extra guest vectors on spurious interrupts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87ik14kdrf.ffs@fw13=
?part=3D1
