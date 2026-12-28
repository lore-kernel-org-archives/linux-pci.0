Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798464539;
	b=rNS7oclPOYF+Wq/nZu6UkavUTcIWOPhYPl7kby46ObfeZaXJbfPNCtL3Ls61/YSFBTpB
	 NACZ042UqllOwwwlQtcwZEx0G1+8ck/hxiY7F4LUf/PAleS96tdOX6P9+BQlwAER7Nxzz
	 x9bCrMahdwQYYD/q1fXShZ5FRV4a7fktSf75LrLSQcY1aD6Gl9Jh+M/PvmxaTSqyB46CT
	 VQBwbapigSyVaHqSUQtn4M6cGBQczfk2Qnh3iBGJzvRIeYAM14Q4zJVFqCTOD8qTi0yIf
	 31yq4r86lh/EoqqCqNSgtch+aThnFnTR02Bs5sRbHm2mL6LvOdz/ZGlHa4wfYrvT0xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qRCqjaywKV/49C7Tcr34LcYuPz8GeeDLbXb8eYENIAo=;
	b=Qq0TeqzqyW4GFBttg9ulZQ/wOwNrle7jSlF9HCEamkOBAcVGOxTjNy8VmrY1n92Dr8O1
	 mBNlP/Au4T9jluwZaKwR9sCIVOSxwIfrbxUK/dCv3A6pGD9MKKucbCDssnxqNrazBVY+k
	 ojSM1nwqiQGSaUNZUcR2EkK9IdilrQjmlWsgPuIB2LNE1Ww18nxWTB1CgW8G4QH9CamtS
	 5GhTT4UALwVcrvYkQAR5fuw7xqB+j1+LQq8G+Z31dJfWtiQAlEufnAb6srpDeStzCXPi5
	 dhG0udBx3+VLXXtVIB5bSK6ALiHHsngJ9uEJ3rr08EoyDcl2hvq95eGmoExergPcqGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=afrY4iYc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7909606A682
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 13:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7909606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=afrY4iYc
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efb90d8790so3378755f8f.0
        for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 05:28:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798464537; cv=none;
        d=google.com; s=arc-20260327;
        b=B2XdEHUCoNP/Dmnv2l2eWCuG7t+IuHJVvhAtrnWnkoyUo52JEZ2r1XoYA3z6DC4kRp
         KhQ3lnaokmX7r8Tr3H9AQOl3byBTvXoMiyTMdRQb4vXzkDBTavJG7DsA2VVkD3583sMP
         UXhqzemkf963eLbXUprYKH+GG0CBp4HAbWq5v+tfyQS8w9LzG07Dl5JXPP8yz1Tov1gC
         Yb73j0JEgH+hyDXuth2C8lKB9RjaUo7zZwr9IFZC1sycGiOxh1bppA0G+aRsBmodBcKd
         fgZ2ruL0CGBEGEEBAC7r8zNS+TRh22aSoSO8gv/E3E6Mo9eP9S52Jri5m8XJv5R8mXC8
         ETTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qRCqjaywKV/49C7Tcr34LcYuPz8GeeDLbXb8eYENIAo=;
        fh=1Tlef5t/LE2POetHr/bdIfo1/E4Wc41DD59+jFF0sVU=;
        b=Z5hzbmwYQCzlUvosJ2LAIlKukYJudaQDcxxPKneGt+toUdP5891LeWwC7couqn7cSi
         VvR3eUxpFp0Hml+VN5tTryAtAXlyxSsMf8O6/L1RvXpxZxe5HS+nYnyAZCUBr3NVn1Dc
         23TszHVrOXR+jgXE+lakXGQegztJW/Dj9Nr8g2hzx2uK/TXyY8OqtLiQ7/0XM8ivIQg8
         VcHeHeEShAL19ukNNtfAHRI3goQ6kexF0HvjMNA2Cd/EKefQaQH4dzqcV3nfUFidMxPl
         QZISoRoYSAae05mChCddmXiR2/WtH9BAjvMww+SQCo4yNmg2sIoPbNp2U5Tf4oOJIWq+
         5fhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798464537; x=1799069337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qRCqjaywKV/49C7Tcr34LcYuPz8GeeDLbXb8eYENIAo=;
        b=afrY4iYc6P2FJelkBCXbHrxQikzNqBwtAiaeWsSuEbugledP3SbLFk/3XBMUMdCt+n
         jqEv58N7EohrfLfVzFwEGF5+FsoBicwy2NCFGfSGNrO4v2Rquui2B0LpbYF/g6m/ttcc
         2CJ8bwzeeMYuUNsN07FR6aksnkyFUVgw1IDtRG5sqa/owFLnT9T4WW7zZol5yCzqnP/W
         hxpIIMJaj19+WVpwEB/IQNOFjSW3PRpvUjSwCMF6PIPgNroZy7ARikM/oiz/Fk6DyQaB
         Ch1J+x9XBqYqOdPjrqV0kipC3n6px0NIXrB1fhRxNGnf9vKbHkBCJ3FCsSlmszZppBcs
         XMzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798464537; x=1799069337;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qRCqjaywKV/49C7Tcr34LcYuPz8GeeDLbXb8eYENIAo=;
        b=Xe3MChIWM58Qt4auM0sycfgl7v1dk8L1Po0kq9KeggV407O1dLDD3fn3Sqc4KV40dZ
         TFenTY9Z87HLb6i9BtSimxeUJZ/81I81x6P3eQDIVZ5uAPFTyXZwKk0VY11L60FwiZM6
         MNQ5W2ud/ufzB798v/a5dNIRkFEuzsTSqnvlVocpQccXAUvsMLv+MpgKv6E+XMPpIb0v
         1qFOAOZnih59A14nhnaz51S2Ivn9px77J+rwWCZpNH/WuTYNaySV+iu4tHZMEyDT4gYW
         u8vY6o87t6Cb0K371lsJzPzPwQRzSrTsN71ASoo8liYUV2nXCOHVFFvb+lBBCSNArClg
         cglw==
