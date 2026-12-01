Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796124311;
	b=aMthALBdGcsNCBAT7Z8kl0wbXGKLsW5VziRZqzqqXpywNh+j6WPL+ggSOWYlo9WtQMu5
	 g2lnTNFPbLiDjo4Fmum/KfqoOSi06kIMV6+14AmYcawmgz2QPMq3AaS6kpCuZj5ms+zu5
	 Qpz/utcaOKP5RsN5mmpqt47gUh42CHdm0OZ/lUinD8qqyTcW25quGIoLS8+YpHDi+7NWV
	 IfUK+rl5V5mvjOb72KAQ9tdp3FQ2fYsEVD+aLo7Y3RtcTwYnOLtervBbvG2jjTpWtW/qD
	 Pl7ukcqzAMTzv57VzQ5yXMgIEJXV2QwXQbG8P9AyGw3gKt/8SvwCITFQCZWwRQmHyZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=INmvP/zcfJmj5hsLZ/0Rwk+18fvRRlTNGyJAbGMavCs=;
	b=vOZE4DCWIzuIazP4+Xa7X0XNQW9ZYSxg+3DD7jukrLduDzcYLje8hIuZiE68gUeKVjPI
	 0zsB2O0uSm8QGM2nDV/m45D5rNv8ZcNkVTiiXfGviPufsbitt87rvUpffJXtJU+xVyg7l
	 xSnz3n1yTv5aeF3RNLIaXwJ7aG12gxajAsIMcmhl6DU4tiicBg7MthAhkfjJc2pwcPiZY
	 GoTB6kSO9ZJQjn2I78KOrdkI0KCv3Pl9vMT0ZZ4ouAcorByMnmfwKbF4e/aMUZ/38r/ms
	 OG7A19b3A9wJjzilt02j0f+HTE3Ik0tuZ0c7rKQJ5NM76st3/NRRA6ux1bIGoRBn8bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWyj50Ls;
	arc=fail smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA814606A325
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 11:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA814606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWyj50Ls
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67da7d18f2fso13130849d50.0
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 03:25:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796124310; cv=none;
        d=google.com; s=arc-20260327;
        b=kxSyjj7e1tZfjRqYqHNCNYz193+BeeCFFJuF2tP1f7DZsdn9ZyNR3xTgursKGIjW33
         3S05562HExGw0feWT5u67Q3IOup7GHLwpVEmWeaJxsegRIZP8QelCj+19jiyc854R4t5
         b7PdWIXRKNAeMrV6Cl475efz1fNUHGtlZGOFrQNR9vGwj0Xnbn/mkb93AuYYXIod9uB/
         UxXP+4fTUizhnqxWoooOZhwqbvh4OvVj8yLGPlZnQkCWxfuI3HwwlBbbj8ay9FMdqVw0
         JCZh4CbcLCB3umasNuqBejiAYu/LV9j16aL45m8sodQgr1+6p7PKHS7AgewBN07HC0pz
         T59Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=INmvP/zcfJmj5hsLZ/0Rwk+18fvRRlTNGyJAbGMavCs=;
        fh=1Mry8SZ2/zdrvg//hs9CvDrp7D8EMlDFkNfMnDDgS+g=;
        b=WMjDsj0yAuWOPXqpZ2encE+m2S4xgbXa7BX2g8KQqz6eJjO+sSXuA8zccOYX3wQtK2
         Uvwtr78WxePobgBbNm/poVKrVFdPARNmgJ6JYZeCSHDan1h8tON9q3RHvDgNukpCoG99
         6OqixEj7Ko+r4/sTMqDspmZp7aCI9U4TccaMPhqhkfkoWH3oFMGoZSAsB0cnrwuHhpXk
         Y9vUQ60BRa1wHzmGPORxiFEJwK/qhG4biZvgrMIGvcnFe9n5Lj73x0DwTCPRSJfmj5oz
         9sFSZz3a/3JC6DfZDQyDuCOZ9QkY8EX+71wEFz0N3cVJ8WBOcmdDGWBfId6WpyOT5T7Z
         +rNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124310; x=1796729110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=INmvP/zcfJmj5hsLZ/0Rwk+18fvRRlTNGyJAbGMavCs=;
        b=NWyj50LspuDosWdz/ye18nzcGR6TKqV0NlOTZ4zvPCFuv2btzUizPgGcy0oTIPsWHm
         t1MMOhK8bu5++61Y/3W9v7bv0/WfkBrBOhxQMJPgudGGJCjlrfkyH+zABl9cxMTsCdNZ
         p34oGmwuJiKvN3vmv5ydaoah7ZWcfJl08GmpxWaS4qLjID4HD417/8vJfJcP55+PFh0U
         WG2UAsDVolqzTgZw8CJ/yl6KmjdyWnsVmMTc4Z3ML1hdbVB0eqa8E/eS5AqPzwr37Zch
         yNaIl9dUqAK7zSasqPZZuQgI6LIaEyzJyU9z1s7OvU5igfGdCgLylT5V9YMOZoCLlxN8
         bC8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124310; x=1796729110;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=INmvP/zcfJmj5hsLZ/0Rwk+18fvRRlTNGyJAbGMavCs=;
        b=ax02Wn+NW595UXhoWQT4e7VZcRJVGgmCl/yfSQUkMxYumkZmb3W7hVPhbn7iQohOSZ
         zxhChRV3YbYSxRl1WkiGbewbu8dglzQzJFUh4abRCV9xHcOImVKsQbgxUEOSm+l+fmu1
         NR/v3s5YIQzIUoQ1Jr4cmizwUWMnLtSK3Tv2UVE13hmnNJsUK+H2FwD/UEFbtjHFLBvL
         B/9uAzHQeLLC4/vzW9CelQFJjyTXcRwlodyf0Udo3kWXqj/0GPHrawAx3JDzRxwJj5L7
         EApEpvmdrc+5BNlG6Lrw8E6OGy6kqt1l93TmI3YrDU2+WdhLu8/cJTcEYnpaySS9uBUw
         E/lA==
