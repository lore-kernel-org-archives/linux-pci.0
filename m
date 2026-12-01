Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796121823;
	b=URm3bevMupX68VxdVgrVqPOs15aXmV3o3Uud3bfK2eX6PewMSRe5QCycKZoL47qJB2tj
	 Z+LbGtwU7f9SGZpmqsSoeeSdyH2gawSquA6k6zaNdobH71lffeZuEAHbfsWVvhQh5qGeu
	 tLwah9NQCVzlto5b+Gsd/s9Y/vC5Toqj7jG4u3653oZHGfDSng7CrKSxvAzN2+4fN8q8p
	 CMHVYnxS9MlmB5MUouudyF1Qm1N/rDHJ4nxhaHF32vpJuIQHYFez9AMNiOXm4DslbQ+BA
	 bv2FD2CkxTYCAhY0nGifBfP2NtXbi4t2rFYBBK/yURNttgK9foPpsq6oxFsmv9c48uA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rAkvEZjvCtq5uxQHBuyfKB9giagLv8QDBYx/3sM4LmM=;
	b=P+YE8kH8HOSbQTesM7ZDNfuknY0H1r5+SIMgkxhSH6GEDZdj6/IfEel+3VxZMdUPW6LD
	 weYhBsljGrznZxaNm/0EmIYvYTi1uea0aL7QZBx+Ac9pLQcnOAlCgQE+i9RDqDTj7C8Jl
	 Z1HKDo9fd5Zx+hhBKlY57lkd92yuUpJCOFea4XZuDidnwuMa/Vdt//ueVlgqnw2MLGQkF
	 IptG3Mapao1DZ/Pj9bGQ/DbaYipIZCsD/htovUJ+fm+p3qGwg+hYXGkmf2lWBvByB4W+v
	 vCoIDcEug+pkwov4f0MqE1/URqdBQld3wd5djq7fI/YZ9dP2QXrl5fsZ85msT1TvOpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nearthlab.com;
	spf=pass smtp.mailfrom=nearthlab.com;
	dkim=pass header.d=nearthlab.com header.i=@nearthlab.com header.a=rsa-sha256 header.s=google header.b=SSApTwMY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCA0606A31A
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 10:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CCA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nearthlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nearthlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=nearthlab.com header.i=@nearthlab.com header.a=rsa-sha256 header.s=google header.b=SSApTwMY
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cde84cb8803so3424174a12.1
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 02:43:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796121822; cv=none;
        d=google.com; s=arc-20260327;
        b=Q7Yy7u2/6vlB78n0sgCf0Dl0mjDgDWwTnd+oaBsbo2SldYcgmqFo27j/PwNnORY9wa
         axuNQAnYc2U3xYWiHi52UBp5+1PWNQgtcLL9PD54km3rzcXM3L0DbvhFq4SbotVZYD+W
         /hcyVb2URmj55SNXjT1ADxcN96QBawbhCFOe590yUV1KhJ8/8u785gZy9vDxsMJQ3MTF
         mHu1nIkj9L7vID2N3gMvW1KtqnCKBusaYqX8DY5HOwjigmZ/OLtr8ia3oMLtKMkmv8W9
         0ucR+Rki0hc+xCmtaqjK5qcCRDqELHO67U/9v5r6h/nVuk6j6/AA+IEj/wnqnp2q7QeU
         EjqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rAkvEZjvCtq5uxQHBuyfKB9giagLv8QDBYx/3sM4LmM=;
        fh=j/KDF7lXKynjyoBvi/bi85xcWNmlXduygibVtfPF95w=;
        b=rJtlhHGCYo1JUzOeykwMSb/ytbGSvsV620+vxvR1I9kHKXLvvSJPzOqntXMxiKG7C4
         wcLXo0eNkxAuPPI6OBnR3f2E6iDjP/hmOg0hbjckrRhsWPc/pqa3Ua7llqr1rNEoh7Zs
         wEfpwCUIaorOEGxJB06fhruc/8HD6/pQbOSrxnLYoWy2hIQAufBBhSkH/dOGUUtAX51p
         tngHKsyE2IjamODzhD9uMJn198ne1KLjFSBBustODZDdML8MoR/6AEKtWuAW8JFK0xPi
         5lDqDLn2cwQzX2oyVwhCnJUyGzcddtP+2U5YzbteAp9JCmV/bh4KArSlB3AABONKuMxk
         vGAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nearthlab.com; s=google; t=1796121822; x=1796726622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rAkvEZjvCtq5uxQHBuyfKB9giagLv8QDBYx/3sM4LmM=;
        b=SSApTwMYuFRFOHrirCe9SQckoP0bVDK6SP56lqaf2jJ9DKliddQhsiEJAqyCW+uSCV
         7xAOVkmEUWmjvkzA01t1RWh/afiWne7lktRmCA1hfmjDPA3R9rdkwnLD6NU5/BBz0F86
         qJTW6BtVg5WxBnFi5RmM8Us+0Mokkm59M/ZHU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121822; x=1796726622;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rAkvEZjvCtq5uxQHBuyfKB9giagLv8QDBYx/3sM4LmM=;
        b=JLq73nLBsrUqIKsN2Tgsnrul42f5S170uuqlAOuRYMtYjssOljCbX/kup5FG4iXb0x
         qN3AQgldQg9LRV4REyoXZwyzaUALMAi5aHZbC0HeduUTaAQzEO6L1TSsFcr0FQoeHeEl
         oWyBHg4DVGGnHaQpOgW2RhoGz9XoUOvq18rrzccKhGR0ThC2ngJAPrBzCHNs2kvhK3Zf
         +QtELaokElP+aqz/JJX6qYxWYQz2DQ6L54cXP4KlBPbMxtZC3HyUAhKyswlAMGA7i9Td
         G+URrhFyuOBXKjQu7nnOT97kzZCzkyrRVFtogAUejvGQ/p+7Lz/bzxEKUVmFvg2j+m40
         5fSA==
