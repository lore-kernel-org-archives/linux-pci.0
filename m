Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798464626;
	b=osp/94svG3QGhskhBQKz2OvY7ntGR6akv5R4HwIdgy2jgbOn3RlQRUcGsKIzbeISXDWT
	 pX51O61x0YJVAWR9HwMQV8roTO/GGO2BIzKHT82zn5d4eASHGC4VgTPoCkQZNc5UuGpGC
	 uGxjOlpbv/8ioXz0puekV2qYRmntzdcKWI7wC3bJ9yPablBZFbO8GalpPOsQXQyuXwaU7
	 GB+2CF2KEQspVDTR067YsTO/v+t/fuoRmLoLXi9aF/ERXVIp5cdoGxq1i56jbUyxED9pd
	 VRfAlpEqvMwJaPlcMAKf6Jd6ibPIDqfvvt5Qv5SCHrMSMyi+VmwTxaT867sM+4DFpjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Smq+qbnTdxw0AwZiFgmwye+MVxLWac5g2SY/NHG3x18=;
	b=4deQTnoZi7HO+LGPMyrJRnH+ZElmMVzK8v7oppdPNn40Ba6tzKdf4JxgQLTwpPwDMoyV
	 Sd5ike/EeEZlRwl6DFwjVoaIvVAURmR7dUVANI2rY/+Uk0JQ3LDVktWkzPr1iXZr9BK81
	 j+5XolpXTakkvw240yYy/EpzM5xpdCJVe9OkPTVtOwdY5zYvH//EdLtKvrjuoKNaOYidV
	 VOiCA3EP8UxMsd/1K2H2cdr3l+irrJbmuhUZl2xuWa4ligNo9A78qqU6h4RUURmBFR2vP
	 lQ1TBwn4uZEFhwpmYjr1fv7Ku0NRvBxNmrlrXxBLfC37SCjP36BTkiBqiYgjn8hZgow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UH5LjXg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CB6606A31F
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 13:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0CB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UH5LjXg
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f1579078b9so2135231f8f.1
        for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 05:30:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798464624; cv=none;
        d=google.com; s=arc-20260327;
        b=WBKngWUr9Lo9fHyxe97/mjE0ltqMkGlT58NXHxvKlKKuKWysnr6yxr321hIksuFGPi
         BNIyh6FfJCEBCqypQg+PYbLCUXY4DgUWI4dggD41Imb2tsumVJtZN2lNu/6xr03FPQcz
         gg9RWjavReJnAbQb16aTnTpIsLD7N/WQa1D+ogV7Kp6M7MqqGGTwNvhKOsS96zWUgxMP
         UvJuKHVfqnHZ2ZTBWEDKKQfEd7Qj7Z0HZvyf/bNUOgeJ1e/l1zyrc4I28t67RJFyAOkc
         jjhdibhiffCLEx5C3tZ+XI4+dF3ezRhvDEwqMcMOFB9GGzNLV5yjXi+JlgO6NbApygAR
         hmiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Smq+qbnTdxw0AwZiFgmwye+MVxLWac5g2SY/NHG3x18=;
        fh=1Tlef5t/LE2POetHr/bdIfo1/E4Wc41DD59+jFF0sVU=;
        b=cFE1oBzynLHo12lfdUv+VolNzyapX63+tKQDeggminrE67mWhFIJN8t8X1yDAd2Hj/
         Amo+Mw50OJbgfCnOkMSOUoyTcmkNQMYECCOTGJEaJgzGED8UWOL9xTp9CVJqrqRYiI/T
         eurMQAMA+aPvfj3vdyp1ieKTVPvhfsXneULMFD37v4jFvdBrnknQ9WkcIxdgtcXPeEuF
         uQ5zIYxytTvQPju95bLqinZJ0akl0aXU3DUr6n61ESbbNAbc94QLL0G7sopPoVgE2OSJ
         aAqirDeVjQ4Tf8aFkmlyx4HeCVYTi/3fUOHDAjkbyzZcfHYzdM48a4AIJOiNGHuNqTb/
         ak8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798464624; x=1799069424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Smq+qbnTdxw0AwZiFgmwye+MVxLWac5g2SY/NHG3x18=;
        b=0UH5LjXgmpxCjS7j43O0DhAcum/YLtE74NaiBdE4/O+3STNrHtC1KmY8X+wD41LHjw
         MJpbJDYsPNOP0AhMtmslMDmuVK5CLBO2nL4syAy/lvgEv7hAiXZqkFt7I0X8Uy3VcK9L
         PFtyDYD/7JYQ6IQ687ejmr9P2dwpcIAmpDlH1DZ4lQQdBL5ywgIhS9G7aMNdO7IM3889
         PKwWBHp7Y7jQOMWbNFRYhUK2X1UTq9QdSpGWf2b6MCc/xKZP8YDXTl6igIBw/JMF60ms
         MjrXJcvIx9l0V1iIH5F3oy/mlirYMQadUvKEr1+8q2y4LP89bW+7W8XAULQcCUPEfRzX
         o7DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798464624; x=1799069424;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Smq+qbnTdxw0AwZiFgmwye+MVxLWac5g2SY/NHG3x18=;
        b=fwCLP44ol+g3du2qlZxOeKwk9lXUVDKhtHc5SvjsL0Wa3WyDsLUF+XNJAiOgW/4Z64
         ecqML3LfZJ1Z3rX0yAfS/9b/polMsaydZwOSLKuCp9ZHoOckRQAhU/vd/wCWhyz7/U02
         tuXrmUEIydS66O7ZTdXYKH26HnX5eK0btFvT5ZQz2O9HfAlPHn4Mi1hKBh9QHvlyajKr
         uwdO3NcH8uvPNioWGQ3IHytLs3W+9mlgAXHT0cXblwhxmj049vA1JiT9ZDPeCqWQ/CAG
         girRfMfUPXXSju0d4f4P+VN2LNl+IQvg+cXJOn3LwlLNIsNcGEtJoXaJNoYcVSffmxcb
         aXHw==
