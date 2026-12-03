Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796307663;
	b=APpbFs776EIy/iWvpe82+8lyNYHEb3fdhwcElL5ECublqaAH3wTRrSOMon1mVhHH92kk
	 GBzTbqic+rMhm/yCRH1Jr0JnY2PsbtTiYTSU+tkuxsXnch4PXQMkbUz2AzY//wGLhsbDt
	 kVmcMFNq0XTIrSp71jjM6Nss7HabA7vNEjx8y5fj5GIx702TAGR8TiQOu5eiaXnbaWNLu
	 X4RHJTAtfHT1LaTourqIsAOffVQXDBCCokjoxfnc03tnYZfCx8g9rZlkGP4G1FWfvakec
	 yqiyQz8Da0Qm+F3JdXVGXUZ47U/w9x7IvbI9O0dYLOUhWeOztHx3aiOhUwNb0FTR27w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=;
	b=WceT2E4jZINlFyIgMAB7XgL4ZxegKgtCe6zrN/D9INNj4TMbpcWG4aaQqHh9PiqaoCD9
	 0okq/8w7zrSVDgwNNPDGIsVdE85CNcU0Jc5NPqy4F0LraiBP7QApQrbyy1noKr1Us0X3X
	 SKSetkYAaocV4y0lDT/n/Rb/aAXb6jHYItw1fdW1eXr/Z6sLOZLgdTCV5HAU+eKuHKTl7
	 MPLX8ZnZ3gi7FD66zdjY2PNBqf6HR+IcmxiKdLv1WwCBR23qLoJ1UFZmsuT8MEspCoU1n
	 PBo9QR+ShyU69dmMtHNq+D1EYzH8Mul5kgqP4kqpl/aEF2KHsACOyRUjplh8VW4YDGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6zL0Vr5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5287606A333
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 14:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5287606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6zL0Vr5
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so22192947c88.0
        for <linux-pci@vger.kernel.org>; Thu, 03 Dec 2026 06:21:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796307662; cv=none;
        d=google.com; s=arc-20260327;
        b=UNJE4az3obSE4SIR/eH64g1LggBXul0OvkRr8q5iUPoPk0mmhNgrAmyBpgmQCUrEFR
         x8HUDVt/j4E3QVLP5o/FTJE6AMHO56uXYkI7Rzgp/R9Icy+Z9xAFvoXuWYtmd6RYloyk
         kA/Vdgo6NCw7fs3hpy51lxvjCpENOzQz+5T9Q/AjyAjlrIQejC0AMat1qzdkUlM0flXd
         UMgp4o0T0op7NCFmQ902xJ9AuylPDij7QLwvYhVJnR3m/z3PGRHwGLD/U0beSxGy1U/k
         GajTlD9ofLs9EjJHlJy8Qu6DoqMe1CFEB4/rMhU6+T3fj1Hn0F3lwVhYgdkvMdWrRSYO
         aQ9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=;
        fh=lgyS/zQammm5i/v7XeWdhmrbs/GepM10ygD3VtB5dcg=;
        b=HnrvbGd0Lwf/P0SgmO1mkB0IYTi5P1tAoUJ4m3brJMGwW0ITfB1R/7qA2IOLrCwzjt
         tM+LfDw3FjAzFwRw3qp7MiBHnMa2clspQVKhtUD7kxEl/uBheVCAaPaJFuW8o/coSzsZ
         zncj41VeSBvq7uY2/FAZOIhBasJOuqkmYzkBOZHY+wIsxXWy4b3nB4bzm/X/tj7B5+RM
         dm3xkDDjQiYRNPjjtCwEYnm7+YZ8uKPUjCOuyPuVLjk5EYpWOqzynGLiAwk8EaACKJMD
         tRaaIHNeBjDQwUKRygzu4YodlIDcFbSocsNcp9kq9S4f5lhz4coV0mXney9/arvCO1m9
         fo+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307662; x=1796912462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=;
        b=i6zL0Vr5Ocwg/lWFcYtsAzNtIZwHDW6It1ZpxaMnIDIn+5NvkzO6fwf/tMxxvK5K0m
         TBA4DPnzYjVb5y6j4vYkYiz5ok7Utk4r59SiL0OJTpWJGlbs7lXTgTY8IAWvSa+uZUNS
         QXWwh/v0MRJqYEpF+auATukhmM6E9h/KNM91jyPW7nHxFmQOEn8ghcScneZy9ErIQ4v6
         F66q8dBw8gOlqIUB0s2MD2V2reqBTCOjdR7vW4dGMw6mBS0gAMbrhubfnDIfX+d5btg2
         cay4d5oMw5rsJHI9KZBumahJ0ew7QAznwzxqP0aUX+rR1phc/g3f/6U2WBo3ePKOT1Q7
         laWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307662; x=1796912462;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=;
        b=cJwAbmevpyKnp00miqWJdd6T4fxVvsyaeWbUGD8tdpY5gy7t9gtAz2C6ZE7eM3gO/b
         jrvzJX4Eqv7BbLJNKtqAzR/7fGPHOpRzbk5WwRZGHaKsZfLpq3yY+Fd2iU32mP6zEi2a
         Q+pHidCLKpuGqhyYFzdqRqIqTW+eWKxJQ5CILlRVHNolzJ++iRhnyOh36+/3zd2XoKhV
         gIfHJv97lDg55ZQj8Lb3VxySx3fOYvo7V927Nh5ePVFf99iqw3R/JpMQWAuoWf8RunVy
         VtDvG9r5V4bhYtvxIN8Glg+7nl67Qabz+Y+g7JF4qkf+nJMCoFio1TP6I9oaFERBoN5T
         kQ6g==
