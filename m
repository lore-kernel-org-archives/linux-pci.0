Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493823;
	b=zDNES/F12CSr7wE8q4JslDNnPK0rEX79AfegKQjOvGaiQK6PkLgL08bPnJqNbzIVryfv
	 kAAwen5MrRH8UtlspYJ4GifaadA4h8tChpt5Ayb1JoIZU6d8SYkuE7PUA15Vu//gDI9uw
	 2j3HMFsQL+SaR+bdB71hXOCl9IYJvF3AAyKJEvqOzWRf6oIbTQn4bsvw5/+446gHMt+7k
	 pjffGqRGd7CcrXrTlZppRW7Ek8atNS3o6LruAyO9kGoWA60s7WefjCqiPQE55xtDMbo/J
	 GpiIFJlaMOCb1M3qPeQnWYuOHkoTe9trK9oGWM0y4VPg/CC7LAqu4zoIH7Y3cdsizdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493823;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cnMQ/2AA2LOOws5AhPqb6xe+bosUzqKWLPUYsLwGBd0=;
	b=Rol9MFfa09EPrktpCoFyFJSEbsVH6cLTO0f9239ihM2FMGiIuyrmkAQvYLcglMq6H17v
	 4QNuTu27JOvUhDIkSLaaMw7DwalN7Yf9qql3RjAj5h6kHKVygz3a5P7+n6PTE6hNpGein
	 /qNhtx6ZIdS3/hd6jji0MYGar12Ioi4KB5edoIpVlEBwmYBukSyNDHBbRARJX9XHFItkH
	 v2T1j3P/XpiJgFmcKpAJok9q207mhRI+rp+VIBkCxRIvVEij9Nctfblp3gMj8rzFWv7Vy
	 CV5bRNmLijcAmcRQeky0txzS+SARm2kNMevfKLnYi1vomICONH6qng3ID0jm50MvGFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TU/Ztdvf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186AF606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 07:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TU/Ztdvf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87D541F01564;
	Thu, 17 Dec 2026 07:50:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493822;
	bh=cnMQ/2AA2LOOws5AhPqb6xe+bosUzqKWLPUYsLwGBd0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TU/Ztdvfja8BR+erjYXKzwkIFOr0noJsC+ru/0pIU5TV2x/MOAh+LpN4L+JCDtr9I
	 Nr17Tj9ECcUCrGC4Y9oTnu8Cae7/NObu4MgS8E0CPj9qooIt5iILF9XhNIL4nUhpby
	 IcFIiurCqLN7k5Wwi0EFDdSpN6qiksbPibC73ZVZ0n6M5gNryehGVGaaKj9SDbeHFa
	 kQAlHJeZ4JLa3z/h87NMSOqRcqy8qkVDX0Gd5REbhr6JzZSVJYA3bn7UfGUicC3o/A
	 NCR7WnpxxwdV2DPAowBTmfY7UEo/m/Lvby9kUJOeHYmrZQ4zlZyZQGDs4BZbei+1FJ
	 z+UXyUe9bl//g==
Message-ID: <sashiko-outbox-274729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] pci: Prefer MMCONFIG for all config space accesses
 on x86-64, if available
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josh Triplett" <josh@joshtriplett.org>, linux-pci@vger.kernel.org
In-Reply-To: <dc509bc1924dbefaf9f791c4ee0ae6b5ab78ee54.1797492790.git.josh@joshtriplett.org>
References: <dc509bc1924dbefaf9f791c4ee0ae6b5ab78ee54.1797492790.git.josh@joshtriplett.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:50:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] x86/pci: negative reg in raw_pci_read/write() causes OOB
  MMCONFIG access
- [Low] x86/pci: data race on raw_pci_ext_ops in raw_pci_read() and
  raw_pci_write()
--

commit 6731376b7ad38f78a9341aa8ef131f155e04ef71
Author: Josh Triplett <josh@joshtriplett.org>

pci: Prefer MMCONFIG for all config space accesses on x86-64, if available

This commit updates raw_pci_read() and raw_pci_write() to prefer MMCONFIG
over I/O-port access for base (<256) PCI config space on modern x86-64
systems, with quirks for K8 and pre-2015 BIOSes and a pci=3Dno_prefer_mmconf
parameter to opt out.

> diff --git a/arch/x86/pci/common.c b/arch/x86/pci/common.c
> index 63105b29fbf54..7b17482ab71e5 100644
> --- a/arch/x86/pci/common.c
> +++ b/arch/x86/pci/common.c

[ ... ]