X-Forwarded-Encrypted: i=1; AL+hErER2HG/HZ2jzFs7XJ/xhm8ppQzVNyGkZbJpOrhS68h0A830g4+xzSotilCE+FSzUj/1HM7Dn7QcD24=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nVImL4UORoeRKzuGSdIbVgpQ46EUKjZk6Yve74KJkDAEeBsJ2
	pLydOCTX1O8elkH2mywvOvk2bT3rF1i8fVxhpWQAWHSgQY5Htqnr/lwiNEDhLsEp8QrKWw8QR01
	mshAQesP99AX8BbQi+H8BiRr6aEJlga1bjDthAMAeWQ==
X-Gm-Gg: AZFdTZchtexue2B5qQMYmK0gsdoK+lK4z5c3wX3WJbbQghCsGAMS2rYrSZt8+z/mL/c
	SDqQpuPEfTZZzsFwStiwJLnDXdDQ/8G/5qnDrIWtcp8jwkTfxWs6n7uW5D+LPnmek12YxjgxgxK
	SVH6mJbWt4Fo4oDLDj8RknfdVXb7k6j/tKSnxnlsiqg0uZLyRUxGlfVIu2+MFCxdGeqLkkjWuiA
	dXKCNwiQu+9jFC18UUjdRL2VIS4wTjon6VOehJnacKKzaJDKAu4cpsCkHMKJufcQcVx3IlfdSW1
	Idqo3+BLllZXrykZkeXFFi9eaQtsrXJANQBewpM9Go33g+iSIHDbDcR5CXvcxJYh3S3tXgUjpwN
	gEwJajY/5sHDCsiM63szsYZP0shErtO7Ojktl+A==
X-Received: by 2002:a17:90b:5904:b0:3b5:aa21:c5d2 with SMTP id
 98e67ed59e1d1-3b5aa21c63dmr221479a91.54.1796121822330; Tue, 01 Dec 2026
 02:43:42 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAFg7d9becn9_=ZzNwQ7bSBBNid28t_RnofL-Vb1cZVHVHxS9fw@mail.gmail.com>
 <20261013160612.GA1522005@bhelgaas> <CAFg7d9a2p2jtGyThS1M=2ZFDX0y5rpSK3H34ZuTz09R5r_ff0A@mail.gmail.com>
 <87h5i3xael.ffs@fw13> <87fqxbwla2.ffs@fw13> <CAFg7d9bXZEy78HqxyJ9J103FvRZLQ_jyDWUimDrHfEAQtNWDfw@mail.gmail.com>
 <87qzg2r6vg.ffs@fw13>
