Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364809;
	b=AXzyBlXzTwnppAZ9qGN5q4g1YQjnrAdGWRGfn7DbeQ2B+vV+b2/lBCzsz/46XKG+8l55
	 8oCBzVlyM3QPyf/Xi8KFT0KoOrUJmdJ0Fd4RQgQTdGKHf1gdu8kRhNEWpnuHH0IidZjgm
	 zsQvtHobHfn/f3mMH7+yopMm5wjczw/ydVXCAFGx+LDZLSHppDXNXPZ6hd2ecfPf7R1/j
	 /MlXAJp3WmnHpiLzOwJTYvFxtbAwBj7BMf9L76W3Lb4l7+DROaNitJVrey0MhqKeeYG1t
	 Mev6fQw2xf1MyIK46VtxEefZ2lK67kCOm3B0V7dRPlgan39wRgKxuGhxSIS0AdDsu3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=91Cq6P9q1NTY0TzzE0VcuNVd5evVKyb3eWD2fac7Ywc=;
	b=YHmfeZUmL1HO6CpsrckdCEnApQ8qSfwdbysTmhgsHg/xbSSxSrCY883dtGzF4bo+/3Bq
	 0tTZsk0aDRMYlnIiG697KGGO2D02zBmiFUxaus1HLG2T+ui7yV/YeNzqyCLow3NuN7Gb1
	 L22NqP/hXxtCUm9l6xIVbkpjkYqkOi+T1K8flH3nt4+CmSPR7TukJz6+vr44K0pJFmzxI
	 mb9452s8OVlPodsIXs2y/qPNRP0lREumqAzPzzQgebcvgdUZU5/leIWe0d+yA1OBE5rfl
	 bqy5KvrfnaFr8l/l0GZhmeswDEnNxUGus7MOfowPH9NDZMEecPLaubbNzlcs5UCHHpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nearthlab.com;
	spf=pass smtp.mailfrom=nearthlab.com;
	dkim=pass header.d=nearthlab.com header.i=@nearthlab.com header.a=rsa-sha256 header.s=google header.b=lLKmfnLH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE40A606A322
	for <linux-pci@vger.kernel.org>; Fri,  4 Dec 2026 06:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE40A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nearthlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nearthlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nearthlab.com header.i=@nearthlab.com header.a=rsa-sha256 header.s=google header.b=lLKmfnLH
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cde827b7b95so303771a12.0
        for <linux-pci@vger.kernel.org>; Thu, 03 Dec 2026 22:13:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796364807; cv=none;
        d=google.com; s=arc-20260327;
        b=S63oOUZlqWnOWfl8Fgk5/gONjeiYAeWBYb1AqlygvbciYv5ZXQmAhzliI53qBm3FaW
         l9u1EzhpvvB+1VFjaX+dDjXgU5GyW9NZJYW0zk8G4sHXCL5oCPnByTlNAvUOpWiNtlGf
         2LrJVw9Q2uI4/AqeXleA0XTfa1Ug2hC+Hxlcu1Y/T4Qc46w9b+fzjXYQVXAg9tNLgieH
         Yw9l8G8b37yHSqDDVNhQ3bC/INFg/u+sUvOpGxE72VRc+YYRMHkM/OqEOZaxyEYIoHcY
         SbbaiZR/Ut69B+GsBNDzgwgOuFCeVLdIUJ/j4e8GNatA4Q1FJBYgri8qFRcIQK1PZCpT
         /zFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=91Cq6P9q1NTY0TzzE0VcuNVd5evVKyb3eWD2fac7Ywc=;
        fh=wITmoIoV1J6mMZ3VlxG4IQCa3W/pakrN3bcFfKm5AW0=;
        b=EMl3yXPuX2da9oQkFh69iT6XmITRlcvVhZEZMBEwfwOEp/ypzj09nm4MynboTRYJkP
         zCIskeyd2PhvtoAKocUwPrvbExwlD5mLoSYbICWXRsDEHPGqmBRNS19KPs4p/rxK9IHu
         rW47QyrP6+EQPE7Oum+XV5Jj9M5E0pshRdl6Muu2+Ez146fUXlKttBy62D69YiBOvfxM
         Az7r8+dDuDzu1yIRW/BMlTh6g+tksUa8mOVy5FRc5cughbmZ1kTGmqh9geOKfO6HuY7C
         pMueOS346ISWh/DfoPyJJtmO6GeeD4Q1e7cP9KCn8D0LugrdQRMG+0QNjQLDNBs86703
         7Pew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nearthlab.com; s=google; t=1796364807; x=1796969607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=91Cq6P9q1NTY0TzzE0VcuNVd5evVKyb3eWD2fac7Ywc=;
        b=lLKmfnLHcqwQSO9tLJcdlagFN/3m732xXyxseTEbdnW9Cfto4TbuCbjx1nQkFqJO0h
         frZ+gR59ocvwX5Im3n94CUTgu2mR7sipObv8EHdVIKgX/As+lrwn0ttytUi/299r1r+v
         lN+iZVloD2T0eCVzD3Xotv8FENOMdZdwFXHAo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364807; x=1796969607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=91Cq6P9q1NTY0TzzE0VcuNVd5evVKyb3eWD2fac7Ywc=;
        b=zz8+0E4S9Fve8U8j8lB2Z952Y5D5vaMdway1hI6Ph4TRIEySsr8bLXc22yBEYQAH6e
         CbtUTFplwzs2ceP7DhI03f+TgKYFREXU+/1k6iWhPmtmvbYctOGGeKIl/rqrrymT4zwF
         Yw4N7BcP+HtNIeKeFpBlQVAQGMUdW1JiC8LWzssgSBY7/0ZxZWjElbxVhE3lG4KIOXgL
         cFKo9rRyrf8KBdZ0ltIButYWzFOmtAH0Tw+uFlB3h1kPvrKq7pTlPuIPEbuKqwo3cEO/
         S3cQ5ZFmzoWNVWxqNVZP9FWHAer9KGPvtjDXoDehBYU+kMz1DTYaNcIKwcDGFDn9IuNa
         +b1Q==