X-Gm-Message-State: AB4q+uFdLlQDE6LnTJc3/tlfDDZFr6D44V3ozI/Gi+vekqZYUF7jWe9P
	f8pAl5tM1VhdhLozPMTDQ78f8BocsQT84e9KRY3OrEv8qDIyErK04zOUjI2Ee9fQWTRPpxqoK6t
	KsbehJG8NwiUqoYrzftGX/dEeGPKHzLMtUC45Q5k=
X-Gm-Gg: AZFdTZcKo+GmO4lzCsG1DO0l421glPHSgemB9+HI3aR771U9CAy23YpU6M2TCKfpX86
	xFklxk83owkNj14a6A4b5Vu3fu7i28nFE2ygVVHt9uJkC6SDeXw5sj+Iaq0kz9dBy/3wFBr073W
	XnGpoBDFEKct0BZlGvjN9kmfrXN46Vm2fT5fyCwoeZulw/t/NSyVa8FQNplLBsb+1BL8TPSPb4b
	iP9CfAuUPZ/hLVFLg0LRzMvkI8EDLzsJDwssZLRNY0ka2P9a/FOvfDS1+vD2Sbvi/fWvzp2Vzyv
	TS0bIhZPZhlG2wbZqZ6gPrwk40lWcY9BEALbEAuW8DKV9z/QMwfbT7dUtwuTsayRLg/cPxAOSMR
	H7wMycYtHvDU7kn7WJrZD8rbSlYRIH1WDlMfZDAy8YC3n2S2F3WjdisvOIHbnYLb3qP7x2lx8dt
	fA8cmYLe3DztHZkB+SxVwKU6pStcju1HO+nme1g1oONxWjdOs00STThJxQH6UZ9WI2ajyFmNN5H
	xy4zPM1vFzqHWTID5GXpqFCPYwsW4lusOw3FVM+0g==