X-Gm-Message-State: AB4q+uHkOR1NwUBQvESqqglA8ml5DEWNPYWl4XKgWI7NKy0gEf6ehPrc
	SWf0VuC5ozy61agaqdBZc68YpgwhzY08r/xi4yhmMBd0gcIcfbssOKFN4f5SRDA7Y33FXkoxquV
	MCjbsayMifkBo0h1D27lAI7Np+3orvY8=
X-Gm-Gg: AZFdTZdbh/Q24i9EfF2gsVoZ2sNep15yowixne2/vRE2B6gxEgT4yI2tTkbnVklQ274
	Iwg+lwmeO+4KkXNY18doCajoJ4d6ffsUeZ8xkKDy4wN6o1mzaBkVi9odB9roP9m3YLZf1WtExZ2
	en6vGbXbfWN+cdxgDKo1/XBE4+UwQ5jNGLjzAXgADwfqXez+arBMnxq6K3B+n+ItqOKS7XAZUaO
	Qhd8uatMCxr6RyYcY3fWY/MtDTHC+/VNtgBRTGmcDVRIOtnOG7RT+WB57adxFZFgc1P9M4/OTXT
	CFgs0N0BQmJvmCw0kHctj+XmHurOrpSVD1WzZaMLqJbMvzm41sgU0UJAe3ud5O3AylgxFbRNsr+
	Vd5p3SuSQh1PZBnLCVFXY3z0c+73iOlUpmQ6xTeHD3x1z94RCVZqelngLJ2ysTlpolyMLLRrR/A
	bFS+oPSxtsRSFjiYmB588lEVqObEmZwSXcs8A1xQVJ7ebcXX/1MF9cQZTcoQnU01o7Y4/RgmMOP
	CSd21maMc9aqeJI06pyaEgRCD6O84ztS+XAb+fZQw==
