Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571093;
	b=1Hx+bht3VmdDbx1uUlyq53sUlJao7Q3A16c9mQ1Zwxx0ww5l2UqeDKr9rfAxlw8EKPS6
	 NOn1AoX4YN8FaiEKGKuRjqiBcXACgRWEqpjTnqES2n08Tl4yYZ88gH/WUBcR8QbPjx/50
	 zpQEPbm3yYGxUdVHBjxYzbvcNHAkJp/dcxRe6euZKgaZd/mczRN4ZYUg41gOgZlLmPvkv
	 cC6TyHhGbi5dow0o7CMNGkpqkWsum0f8aDIuD/nSiZkiOOv5+9rIUigFBbflYXjfIkNJV
	 awziv523WCju788dwHAgHq7w4SUFEg70Mbt5Nk0AP1pAjratJDl6B+PeqmFtweFNb3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=z2iv+zUlM/bZt1f41YaTi1cujX52YWjT2F3MJuq7pJs=;
	b=JaO9vLXtSFKjjHuDCZ/xwmSdbPVeA2b+bH1R8J9cstdH93Tuj6GJfyUUtVWXX5FDcmFS
	 EZQstFa1wihqlo1bnooSm6GJcg1f5ibNYdPMCa4vSMGvM2KbXJKJ+19xaEyG7JIS3k9VC
	 TyJUsuQIGPIjesgjoLWWeqe4Au39pBfKTCFPI2UxxYFfxO1ibLOH6HWwPcxb6B+lPhxrK
	 a1fNvMvo3Arxq4IB+5xChUcRXXLOB/R6ag1UPwVK7ZyoGUelbsvIofKLy2z6QQPB3kn6f
	 UOxtkrKsCtqy/IrfG0A86EhZo8MaQypCbBNv/in9F886xha5srDqIoCNeL46Tv0IJyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q5y9r1XH;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD8E606A335
	for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 19:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD8E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q5y9r1XH
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fbso978155985a.3
        for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 11:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798571092; x=1799175892; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z2iv+zUlM/bZt1f41YaTi1cujX52YWjT2F3MJuq7pJs=;
        b=Q5y9r1XHRNVHy/ahB8jMrlv6wEPkoKc2rqHa3M+ONnP6pIg0JvqA6jLgzOAff85cx9
         d6zIph2mIR4h000iMJuUvPFvBk4KimEs9QGhS584ycYZfq66nHYgh3EbWQZaKh4d9cwr
         4cZceDw+rr5IM4b686bgno1ItxF8m+Se5IJP/qfZmHEXCZimsYshhE+LpMTfMvDLqm9g
         EEuKgB+XnbEr+52ejKR3oHyJjP4uiRvdsluDMgSi8orUUk73DKEv48zMTLyt2geSHYJS
         AgXj7tYD+fFKbCMKk2f8rc2koKtYAmA2hnIN+PpRR9zCNpwIZgFXennZaEpLTG3K9ovD
         9BGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571092; x=1799175892;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z2iv+zUlM/bZt1f41YaTi1cujX52YWjT2F3MJuq7pJs=;
        b=sbGwwExSk/Hy7aKz/efFsdJN3QItIZnZWlJxBk59V24m3ESHFOJw0jrc9pFidIfdDu
         HAuv28NxgIvzP/4hAWFjxZ8eYHvdZl9655/VrOMG0NLwtxpUZ88xaVMu38V0lMCSZQJs
         o4NOl2lHJ3zhl47osVLQk/KsbaWcrc0luGBnEmdSRtFfkIvpYJyGFicR4ozX5e+LBzbI
         /GvgOLJnuEk47FR+FUZDCy0QAePP3wliJjpmgNCZacxE9e+2PWFD7kjgL96vEjTk8jfC
         VFGKTeRpehXYx75KrLbeWmWfeQbXoPL/hleLK3K97zUTQf0MHaokj6j86sdx7x0OWyFC
         VrCg==
