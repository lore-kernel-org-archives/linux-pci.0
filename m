Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981637;
	b=ZJytLQ6xC7HwGxh0PmRcEIaqDJQh5ZhdLaMoGIvA/UaDATgU+VP988pNpAlMKIoiYUrF
	 VXQ8bc1unfIIOIaNx3QKF5q6zca0u0mdFRvbJDLikKt+QNsxr7xJaiqiKpy8C/LGJ95op
	 yQdrNeGJeLfFiNKQXrO7IgJc4BNvlE1sRyWLz4lIXJv7QIoxL7/W0rSl+AABs42o7hY3U
	 mbrgVselfVi0AdrYiZp/8LMiBYvTv1RU7IA9sxYsmWoH3sc0XE4LPb/xVR/nswhdM8y7o
	 d22bkY6nPy92Nv2H30pTT3ck+wN2Il55vi5BRfSVyqnMndOWEJQUMdj5b3XKMZRuk6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981637;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C3T01RW1YgdqmX/94c8Lvrle+NJ+9dJRt2g3j0JUswg=;
	b=0Wv+3DLes5CYRdeub8SIH9gEs/5H8KjMzwKRHlZ7tL0wmy3X7wW0fqdKKKceE1VcHvE9
	 caei0bAABtN0kZ5kSwswxtUkDxR7Tnwi8r2RDkM5g9xIXUiST2ds8BxDwNV/7sw6Imaet
	 /iFd/nyb7lY84jeGaZeQ43fHi01HIWYLNbieMXtQVfBCa+I7LlADa8k+jiXl0+6ohKOEg
	 wkhWVMjrC7e9qZQGAH6CpHSoaST6pMaWeZAsr6yMdyHIC3Itzdbx0v1enbD3f4rvSNF6k
	 3X4hsY0650qD39awRacA9cy9jvbs/894a4coCHZZx7kb1BX4URNfKFHktR2HMfxzQ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=baSVHhlv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE247606A330
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 09:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=baSVHhlv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98B781F00A1B
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 09:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981637;
	bh=C3T01RW1YgdqmX/94c8Lvrle+NJ+9dJRt2g3j0JUswg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=baSVHhlvgU7VwVj7z0w8Modg5nnVJc05G93c7vaRTLnL5HY+cZSLtIkGgIsw2BKRk
	 +Rotn9lCyJ9bgwNxce2ga02cgzyGkX24jta/YTZ0lmwpeUqKkBzxrk8oZD/x3j4nG0
	 lj89TQjAmIkLOiDUCtcGDvEPRZoQG1cRn+/ZHaCFMppkSQHPMfv5XWcaqArxkr6Y3X
	 xkEOUXXY6BZE4tQohH9YvRXvUbi1hR9gNURn6EkSidPC8IhBXyRkf5o3VrikdB0k3o
	 uvNWCVAi1aU/axOH+EBHnJ6h8qVfr5horVSX5diDqmukvTQ2NeBWjOSFqiWNsApmRN
	 Hd/nU0HOdZiYQ==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5273da69b9so134681566b.0
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 01:33:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEARS7b9iCtMKhSvcDSDP+5uI7ADjKDqsNrWs3BhlBRGA4YeF5bChYgNeKvwJv1wXS+otsa7gBRb40=@vger.kernel.org
X-Gm-Message-State: APuU4Z9N5NzaqtC8QyhexdqfsA0tpvHgTiTONXEUOaciRhpzCauGjVKh
	eRg2Tf7YPgUsgBLgj9M+socDs3N29RmL7dsoAXTpFDtn68YqOtakG77JVLg9BEOpxC1iBdrXBFR
	/1wWoFKjRbeNkZG0XcTiA4LZ1MxLbIjc=
X-Received: by 2002:a17:906:478d:b0:c51:9abe:f3b4 with SMTP id
 a640c23a62f3a-c55d0cc2dd5mr132056966b.6.1796981635886; Fri, 11 Dec 2026
 01:33:55 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-ari_no_bus_dev-v6-0-855e75237600@linux.ibm.com> <20261204-ari_no_bus_dev-v6-2-855e75237600@linux.ibm.com>
