Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467246;
	b=HICR1/OqdBr+XJqjt3Fse6Raz3BwNWLi3dgkVnv9tfx6jSeVPkv0VhknWYTUZ+2ziR6j
	 BbX8GGAINsn60Y+Tlzp2hoBm5ebpYywqNwLqTRzO8HKhU+EXV/y99PWsDtzHvwolGNkgC
	 J1OaJIH7wDI0YWAcap9ULC8LfrqKyHQjfUuIxyKnWl4LA/XfJNH19DyBIjzs8jJWhKk2i
	 GaB8iy1jRNRktuoIH09eH1qrZ2aJ26vcAw6MRnzCbXIHOhvr5VAOnCfv8WjAM1KjQBKBX
	 EbYkO3Mmyvb02rR0tv05ZIV5lkAd4Uzn5xUXH/bL0XV0kgtOPrRbQy9VZ4F/KwJ2gBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=34PGHi4ZASlMsMKY9IZLODr6Iq6c1zIV2cey2lj8960=;
	b=vSriygmLSyS1XZYRk/Zgz8v28SnHETwtBQYSX2CqIYI9mdGFteqW/dYLGHC3b9FhPHC1
	 u9RxQ/jxyX6y9BSPUrSVtzEDeibC0xf2TKXrYgYId6fglcNy9RbQI5oGXDSLgTZtyUkGF
	 vt/sWYZIer8zHTahlg2EcMVHL6zobS6Z64q2UDKy0UdKI3QnUVF8sABvjQdnIjKq3crLR
	 BjKgHHc1G/cxAfRstgJOUwx68OMzl9Cs1ALjCMqB3p9ucULNaI5zLJddvShenloZbWXJQ
	 drZ6twfjUwbCZB7wOYJzB9j7kICxG03QKd2t+DGVPLRQ6JqkPYkItSgd8KIXPcFIGjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FddA0z13;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797D3606A31F
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 14:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 797D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FddA0z13
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce46f965939so673514a12.2
        for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 06:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798467246; x=1799072046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=34PGHi4ZASlMsMKY9IZLODr6Iq6c1zIV2cey2lj8960=;
        b=FddA0z13h3vtUThZiQshh/SRRS9Q58P+QmMnbhF2PswYc7PYSy/6+MkEaPoyfgl9Ql
         cx7ay8Z+uydxcGKrwFLYN4Ie80EkfwNjn7cQ0rCYnSzJ3UMWSiEOrYi1RCg6WS/1YwhO
         R071CU5LnmnNCmmtB1swDN9nbu1xfwOSja/c4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467246; x=1799072046;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=34PGHi4ZASlMsMKY9IZLODr6Iq6c1zIV2cey2lj8960=;
        b=rw/I5qOK6Ee5EI3VHSChf9bof/7lXURUAJhaiKfdfQ6HzkN4TR9F0ldI9fCFyYtiW3
         E/jeo3yrNTHAu99oHbqQmWpqeXPfrFj9fE553Ick4GoH+O30k562uXfcN/GXdVzpRKBv
         9ruYtrNwfMP3XyvaU8ko1UxMCE5+YtBCZoWsdXsTmoQYtPYnW4G43LFH7gIbJVNilX0W
         HLbGjsJHYuOQHU7bkIkKW8Al8fWBLqwsgLFQHMfSVFFiGxrGafWzjJOhltU2wb9KPaQ5
         VKtWL3vez/lOM88GtRC9Y70XddCfpeuGRil1eti2lxHcrac+LsWFBWc0HbbsjF8qOJjb
         ilzQ==
X-Gm-Message-State: AB4q+uHvxDpqselAIYKEuNu+mDInSo+VXSlEvgHRILYKDVdYTHz8N/Ll
	8lK0mNkUZ8Hd+gdxSoBkILmJ+Ua7WpYl5Gj+f3/i5ve9sZBtR4bZ9kD0KNeI2cbh27CSW82ucKH
	3ppE=
X-Gm-Gg: AZFdTZeANHM9TP1q0taZVFbvOXN7x4WTvkbkHNgVM3LES32bipjA8OfynanGxUnK5Ly
	bEyfl/QB0F0NO6L7muX4wgmSE4j3UvzFBgTWTn/hFTZ0VErjgY0XvR+xAdTAqYB5RXmvIcAcWv+
	0jjzPMRAtqwZHBFXNTWzAVJ2Hm/cE9GGko3Fba8NzmRrSdgm87QZDCjCwln4TLNK2SgR2D8OGQJ
	Khcyg5C3mTWma0zghWbLpJlqleFCeLjppo8VnFfh2xCEc4XsKgP42U6UjDCtrE8Qcyp0HW/FQzo
	AfiF3apJJWPfHYMgEJmXyohE5TvCREGaMF44mSumQPsKerkA5Bnvpyv+YQPCNkb36TthhkypgsU
	R+R4xZCWc7NzwCFA4huzuQrGzzGCX88cjOXBiPGQovlTd+u7ezN/35XGmIVnvm1P2n8eLMzhzNB
	rEgreiNCJz7xbdggF5co7zGnKauK6ukKpQ2UW4/x0ZQgacHUjHSPD4mpwixMwhISGxOymc09GEd
	g85uOBnu+mcwHuz2zcFUf9iRJz7gLg0C+/D9ZHQPZCBXnlNf6UhHgnUzJI0DHcvZtyXdmFdYvw0
	q3pym0veWzJDFZSARWv0We7AQzYFgylgJ5BKByLY+zjasCOXI9lgVPV8qJuZx8qDxWJ/WkrID6e
	LUk7dgmoklc6a
