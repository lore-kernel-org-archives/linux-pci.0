Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796070857;
	b=fCnuhYpEPuQu/T1o8+d/oFfmQ7UACkzkyFjKtNRk3SsBAKQT+ZupEaUjd3r5SWN5PPy+
	 TVIXvmRxsa4izOumLJLzw8AqA5c1Od1UJXkCLQczdAxWnTkrRsgED0cXCHEfWr+06pdwq
	 zRMH86FW4P5WuEqYIG7t1KZJSP2E88OVp3oMiptnlaxmzUnQYtDy7x/aILga3bhxUQ+jt
	 Bdr7bKyYgaWxWVi+GZ0ndqexnnZxc3DiAHglp9z9R1MMlSzO+mQe741lXuu48Xf6F2DyK
	 yC/hEejLxK4OnslzyWtMOp705BU5Eah+DqhBCLgprSTw4TNca3vo66IFc64NGHLGpLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Npdb+awPj/E7wopvo/A2y7wvWzGDpA479SeOyg+yUeU=;
	b=ek7Vu1Ty6/GvlaqMxLa+e/OJKzzhLhqTKq6Hq2V0LE5w+YY5MbDj1/k5x4Pic1U78RCD
	 +Ok156ggPgHYDlZj6UkwC3JA78T0QWe8bFfVfwko+TFTdvbHtdH3VIvlI9HMX3NQt2Yxz
	 VioT/F9ccg1ON6/Vf4vGsaCgoJcgoj8AHnnZ97WRutM6xJ7p0srOBQ4gRZzYyNoxcB2zA
	 1mzI2DR7kb2+kimejmmLNZAwpwDp9uy0HKtCzr7gH9zNXgqxh8iX5Uc02Ul69wSt0W7at
	 f5WpXh++8jZsioMLKZEmMQjbNekCGCpKob1eiwkgNDU1+KWew96t2es0G/3dShKvsfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHqx4m9+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A544606A31A
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 20:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A544606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHqx4m9+
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db1f6f50eso11468797d50.0
        for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 12:34:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796070856; cv=none;
        d=google.com; s=arc-20260327;
        b=BFgnxNSDs9z8Tl9jD09zwHHdjmrph9KgjSWlcMK4iKT9dkI9sglUhNgRi00DXsPT+X
         nrUAe8hK836UicIvqTVqdVoH570Xlj1FRGJF7dGXYTliy46bVbFzNDBR2dSPJVSzSgAy
         B2HLjMDvFvhhP/DH2cYOhXbH5lbMO7V/sFSXh1hMhnuHHQZZyKav4NO4hKmsL9pqTXLK
         7mekX+QD+eC18cXIxqhuI6OVNHJKDT/cOvBG+Hkx4qAYDwOs0UfxLzakA5Iga/zPN/j+
         J08a6t+x0gI/gP3XS83bceil63FjhiWckWr+67/tW7UGKEkAnGTWdsvgCzdmQcyU+9UH
         7g8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Npdb+awPj/E7wopvo/A2y7wvWzGDpA479SeOyg+yUeU=;
        fh=EqJKzqZZWyjOY44eDiayT1QnFY7dI5tX/qJ1h0msYn0=;
        b=iHkWX9rjCFnEyVMZxGgviRqDWe/h6qb3hMmxXG+s/2aImO/ruRuCTpuFZj0XvNuedH
         MVNR9POm9xIxHy1QV9de3N7TY8fZh01jxCseZ9L6TqGbJgH/IFw34J7KGFMh953OyITh
         MtKwtI2ND/OJd25MsShS1gr82jM9rEOD1odJ5Rzlv/NbLTbVQN4B4hR0ZTxgbW9YSGzX
         vrt7WsJWItNXFWmshXdlkBBXcbNXbIgkQNSoN8fgI04tWJuv7HeuF1AOiNifuvbMidmS
         TzNC/FeIiFh+dzGZapGK8GBUKqK0fKCSIV6Riu5BW231En+pHKF3KC1J5Yn0IAVAOmzs
         ZlKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796070856; x=1796675656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Npdb+awPj/E7wopvo/A2y7wvWzGDpA479SeOyg+yUeU=;
        b=VHqx4m9+mu63L/gNFhJ3XqykZ84rdjH9nJR8npwSz7MbnanxU553mtZYQl/xkXYFld
         kF5h/z3YAUtjQP9Q/H2vRU6c/Gb62vaXEzAv6F0U6GY8qxffYDxRY3py1Z2xhUYCAYsC
         eEwd7cTJkT7iYQUjX8SNSg5PjuvCwRtYxQNMp/NthqqpRcuPbaozr7vxYHWD7DbWqSis
         rigieELGRruzviJMuumPDkPcmMO7jqNUuqLFV74u9W/i73IBSQFKNZk3o6gvK38oje9/
         i0gHg8SFQMDZl6ri0yXPa5y+31TKzNir9IsaKppM2Ysky+ADuoWUAj9oFVgHpu2pgixx
         AZXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796070856; x=1796675656;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Npdb+awPj/E7wopvo/A2y7wvWzGDpA479SeOyg+yUeU=;
        b=SIzHugLkv5C/VK2sFj5R4D5UHi6ne1JlUj3GQGaBEWcKao4BlUA6kzaiOe29V5PlHM
         c/kLJ89Kx9MVvtbrgT71hsnObMToHvpQ1AF3qnS8030/vkO7WPdiAfqOPiOVisxk/CVK
         COYI+cQ80yGBNZZBtsU8KxNvWy+T2Ma0CEtAXrLsK3//rhn+ET2ea0BxVmcM2oquMhKb
         xp63JX8dUuIzPIXDyxiIoY0pZd1yBc6iDDtwEM60P4lE3joZXNM14EpuR1644vCPrA28
         IPaJaHcU6mu3rEuHl14PGI4H0emsCc87jHGC9nCQL31+4OOj47lTbGkUq+avwX8AyYPP
         u5qw==
