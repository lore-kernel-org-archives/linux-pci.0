Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798464849;
	b=pmF8u6wT4julYo3OHX0QYBHZ/gGrQN/eSwYq+oQMMtrb5MBd6cl/NAftTVAAuU9FWD3B
	 9IqCaTTW4tUr001uJmwTNvbGPRt93L7iYI1FLafjRHZDBZqO/LSzq/e8yHf8a2iSBdyRq
	 ah3S/ZHMow3nLJ3MW+3iqPDtS9zacapoBILrVuYzdXK4bXlBw8Vc28Qn+BwbcJBkvKvx6
	 XBfX3rmwEQTjhabp1KVefQ5nDch7pwZhzBgvdfnfWHW+1BfCQcyEVwCGRuQqss97ZquJq
	 Ry/k0sRLP8Y/3EgTsd6ZMZEnH9PL8V31JuzIu3TXnDJQSKAUoPBI7JapTbnYzNDgqaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=+QNOLdlGxM/7ZhO3MKfM7EAjRWjRB4O1OkjNgx0BKlY=;
	b=vrlUPl6qdhCt1+a1lv+zY4ovHdWqp3E9crc7K3H5RUFI2wDJvCuvGD5ub87aUE72i7Zq
	 F7KCDyTy5aiIVt8JrNnjVyChEJolpKgQr8cbq51RAibwGfKvtNLEzj719uss7SfB7hhpZ
	 PQyKHrtKzaR3N21oEGaIkFHFlH59DgU2jPkG3rM7UvFLymWZF0aEdwhmppEZY9J31e6qK
	 lwN2JB8TGNzOBOX4R/7Rf5cWtUj74BkzTVoKDoqeaYdOZgJsnNVRC4NfEqxThUniowuI3
	 5ObGuXK6JlwyoYwT/+BObCqMP69bVpD/VP4I6wgLNwJFxOjSSKoGfZ3fYu+dAJ8mNLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRuCmvMi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6F2606A31F
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 13:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F6F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRuCmvMi
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso3086891f8f.0
        for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 05:34:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798464847; cv=none;
        d=google.com; s=arc-20260327;
        b=JJdQt1cKF7CNrM5HS8X3k4atsB3G5R6YvRfKr4K6xhwolz2KH8sY14M18Qe/kz8w/i
         wqRWrWBWllILhO5cPQmpiprXFYodmc9WrEc8n7UvRqhEmcGPY5urO+U25w2AztqD1X+o
         pRcWYb/2fF9qIy0LWP/DyF13Hk4jFjWD1a2YOtBvJ081/rKqg74nBDwd+puxvDW6N5bc
         MyqifVmBLt3nWs8F6rr+ZUnT9Lgi7/hDvbkQftlxJtPi7LwpS1SFmrgJv5ve9qipgNZS
         CiB/rZpQV7BhMj/nie8ItJMuRHcLKdR2WGp+qp1CgY7BQ8x41f3SXXQjaKP1hAQnJpXq
         F11Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+QNOLdlGxM/7ZhO3MKfM7EAjRWjRB4O1OkjNgx0BKlY=;
        fh=1Tlef5t/LE2POetHr/bdIfo1/E4Wc41DD59+jFF0sVU=;
        b=qk0hLw3qiufWCtB+dK4VVB299cJVqNz7q9dxi/PYx8WYVDzvJhw62URjkq/QGuD0XJ
         ufU+Ggi0QvP/ejsuApKOafa/fNcNk9g76wZGY8u4JWZG3IY8Hmj5S5sJ1H1XHza6xSWs
         YHFPZ470xlohnZiRXwR0PUJSsa+iLjWskJCJvyJw0GNNiKlIRiwz5iYvwpjFyNk4FxC4
         hgw1lQ7pNXRcOSCJ0fMmzLD1hozWaWFsw7mgoQmxDJV11IHVPwCN8HwWJWkOSdBFdugr
         NUqFqPVgY/gMxoH86IG18rpcBrbojw3OaTUSg015kR4vdC+bX+BcgGw74mt5BP9t7qaW
         3SPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798464847; x=1799069647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+QNOLdlGxM/7ZhO3MKfM7EAjRWjRB4O1OkjNgx0BKlY=;
        b=bRuCmvMiJBGXn8yazXIke1NUWvSP1U0jjjJpYdzKq0gIdkg3XnhvDo5A+GyhK1IqYK
         Jf3M8PK9JOLPyRNJNUNNg5HqNerFJFZbt4KN0wzj80wk6b+LgQuHpMlC7z34mEITDgte
         WXS/z5H7gKJ5XBK/Hoq8GbEvn2z6z1zrdJseO9sINZcqROhf0h9/nCnjrZb1EXzQ1M7m
         r2qsyRjZYRstA6POCpDXVmI2koa7liPaXHDV+Gbn5y3qbxjE79NcNNFcyh+g0Yu4mE+z
         U+Cqc9tuMSVbGLDd9WCWkCqnN6BLMVQUwTNFOjC/Yg6enhT5kJXsejHsQM5nSTk/kypF
         ElJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798464847; x=1799069647;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+QNOLdlGxM/7ZhO3MKfM7EAjRWjRB4O1OkjNgx0BKlY=;
        b=fUSBJyjh7HadbFdbeJbQ76xSIp/DkH8I0aVyWEWx2cn4GgjFh/zsm/Y2Rp2rcv/ZPG
         I7cmlD4ZL8ty1mToV17q9+bYsP0/Dy0NiZ9NozNTVk6Vb6nvRjXbpvNnyKOdrvQH9Waw
         Yn87iFeujA/pMztO1dLwzmQ9qVP13vCdzk5PGlPEYhZFxWJu93cTwl5hSe7v1HlX7eY0
         Koklj1Qljm0PF9cu4zpJQDM5Cf1xlbGUR7ucoWJoCWaiurF5bSaOEkGFeREKQNpD7o85
         fCyR7Nl9YB1wxQIvIJjBpfbSe4uFH3akyk8sEkdTDMDGIshDsazuti6Jj/K2pex0CxQB
         gd1A==
