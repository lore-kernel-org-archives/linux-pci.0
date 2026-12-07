Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660974;
	b=FdSZcadk3M8eXatjsamRssSnrP1Q39xxGFbLOk7iSz3DlShwVs3H8j4qXWCF2GKuIsJq
	 4OgPPBNAgoiq22NGhn9ZcnS/GXXY1XnI6PuoFTExSwj8P7ABWS6IDg9DRfn0rju69cMLL
	 5OE4h1wgEjNAma9ImG1zOF3MEhWpDp7Ljzqy/zo8Can2Jzul7bZvq/2c/sw3Zd753YH6x
	 7NN0NPp/xCprta9gy3xw9it4gJSo6ynX/1H6W3sfd1ShUla+g0KkiSHOwWf2X/GHy3DKq
	 NMbVqVKmtsQI6PSsjxZIL0XBPf3j605ewQ82Nfg2n2O39HdnulCmwSx3hzKthzDRNZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660974;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FVLclx0Mf4vP2elHX9oOv7zcuRrL839iC5UaXKmdcZg=;
	b=5hIm//csg7SLANACghZ0LX+70L88Wh72TSpYXFUZeTfkpR/KB7+tUsXGxC1izLvS9oZl
	 W+51rccfF4fkaaOqbrF61HNyEUgTYfDLKQDF3jWWK5z3VqsgV6xxd0Rb6xIpmsOGs0+vw
	 9MaduOqZ2JqtjFvd8NY9FvAinKLLlM5fFfT16I/vcmUernzQY+ZDZ7JZ6ZBTWpX/Usvt8
	 FQxSwUSEy++LNgy2azCwebxbH52rSzg7OHja6XApXSNPd3myIEOckl9RNplvGv/zWTCzH
	 tdkpcO4pu1xMKj7BoAnApKcR2CIpookujz5kfTMIefTJW7yDQaewHy+PILqV2iaS5qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XMsvV/jO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A626606A31D
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 16:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMsvV/jO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C888B1F00A10;
	Mon,  7 Dec 2026 16:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660973;
	bh=FVLclx0Mf4vP2elHX9oOv7zcuRrL839iC5UaXKmdcZg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XMsvV/jOIbwGB11EY1U+pezUtQR35vABJorYlWy65VCUfVyp+7YnygqtbxEI5uFr3
	 tDtdxMT4uYHY1RU+caFsgeB1raRKlWjhrdFlmylMrqQbCGQgH1kMtbFEce2YosxUB/
	 aR+FMyhNcVq9lcwhLnkdtSK59WN/Vixx5hWpU8h8Od8Sfz9H2lfOd6OXgJSOrSeo0y
	 i60tiQFf0I7NSr7Dn4XUiALJYjv1inLW/X5Ab6LiS2Aq2PujdCLZGA6NPnUOC14TBs
	 BmV+lIiOk8CLFeYW3QJEiawBZWCrGXbF7IdvO7ltrmRrzhMUqF93Q9a48u3t3+Bzzi
	 AVzJv8kX3U8JA==
Message-ID: <sashiko-outbox-254475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: PCI/MSI: Enforce power of two allocations for MSI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thomas Gleixner" <tglx@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <87wlpljfcw.ffs@fw13>
References: <CAFg7d9becn9_=ZzNwQ7bSBBNid28t_RnofL-Vb1cZVHVHxS9fw@mail.gmail.com>
 <20261013160612.GA1522005@bhelgaas>
 <CAFg7d9a2p2jtGyThS1M=2ZFDX0y5rpSK3H34ZuTz09R5r_ff0A@mail.gmail.com>
 <87h5i3xael.ffs@fw13> <87fqxbwla2.ffs@fw13>
 <CAFg7d9bXZEy78HqxyJ9J103FvRZLQ_jyDWUimDrHfEAQtNWDfw@mail.gmail.com>
 <87qzg2r6vg.ffs@fw13>
 <CAFg7d9bGPzqJ94rAaWMG+ianvWiWyrDRkQyJP9O-TAMwKKqpBw@mail.gmail.com>
 <87jylrnu2x.ffs@fw13> <87wlpljfcw.ffs@fw13>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:29:33 +0000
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
- [High] genirq/msi: slab OOB read and is_managed corruption in
  msi_alloc_desc()
- [Medium] genirq/msi: unguarded irq_default_affinity breaks !CONFIG_SMP
  builds
--

commit fab289efaf5353f15832b53f6dd97af91cbec77e
Author: Thomas Gleixner <tglx@kernel.org>

PCI/MSI: Enforce power of two allocations for MSI

This commit rounds multi-MSI vector allocations up to a power of two in
struct msi_desc, over-allocates the affinity array to match, and frees MSI
vectors in bulk in irq_domain_free_irqs_hierarchy().

> diff --git a/kernel/irq/msi.c b/kernel/irq/msi.c
> index e1d85035dbc83..5d3574f9008ac 100644
> --- a/kernel/irq/msi.c
> +++ b/kernel/irq/msi.c
> @@ -83,12 +83,24 @@ static struct msi_desc *msi_alloc_desc(struct device =
*dev, int nvec,
> =20
>  	desc->dev =3D dev;
>  	desc->nvec_used =3D nvec;
> +
> +	/* PCI Multi-MSI allocations must be power of two aligned */
> +	desc->nvec_alloc =3D roundup_pow_of_two(nvec);
> +
>  	if (affinity) {
> -		desc->affinity =3D kmemdup_array(affinity, nvec, sizeof(*desc->affinit=
y), GFP_KERNEL);
> +		/*
> +		 * Over-allocate and set the affinity of the unused vectors to
> +		 * default. The caller initialized @affinity for @nvec, but
> +		 * interrupt descriptor allocation requires @desc::nvec_alloc size.
> +		 */
> +		desc->affinity =3D kcalloc(desc->nvec_alloc, sizeof(*desc->affinity), =
GFP_KERNEL);
>  		if (!desc->affinity) {
>  			kfree(desc);
>  			return NULL;
>  		}
> +		memcpy(desc->affinity, affinity, desc->nvec_alloc * sizeof(*desc->affi=
nity));

[Severity: High]
Does this memcpy() read past the end of the caller's affinity array when
nvec is not a power of two?

msi_capability_init() allocates affinity for nvec elements via
irq_create_affinity_masks(), so copying desc->nvec_alloc elements causes
a slab out-of-bounds read.

Because the loop below only overwrites .mask, the out-of-bounds bytes
also clobber the zeroed is_managed bitfield on the extra entries, which
alloc_descs() then reads to set managed IRQ flags on unused vectors.
Copying nvec * sizeof(*desc->affinity) bytes would avoid both issues.

> +		for (unsigned int i =3D nvec; i < desc->nvec_alloc; i++)
> +			cpumask_copy(&desc->affinity[i].mask, irq_default_affinity);

[Severity: Medium]
Will referencing irq_default_affinity here break !CONFIG_SMP builds?

irq_default_affinity is only declared and defined under CONFIG_SMP, while
kernel/irq/msi.c is compiled whenever CONFIG_GENERIC_MSI_IRQ is enabled
regardless of SMP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87wlpljfcw.ffs@fw13=
?part=3D1