X-Forwarded-Encrypted: i=1; AL+hErEMPU51yPFcR37CBAq/3zaQbQvpO/WUVvQgkR/PxUzlMulIs3KHGXolCSGJL1IDWw95r93Q7pd2BwI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tZDksRVcElYS4/BjwSPQuQJYOK1hZNNnrRtmISBmt/k5ir7Yk
	IMpYLh2GHCzRRVCc62Sn4oEyc7JIQFefc0rF7gItt9uN9EMnX2rCaQqPeRc6u1m5LR8Qoo6YURu
	GUFk2TcL2joFpCn1ix0Vx8XjV98UuCh3TRm4SvFs27g==
X-Gm-Gg: AZFdTZdNzFbq0d6FitIy4nQqsswWe7LGzRuk7jTKsA5xIZmk3vMRN1MH6OPthlqiwE2
	/WQDss4+Eg9k/eVtKlPtP4yrFU4wT6KYMIUW6PTg4e+sYZf4FG1orlROkOHWSqI9h6Gp0c4ky55
	oGRrfEnTMKidm4FBjcq+uD+vn3+QJB08y0IfnDW1pdmvddt5wJd/wS3RcurYP4tQSHudTeXRVuS
	hk6MxQqDe11pHShh1ybInP/TJL2YQ1TbhdpsDMQovJTR7xMH2AMLyXQxPkIiyGo2D8gSxptUczB
	654LBKsXAzhM/Ja68OB1z9q0Dyp9df3Lko++9VhAK0WQheokZ1ZzekZGsFh+splvZCHO+1PpkFG
	uWQ6y4QOdqufZ9aAgVz9+J13jfDRnuqDQ4TpGgQ==
X-Received: by 2002:a05:6a20:a11b:b0:3f9:a6b6:e184 with SMTP id
 adf61e73a8af0-41562c1be01mr1088320637.74.1796364806836; Thu, 03 Dec 2026
 22:13:26 -0800 (PST)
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
 <87qzg2r6vg.ffs@fw13> <CAFg7d9bGPzqJ94rAaWMG+ianvWiWyrDRkQyJP9O-TAMwKKqpBw@mail.gmail.com>
 <87jylrnu2x.ffs@fw13>
In-Reply-To: <87jylrnu2x.ffs@fw13>
From: =?UTF-8?B?SGFuIC8g7ZWc7IOB7JqwU2FuZ3dvbw==?= <sangwoo.han@nearthlab.com>
Date: Fri, 4 Dec 2026 15:13:15 +0900
X-Gm-Features: Aa3M54qzMZ6QC2zDFVR9Mnf4ZyiMX3sjVe8z00Y9KNj6Ke7hZYkLXnXnKjGmpto
Message-ID: <CAFg7d9bkJgnn5xZNmJqCaW-VRv1vRe8HHqEYoMW1UXOsV2zbiA@mail.gmail.com>
Subject: Re: [PATCH] PCI: brcmstb: Reserve only the MSI vectors that are
 handed out
To: Thomas Gleixner <tglx@kernel.org>
Cc: Bjorn Helgaas <helgaas@kernel.org>, florian.fainelli@broadcom.com, 
	lpieralisi@kernel.org, kwilczynski@kernel.org, mani@kernel.org, 
	bhelgaas@google.com, bcm-kernel-feedback-list@broadcom.com, robh@kernel.org, 
	linux-pci@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Inochi Amaoto <inochiama@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 03 2026 at 00:25, Thomas Gleixner wrote:
> Updated patch with your fix for msi_alloc_desc() folded in is below.

Hi Thomas,

Tested on BCM2712 with rpi-6.12.y (6.12.93) and KASAN, each patch
backported. A test module requests 3 MSI vectors; 5 loads with
PCI_IRQ_AFFINITY and 5 without, on each MSI parent:

                                          KASAN     successful loads
  patch    MSI parent         report        with affinity   without affinit=