In-Reply-To: <20261204-ari_no_bus_dev-v6-2-855e75237600@linux.ibm.com>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Fri, 11 Dec 2026 17:33:44 +0800
X-Gmail-Original-Message-ID: <CAAhV-H5mx+d=+hz=wsTAvf0X00Ggi1QmXCDLkBS5L1PsSdCrSQ@mail.gmail.com>
X-Gm-Features: Aa3M54qcmHTqRTqce64917rG37lmg6Av2luDgpLOfn7joo_7havnWab5nAVB_7U
Message-ID: <CAAhV-H5mx+d=+hz=wsTAvf0X00Ggi1QmXCDLkBS5L1PsSdCrSQ@mail.gmail.com>
Subject: Re: [PATCH v6 2/4] PCI: loongson: Handle missing function 0
 explicitly not via isolated functions
To: Niklas Schnelle <schnelle@linux.ibm.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Jan Kiszka <jan.kiszka@siemens.com>, 
	Rob Herring <robh@kernel.org>, Juergen Gross <jgross@suse.com>, Ajay Kaher <ajay.kaher@broadcom.com>, 
	Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Thomas Gleixner <tglx@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bibo Mao <maobibo@loongson.cn>, 
	linux-s390 <linux-s390@vger.kernel.org>, loongarch@lists.linux.dev, 
	Farhan Ali <alifm@linux.ibm.com>, Matthew Rosato <mjrosato@linux.ibm.com>, 
	Tianrui Zhao <zhaotianrui@loongson.cn>, Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
	Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Gerd Bayer <gbayer@linux.ibm.com>, 
	linux-pci@vger.kernel.org, virtualization@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Niklas,

Sorry for the long delay and thank you for your patch. It works
generally but can still be improved.