> @@ -40,9 +43,20 @@ const struct pci_raw_ops *__read_mostly raw_pci_ext_op=
s;
>  int raw_pci_read(unsigned int domain, unsigned int bus, unsigned int dev=
fn,
>  						int reg, int len, u32 *val)
>  {
> +	bool tried_mmconf =3D false;
> +
> +#ifdef CONFIG_PCI_MMCONFIG
> +	if (!pci_no_prefer_mmconf && raw_pci_ext_ops =3D=3D &pci_mmcfg) {
> +		int ret =3D raw_pci_ext_ops->read(domain, bus, devfn, reg, len, val);
> +
> +		if (ret !=3D -EINVAL)
> +			return ret;
> +		tried_mmconf =3D true;
> +	}
> +#endif
>  	if (domain =3D=3D 0 && reg < 256 && raw_pci_ops)
>  		return raw_pci_ops->read(domain, bus, devfn, reg, len, val);
> -	if (raw_pci_ext_ops)
> +	if (!tried_mmconf && raw_pci_ext_ops)
>  		return raw_pci_ext_ops->read(domain, bus, devfn, reg, len, val);
>  	return -EINVAL;
>  }

[Severity: Critical]
Can a negative reg passed to raw_pci_read() or raw_pci_write() now cause an
out-of-bounds MMIO access on PCI domain 0?

Previously, a negative signed int reg satisfied reg < 256 and went to
pci_conf1_read()/pci_conf1_write(), which mask reg into I/O port accesses.
Now domain 0 accesses go to pci_mmcfg_read()/pci_mmcfg_write() first, which
do not check for reg < 0:

arch/x86/pci/mmconfig_64.c:pci_mmcfg_read() {
	...
	if (unlikely((bus > 255) || (devfn > 255) || (reg > 4095))) {
	...
	*value =3D mmio_config_readl(addr + reg);
	...
}

With xen-pciback, an untrusted Xen DomU guest with a domain 0 passthrough
device can send XEN_PCI_OP_conf_read with a negative aligned op->offset
(valid_request() only checks alignment and size).  That reads below
cfg->virt in vmalloc space, either panicking Dom0 on an unmapped guard page
or leaking Dom0 kernel memory back to the guest in op->value.

Checking (unsigned int)reg > 4095 in pci_mmcfg_read() and pci_mmcfg_write()
(or rejecting reg < 0 in raw_pci_read() and raw_pci_write()) would close
this regression.

> @@ -50,9 +64,20 @@ int raw_pci_read(unsigned int domain, unsigned int bus=
, unsigned int devfn,
>  int raw_pci_write(unsigned int domain, unsigned int bus, unsigned int de=
vfn,
>  						int reg, int len, u32 val)
>  {
> +	bool tried_mmconf =3D false;
> +
> +#ifdef CONFIG_PCI_MMCONFIG
> +	if (!pci_no_prefer_mmconf && raw_pci_ext_ops =3D=3D &pci_mmcfg) {
> +		int ret =3D raw_pci_ext_ops->write(domain, bus, devfn, reg, len, val);
> +
> +		if (ret !=3D -EINVAL)
> +			return ret;
> +		tried_mmconf =3D true;
> +	}
> +#endif
>  	if (domain =3D=3D 0 && reg < 256 && raw_pci_ops)
>  		return raw_pci_ops->write(domain, bus, devfn, reg, len, val);
> -	if (raw_pci_ext_ops)
> +	if (!tried_mmconf && raw_pci_ext_ops)
>  		return raw_pci_ext_ops->write(domain, bus, devfn, reg, len, val);
>  	return -EINVAL;
>  }

[Severity: Low]
Is there a data race on raw_pci_ext_ops between raw_pci_read(),
raw_pci_write(), and ACPI host bridge hotplug?

On a system that boots without an ACPI MCFG table (leaving raw_pci_ext_ops
NULL), hot-adding an ACPI PCI host bridge with _CBA writes raw_pci_ext_ops
with a plain store in setup_mcfg_map(), while lockless domain 0 base config
accesses now read it without READ_ONCE():

CPU0                              CPU1
raw_pci_read()                    acpi_pci_root_add()
  ...                               ...
                                    setup_mcfg_map()
  if (raw_pci_ext_ops =3D=3D            if (raw_pci_ext_ops =3D=3D NULL)
      &pci_mmcfg)                     raw_pci_ext_ops =3D &pci_mmcfg;
    raw_pci_ext_ops->read(...)        <-- data race on raw_pci_ext_ops

Because x86 selects CONFIG_PCI_LOCKLESS_CONFIG, these unmarked concurrent
accesses trigger a KCSAN data race splat and allow redundant reloads of
raw_pci_ext_ops within a single call.

Loading raw_pci_ext_ops once with READ_ONCE() into a local variable in
raw_pci_read() and raw_pci_write(), paired with WRITE_ONCE() in
setup_mcfg_map(), would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/dc509bc1924dbefaf9f=
791c4ee0ae6b5ab78ee54.1797492790.git.josh@joshtriplett.org?part=3D1
