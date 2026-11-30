Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796071617;
	b=Xi4ZLEjWDt9kWTy/1etNQmK+NJW4bu+TjNe/d6W+XPcQ7966/mCtaoc/b+83FvCPjB36
	 nLr7fwRl8IBdlc73lT28E8kmB2I5EXfdHntTnY0Q9xeAg4lE01hwlMvR5okBkiCGp89JE
	 e6uwCGSNbZ9EvOsoMBfiYq8goOwkOYb4sAtpmnWvh/kW2V5sfk0El+neLPFuBx2h8w8Q9
	 TDFviQOIZcpoUkKLK2GFPTixKya4oC7bXfqmPAyc7uUoczGvI8qa72RfSXtZxEQ64SUnE
	 kjToknoNXYfSIA/LnGrjusTKwHVmxfTExJ7sCp2i4GlmxcoBu8G6W5RXU2DxJwWAsYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J34UZwSY8MGo6YZvD2+Mi6TCibDeTLDB6hFioApGqT0=;
	b=rlJJJ0rK2hKxZYRLJmR3gM9GdvUFrK9epkWDilOeBKQQ2mJFxr1eLSHmSOEL1D0SvaFl
	 BUdh/8Tlk5LYmAkVK0n+/3zPLYedzPSYxfgfhcIDl3QA/Hy1ehMKhBZHI0wVBcaEI6Xeq
	 3/R0MMNRphxb9ESQwHZNROIHJgmtsjoCReDfrGXrWoR4MZxfBNOG1JqWIR/kZ8joMuPLw
	 drQsdk2RGKG1xwbi0e8CtcdjjjUYLx+ypkwo363QdI3EY7BxyJ7s/0fe1WgZEm3tn/p35
	 ZTdCgl4LimHkxyxjXb50NaMWKLVDz/04kdmEK1PSCVDamgOogQyyW1vcmh8xg04THWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c4Heqj58;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C07606A320
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 20:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C07606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c4Heqj58
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67921b515a7so11210506d50.2
        for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 12:46:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796071616; cv=none;
        d=google.com; s=arc-20260327;
        b=XCJQlEahXETgbeHhLeQ4Brm7URZMFOqExUP7y5pLhQnA+CHz0YN3pdEeaZxGROuES+
         KtetlEzSM3HkkV8gafrUgcsF4VcBO4LPqCYpKDT10glr/zBVUpnLPv4ks45bSMJZgmf4
         i+wG2NpPwKZfObtcWtrvY+/IrCWkeUeeZE2LcfAx0rQ8bE2npFOcjM9HEMZ0hP/8OaKA
         QVk1SHDptHy3lkf4XBQkEj0YVo5kK4pSWYh2xN2zN/N/AK+PfJRE6uIX4wQn7XYuhOp7
         4NVxH5jQJUwx5mifUAftNSVrLBP0YtfMpTJYhsNxMAbZZCOgu/R3uLqJNK+QN3zgYR/a
         qCBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J34UZwSY8MGo6YZvD2+Mi6TCibDeTLDB6hFioApGqT0=;
        fh=zvb1BQzI/Kmnm/FD4gberHu2d+NzTJ7tas+zuLkOs1A=;
        b=hdxkKi7Vu9V5DtKGMNUiFCS9xWMhVOLB136rAkTNeRGgR1SaYaUD2EdtGlFhhNegSV
         ltBmEcdfMiW/Ks4mJwGkbpEFFYFyh4ke82ks5BuWBKtOPyM609sr3Yo15jaQLecMpCvp
         PRcX+BMX2f1F0RqX0IZCsNHsEH9X7DNjgcWnjXvCt7aoUHZZDimscFaP8QN7CTVMjANH
         5UuTrEC2u0t3TsO9I+xMHCOV+FjrS6RYjS8al6J3jx/e12AWXk9tFGrCtvrO4dGBlaXK
         f/pJZADYKt1D9O/8dY/a0mz+rxb0IXJcxlPjNn26AaUPSTCiqPqPsSKyQZprBw1pWaVK
         UCaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796071616; x=1796676416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J34UZwSY8MGo6YZvD2+Mi6TCibDeTLDB6hFioApGqT0=;
        b=c4Heqj58OLOWnnWvQLlRVslGPnmbbjyptgbmNHPIACWf5shRJxgw/fToE2TRjLF5My
         n6xafyBSfWJthEjGjtvIT7tGzrc8cPM5/gigUcw+pyh9zDA2MDJvglt4U+JQeL4kdV/w
         6TZPwoi9PZFKa0wVRqAM/vDkSWOyOPwoUKu+5srYFPJ5vqAHXBaDkZQlbUfixUm9p2Hx
         wNB5/7BPomAfIfAPl539w3LccgzPaAx/Tnf0IrglYMW9aRbBVutnsTmsVlZYjL/4X5CG
         7HEOk6e5GVkkFCu3bQNqlOh1KGriSW4vbu5Yet01viu/RiBtbIJuUGxQFgf0+gAWxZSv
         cFZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796071616; x=1796676416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J34UZwSY8MGo6YZvD2+Mi6TCibDeTLDB6hFioApGqT0=;
        b=l0yw1MidPwGMKtEh8zDyf0MTPb0qXdaWFhceJBHpHurAUIagAJ2TXPmrICB0Unk9U3
         sxun01LBMUY7e256xyL8zZGeQm9JQmG3DN05QP0n2w33+CvEnxBMssdfsCfdNvnvNgEw
         JPOYDGzdWYomiO3ZLeDOX6E5oQds3pppg7Zt2sxs+zlnpKuw6q6l8YnRgduSk1LMeeNr
         SRLP/vgbs9gej2GHP9P17L+h0sRWnu0LW9HUsDLVLVljRH8hhYBp0UTwczPXIt+z9WI7
         vC0caLXQLkQsyZN+pe4BqqDF9iROmvJJrWtTdgaaw4j/LMfzCcBVAQF5elBEw1SFWGFf
         hfOQ==