X-Forwarded-Encrypted: i=1; AL+hErENIfcYqJR5VYffEijRHW9iOep9khfocStsQMndXgFH1fTqr7l8ObIkPhAjExomrc9vynFNf6645Vs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/no7wbIXv5K14SBjDKirSwIt9NQgUtzpx+yFl2ZtgfulaHQ7uR
	JEp60S6RaPHbP75FwEvY+BFKYrBanm461V1yeJ2xDHGpLu2Zkl0wU447ATmh5jndflcGx93No9H
	o1P445lypsTPOhj/QuuyPhI0MRY9OYu0=
X-Gm-Gg: AZFdTZfcQDyBKynDz2yjakp8ReRCy55W+evo1kzUzJRVieGuBEtoMl/ZkeZXC+mGzcG
	70EtsysE6Olm5lwatIF9kRag/JYncNsVhGgPziPZ/hOmb78fM9DpZjLH5R95/G4BIakGxE2wjPA
	5rRASWpGzdiWvFwXaNdld0egr0u1Gf2Gv3ZAa1mPD1yGXdkZRYssJKomc9BHx/YNwVEg1cjN+fF
	j2Tfo3KHD3B6Uz+oh5XGQp5d2HPg4baZS2DtqXLdP8DdncyUTXiJ9t4PA73743VZLJXt0j8UMOZ
	0pnzOKkXtKr1aYuI1l+x24KxRa/qeknY2OXMjxD+vEkA94EriS3X/4rZCs7+gJ5zeqvOZanPRNT
	lMR2FJftRv+nbQ+XGUdYNFveD6YwoKKwwhAy7K2GzPRW8qQErUMIOctvXxxXjvlXJGME=
X-Received: by 2002:a05:690e:4511:20b0:671:26c4:3ac6 with SMTP id
 956f58d0204a3-67df43fbb7fmr10043610d50.37.1796070855473; Mon, 30 Nov 2026
 12:34:15 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127101915.1348807-1-a.s.protopopov@gmail.com> <20261130195911.GA249424@bhelgaas>
In-Reply-To: <20261130195911.GA249424@bhelgaas>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 30 Nov 2026 21:34:00 +0100
X-Gm-Features: Aa3M54oRN6C0kjcWE1hHFLcYho2QDWANRvgyKxHbUdUEY51_KpbVLyyjtURDuAY
Message-ID: <CAGn_itz0tqcGeSwLE_4QnH1WcgPwXACzjucSG774j9p+tpZ0mA@mail.gmail.com>
Subject: Re: [PATCH] PCI: j721e: Properly check the error of a syscon lookup
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Vignesh Raghavendra <vigneshr@ti.com>, Siddharth Vadapalli <s-vadapalli@ti.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Rob Herring <robh@kernel.org>, Aksh Garg <a-garg7@ti.com>, linux-pci@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Simon Glass <sjg@chromium.org>, 
	Ye Zhang <ye.zhang@rock-chips.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 8:59=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.org> =
wrote:
>
> [+cc Simon, Ye for possible similar problems in pinctrl-rockchip.c]
>
> On Fri, Nov 27, 2026 at 10:19:13AM +0000, Anton Protopopov wrote:
> > The syscon_regmap_lookup_by_phandle_optional() function returns NULL
> > only when the property is missing (-ENODEV). On other errors it returns
> > an error pointer. The j721e_pcie_ctrl_init() function checks only for
> > NULL and passes an error pointer to j721e_enable_acspcie_refclk(),
> > which uses it as a regmap. Propagate the error instead.
>
> "Properly" in the subject is a noise word that takes up space without
> adding much value.

Yes, thanks, not needed.

> IIUC this avoids issues like a kernel oops when using an error pointer
> (-EINVAL, etc) as a regmap pointer.

I will add this to the commit description.

> There are only five callers of syscon_regmap_lookup_by_phandle_optional()
> in the tree.  wpcm_fiu_probe() looks right

Actually, I think it also stores an error and later dereferences it in
similar way. Probably should be something like

fiu->shm_regmap =3D
syscon_regmap_lookup_by_phandle_optional(dev->of_node, "nuvoton,shm");
+          if (IS_ERR(fiu->shm_regmap))
+                  return dev_err_probe(dev, PTR_ERR(fiu->shm_regmap),
+                                       "Failed to look up the SHM syscon\n=
");

> and you're fixing this one.
>
> The other three are in drivers/pinctrl/pinctrl-rockchip.c, which looks
> kind of suspicious, or at least too complicated to verify at a glance.

Yes, 2 of 3 look buggy. Should I send fixes for all of them?

> These were added by:
>
>   63113d4fce6c ("pinctrl: rockchip: Add RV1106 pinctrl support")
>   dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
>
> > Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-a=
cspcie-proxy-ctrl" exists")
> > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > ---
> >
> > (Accidentally bumped into this while working on BPF stuff.)
> >
> >  drivers/pci/controller/cadence/pci-j721e.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/c=
ontroller/cadence/pci-j721e.c
> > index 822602836b12..fdae51e368e0 100644
> > --- a/drivers/pci/controller/cadence/pci-j721e.c
> > +++ b/drivers/pci/controller/cadence/pci-j721e.c
> > @@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *=
pcie)
> >                                               "ti,syscon-acspcie-proxy-=
ctrl");
> >       if (!syscon)
> >               return 0;
> > +     if (IS_ERR(syscon))
> > +             return PTR_ERR(syscon);
> >
> >       return j721e_enable_acspcie_refclk(pcie, syscon);
> >  }