X-Forwarded-Encrypted: i=1; AL+hErFMxGm33c/STMdfUQtKM/HxGMz+pm8pcDJKIhFnCgOD97MO5UTSOhmtXcXQdzgLvAT3sXS5Rj1iRbQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vwwLJXUh5flN4VvbR4e4AkLtPCFWyQA3Y8A2LQ4nnBlirrfEG
	sLemaIpomK7UxB/8ls/eiXb+VbHfdGdsUwzCu8fomn2MErk9c7EupMSvNC28U3ixbBAqL6gkzUe
	pZWo2v2ll5CKNbWwh4mpo6jg3+k/mu7Q=
X-Gm-Gg: AZFdTZdi/W23ng6Gzed5m1V+D4n3LTPJ7//NISvO1qvzyF1ZSS6j9T7sHTPUTgUZJ0W
	j2pDkaUGbPMFlIYo0mhfQEridmuxwW4uwPfNdjRMLFm+GHBPe5rGFcC2ZLtzlCqPKoTni0hTyl/
	BzBMWcENbKKwLrzAso5Pc5hJ5GR91C5VNRBM585mvy/Jnq8IeuKnh0ATC1QYywYXCYlXH+tcQCF
	lLvwtWvAc/BbjnxCg3bIQsTZY9uzvBUEg3/+9a9x4j7jBWMZucp0TUQhPA6V0FVuKh7rvWauuCv
	VoI+AaKGrpT3aiK4PaCOMu0KCHJM3ai24TPM43CEMZrdorip6cE7pKcf71jGH02VltqWs6/VkEB
	TYeQUhD4cUTcxGbfaaKB69ergSf8jI0JIsTk=
X-Received: by 2002:a05:7022:1583:b0:1b4:fa58:9d3 with SMTP id
 a92af1059eb24-1b5568ac1e3mr44251585c88.24.1796307661494; Thu, 03 Dec 2026
 06:21:01 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
In-Reply-To: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
From: Sergio Paracuellos <sergio.paracuellos@gmail.com>
Date: Thu, 3 Dec 2026 15:20:46 +0100
X-Gm-Features: Aa3M54oXn9uJ6kXFjuqw_5dvLn5wvoF_k-j1qOg3FxYRd7TctB7Jm7FJ-wSKZyo
Message-ID: <CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFaR50eqS_UxAkw@mail.gmail.com>
Subject: Re: [PATCH] PCI: mt7621: Release port reset controls on probe failure
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rob Herring <robh@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Thanks for your patch.

On Thu, Dec 3, 2026 at 11:42=E2=80=AFAM Yige Jiang <yigejiang86@gmail.com> =
wrote:
>
> mt7621_pcie_parse_port() takes an exclusive reset control for each
> root port and adds the port to pcie->ports. If a later port then fails
> to parse, for instance because its PHY or reset GPIO returns
> -EPROBE_DEFER, mt7621_pcie_probe() returns without putting the reset
> controls of the ports already on the list. A failure of
> mt7621_pcie_register_host() returns without putting them as well.
>
> On the next probe attempt, of_reset_control_get_exclusive() for an
> earlier port finds its reset control still acquired, warns and returns
> -EBUSY. mt7621_pcie_parse_port() only treats -EPROBE_DEFER as fatal, so
> probe continues with an error pointer as that port's reset control, and
> the later assert and deassert calls warn and fail.
>
> Jump to remove_resets in both cases, as the mt7621_pcie_enable_ports()
> failure path already does.
>
> Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controll=
er driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---
> Based on linux-next next-20261109 (630059a5a632).
> Compile-tested: arm64, GCC 14.2.0, W=3D1, CONFIG_PCIE_MT7621=3Dy, COMPILE=
_TEST=3Dy; baseline and patched pcie-mt7621.o, no new warnings.
> No hardware or runtime test was performed.
> Hit when a later root port's PHY or reset GPIO defers (or its DT node is =
malformed) after an earlier port took its reset, or when pci_host_probe() f=
ails.
>
> Independent of Sreeraj S Kurup's "PCI: mt7621: Fix reset control leak on =
PHY initialization failure" (now in linux-next as db7c929526a3), which cove=
rs the mt7621_pcie_init_ports() path; this patch applies on top of it (chec=
ked against next-20261111).
>
>  drivers/pci/controller/pcie-mt7621.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pci/controller/pcie-mt7621.c b/drivers/pci/controlle=
r/pcie-mt7621.c
> index 79f973f8a605..2e5f42cbefb0 100644
> --- a/drivers/pci/controller/pcie-mt7621.c
> +++ b/drivers/pci/controller/pcie-mt7621.c
> @@ -495,7 +495,7 @@ static int mt7621_pcie_probe(struct platform_device *=
pdev)
>         err =3D mt7621_pcie_parse_dt(pcie);
>         if (err) {
>                 dev_err(dev, "parsing DT failed\n");
> -               return err;
> +               goto remove_resets;
>         }

This is unlikely to happen. However even that, reset resources are
handled and removed internally on mt7621_pcie_parse_port() on this
path when reset is already got. Thus, this is not needed at all.

>
>         err =3D mt7621_pcie_init_ports(pcie);
> @@ -510,7 +510,11 @@ static int mt7621_pcie_probe(struct platform_device =
*pdev)
>                 goto remove_resets;
>         }
>
> -       return mt7621_pcie_register_host(bridge);
> +       err =3D mt7621_pcie_register_host(bridge);
> +       if (err)
> +               goto remove_resets;
> +
> +       return 0;

This is correct, though. This calls internally to pci_host_probe() and
if it fails we should properly remove resets.

Can you send v2 with only this change?

>
>  remove_resets:
>         list_for_each_entry(port, &pcie->ports, list)
>
> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47

Thanks,
   Sergio Paracuellos