X-Forwarded-Encrypted: i=1; AL+hErFTG/lF8I5L6sYqCZNT0mljpzqfRN0Wp+9tRfGJdf5aiCiGHNWA0Iu8qb5kgGG/sMcnl7HA0E0oBiY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pbV3S7S4lL4KW2miacAWBXECR4/Ogh2Ku3EFSIEK1LTQQHi3P
	Ga5g4IBE239utT0PsV3b81jHWcV1c/bAhdA7sOpOSmFmRGdWcTa3+4u1CeyKSWJM0nLXvs3DmyK
	o1MXJFgbyNzF+f+KaDizv3PjhlSbhoaxCuHwX
X-Gm-Gg: AZFdTZcvYHdeK36O/S+IK0LapUVKMiGr+lTMoqc9Ak5/XEGa2Z4Em0TXDqZygdFAWcv
	QnkU2H14qBtK0cMDzhNRgmVNT3iTZKxg0MdlcPucUR6o0LTHQ/WvBBfSxqPW/yZLa1a+A1hzVmj
	zCyMnASk1jefvA4jcaCp42VM1y+9gVNn28WFOnRlIqz0b3EcAZZnYsiOjeZq86dIcZS43/BAGU2
	kfJT2edCCdWZ7RNV1PDYKgJ7Z48GbzgJ5cVPjeQvxTIvKPtIFeXiG+CsWc9u0CNk/branAc+pkW
	lj6NBY+H0io+w1Bkch993RJt8BKJ3YGfYQJ4yXsiUaTtyTnqykvcn13aiMTOXRKEz72O0Eyq/rn
	lHhhoTp51IGUbTlVd9hfGbO93fWAu/aP5Vkri6LPogwvFXr2sVb0HtJYnFo2vLcgxdEZBOMDKMx
	8W1jXlP6IkCW0y
X-Received: by 2002:a05:690e:134b:b0:67d:a6b9:dff with SMTP id
 956f58d0204a3-67df43faa4bmr17312138d50.43.1796071616380; Mon, 30 Nov 2026
 12:46:56 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAGn_itz0tqcGeSwLE_4QnH1WcgPwXACzjucSG774j9p+tpZ0mA@mail.gmail.com>
 <20261130204048.GA368348@bhelgaas>