X-Received: by 2002:a05:6000:2c11:b0:4f1:4b35:5406 with SMTP id
 ffacd0b85a97d-4f14b355502mr25011799f8f.32.1798464624123; Mon, 28 Dec 2026
 05:30:24 -0800 (PST)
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
 <20261227224658.152862-5-prabhakar.mahadev-lad.rj@bp.renesas.com> <sashiko-outbox-289843@kernel.org>
In-Reply-To: <sashiko-outbox-289843@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Mon, 28 Dec 2026 13:29:58 +0000
X-Gm-Features: Aa3M54ojffOj4QeHlYvY5rVtI3I-oyuyh_Ylvs8NeAfAdiLkTUJiKgzruYVNpjk
Message-ID: <CA+V-a8vehD8d1PE23ozUA13-r48eVfR_35txEUXV9edHZ9yX9w@mail.gmail.com>
Subject: Re: [PATCH 4/7] PCI: rzg3s-host: Configure RZ/G3E XCFGD10 register
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 10:57=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] PCI: rzg3s-host: rzg3e_soc_pcie_init_phy() omits PHYREG_SEL
>   write
> --
>
> commit 7cd8a8e76c884084e265cc65d5b053eafde387f7
> Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> PCI: rzg3s-host: Configure RZ/G3E XCFGD10 register
>
> This commit adds an RZ/G3E init_phy callback that programs the XCFGD10 PH=
Y
> register during PHY initialization.
>
> > diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/con=
troller/pcie-rzg3s-host.c
> > index 1edffe0b90fd9..551206bbb1531 100644
> > --- a/drivers/pci/controller/pcie-rzg3s-host.c
> > +++ b/drivers/pci/controller/pcie-rzg3s-host.c
> > @@ -1392,6 +1392,26 @@ static int rzg3s_pcie_resets_prepare_and_get(str=
uct rzg3s_pcie_host *host)
> >                                                             host->cfg_r=
esets);
> >  }
> >
> > +static int rzg3e_soc_pcie_init_phy(struct rzg3s_pcie_host *host)
> > +{
> > +     /*
> > +      * Enable access permission for physical layer control and status
> > +      * registers.
> > +      */
> > +     writel_relaxed(RZG3S_PCI_PERM_PIPE_PHY_REG_EN, host->axi + RZG3S_=
PCI_PERM);
> > +
> > +     /* Apply XCFGD10 configuration */
> > +     writel_relaxed(0x05dbb800, host->axi + RZG3S_PCI_PHY_XCFGD(10));
> > +
> > +     /*
> > +      * Disable access permission for physical layer control and statu=
s
> > +      * registers.
> > +      */
> > +     writel_relaxed(0, host->axi + RZG3S_PCI_PERM);
> > +
> > +     return 0;
> > +}
>
> [Severity: Medium]
> Does RZ/G3E need RZG3S_PCI_PHY_XCFG_CTRL_PHYREG_SEL written to
> RZG3S_PCI_PHY_XCFG_CTRL before clearing RZG3S_PCI_PERM?
>
> In rzg3s_soc_pcie_init_phy(), setting RZG3S_PCI_PHY_XCFG_CTRL_PHYREG_SEL
> selects the programmed RZG3S_PCI_PHY_XCFGD() settings before disabling
> register access.  If RZ/G3E gates XCFGD overrides behind the same bit,
> omitting that write leaves the XCFGD10 value unselected on probe and resu=
me.
>
RZ/G3E doesn't have the XCFG_CTRL register. Its PHY register map ends
with PCI_PHY_MISC at 0x2A00, and 0x2A04-0x2DFF is reserved, so 0x2A20
isn't implemented there. On RZ/G3E the PCI_PHY_XCFGD registers drive
the PHY's XCFGD setting pins directly; the manual only requires
PHY_REG_CLK_EN (PERM bit 1) to be set for the write, which this patch
does.

Cheers,
Prabhakar

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227224658.15=
2862-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D4