y
  Nov 8   brcmstb              yes             3 of 5             5 of 5
  Nov 8   BCM2712 MIP    yes            1 of 5             5 of 5
  Dec 3   brcmstb              no               5 of 5             5 of 5
  Dec 3   BCM2712 MIP    no              5 of 5             5 of 5

  KASAN report: slab-out-of-bounds in __irq_alloc_descs()
  Failed loads: pci_alloc_irq_vectors() returned -ENOSPC

Not tested: bulk free on the brcmstb path. brcmstb on this tree still
uses pci_msi_create_irq_domain(), so the new branch in
irq_domain_free_irqs_hierarchy() is not reached.

Tested-by: Sangwoo Han <sangwoo.han@nearthlab.com>

Thanks,
Sangwoo

2026=EB=85=84 12=EC=9B=94 3=EC=9D=BC (=EB=AA=A9) =EC=98=A4=EC=A0=84 8:25, T=
homas Gleixner <tglx@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Tue, Dec 01 2026 at 19:43, Han wrote:
> > On Mon, Nov 30 2026, Thomas Gleixner wrote:
> > The KASAN slab-out-of-bounds read still triggers with the Nov 8 patch.
> > The Nov 8 patch does not touch msi_alloc_desc(). That function still
> > copies only nvec entries into desc->affinity (mainline
> > kernel/irq/msi.c:87):
>
> Indeed.
>
> > With the Nov 8 patch applied, __msi_domain_alloc_irqs() computes
> > nvec_aligned and passes it to __irq_domain_alloc_irqs() together with
> > desc->affinity:
> >
> >   unsigned int nvec_aligned =3D roundup_pow_of_two(desc->nvec_used);
> >   virq =3D __irq_domain_alloc_irqs(domain, -1, nvec_aligned,
> >
> > The affinity array built by irq_create_affinity_masks() now has
> > roundup_pow_of_two(nvec) entries, but desc->affinity holds only nvec
> > entries, and the allocation reads nvec_aligned entries from that copy.
>
> Bah. Missed that detail.
>
> > A fix against mainline msi_alloc_desc() (the Nov 8 patch does not touch
> > this function, so it applies on top):
> >
> > This makes desc->affinity hold roundup_pow_of_two(nvec) entries,
> > matching what irq_create_affinity_masks() allocates for PCI/MSI with
> > the Nov 8 patch. It reads roundup_pow_of_two(nvec) entries from the
> > caller's array, so it relies on the caller passing an array of that
> > size - which the Nov 8 patch does for PCI/MSI.
>
> That's correct.
>
> > With the Nov 8 patch, the MSI core asks the parent domain for the
> > rounded-up count rather than the requested count. GICv2m reserves
> > exactly the count it is asked for, so a Multi-MSI device whose vector
> > count is not a power of two occupies more SPIs than before - 8 instead
> > of 5 for a device that requests 5. I don't know whether this will turn
> > into a real issue.
>
> That's intentional because there have been issues with quite some
> controllers which require the allocation to be power of two and then
> fall over the free() path freeing them one by one. If the core code
> enforces power of two then all the related workarounds can go away and
> new drivers won't need them.
>
> I agree that this prevents the underlying interrupt chip driver to
> squeeze some other bits into the unused areas.
>
> Your example: GICv2m has 987 vectors available for MSI, so you need a
> boat load of devices to even get near the limit. I seriously doubt that
> any of these gicv2m equipped systems have a chance to hit that.
>
> On vector space constraint platforms like x86 that's a non-issue because
> native unremapped mode does not support multi-MSI and in remapped mode
> the non-requested interrupts are not using a vector because the
> allocation only affects the remap table for that device and that has to
> be sized to the maximum number of MSI vectors the device advertises,
> which is always power of two. The actual CPU vectors which are mapped
> into the redirection tables are only allocated for requested interrupts,
> non-requested interrupts use the catch all spurious vector.
>
> So yes, in theory this might cause a problem on some obscure platform,
> but I prefer that risk over the ever growing warts which are required in
> MSI domain implementations to work around that multi-MSI insanity.
>
> > The patch also runs the per-interrupt setup loop over the rounded-up
> > count, so the interrupts the rounding adds - the ones the driver did no=
t
> > request - are activated at allocation time alongside the requested ones=
.
> > For a device that requests 5 vectors, 8 interrupts are activated instea=
d
> > of 5. I don't know whether this can become an issue with any real
> > hardware combination.
>
> The interrupts are disabled and not requested. So unless the device
> raises one of them nothing happens. In fact it's better that way because
> the device MSI enablement is always power of two independed of the
> number of vectors in use.
>
> So if only 3 vectors are required and the device raises the 4th due to
> malfunction the vector will hit a completely unrelated interrupt. If it
> hits an unused vector above the requested MSI ones, then this has zero
> side effects.
>
> > Another way to pad the affinity array: instead of adding a totvecs
> > argument to irq_create_affinity_masks() and updating all its callers,
> > let msi_alloc_desc() handle the padding itself - allocate
> > roundup_pow_of_two(nvec) entries, copy the nvec entries from the
> > caller, and fill the remainder with the default affinity.
> > irq_create_affinity_masks() keeps its current signature, and
> > drivers/base/platform.c, drivers/pci/msi/api.c, drivers/pci/msi/msi.c,
> > include/linux/interrupt.h and kernel/irq/affinity.c stay as in
> > mainline.
>
> TBH, that's a hack.
>
> We don't care whether we have to update a few call sites. We do that
> every day.
>
> What we care about is the overall design and correctness. As I said
> above and what the brcmstb driver which started this whole conversation
> got wrong has been papered over in other places as well.
>
> Updated patch with your fix for msi_alloc_desc() folded in is below.
>
> Thanks,
>
>         tglx
> ---
> --- a/drivers/base/platform.c
> +++ b/drivers/base/platform.c
> @@ -421,7 +421,7 @@ int devm_platform_get_irqs_affinity(stru
>                 ptr->irq[i] =3D irq;
>         }
>
> -       desc =3D irq_create_affinity_masks(nvec, affd);
> +       desc =3D irq_create_affinity_masks(nvec, nvec, affd);
>         if (!desc) {
>                 ret =3D -ENOMEM;
>                 goto err_free_devres;
> --- a/drivers/pci/msi/api.c
> +++ b/drivers/pci/msi/api.c
> @@ -286,7 +286,7 @@ int pci_alloc_irq_vectors_affinity(struc
>                          * for the single interrupt case.
>                          */
>                         if (affd)
> -                               irq_create_affinity_masks(1, affd);
> +                               irq_create_affinity_masks(1, 1, affd);
>                         pci_intx(dev, 1);
>                         return 1;
>                 }
> --- a/drivers/pci/msi/msi.c
> +++ b/drivers/pci/msi/msi.c
> @@ -414,8 +414,14 @@ static int msi_capability_init(struct pc
>          */
>         pci_msi_set_enable(dev, 0);
>
> +       /*
> +        * Make sure a MULTI-MSI allocation is power of two even if the
> +        * requested number of vectors (@nvec) is not.
> +        */
> +       unsigned int nvec_aligned =3D roundup_pow_of_two(nvec);
> +
>         struct irq_affinity_desc *masks __free(kfree) =3D
> -               affd ? irq_create_affinity_masks(nvec, affd) : NULL;
> +               affd ? irq_create_affinity_masks(nvec, nvec_aligned, affd=
) : NULL;
>
>         guard(msi_descs_lock)(&dev->dev);
>         return __msi_capability_init(dev, nvec, masks);
> @@ -704,7 +710,7 @@ static int msix_setup_interrupts(struct
>                                  int nvec, struct irq_affinity *affd)
>  {
>         struct irq_affinity_desc *masks __free(kfree) =3D
> -               affd ? irq_create_affinity_masks(nvec, affd) : NULL;
> +               affd ? irq_create_affinity_masks(nvec, nvec, affd) : NULL=
;
>
>         guard(msi_descs_lock)(&dev->dev);
>         return __msix_setup_interrupts(dev, entries, nvec, masks);
> --- a/include/linux/interrupt.h
> +++ b/include/linux/interrupt.h
> @@ -370,7 +370,7 @@ extern int
>  irq_set_affinity_notifier(unsigned int irq, struct irq_affinity_notify *=
notify);
>
>  struct irq_affinity_desc *
> -irq_create_affinity_masks(unsigned int nvec, struct irq_affinity *affd);
> +irq_create_affinity_masks(unsigned int nvec, unsigned int totvec, struct=
 irq_affinity *affd);
>
>  unsigned int irq_calc_affinity_vectors(unsigned int minvec, unsigned int=
 maxvec,
>                                        const struct irq_affinity *affd);
> @@ -425,7 +425,7 @@ irq_set_affinity_notifier(unsigned int i
>  }
>
>  static inline struct irq_affinity_desc *
> -irq_create_affinity_masks(unsigned int nvec, struct irq_affinity *affd)
> +irq_create_affinity_masks(unsigned int nvec, unsigned int totvec, struct=
 irq_affinity *affd)
>  {
>         return NULL;
>  }
> --- a/kernel/irq/affinity.c
> +++ b/kernel/irq/affinity.c
> @@ -17,13 +17,17 @@ static void default_calc_sets(struct irq
>
>  /**
>   * irq_create_affinity_masks - Create affinity masks for multiqueue spre=
ading
> - * @nvecs:     The total number of vectors
> + * @nvecs:     The number of active vectors for which affinity spreading=
 is required
> + * @totvecs:   The total number of required descriptors to handle the ov=
er
> + *             allocation for PCI/MSI which requires power of two even i=
f @nvec is
> + *             not power of two. The extra descriptors are filled with d=
efault
> + *             affinity and not relevant for the spreading calcuations.
>   * @affd:      Description of the affinity requirements
>   *
>   * Returns the irq_affinity_desc pointer or NULL if allocation failed.
>   */
>  struct irq_affinity_desc *
> -irq_create_affinity_masks(unsigned int nvecs, struct irq_affinity *affd)
> +irq_create_affinity_masks(unsigned int nvecs, unsigned int totvecs, stru=
ct irq_affinity *affd)
>  {
>         unsigned int affvecs, curvec, usedvecs, i;
>         struct irq_affinity_desc *masks =3D NULL;
> @@ -56,7 +60,7 @@ irq_create_affinity_masks(unsigned int n
>         if (!affvecs)
>                 return NULL;
>
> -       masks =3D kzalloc_objs(*masks, nvecs);
> +       masks =3D kzalloc_objs(*masks, totvecs);
>         if (!masks)
>                 return NULL;
>
> @@ -90,7 +94,7 @@ irq_create_affinity_masks(unsigned int n
>                 curvec =3D affd->pre_vectors + affvecs;
>         else
>                 curvec =3D affd->pre_vectors + usedvecs;
> -       for (; curvec < nvecs; curvec++)
> +       for (; curvec < totvecs; curvec++)
>                 cpumask_copy(&masks[curvec].mask, irq_default_affinity);
>
>         /* Mark the managed interrupts */
> --- a/kernel/irq/irqdomain.c
> +++ b/kernel/irq/irqdomain.c
> @@ -1611,6 +1611,13 @@ static void irq_domain_free_irqs_hierarc
>         if (!domain->ops->free)
>                 return;
>
> +       /* MSI domains are capable of bulk free. */
> +       if (domain->flags & (IRQ_DOMAIN_FLAG_MSI_DEVICE | IRQ_DOMAIN_FLAG=
_MSI_PARENT)) {
> +               if (irq_domain_get_irq_data(domain, irq_base))
> +                       domain->ops->free(domain, irq_base, nr_irqs);
> +               return;
> +       }
> +
>         for (i =3D 0; i < nr_irqs; i++) {
>                 if (irq_domain_get_irq_data(domain, irq_base + i))
>                         domain->ops->free(domain, irq_base + i, 1);
> --- a/kernel/irq/msi.c
> +++ b/kernel/irq/msi.c
> @@ -150,11 +150,13 @@ static int msi_insert_desc(struct device
>  int msi_domain_insert_msi_desc(struct device *dev, unsigned int domid,
>                                struct msi_desc *init_desc)
>  {
> -       struct msi_desc *desc;
> -
>         lockdep_assert_held(&dev->msi.data->mutex);
>
> -       desc =3D msi_alloc_desc(dev, init_desc->nvec_used, init_desc->aff=
inity);
> +       /* Make sure a MULTI-MSI allocation is power of two */
> +       unsigned int nvec_aligned =3D roundup_pow_of_two(init_desc->nvec_=
used);
> +
> +       struct msi_desc *desc =3D msi_alloc_desc(dev, nvec_aligned, init_=
desc->affinity);
> +
>         if (!desc)
>                 return -ENOMEM;
>
> @@ -1333,20 +1335,28 @@ static int __msi_domain_alloc_irqs(struc
>
>                 ops->set_desc(&arg, desc);
>
> -               virq =3D __irq_domain_alloc_irqs(domain, -1, desc->nvec_u=
sed,
> +               /* Make sure a MULTI-MSI allocation is power of two */
> +               unsigned int nvec_aligned =3D roundup_pow_of_two(desc->nv=
ec_used);
> +
> +               virq =3D __irq_domain_alloc_irqs(domain, -1, nvec_aligned=
,
>                                                dev_to_node(dev), &arg, fa=
lse,
>                                                desc->affinity);
>                 if (virq < 0)
>                         return msi_handle_pci_fail(domain, desc, allocate=
d);
>
> -               for (i =3D 0; i < desc->nvec_used; i++) {
> +               for (i =3D 0; i < nvec_aligned; i++) {
>                         irq_set_msi_desc_off(virq, i, desc);
>                         irq_debugfs_copy_devname(virq + i, dev);
>                         ret =3D msi_init_virq(domain, virq + i, vflags);
>                         if (ret)
>                                 return ret;
>                 }
> +
>                 if (info->flags & MSI_FLAG_DEV_SYSFS) {
> +                       /*
> +                        * This only exposes desc->nvec_used and ignores =
the
> +                        * overallocated MULTI-MSI ones.
> +                        */
>                         ret =3D msi_sysfs_populate_desc(dev, desc);
>                         if (ret)
>                                 return ret;
> @@ -1610,13 +1620,15 @@ static void __msi_domain_free_irqs(struc
>                         continue;
>
>                 /* Make sure all interrupts are deactivated */
> -               for (i =3D 0; i < desc->nvec_used; i++) {
> +               unsigned int nvec_aligned =3D roundup_pow_of_two(desc->nv=
ec_used);
> +
> +               for (i =3D 0; i < nvec_aligned; i++) {
>                         irqd =3D irq_domain_get_irq_data(domain, desc->ir=
q + i);
>                         if (irqd && irqd_is_activated(irqd))
>                                 irq_domain_deactivate_irq(irqd);
>                 }
>
> -               irq_domain_free_irqs(desc->irq, desc->nvec_used);
> +               irq_domain_free_irqs(desc->irq, nvec_aligned);
>                 if (info->flags & MSI_FLAG_DEV_SYSFS)
>                         msi_sysfs_remove_desc(dev, desc);
>                 desc->irq =3D 0;

2026=EB=85=84 12=EC=9B=94 3=EC=9D=BC (=EB=AA=A9) =EC=98=A4=EC=A0=84 8:25, T=
homas Gleixner <tglx@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Tue, Dec 01 2026 at 19:43, Han wrote:
> > On Mon, Nov 30 2026, Thomas Gleixner wrote:
> > The KASAN slab-out-of-bounds read still triggers with the Nov 8 patch.
> > The Nov 8 patch does not touch msi_alloc_desc(). That function still
> > copies only nvec entries into desc->affinity (mainline
> > kernel/irq/msi.c:87):
>
> Indeed.
>
> > With the Nov 8 patch applied, __msi_domain_alloc_irqs() computes
> > nvec_aligned and passes it to __irq_domain_alloc_irqs() together with
> > desc->affinity:
> >
> >   unsigned int nvec_aligned =3D roundup_pow_of_two(desc->nvec_used);
> >   virq =3D __irq_domain_alloc_irqs(domain, -1, nvec_aligned,
> >
> > The affinity array built by irq_create_affinity_masks() now has
> > roundup_pow_of_two(nvec) entries, but desc->affinity holds only nvec
> > entries, and the allocation reads nvec_aligned entries from that copy.
>
> Bah. Missed that detail.
>
> > A fix against mainline msi_alloc_desc() (the Nov 8 patch does not touch
> > this function, so it applies on top):
> >
> > This makes desc->affinity hold roundup_pow_of_two(nvec) entries,
> > matching what irq_create_affinity_masks() allocates for PCI/MSI with
> > the Nov 8 patch. It reads roundup_pow_of_two(nvec) entries from the
> > caller's array, so it relies on the caller passing an array of that
> > size - which the Nov 8 patch does for PCI/MSI.
>
> That's correct.
>
> > With the Nov 8 patch, the MSI core asks the parent domain for the
> > rounded-up count rather than the requested count. GICv2m reserves
> > exactly the count it is asked for, so a Multi-MSI device whose vector
> > count is not a power of two occupies more SPIs than before - 8 instead
> > of 5 for a device that requests 5. I don't know whether this will turn
> > into a real issue.
>
> That's intentional because there have been issues with quite some
> controllers which require the allocation to be power of two and then
> fall over the free() path freeing them one by one. If the core code
> enforces power of two then all the related workarounds can go away and
> new drivers won't need them.
>
> I agree that this prevents the underlying interrupt chip driver to
> squeeze some other bits into the unused areas.
>
> Your example: GICv2m has 987 vectors available for MSI, so you need a
> boat load of devices to even get near the limit. I seriously doubt that
> any of these gicv2m equipped systems have a chance to hit that.
>
> On vector space constraint platforms like x86 that's a non-issue because
> native unremapped mode does not support multi-MSI and in remapped mode
> the non-requested interrupts are not using a vector because the
> allocation only affects the remap table for that device and that has to
> be sized to the maximum number of MSI vectors the device advertises,
> which is always power of two. The actual CPU vectors which are mapped
> into the redirection tables are only allocated for requested interrupts,
> non-requested interrupts use the catch all spurious vector.
>
> So yes, in theory this might cause a problem on some obscure platform,
> but I prefer that risk over the ever growing warts which are required in
> MSI domain implementations to work around that multi-MSI insanity.
>
> > The patch also runs the per-interrupt setup loop over the rounded-up
> > count, so the interrupts the rounding adds - the ones the driver did no=
t
> > request - are activated at allocation time alongside the requested ones=
.
> > For a device that requests 5 vectors, 8 interrupts are activated instea=
d
> > of 5. I don't know whether this can become an issue with any real
> > hardware combination.
>
> The interrupts are disabled and not requested. So unless the device
> raises one of them nothing happens. In fact it's better that way because
> the device MSI enablement is always power of two independed of the
> number of vectors in use.
>
> So if only 3 vectors are required and the device raises the 4th due to
> malfunction the vector will hit a completely unrelated interrupt. If it
> hits an unused vector above the requested MSI ones, then this has zero
> side effects.
>
> > Another way to pad the affinity array: instead of adding a totvecs
> > argument to irq_create_affinity_masks() and updating all its callers,
> > let msi_alloc_desc() handle the padding itself - allocate
> > roundup_pow_of_two(nvec) entries, copy the nvec entries from the
> > caller, and fill the remainder with the default affinity.
> > irq_create_affinity_masks() keeps its current signature, and
> > drivers/base/platform.c, drivers/pci/msi/api.c, drivers/pci/msi/msi.c,
> > include/linux/interrupt.h and kernel/irq/affinity.c stay as in
> > mainline.
>
> TBH, that's a hack.
>
> We don't care whether we have to update a few call sites. We do that
> every day.
>
> What we care about is the overall design and correctness. As I said
> above and what the brcmstb driver which started this whole conversation
> got wrong has been papered over in other places as well.
>
> Updated patch with your fix for msi_alloc_desc() folded in is below.
>
> Thanks,
>
>         tglx
> ---
> --- a/drivers/base/platform.c
> +++ b/drivers/base/platform.c
> @@ -421,7 +421,7 @@ int devm_platform_get_irqs_affinity(stru
>                 ptr->irq[i] =3D irq;
>         }
>
> -       desc =3D irq_create_affinity_masks(nvec, affd);
> +       desc =3D irq_create_affinity_masks(nvec, nvec, affd);
>         if (!desc) {
>                 ret =3D -ENOMEM;
>                 goto err_free_devres;
> --- a/drivers/pci/msi/api.c
> +++ b/drivers/pci/msi/api.c
> @@ -286,7 +286,7 @@ int pci_alloc_irq_vectors_affinity(struc
>                          * for the single interrupt case.
>                          */
>                         if (affd)
> -                               irq_create_affinity_masks(1, affd);
> +                               irq_create_affinity_masks(1, 1, affd);
>                         pci_intx(dev, 1);
>                         return 1;
>                 }
> --- a/drivers/pci/msi/msi.c
> +++ b/drivers/pci/msi/msi.c
> @@ -414,8 +414,14 @@ static int msi_capability_init(struct pc
>          */
>         pci_msi_set_enable(dev, 0);
>
> +       /*
> +        * Make sure a MULTI-MSI allocation is power of two even if the
> +        * requested number of vectors (@nvec) is not.
> +        */
> +       unsigned int nvec_aligned =3D roundup_pow_of_two(nvec);
> +
>         struct irq_affinity_desc *masks __free(kfree) =3D
> -               affd ? irq_create_affinity_masks(nvec, affd) : NULL;
> +               affd ? irq_create_affinity_masks(nvec, nvec_aligned, affd=
) : NULL;
>
>         guard(msi_descs_lock)(&dev->dev);
>         return __msi_capability_init(dev, nvec, masks);
> @@ -704,7 +710,7 @@ static int msix_setup_interrupts(struct
>                                  int nvec, struct irq_affinity *affd)
>  {
>         struct irq_affinity_desc *masks __free(kfree) =3D
> -               affd ? irq_create_affinity_masks(nvec, affd) : NULL;
> +               affd ? irq_create_affinity_masks(nvec, nvec, affd) : NULL=
;
>
>         guard(msi_descs_lock)(&dev->dev);
>         return __msix_setup_interrupts(dev, entries, nvec, masks);
> --- a/include/linux/interrupt.h
> +++ b/include/linux/interrupt.h
> @@ -370,7 +370,7 @@ extern int
>  irq_set_affinity_notifier(unsigned int irq, struct irq_affinity_notify *=
notify);
>
>  struct irq_affinity_desc *
> -irq_create_affinity_masks(unsigned int nvec, struct irq_affinity *affd);
> +irq_create_affinity_masks(unsigned int nvec, unsigned int totvec, struct=
 irq_affinity *affd);
>
>  unsigned int irq_calc_affinity_vectors(unsigned int minvec, unsigned int=
 maxvec,
>                                        const struct irq_affinity *affd);
> @@ -425,7 +425,7 @@ irq_set_affinity_notifier(unsigned int i
>  }
>
>  static inline struct irq_affinity_desc *
> -irq_create_affinity_masks(unsigned int nvec, struct irq_affinity *affd)
> +irq_create_affinity_masks(unsigned int nvec, unsigned int totvec, struct=
 irq_affinity *affd)
>  {
>         return NULL;
>  }
> --- a/kernel/irq/affinity.c
> +++ b/kernel/irq/affinity.c
> @@ -17,13 +17,17 @@ static void default_calc_sets(struct irq
>
>  /**
>   * irq_create_affinity_masks - Create affinity masks for multiqueue spre=
ading
> - * @nvecs:     The total number of vectors
> + * @nvecs:     The number of active vectors for which affinity spreading=
 is required
> + * @totvecs:   The total number of required descriptors to handle the ov=
er
> + *             allocation for PCI/MSI which requires power of two even i=
f @nvec is
> + *             not power of two. The extra descriptors are filled with d=
efault
> + *             affinity and not relevant for the spreading calcuations.
>   * @affd:      Description of the affinity requirements
>   *
>   * Returns the irq_affinity_desc pointer or NULL if allocation failed.
>   */
>  struct irq_affinity_desc *
> -irq_create_affinity_masks(unsigned int nvecs, struct irq_affinity *affd)
> +irq_create_affinity_masks(unsigned int nvecs, unsigned int totvecs, stru=
ct irq_affinity *affd)
>  {
>         unsigned int affvecs, curvec, usedvecs, i;
>         struct irq_affinity_desc *masks =3D NULL;
> @@ -56,7 +60,7 @@ irq_create_affinity_masks(unsigned int n
>         if (!affvecs)
>                 return NULL;
>
> -       masks =3D kzalloc_objs(*masks, nvecs);
> +       masks =3D kzalloc_objs(*masks, totvecs);
>         if (!masks)
>                 return NULL;
>
> @@ -90,7 +94,7 @@ irq_create_affinity_masks(unsigned int n
>                 curvec =3D affd->pre_vectors + affvecs;
>         else
>                 curvec =3D affd->pre_vectors + usedvecs;
> -       for (; curvec < nvecs; curvec++)
> +       for (; curvec < totvecs; curvec++)
>                 cpumask_copy(&masks[curvec].mask, irq_default_affinity);
>
>         /* Mark the managed interrupts */
> --- a/kernel/irq/irqdomain.c
> +++ b/kernel/irq/irqdomain.c
> @@ -1611,6 +1611,13 @@ static void irq_domain_free_irqs_hierarc
>         if (!domain->ops->free)
>                 return;
>
> +       /* MSI domains are capable of bulk free. */
> +       if (domain->flags & (IRQ_DOMAIN_FLAG_MSI_DEVICE | IRQ_DOMAIN_FLAG=
_MSI_PARENT)) {
> +               if (irq_domain_get_irq_data(domain, irq_base))
> +                       domain->ops->free(domain, irq_base, nr_irqs);
> +               return;
> +       }
> +
>         for (i =3D 0; i < nr_irqs; i++) {
>                 if (irq_domain_get_irq_data(domain, irq_base + i))
>                         domain->ops->free(domain, irq_base + i, 1);
> --- a/kernel/irq/msi.c
> +++ b/kernel/irq/msi.c
> @@ -150,11 +150,13 @@ static int msi_insert_desc(struct device
>  int msi_domain_insert_msi_desc(struct device *dev, unsigned int domid,
>                                struct msi_desc *init_desc)
>  {
> -       struct msi_desc *desc;
> -
>         lockdep_assert_held(&dev->msi.data->mutex);
>
> -       desc =3D msi_alloc_desc(dev, init_desc->nvec_used, init_desc->aff=
inity);
> +       /* Make sure a MULTI-MSI allocation is power of two */
> +       unsigned int nvec_aligned =3D roundup_pow_of_two(init_desc->nvec_=
used);
> +
> +       struct msi_desc *desc =3D msi_alloc_desc(dev, nvec_aligned, init_=
desc->affinity);
> +
>         if (!desc)
>                 return -ENOMEM;
>
> @@ -1333,20 +1335,28 @@ static int __msi_domain_alloc_irqs(struc
>
>                 ops->set_desc(&arg, desc);
>
> -               virq =3D __irq_domain_alloc_irqs(domain, -1, desc->nvec_u=
sed,
> +               /* Make sure a MULTI-MSI allocation is power of two */
> +               unsigned int nvec_aligned =3D roundup_pow_of_two(desc->nv=
ec_used);
> +
> +               virq =3D __irq_domain_alloc_irqs(domain, -1, nvec_aligned=
,
>                                                dev_to_node(dev), &arg, fa=
lse,
>                                                desc->affinity);
>                 if (virq < 0)
>                         return msi_handle_pci_fail(domain, desc, allocate=
d);
>
> -               for (i =3D 0; i < desc->nvec_used; i++) {
> +               for (i =3D 0; i < nvec_aligned; i++) {
>                         irq_set_msi_desc_off(virq, i, desc);
>                         irq_debugfs_copy_devname(virq + i, dev);
>                         ret =3D msi_init_virq(domain, virq + i, vflags);
>                         if (ret)
>                                 return ret;
>                 }
> +
>                 if (info->flags & MSI_FLAG_DEV_SYSFS) {
> +                       /*
> +                        * This only exposes desc->nvec_used and ignores =
the
> +                        * overallocated MULTI-MSI ones.
> +                        */
>                         ret =3D msi_sysfs_populate_desc(dev, desc);
>                         if (ret)
>                                 return ret;
> @@ -1610,13 +1620,15 @@ static void __msi_domain_free_irqs(struc
>                         continue;
>
>                 /* Make sure all interrupts are deactivated */
> -               for (i =3D 0; i < desc->nvec_used; i++) {
> +               unsigned int nvec_aligned =3D roundup_pow_of_two(desc->nv=
ec_used);
> +
> +               for (i =3D 0; i < nvec_aligned; i++) {
>                         irqd =3D irq_domain_get_irq_data(domain, desc->ir=
q + i);
>                         if (irqd && irqd_is_activated(irqd))
>                                 irq_domain_deactivate_irq(irqd);
>                 }
>
> -               irq_domain_free_irqs(desc->irq, desc->nvec_used);
> +               irq_domain_free_irqs(desc->irq, nvec_aligned);
>                 if (info->flags & MSI_FLAG_DEV_SYSFS)
>                         msi_sysfs_remove_desc(dev, desc);
>                 desc->irq =3D 0;