X-Received: by 2002:a17:90b:4c0a:b0:3b9:b54d:2f20 with SMTP id 98e67ed59e1d1-3bbbaea03ebmr16567561a91.2.1798467245705;
        Mon, 28 Dec 2026 06:14:05 -0800 (PST)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com. [74.125.82.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm41916383a91.14.2026.12.28.06.14.05
        for <linux-pci@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:14:05 -0800 (PST)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab8092b33so8264562eec.1
        for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 06:14:05 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:387:217d:98d with SMTP id
 5a478bee46e88-38b2795968bmr28827618eec.32.1798467243760; Mon, 28 Dec 2026
 06:14:03 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
 <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-2-d3adc44b5934@chromium.org> <sashiko-outbox-290269@kernel.org>
In-Reply-To: <sashiko-outbox-290269@kernel.org>
From: Fei Shao <fshao@chromium.org>
Date: Mon, 28 Dec 2026 22:13:29 +0800
X-Gmail-Original-Message-ID: <CAC=S1niauVQXuUxJj7bEqGdG8k9ZggONhGTzyOFgPVezCsx1-A@mail.gmail.com>
X-Gm-Features: Aa3M54p6xjxLKy61OI-4rsH_ynKrR9mWts289AHyK4BFLrlAVH4UVPn6U265UTY
Message-ID: <CAC=S1niauVQXuUxJj7bEqGdG8k9ZggONhGTzyOFgPVezCsx1-A@mail.gmail.com>
Subject: Re: [PATCH 2/2] PCI: mediatek-gen3: Allow MSI and INTx IRQs to wake system
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 7:06=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] PCI: mediatek-gen3: missing IRQCHIP_MASK_ON_SUSPEND on MSI
>   and INTx chips
> --
>
> commit 71cd355a2f9b1df070a2e2422fb31ca87ee988b4
> Author: Fei Shao <fshao@chromium.org>
>
> PCI: mediatek-gen3: Allow MSI and INTx IRQs to wake system
>
> This commit sets IRQCHIP_SKIP_SET_WAKE on the MediaTek Gen3 PCIe MSI and
> INTx irqchips so enable_irq_wake() succeeds for PCIe devices during s2idl=
e.
>
> > diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/=
controller/pcie-mediatek-gen3.c
> > index 6c1e124e72a42..4ad4e3b5d5c55 100644
> > --- a/drivers/pci/controller/pcie-mediatek-gen3.c
> > +++ b/drivers/pci/controller/pcie-mediatek-gen3.c
> > @@ -613,13 +613,26 @@ static int mtk_pcie_startup_port(struct mtk_gen3_=
pcie *pcie)
> >                                MSI_FLAG_PCI_MSIX              | \
> >                                MSI_FLAG_MULTI_PCI_MSI)
> >
> > +static bool mtk_pcie_init_dev_msi_info(struct device *dev,
> > +                                    struct irq_domain *domain,
> > +                                    struct irq_domain *real_parent,
> > +                                    struct msi_domain_info *info)
> > +{
> > +     if (!msi_lib_init_dev_msi_info(dev, domain, real_parent, info))
> > +             return false;
> > +
> > +     info->chip->flags |=3D IRQCHIP_SKIP_SET_WAKE;
> > +
> > +     return true;
> > +}
>
> [ ... ]
>
> > @@ -785,6 +798,7 @@ static struct irq_chip mtk_intx_irq_chip =3D {
> >       .irq_unmask             =3D mtk_intx_unmask,
> >       .irq_eoi                =3D mtk_intx_eoi,
> >       .name                   =3D "INTx",
> > +     .flags                  =3D IRQCHIP_SKIP_SET_WAKE,
> >  };
>
> [Severity: Medium]
> Should both irqchips also set IRQCHIP_MASK_ON_SUSPEND?
>
> pcie->irq is registered via irq_set_chained_handler_and_data(), so
> suspend_device_irq() skips it and leaves the parent GICv3 IRQ unmasked
> during suspend.
>
> Neither the per-device MSI/MSI-X chip nor mtk_intx_irq_chip implements
> irq_disable or sets IRQ_DISABLE_UNLAZY.  Without IRQCHIP_MASK_ON_SUSPEND,
> suspend_device_irq() only lazily disables non-wakeup child IRQs, leaving
> their enable bits set in PCIE_MSI_SET_ENABLE_OFFSET and PCIE_INT_ENABLE_R=
EG.
>
> While the controller stays powered during s2idle, a non-wakeup PCIe endpo=
int
> sharing the controller can still fire MSI or INTx and spuriously wake the
> CPU out of idle until lazily masked.
>
> Adding IRQCHIP_MASK_ON_SUSPEND to both info->chip->flags and
> mtk_intx_irq_chip.flags lets suspend_device_irq() mask non-wakeup lines i=
n
> hardware, while resume_device_irqs() restores active lines on resume.
>

I intentionally left IRQCHIP_MASK_ON_SUSPEND out of this patch to
focus on fixing the -ENXIO error from enable_irq_wake(). I think it's
cleaner to evaluate it in a separate patch once it's actually needed,
though I'm happy to send a v2 (either squashing it into this patch or
adding a third one) if maintainers prefer to include it in this
series.

Please let me know what you think.

Fei

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-mtk-p=
cie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org?part=3D2