X-Gm-Message-State: AB4q+uERg/Re03i2wexIKwnO1NgxMPCmk9Pm1plgJZ7ZDHdhdJfKSqZY
	DQ4paG3La9jgpfw+2gKsOqFvPr+34i5wTbKVdPQJJPCKSunPls76WCafcBd6mQENeMVUPwn5MnW
	rmAyiAwlsOnoHlMdtpjcxVVJ2tvFmrozF7Avg0ds=
X-Gm-Gg: AZFdTZee6FjKhvqXi4bs89/fU/PrhxDdcdzOTh2zBfAGRGfQXtmaoV9h18POHXguELv
	EeZM/tlTiubmvacFcfYhoZg8+rNGokh7LhIr79K4E2bygn3dGZofNCBuqboXA4dPkPdbsWvV31f
	ww/10/BIvDnajaEUt+v56540YqOLq2nk2GW5BSLnTmdJdM93KPMSV0NpKrExZP0LOsIHfh6t7h8
	J/h12S52H8Eb9kTBkBt4E7Jfr/8suNzAv1mDLSIT7ZqXlbvfVivfBP3k3Vc49xpUTeWbCHu1fND
	d9RfvmfJ1TrOXNEcplviCHdhCKxPcIfxd9W+HMsAGjWY+gt6XscSfAdiQn5oR2JhTwwviRGBbGV
	UrpNSmRSdeunL3FQNRRRRTgWvlA7dlebcJagVxVKMi4fAgAWUfwX2Jr5/1Pf/MvcJ6lcxroPhhr
	xLPUUDyEDQMb7D13zqtqXdIkKs7WC1L0ClJzyjhU2VYzRj6+fw9JyG3++2j/YUbSFdVceIC7Iu3
	p0vFW1AFQDTFXDumBxe5N0SC+XNN9s4QzYqMkF0KQ==
X-Received: by 2002:a05:6000:41c4:b0:4f1:532c:4822 with SMTP id
 ffacd0b85a97d-4f1532c4b58mr14648552f8f.17.1798464847344; Mon, 28 Dec 2026
 05:34:07 -0800 (PST)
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
 <20261227224658.152862-3-prabhakar.mahadev-lad.rj@bp.renesas.com> <sashiko-outbox-289842@kernel.org>