X-Forwarded-Encrypted: i=1; AL+hErFTGY68t3OLmF/XLZ5idvtehN8KzQi7EKVvl5tzA+VvTDvz6h09mApfs6E6k7l+Yvt40vbHCHjy48M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WA2F/AJMIh4PWSE1H3pEzVGXXCdgPKvb+rkXhIrVPAlBiu7HH
	dLnkKj1Nhz82vqY43+TWceFDPyBcEZmTo/EfFpLVhF5qlpl9eqUZuoHJoFistGRtUbnolfXCg8f
	keZ5Pp7tky1zlXmaALVRvEHeB0vQQDi0=
X-Gm-Gg: AZFdTZcy/kTQmmqRrT5qyKYDn5ZRj/wibgvP9i4RW8l/mqnH5tGGN7ZodppR/bOeYkO
	Ye8stY9brJx5R2Itvg/8ZlJm9GEEqTKqHlgKuN4QOK71a7VNGrDCuKfW1cCM/yxmrfuHAJUL+GF
	r2CgFUMcjFH6ahU6+XhYNrJsFoXB5kn53oR2H2icsDjsyS4XtqIkYugRoiRhjtnyN9dDKuiHU+I
	1kQUF/+im33jnYuzzLHZT6vrftBM8vCSL4kZAebwBO16DYNjIfwY8VqWwfaGnZ/sk0NqEXfiN71
	Yz3p3YuTosm88EMsouyjLIizGAbJXey/QpQKpSzWTE+0aM7+7p7EIY4QV8VrH6frw7cDNufwBNP
	uZCLei65yYEJOycv4levzzphgks486v9O7UiCSnjn8fDvVp+TE+1l8KhMEGzzqwII0LPw