In-Reply-To: <87qzg2r6vg.ffs@fw13>
From: =?UTF-8?B?SGFuIC8g7ZWc7IOB7JqwU2FuZ3dvbw==?= <sangwoo.han@nearthlab.com>
Date: Tue, 1 Dec 2026 19:43:31 +0900
X-Gm-Features: Aa3M54rz4T--aH-FZDu1lW0m5cwn3Q4EhTMxhl_OfnIuZpZKIu_OryPZzuYDMcs
Message-ID: <CAFg7d9bGPzqJ94rAaWMG+ianvWiWyrDRkQyJP9O-TAMwKKqpBw@mail.gmail.com>
Subject: Re: [PATCH] PCI: brcmstb: Reserve only the MSI vectors that are
 handed out
To: Thomas Gleixner <tglx@kernel.org>
Cc: Bjorn Helgaas <helgaas@kernel.org>, jim2101024@gmail.com, florian.fainelli@broadcom.com, 
	lpieralisi@kernel.org, kwilczynski@kernel.org, mani@kernel.org, 
	bhelgaas@google.com, bcm-kernel-feedback-list@broadcom.com, robh@kernel.org, 
	linux-pci@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Inochi Amaoto <inochiama@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30 2026, Thomas Gleixner wrote:
> Gentle ping. November is almost over. :)

Hi Thomas,

Sorry for the delay. Some time freed up, so I looked into it a bit more.

The KASAN slab-out-of-bounds read still triggers with the Nov 8 patch.
The Nov 8 patch does not touch msi_alloc_desc(). That function still
copies only nvec entries into desc->affinity (mainline
kernel/irq/msi.c:87):

  desc->affinity =3D kmemdup_array(affinity, nvec,
sizeof(*desc->affinity), GFP_KERNEL);