In-Reply-To: <sashiko-outbox-289842@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Mon, 28 Dec 2026 13:33:40 +0000
X-Gm-Features: Aa3M54piveZUnecSCRGNMy0bqSdjVsYfZ71bR5v3_cTeiyAJhw2xupNPwWICct0
Message-ID: <CA+V-a8sYLJSTv_CxhUVSReC6nD3Tap2ZK4XSWSKNn_6394HwBQ@mail.gmail.com>
Subject: Re: [PATCH 2/7] PCI: rzg3s-host: Add LEQCTL configuration support for
 RZ/V2H(P) SoC
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 10:56=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] PCI: rzg3s-host: rzg3s_pcie_config_init() writes 4-lane
>   LEQCTL in 2-lane mode
> - [Low] PCI: rzg3s-host: rzg3s_pcie_config_init() overwrites LEQCTL RX
>   hints and RsvdP
> - [Low] PCI: rzg3s-host: raw magic numbers and offset-value table for
>   LEQCTL config
> --
>
> commit 276cdc0c86862da70c07dc35b8e6235945a55e03
> Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> PCI: rzg3s-host: Add LEQCTL configuration support for RZ/V2H(P) SoC
>
> This commit adds a per-SoC LEQCTL register table to rzg3s_pcie_soc_data
> and programs the RZ/V2H(P) Lane Equalization Control registers during
> rzg3s_pcie_config_init().
>
> > diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/con=
troller/pcie-rzg3s-host.c
> > index 0be786a987004..313ffea6a57b9 100644
> > --- a/drivers/pci/controller/pcie-rzg3s-host.c
> > +++ b/drivers/pci/controller/pcie-rzg3s-host.c
>
> [ ... ]
>
> > @@ -1219,6 +1234,13 @@ static int rzg3s_pcie_config_init(struct rzg3s_p=
cie_host *host)
> >                                                 host->num_lanes));
> >       }
> >
> > +     /* Apply LEQCTL configurations */
> > +     for (unsigned int i =3D 0; i < host->data->num_leqctl_entries; i+=
+) {
> > +             const struct rzg3s_pcie_leqctl *cfg =3D &host->data->leqc=
tl_config[i];
> > +
> > +             writel_relaxed(cfg->value, host->pcie + cfg->offset);
> > +     }
> > +
> >       /* Disable access control to the CFGU */
> >       writel_relaxed(0, host->axi + RZG3S_PCI_PERM);
>
> [Severity: Medium]
> Does this loop write Lanes 2 and 3 LEQCTL (offset 0x1c0) even when the
> controller is configured for 2 lanes?
>
> Each lane uses a 16-bit Lane Equalization Control register, so 0x1bc
> covers Lanes 0-1 and 0x1c0 covers Lanes 2-3.  On RZ/V2H(P),
> rzv2h_pcie_setup_lanes() supports 2-lane mode on Controller 0 and
> restricts Controller 1 to 2 lanes, and both pcie0 and pcie1 default to
> num-lanes =3D 2 in r9a09g057.dtsi.
>
> Writing 0x1c0 while RZG3S_PCI_PERM_CFG_HWINIT_EN is enabled writes past
> the Maximum Link Width programmed just above into unimplemented HwInit
> space or an adjacent extended capability header.  Bounding the writes by
> host->num_lanes would avoid touching unimplemented lanes.
>
Agreed. The RZ/V2H(P) HW manual only requires PCI_RC_LEQCTL1 (61C0h)
in 4-lane x 1 mode. In 2-lane x 2 mode, only PCI_RC_LEQCTL0 (61BCh) is
written for each controller.

In the next version, I've dropped the table. The registers are now
written per lane pair, bounded by the Maximum Link Width read back
from PCI_EXP_LNKCAP, which is programmed just above from num-lanes. So
in 2-lane mode only 0x1bc is written.

> [Severity: Low]
> Can writel_relaxed() here clobber the Receiver Preset Hint and RsvdP bits
> in the Lane Equalization Control registers?
>
This is intentional. The HW manual's initialization procedure requires
writing 0808_0808h to the whole register, and doing a
read-modify-write would not help here.

> In the Secondary PCIe Extended Capability (PCI_SECPCI_LE_CTRL), bits
> [6:4] and [14:12] of each 16-bit lane entry hold the 8.0 GT/s Receiver
> Preset Hints, and bits [7] and [15] are RsvdP.  Writing 0x08080808
> directly zeroes those fields instead of updating only the Transmitter
> Presets described in the commit message.
>
> Using rzg3s_pcie_update_bits() like the neighboring PCI_CLASS_REVISION
> and PCI_EXP_LNKCAP updates would preserve the Receiver Preset Hint and
> RsvdP bits.
>
> [ ... ]
>
> > @@ -2139,6 +2161,11 @@ static const struct rzg3s_pcie_soc_data rzg3l_so=
c_data =3D {
> >       },
> >  };
> >
> > +static const struct rzg3s_pcie_leqctl rzv2h_leqctl_config[] =3D {
> > +     { .offset =3D 0x1bc, .value =3D 0x08080808 },
> > +     { .offset =3D 0x1c0, .value =3D 0x08080808 },
> > +};
>
> [Severity: Low]
> Could these raw offsets and values be replaced with named PCIe
> definitions and a lane-based loop instead of a static offset-value table?
>
> The other configuration writes in rzg3s_pcie_config_init() use named
> register macros and FIELD_PREP(), and include/uapi/linux/pci_regs.h
> already defines PCI_SECPCI_LE_CTRL.  Defining the Secondary PCIe
> capability base offset and looping over host->num_lanes (2 bytes per
> lane) would avoid struct rzg3s_pcie_leqctl, the magic constants
> 0x1bc/0x1c0/0x08080808, and the 2-lane overwrite above.
>
Agreed. In the next version, I've removed struct rzg3s_pcie_leqctl and
the per-SoC tables, and added:

- RZG3S_PCI_CFG_SECPCI (0x1b0), the offset of the Secondary PCIe
Extended Capability, used together with PCI_SECPCI_LE_CTRL;
- RZG3S_PCI_LE_CTRL_{DSP,USP}_TX_PRESET field masks and
RZG3S_PCI_LE_CTRL_TX_PRESET_P8;
- a lane-based loop in rzg3s_pcie_config_leqctl(), enabled through a
program_leqctl flag in the SoC data.

The value is now built with FIELD_PREP() rather than the 0x08080808 constan=
t.

Cheers,
Prabhakar