On Fri, Dec 4, 2026 at 10:14=E2=80=AFPM Niklas Schnelle <schnelle@linux.ibm=
.com> wrote:
>
> Since commit a02fd05661d7 ("PCI: Extend isolated function probing to
> LoongArch") LoongArch indicates support for isolated PCI functions. In
> later patch proposals it turned out however that the real use case for
> LoongArch is actually a hardware quirk where a PCI device has function
> 0 disabled. At the same time some Loongson systems can't handle
> probing for PCI functions blind as seen at the link. This is however
> required to handle arbitrary topologies of isolated PCI functions. Thus
> interfering with the primary use case of isolated PCI function probing
> on hypervisors that pass-through individual functions.
>
> Detangle this mess by introducing an explicit PCI bus flag for the bare
> metal use case of missing PCI function 0 which triggers the same
> behavior as current isolated function probing. With the bare metal case
> handled stop claiming isolated PCI function pass-through for LoongArch.
>
> Cc: stable@vger.kernel.org
> Fixes: a02fd05661d7 ("PCI: Extend isolated function probing to LoongArch"=
)
> Link: https://lore.kernel.org/lkml/CAAhV-H6qqppoX_G5KrWmPor16bXfvNTE2x8Xx=
6yajAYPqxpigw@mail.gmail.com/
> Link: https://lore.kernel.org/linux-pci/20251014074100.2149737-1-chenhuac=
ai@loongson.cn/
> Signed-off-by: Niklas Schnelle <schnelle@linux.ibm.com>
> ---
>  drivers/pci/controller/pci-loongson.c | 16 ++++++++++++++++
>  drivers/pci/probe.c                   | 22 ++++++++++++++--------
>  include/linux/hypervisor.h            |  3 ---
>  include/linux/pci.h                   |  1 +
>  4 files changed, 31 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/pci/controller/pci-loongson.c b/drivers/pci/controll=
er/pci-loongson.c
> index 6c0b7a3f4ba0..6241b8038fe1 100644
> --- a/drivers/pci/controller/pci-loongson.c
> +++ b/drivers/pci/controller/pci-loongson.c
> @@ -252,6 +252,19 @@ static void __iomem *cfg1_map(struct loongson_pci *p=
riv, struct pci_bus *bus,
>         return priv->cfg1_base + addroff;
>  }
>
> +static int pci_loongson_add_bus(struct pci_bus *bus)
> +{
> +       /*
> +        * Some Loongson systems rely on PCI devices with
> +        * a disabled function 0. Tell common code to keep looking
> +        * for PCI functions even if function 0 is missing.
> +        * This does not drop the checks for ARI and multifunction.
> +        */
> +       bus->bus_flags |=3D PCI_BUS_FLAGS_MAYBE_NO_FN0;
We can only set this flag for the root bus.

> +
> +       return 0;
> +}
> +
>  static bool pdev_may_exist(struct pci_bus *bus, unsigned int device,
>                            unsigned int function)
>  {
> @@ -317,6 +330,7 @@ static struct pci_ops loongson_pci_ops =3D {
>         .map_bus =3D pci_loongson_map_bus,
>         .read   =3D pci_generic_config_read,
>         .write  =3D pci_generic_config_write,
> +       .add_bus =3D pci_loongson_add_bus,
Put .add_bus before .map_bus is a little better.

Huacai

>  };
>
>  /* RS780/SR5690 only accept 32-bit PCI config operations */
> @@ -324,6 +338,7 @@ static struct pci_ops loongson_pci_ops32 =3D {
>         .map_bus =3D pci_loongson_map_bus,
>         .read   =3D pci_generic_config_read32,
>         .write  =3D pci_generic_config_write32,
> +       .add_bus =3D pci_loongson_add_bus,
>  };
>
>  static const struct loongson_pci_data ls2k_pci_data =3D {
> @@ -441,6 +456,7 @@ const struct pci_ecam_ops loongson_pci_ecam_ops =3D {
>                 .map_bus =3D pci_loongson_map_bus,
>                 .read    =3D pci_generic_config_read,
>                 .write   =3D pci_generic_config_write,
> +               .add_bus =3D pci_loongson_add_bus,
>         }
>  };
>
> diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
> index 9a178e0e5f7f..bbce3756f8f8 100644
> --- a/drivers/pci/probe.c
> +++ b/drivers/pci/probe.c
> @@ -2861,6 +2861,18 @@ static int only_one_child(struct pci_bus *bus)
>         return 0;
>  }
>
> +static bool pci_stop_at_missing_fn0(struct pci_bus *bus)
> +{
> +       /*
> +        * Function 0 is required unless we are running on
> +        * a hypervisor that passes through individual PCI
> +        * functions or the bus indicates that function 0
> +        * may be missing.
> +        */
> +       return !hypervisor_isolated_pci_functions() &&
> +               !(bus->bus_flags & PCI_BUS_FLAGS_MAYBE_NO_FN0);
> +}
> +
>  /**
>   * pci_scan_slot - Scan a PCI slot on a bus for devices
>   * @bus: PCI bus to scan
> @@ -2887,14 +2899,8 @@ int pci_scan_slot(struct pci_bus *bus, int devfn)
>                                 nr++;
>                         if (fn > 0)
>                                 dev->multifunction =3D 1;
> -               } else if (fn =3D=3D 0) {
> -                       /*
> -                        * Function 0 is required unless we are running o=
n
> -                        * a hypervisor that passes through individual PC=
I
> -                        * functions.
> -                        */
> -                       if (!hypervisor_isolated_pci_functions())
> -                               break;
> +               } else if (fn =3D=3D 0 && pci_stop_at_missing_fn0(bus)) {
> +                       break;
>                 }
>                 fn =3D next_fn(bus, dev, fn);
>         } while (fn >=3D 0);
> diff --git a/include/linux/hypervisor.h b/include/linux/hypervisor.h
> index ce5a173bdefb..d94cb3e020b3 100644
> --- a/include/linux/hypervisor.h
> +++ b/include/linux/hypervisor.h
> @@ -39,9 +39,6 @@ static inline bool hypervisor_isolated_pci_functions(vo=
id)
>         if (IS_ENABLED(CONFIG_S390))
>                 return true;
>
> -       if (IS_ENABLED(CONFIG_LOONGARCH))
> -               return true;
> -
>         return jailhouse_paravirt();
>  }
>
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index aa3765a20a96..5cac6b6d4094 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -279,6 +279,7 @@ enum pci_bus_flags {
>         PCI_BUS_FLAGS_NO_MMRBC  =3D (__force pci_bus_flags_t) 2,
>         PCI_BUS_FLAGS_NO_AERSID =3D (__force pci_bus_flags_t) 4,
>         PCI_BUS_FLAGS_NO_EXTCFG =3D (__force pci_bus_flags_t) 8,
> +       PCI_BUS_FLAGS_MAYBE_NO_FN0 =3D (__force pci_bus_flags_t) 16,
>  };
>
>  /* Values from Link Status register, PCIe r3.1, sec 7.8.8 */
>
> --
> 2.53.0
>