X-Received: by 2002:a05:600c:198b:b0:4bd:d50f:5342 with SMTP id
 5b1f17b1804b1-4bdd50f5b43mr370754265e9.15.1798464536675; Mon, 28 Dec 2026
 05:28:56 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261227224658.152862-8-prabhakar.mahadev-lad.rj@bp.renesas.com> <sashiko-outbox-289848@kernel.org>
In-Reply-To: <sashiko-outbox-289848@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Mon, 28 Dec 2026 13:28:30 +0000
X-Gm-Features: Aa3M54qj2zriW3nDC56MEfNEUE9GiYXQsdUAeHbRK7NMClbwCLzE4SuYMeFOFMo
Message-ID: <CA+V-a8uA37v9u3L-59KVX1Von3sg=moFgN28_VoC9raWXnj7Dw@mail.gmail.com>
Subject: Re: [PATCH 7/7] PCI: rzg3s-host: Support multiple MSI receive
 register groups
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 11:04=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] PCI: rzg3s-host: non-power-of-two multi-MSI leaks padding
>   bits on free
> - [Medium] PCI: rzg3s-host: missing barrier before
>   READ_ONCE(msi->groups) in MSI ISR
> - [Medium] PCI: rzg3s-host: unallocated MSI groups stay enabled while
>   skipped in ISR
> - [Low] PCI: rzg3s-host: GENMASK() UB and partial clear for nr_irqs > 32
> - [Low] PCI: rzg3s-host: missing MMIO flush before updating msi->groups
> --
>
> commit 899d639a25d2f6243fe240a5f0c29a972f681880
> Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> PCI: rzg3s-host: Support multiple MSI receive register groups
>
> This commit adds support for up to 16 MSI receive register groups on
> RZ/G3E and RZ/V2H(P) SoCs, raising the MSI pool from 32 to 512 vectors.
> It tracks active register groups in a bitmap so the MSI interrupt
> handler only reads status registers for groups with allocated MSIs.
>
> > diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/con=
troller/pcie-rzg3s-host.c
> > index aa0320371895c..f9a64ba635c09 100644
> > --- a/drivers/pci/controller/pcie-rzg3s-host.c
> > +++ b/drivers/pci/controller/pcie-rzg3s-host.c
>
> [ ... ]
>
> > @@ -625,23 +640,30 @@ static irqreturn_t rzg3s_pcie_msi_irq(int irq, vo=
id *data)
> >       writel_relaxed(RZG3S_PCI_MSGRCVIS_MRI,
> >                      host->axi + RZG3S_PCI_MSGRCVIS);
> >
> > -     for (u8 reg_id =3D 0; reg_id < regs; reg_id++) {
> > -             status =3D readl_relaxed(host->axi + RZG3S_PCI_MSIRS(reg_=
id));
> > -             bitmap_write(bitmap, status, reg_id * RZG3S_PCI_MSI_INT_P=
ER_REG,
> > -                          RZG3S_PCI_MSI_INT_PER_REG);
> > +     /*
> > +      * All groups share INTMSI_RC and there is no summary register. O=
nly
> > +      * read the groups that have MSIs allocated, every MMIO read is a=
 round
> > +      * trip to the controller and this runs once per MSI.
> > +      */
> > +     groups =3D READ_ONCE(msi->groups);
> > +     for_each_set_bit(group, &groups, host->data->num_groups) {
> > +             status =3D readl_relaxed(host->axi + RZG3S_PCI_MSIRS(grou=
p));
> > +             bitmap_write(bitmap, status, group * RZG3S_PCI_MSI_INT_PE=
R_GROUP,
> > +                          RZG3S_PCI_MSI_INT_PER_GROUP);
> >       }
>
> [Severity: Medium]
> Can an MSI from a newly allocated group be lost here because
> READ_ONCE(msi->groups) is not ordered after the relaxed clears of
> RZG3S_PCI_PINTRCVIS and RZG3S_PCI_MSGRCVIS?
>
> On arm64, writel_relaxed() emits a bare str with no barrier, so the
> normal-memory load of msi->groups can execute before the posted MMIO
> clears reach the PCIe controller:
>
> CPU0                              CPU1
>                                   rzg3s_pcie_msi_irq()
>                                     groups =3D READ_ONCE(msi->groups)
>                                       (sees BIT(0) early)
> rzg3s_pcie_msi_domain_alloc()
>   WRITE_ONCE(msi->groups,
>              BIT(0) | BIT(1))
> endpoint fires group-1 MSI
>   (latches MSIRS(1), MRI, MSI)
>                                     writel_relaxed(PINTRCVIS_MSI)
>                                     writel_relaxed(MSGRCVIS_MRI)
>                                       <-- clears group-1 summary bits
>                                     reads only MSIRS(0)
>                                       <-- group-1 MSI is lost
>
> Previously, reading MSIRS(0) unconditionally kept the ordering within
> Device-nGnRnE accesses.  Reading back the cleared register and adding a
> memory barrier before READ_ONCE(msi->groups) would ensure the summary
> clears take effect before sampling msi->groups.
>
Agreed, the relaxed clears are not ordered against the load of
msi->groups. In the next version, I'll read back RZG3S_PCI_MSGRCVIS
with readl() after clearing it and before READ_ONCE(msi->groups).

> [ ... ]
>
> > @@ -712,16 +734,48 @@ static struct irq_chip rzg3s_pcie_msi_bottom_chip=
 =3D {
> >       .irq_compose_msi_msg    =3D rzg3s_pcie_irq_compose_msi_msg,
> >  };
> >
> > +/* Must be called with msi->map_lock held */
> > +static void rzg3s_pcie_msi_update_groups(struct rzg3s_pcie_msi *msi)
> > +{
> > +     struct rzg3s_pcie_host *host =3D rzg3s_msi_to_host(msi);
> > +     unsigned long groups =3D 0;
> > +
> > +     for (unsigned int group =3D 0; group < host->data->num_groups; gr=
oup++) {
> > +             if (bitmap_read(msi->map, group * RZG3S_PCI_MSI_INT_PER_G=
ROUP,
> > +                             RZG3S_PCI_MSI_INT_PER_GROUP))
> > +                     __set_bit(group, &groups);
> > +     }
> > +
> > +     WRITE_ONCE(msi->groups, groups);
> > +}
> > +
> > +static void rzg3s_pcie_msi_clear_status(struct rzg3s_pcie_host *host,
> > +                                     irq_hw_number_t hwirq,
> > +                                     unsigned int order)
> > +{
> > +     unsigned int reg_bit =3D hwirq % RZG3S_PCI_MSI_INT_PER_GROUP;
> > +     unsigned int group =3D hwirq / RZG3S_PCI_MSI_INT_PER_GROUP;
> > +
> > +     writel_relaxed(GENMASK(reg_bit + BIT(order) - 1, reg_bit),
> > +                    host->axi + RZG3S_PCI_MSIRS(group));
> > +}
>
> [Severity: Low]
> Can GENMASK(reg_bit + BIT(order) - 1, reg_bit) trigger undefined shift
> behavior and leave spanned groups uncleared when nr_irqs exceeds 32?
>
> With the bitmap expanded to 512 bits, bitmap_find_free_region() no
> longer rejects order >=3D 6.  In pci_msi_vec_count(), a non-conforming
> endpoint reporting reserved QMASK values 6 or 7 yields nr_irqs of 64 or
> 128, which passes order 6 or 7 into rzg3s_pcie_msi_clear_status().  For
> order 7 (or order 6 on 32-bit), GENMASK() shifts by a negative count,
> and only the first group's RZG3S_PCI_MSIRS register is written.
>
> Rejecting nr_irqs > RZG3S_PCI_MSI_INT_PER_GROUP in
> rzg3s_pcie_msi_domain_alloc() would avoid this.
>
Agreed. The driver does not support MSI-X, and MSI allows at most 32
vectors per function, but as you point out the PCI core does not
reject the reserved Multiple Message Capable encodings. In the next
version, rzg3s_pcie_msi_domain_alloc() returns -ENOSPC for nr_irqs >
RZG3S_PCI_MSI_INT_PER_GROUP.

> >  static int rzg3s_pcie_msi_domain_alloc(struct irq_domain *domain,
> >                                      unsigned int virq, unsigned int nr=
_irqs,
> >                                      void *args)
> >  {
> >       struct rzg3s_pcie_msi *msi =3D domain->host_data;
> > +     struct rzg3s_pcie_host *host =3D rzg3s_msi_to_host(msi);
> > +     unsigned int order =3D order_base_2(nr_irqs);
> >       int hwirq;
> >
> >       scoped_guard(mutex, &msi->map_lock) {
> > -             hwirq =3D bitmap_find_free_region(msi->map, RZG3S_PCI_MSI=
_INT_NR,
> > -                                             order_base_2(nr_irqs));
> > +             hwirq =3D bitmap_find_free_region(msi->map, rzg3s_pcie_ge=
t_num_msi(host),
> > +                                             order);
> > +             if (hwirq >=3D 0) {
> > +                     rzg3s_pcie_msi_clear_status(host, hwirq, order);
> > +                     rzg3s_pcie_msi_update_groups(msi);
> > +             }
> >       }
>
> [Severity: Low]
> Should rzg3s_pcie_msi_clear_status() flush its writel_relaxed() before
> rzg3s_pcie_msi_update_groups() updates msi->groups?
>
> On arm64, the relaxed W1C write to RZG3S_PCI_MSIRS(group) is not ordered
> ahead of WRITE_ONCE(msi->groups, groups) in normal memory.  Another CPU
> running rzg3s_pcie_msi_irq() can observe the new group bit and read
> RZG3S_PCI_MSIRS(group) before the clear reaches the controller, seeing
> stale status bits.  The same ordering issue applies in
> rzg3s_pcie_msi_domain_free().
>
> Reading back RZG3S_PCI_MSIRS(group) with a barrier before updating
> msi->groups ensures the clear completes first.
>
Agreed. In the next version, rzg3s_pcie_msi_clear_status() reads back
RZG3S_PCI_MSIRS(group) with readl(), so the W1C clear completes before
msi->groups is updated.

> [ ... ]
>
> > @@ -742,10 +796,19 @@ static void rzg3s_pcie_msi_domain_free(struct irq=
_domain *domain,
> >  {
> >       struct irq_data *d =3D irq_domain_get_irq_data(domain, virq);
> >       struct rzg3s_pcie_msi *msi =3D domain->host_data;
> > +     struct rzg3s_pcie_host *host =3D rzg3s_msi_to_host(msi);
> > +     unsigned int order =3D order_base_2(nr_irqs);
> >
> >       guard(mutex)(&msi->map_lock);
> >
> > -     bitmap_release_region(msi->map, d->hwirq, order_base_2(nr_irqs));
> > +     /*
> > +      * The MSI handler skips empty groups. Clear stale status (W1C) f=
or
> > +      * the entire reserved region before releasing it, including any
> > +      * padding from rounding nr_irqs up to a power of two.
> > +      */
> > +     rzg3s_pcie_msi_clear_status(host, d->hwirq, order);
> > +     bitmap_release_region(msi->map, d->hwirq, order);
> > +     rzg3s_pcie_msi_update_groups(msi);
> >  }
>
> [Severity: Medium]
> Can rzg3s_pcie_msi_domain_free() actually clear and release the padding
> bits from a non-power-of-two multi-MSI allocation?
>
> When a driver requests a non-power-of-two vector count (such as 3),
> __pci_enable_msi_range() passes the unrounded count through
> desc.nvec_used.  rzg3s_pcie_msi_domain_alloc() reserves 4 bits in
> msi->map via bitmap_find_free_region(), but only maps 3 virqs.  On
> teardown, irq_domain_free_irqs_hierarchy() frees one virq at a time:
>
> kernel/irq/irqdomain.c:irq_domain_free_irqs_hierarchy() {
>     ...
>         for (i =3D 0; i < nr_irqs; i++) {
>                 if (irq_domain_get_irq_data(domain, irq_base + i))
>                         domain->ops->free(domain, irq_base + i, 1);
>         }
>     ...
> }
>
> Because nr_irqs is always 1 here, order is always 0.  Each call clears
> and releases only a single bit, so the padding hwirq is never cleared in
> RZG3S_PCI_MSIRS(group), leaks permanently in msi->map, and keeps that
> group bit permanently set in msi->groups.
>
> [ ... ]
>
Good catch, you are right. irq_domain_free_irqs_hierarchy() calls
->free() once per virq with nr_irqs =3D 1, so the padding of a
non-power-of-two allocation is never released. This is not introduced
by this patch, though. The driver has leaked the padding since it was
added, and on RZ/G3S it eventually exhausts the 32 MSIs after repeated
bind/unbind cycles.

In the next version, I'll fix it in a separate patch placed before
this one, tagged with:

> > @@ -811,10 +872,17 @@ static int rzg3s_pcie_msi_hw_setup(struct rzg3s_p=
cie_host *host)
> >                      RZG3S_PCI_MSIRCVWADRL_MSG_DATA_ENA,
> >                      host->axi + RZG3S_PCI_MSIRCVWADRL);
> >
> > -     /* Set MSI receive enable */
> > -     for (u8 reg_id =3D 0; reg_id < regs; reg_id++) {
> > +     /*
> > +      * With Message Data Enable set, an MSI is recorded in register g=
roup
> > +      * n when Message Data[31:5] matches the group's message data, at=
 the
> > +      * status bit selected by Message Data[4:0]. The MSI data is the =
hwirq,
> > +      * so give group n the message data n * 32 and enable it.
> > +      */
> > +     for (u8 group =3D 0; group < host->data->num_groups; group++) {
> > +             writel_relaxed(FIELD_PREP(RZG3S_PCI_MSIRMD_DATA, group),
> > +                            host->axi + RZG3S_PCI_MSIRMD(group));
> >               writel_relaxed(RZG3S_PCI_MSIRE_ENA,
> > -                            host->axi + RZG3S_PCI_MSIRE(reg_id));
> > +                            host->axi + RZG3S_PCI_MSIRE(group));
> >       }
>
> [Severity: Medium]
> Can an unallocated or freed MSI group still latch interrupts in hardware
> while rzg3s_pcie_msi_irq() skips reading and clearing it?
>
> All 16 groups are enabled here with RZG3S_PCI_MSIRE_ENA and their
> RZG3S_PCI_MSIRM masks are never initialized to mask unallocated vectors.
> If a late in-flight MSI arrives after a group is emptied and cleared in
> msi->groups, or a misconfigured endpoint writes to an unallocated group,
> the hardware latches a bit in RZG3S_PCI_MSIRS(group).
>
> Because rzg3s_pcie_msi_irq() skips groups not in msi->groups while still
> returning IRQ_HANDLED, that status bit is never cleared.  With the
> controller MSI line configured as IRQ_TYPE_LEVEL_HIGH in devicetree, an
> unmasked pending bit can keep the line asserted and trigger an interrupt
> storm.  Enabling RZG3S_PCI_MSIRE(group) only while the group has active
> MSIs (or masking RZG3S_PCI_MSIRM at setup and disabling the group before
> clearing status on free) would keep hardware reception in sync with the
> ISR.
>
I don't think this can happen. The PCI_RC_MSIRCVMSKn registers reset
to FFFF_FFFFh, so every vector is masked until its irq is unmasked
through rzg3s_pcie_msi_irq_unmask(). The mask registers control
whether a received MSI status bit raises the interrupt, so a masked
vector can latch a status bit but cannot assert INTMSI_RC.

So an unread group cannot keep the level interrupt asserted, and there
is no interrupt storm. Enabling or disabling MSIRE per group on
alloc/free would not add any protection beyond what the masks give, so
I'd prefer to keep all groups enabled at setup.

Cheers,
Prabhakar

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227224658.15=
2862-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D7