X-Received: by 2002:a05:690e:d86:b0:67d:a565:a57f with SMTP id
 956f58d0204a3-67dec2bc8b0mr14227070d50.6.1796124309668; Tue, 01 Dec 2026
 03:25:09 -0800 (PST)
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
 <20261130204048.GA368348@bhelgaas> <CAGn_itwO87x6L-eQ_9v-1PvXmf9ncQTOB1BJApNqdD1SMJ08pQ@mail.gmail.com>
In-Reply-To: <CAGn_itwO87x6L-eQ_9v-1PvXmf9ncQTOB1BJApNqdD1SMJ08pQ@mail.gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Tue, 1 Dec 2026 12:24:58 +0100
X-Gm-Features: Aa3M54r3IRX50FyYHpMyYJTcqSR14EzI3w4tzhP3ENPqaqgoBuW9a12fR17XuIs
Message-ID: <CAGn_itwuYHvbM3WsrEnams8jpkHwnPveBbrDLYguKA1MKSi68A@mail.gmail.com>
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

On Mon, Nov 30, 2026 at 9:46=E2=80=AFPM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
>
> On Mon, Nov 30, 2026 at 9:40=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.org=
> wrote:
> >
> > [+cc Jonathan for wpcm_fiu_probe()]
> >
> > On Mon, Nov 30, 2026 at 09:34:00PM +0100, Anton Protopopov wrote:
> > > On Mon, Nov 30, 2026 at 8:59=E2=80=AFPM Bjorn Helgaas <helgaas@kernel=
.org> wrote:
> > > >
> > > > [+cc Simon, Ye for possible similar problems in pinctrl-rockchip.c]
> > > >
> > > > On Fri, Nov 27, 2026 at 10:19:13AM +0000, Anton Protopopov wrote:
> > > > > The syscon_regmap_lookup_by_phandle_optional() function returns N=
ULL
> > > > > only when the property is missing (-ENODEV). On other errors it r=
eturns
> > > > > an error pointer. The j721e_pcie_ctrl_init() function checks only=
 for
> > > > > NULL and passes an error pointer to j721e_enable_acspcie_refclk()=
,
> > > > > which uses it as a regmap. Propagate the error instead.
> > > >
> > > > "Properly" in the subject is a noise word that takes up space witho=
ut
> > > > adding much value.
> > >
> > > Yes, thanks, not needed.
> > >
> > > > IIUC this avoids issues like a kernel oops when using an error poin=
ter
> > > > (-EINVAL, etc) as a regmap pointer.
> > >
> > > I will add this to the commit description.
> > >
> > > > There are only five callers of syscon_regmap_lookup_by_phandle_opti=
onal()
> > > > in the tree.  wpcm_fiu_probe() looks right
> > >
> > > Actually, I think it also stores an error and later dereferences it i=
n
> > > similar way. Probably should be something like
> > >
> > > fiu->shm_regmap =3D
> > > syscon_regmap_lookup_by_phandle_optional(dev->of_node, "nuvoton,shm")=
;
> > > +          if (IS_ERR(fiu->shm_regmap))
> > > +                  return dev_err_probe(dev, PTR_ERR(fiu->shm_regmap)=
,
> > > +                                       "Failed to look up the SHM sy=
scon\n");
> >
> > Yeah, you're right.  wpcm_fiu at least checks fiu->shm_regmap for NULL
> > before using it, but obviously the error pointers are non-NULL, so
> > checking for NULL isn't enough.
> >
> > > > and you're fixing this one.
> > > >
> > > > The other three are in drivers/pinctrl/pinctrl-rockchip.c, which lo=
oks
> > > > kind of suspicious, or at least too complicated to verify at a glan=
ce.
> > >
> > > Yes, 2 of 3 look buggy. Should I send fixes for all of them?
> >
> > Somebody should :)
>
> Ok, I will send (tomorrow). Thanks for brief replies!

Sent. This patch grew into two patches (the second is not related, but
fixes the same functions and sashiko was blaming my patch on this
pre-existing bug).

> [...]