With the Nov 8 patch applied, __msi_domain_alloc_irqs() computes
nvec_aligned and passes it to __irq_domain_alloc_irqs() together with
desc->affinity:

  unsigned int nvec_aligned =3D roundup_pow_of_two(desc->nvec_used);
  virq =3D __irq_domain_alloc_irqs(domain, -1, nvec_aligned,

The affinity array built by irq_create_affinity_masks() now has
roundup_pow_of_two(nvec) entries, but desc->affinity holds only nvec
entries, and the allocation reads nvec_aligned entries from that copy.

A fix against mainline msi_alloc_desc() (the Nov 8 patch does not touch
this function, so it applies on top):

--- a/kernel/irq/msi.c
+++ b/kernel/irq/msi.c
@@ -66,10 +66,7 @@ static int msi_domain_prepare_irqs(struc
  * msi_alloc_desc - Allocate an initialized msi_desc
  * @dev: Pointer to the device for which this is allocated
  * @nvec: The number of vectors used in this entry
- * @affinity: Optional pointer to an affinity mask array size of @nvec
- *
- * If @affinity is not %NULL then an affinity array[@nvec] is allocated
- * and the affinity masks and flags from @affinity are copied.
+ * @affinity: Optional pointer to an affinity mask array
  *
  * Return: pointer to allocated &msi_desc on success or %NULL on failure
  */
@@ -84,7 +81,8 @@ static struct msi_desc *msi_alloc_desc(s
  desc->dev =3D dev;
  desc->nvec_used =3D nvec;
  if (affinity) {
- desc->affinity =3D kmemdup_array(affinity, nvec,
sizeof(*desc->affinity), GFP_KERNEL);
+ desc->affinity =3D kmemdup_array(affinity, roundup_pow_of_two(nvec),
+       sizeof(*desc->affinity), GFP_KERNEL);
  if (!desc->affinity) {
  kfree(desc);
  return NULL;

This makes desc->affinity hold roundup_pow_of_two(nvec) entries,
matching what irq_create_affinity_masks() allocates for PCI/MSI with
the Nov 8 patch. It reads roundup_pow_of_two(nvec) entries from the
caller's array, so it relies on the caller passing an array of that
size - which the Nov 8 patch does for PCI/MSI.

I also looked for places where rounding Multi-MSI allocations up could
cause a regression.

With the Nov 8 patch, the MSI core asks the parent domain for the
rounded-up count rather than the requested count. GICv2m reserves
exactly the count it is asked for, so a Multi-MSI device whose vector
count is not a power of two occupies more SPIs than before - 8 instead
of 5 for a device that requests 5. I don't know whether this will turn
into a real issue.

The patch also runs the per-interrupt setup loop over the rounded-up
count, so the interrupts the rounding adds - the ones the driver did not
request - are activated at allocation time alongside the requested ones.
For a device that requests 5 vectors, 8 interrupts are activated instead
of 5. I don't know whether this can become an issue with any real
hardware combination.

Another way to pad the affinity array: instead of adding a totvecs
argument to irq_create_affinity_masks() and updating all its callers,
let msi_alloc_desc() handle the padding itself - allocate
roundup_pow_of_two(nvec) entries, copy the nvec entries from the
caller, and fill the remainder with the default affinity.
irq_create_affinity_masks() keeps its current signature, and
drivers/base/platform.c, drivers/pci/msi/api.c, drivers/pci/msi/msi.c,
include/linux/interrupt.h and kernel/irq/affinity.c stay as in
mainline.

This does not change the two side effects described above.

Sketch against mainline kernel/irq/msi.c, intended on top of the Nov 8
patch with its totvecs changes dropped:

--- a/kernel/irq/msi.c
+++ b/kernel/irq/msi.c
@@ -68,9 +68,6 @@ static int msi_domain_prepare_irqs(struc
  * @nvec: The number of vectors used in this entry
  * @affinity: Optional pointer to an affinity mask array size of @nvec
  *
- * If @affinity is not %NULL then an affinity array[@nvec] is allocated
- * and the affinity masks and flags from @affinity are copied.
- *
  * Return: pointer to allocated &msi_desc on success or %NULL on failure
  */
 static struct msi_desc *msi_alloc_desc(struct device *dev, int nvec,
@@ -84,11 +81,21 @@ static struct msi_desc *msi_alloc_desc(s
  desc->dev =3D dev;
  desc->nvec_used =3D nvec;
  if (affinity) {
- desc->affinity =3D kmemdup_array(affinity, nvec,
sizeof(*desc->affinity), GFP_KERNEL);
+ unsigned int i, nvec_alloc =3D roundup_pow_of_two(nvec);
+
+ desc->affinity =3D kcalloc(nvec_alloc, sizeof(*desc->affinity), GFP_KERNE=
L);
  if (!desc->affinity) {
  kfree(desc);
  return NULL;
  }
+ memcpy(desc->affinity, affinity, nvec * sizeof(*desc->affinity));
+ for (i =3D nvec; i < nvec_alloc; i++) {
+#ifdef CONFIG_SMP
+ cpumask_copy(&desc->affinity[i].mask, irq_default_affinity);
+#else
+ cpumask_copy(&desc->affinity[i].mask, cpu_possible_mask);
+#endif
+ }
  }
  return desc;
 }

The #ifdef CONFIG_SMP block in the fill loop above would be better
replaced with a helper or the like.

Thanks,
Sangwoo

2026=EB=85=84 11=EC=9B=94 30=EC=9D=BC (=EC=9B=94) =EC=98=A4=ED=9B=84 6:44, =
Thomas Gleixner <tglx@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Tue, Nov 17 2026 at 11:39, Han wrote:
> > Hi Thomas,
> >
> > Thank you for the updated patch.
> >
> > I will test it on the BCM2712 with the same setup as before and report
> > back within November.
>
> Gentle ping. November is almost over. :)