In-Reply-To: <20261130204048.GA368348@bhelgaas>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 30 Nov 2026 21:46:45 +0100
X-Gm-Features: Aa3M54quOGZJ4pTcZEy_93GT1JprsJ5PFTwyhNEdnEyKsursgFioMXnmYUBnC9c
Message-ID: <CAGn_itwO87x6L-eQ_9v-1PvXmf9ncQTOB1BJApNqdD1SMJ08pQ@mail.gmail.com>
Subject: Re: [PATCH] PCI: j721e: Properly check the error of a syscon lookup
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Vignesh Raghavendra <vigneshr@ti.com>, Siddharth Vadapalli <s-vadapalli@ti.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Rob Herring <robh@kernel.org>, Aksh Garg <a-garg7@ti.com>, linux-pci@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Simon Glass <sjg@chromium.org>, 
	Ye Zhang <ye.zhang@rock-chips.com>, =?UTF-8?Q?Jonathan_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:40=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.org> =
wrote:
>
> [+cc Jonathan for wpcm_fiu_probe()]
>
> On Mon, Nov 30, 2026 at 09:34:00PM +0100, Anton Protopopov wrote:
> > On Mon, Nov 30, 2026 at 8:59=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.o=
rg> wrote:
> > >
> > > [+cc Simon, Ye for possible similar problems in pinctrl-rockchip.c]
> > >
> > > On Fri, Nov 27, 2026 at 10:19:13AM +0000, Anton Protopopov wrote:
> > > > The syscon_regmap_lookup_by_phandle_optional() function returns NUL=
L
> > > > only when the property is missing (-ENODEV). On other errors it ret=
urns
> > > > an error pointer. The j721e_pcie_ctrl_init() function checks only f=
or
> > > > NULL and passes an error pointer to j721e_enable_acspcie_refclk(),
> > > > which uses it as a regmap. Propagate the error instead.
> > >
> > > "Properly" in the subject is a noise word that takes up space without
> > > adding much value.
> >
> > Yes, thanks, not needed.
> >
> > > IIUC this avoids issues like a kernel oops when using an error pointe=
r
> > > (-EINVAL, etc) as a regmap pointer.
> >
> > I will add this to the commit description.
> >
> > > There are only five callers of syscon_regmap_lookup_by_phandle_option=
al()
> > > in the tree.  wpcm_fiu_probe() looks right
> >
> > Actually, I think it also stores an error and later dereferences it in
> > similar way. Probably should be something like
> >
> > fiu->shm_regmap =3D
> > syscon_regmap_lookup_by_phandle_optional(dev->of_node, "nuvoton,shm");
> > +          if (IS_ERR(fiu->shm_regmap))
> > +                  return dev_err_probe(dev, PTR_ERR(fiu->shm_regmap),
> > +                                       "Failed to look up the SHM sysc=
on\n");
>
> Yeah, you're right.  wpcm_fiu at least checks fiu->shm_regmap for NULL
> before using it, but obviously the error pointers are non-NULL, so
> checking for NULL isn't enough.
>
> > > and you're fixing this one.
> > >
> > > The other three are in drivers/pinctrl/pinctrl-rockchip.c, which look=
s
> > > kind of suspicious, or at least too complicated to verify at a glance=
.
> >
> > Yes, 2 of 3 look buggy. Should I send fixes for all of them?
>
> Somebody should :)

Ok, I will send (tomorrow). Thanks for brief replies!

>
> > > These were added by:
> > >
> > >   63113d4fce6c ("pinctrl: rockchip: Add RV1106 pinctrl support")
> > >   dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
> > >
> > > > Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,sysc=
on-acspcie-proxy-ctrl" exists")
> > > > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > > > ---
> > > >
> > > > (Accidentally bumped into this while working on BPF stuff.)
> > > >
> > > >  drivers/pci/controller/cadence/pci-j721e.c | 2 ++
> > > >  1 file changed, 2 insertions(+)
> > > >
> > > > diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/p=
ci/controller/cadence/pci-j721e.c
> > > > index 822602836b12..fdae51e368e0 100644
> > > > --- a/drivers/pci/controller/cadence/pci-j721e.c
> > > > +++ b/drivers/pci/controller/cadence/pci-j721e.c
> > > > @@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pc=
ie *pcie)
> > > >                                               "ti,syscon-acspcie-pr=
oxy-ctrl");
> > > >       if (!syscon)
> > > >               return 0;
> > > > +     if (IS_ERR(syscon))
> > > > +             return PTR_ERR(syscon);
> > > >
> > > >       return j721e_enable_acspcie_refclk(pcie, syscon);
> > > >  }