X-Forwarded-Encrypted: i=1; AL+hErEDFOGnYbZch0vK63JeaRT1eq/HBQl98P/5FzJDkrztLcHUVjKkcoN9AtIeZK0Fvc+jrcYlIinF8jI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFg3wlZgyVpHW1zpWc9EuaRsXvqwaNqSI1ELGDqS+SMdbh80KWW
	EeLELXwWcegS6GLGtQAEcMssnAuviRjPmO9s+Z/w2xckfSFPyNA8gjbkgl5uaEaNfv36v/EL7EE
	bc7ATT6YOSQ==
X-Received: from qkks8.prod.google.com ([2002:a05:620a:1308:b0:94c:9193:91e9])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:29d3:b0:94d:319e:8738
 with SMTP id af79cd13be357-9562b83dc6cmr4359593085a.30.1798571091608; Tue, 29
 Dec 2026 11:04:51 -0800 (PST)
Date: Tue, 29 Dec 2026 14:04:50 -0500
In-Reply-To: <20261217132558.2526772-1-claudiu.manoil@nxp.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217132558.2526772-1-claudiu.manoil@nxp.com>
Message-ID: <willemb.35eff5fe3d2a9@google.com>
Subject: Re: [PATCH net-next v2 0/2] Fix ENETC v4 VF reset for erratum ERR053454
From: Willem de Bruijn <willemb@google.com>
To: Claudiu Manoil <claudiu.manoil@nxp.com>, linux-pci@vger.kernel.org, 
	netdev@vger.kernel.org
Cc: bhelgaas@google.com, vladimir.oltean@nxp.com, wei.fang@nxp.com, 
	xiaoning.wang@nxp.com, imx@lists.linux.dev, s32@nxp.com
Content-Type: text/plain; charset="utf-8"

Claudiu Manoil wrote:
> On ENETC v4 devices with a hardware coherent interconnect (currently only
> S32N7), a VSI FLR loads SIBCAR and SICCAR with the register map reset
> values instead of the values programmed in the IERB. The DMA accesses of
> the VF then do not match the coherency setup of the interconnect and the
> VF does not work (erratum ERR053454). The workaround is to save both
> registers before the FLR and restore them afterwards.
> 
> v1 implemented the workaround in the enetc driver, in enetc_pci_probe().
> That missed the cases where the VF is reset outside of the ENETC driver,
> such as VFIO device assignment (vfio-pci) or the sysfs "reset" attribute,
> where the host has no ENETC driver bound to the VF.
> 
> v2 therefore moves the workaround to the PCI core, as a device-specific
> reset method (patch 1), so that every VF reset that goes through the PCI
> core applies it, including the vfio-pci case. Patch 2 makes
> enetc_pci_probe() reset ENETC v4 VFs through the PCI core as well, so the
> driver uses the quirk too.
> 
> Patch 2 depends on patch 1. Bjorn, an Acked-by on patch 1 would let the
> whole series go through net-next, if you agree.
> 
> Note for reviewers: patch 2 is sent via net-next because the erratum
> currently affects only the S32N7 chip, whose support (ENETC v4.4) was
> added in this development cycle and is, for now, available in net-next
> only.
> 
> Changes in v2:
> - Move the workaround from the enetc driver to a PCI reset quirk, so
>   that the vfio-pci and sysfs reset cases, missed in v1, are covered.
> - Split the change into a PCI patch and an enetc patch.
> 
> v1: https://patchwork.kernel.org/project/netdevbpf/patch/20261208153150.2635334-1-claudiu.manoil@nxp.com/
> 
> Claudiu Manoil (2):
>   PCI: Add reset quirk for NXP ENETC v4 VFs (erratum ERR053454)
>   net: enetc: Reset ENETC v4 VFs through the PCI core at probe
> 
>  drivers/net/ethernet/freescale/enetc/enetc.c | 14 ++++++-
>  drivers/pci/quirks.c                         | 43 ++++++++++++++++++++
>  2 files changed, 56 insertions(+), 1 deletion(-)
> 
> -- 
> 2.34.1
> 

Please address the Sashiko medium and higher findings in the next version,
or rebut them.

pw-bot: cr

