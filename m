Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585934;
	b=Ms/OvVPVWX4wGCEuiESbx7wFMM/WZVLTPgMl8Y1PnaAdqLeWllVUU7kcoEbqSQoJzRwx
	 FGSGA0KEJtRQfCtMRfLyqf64RAE6uCvagFxImFNIZd8Xu1aQCG/vcYwl2p1ya5OEsgfhR
	 hP+uPxctSH8ohmfAOAiWGbk6lJRlLCEgqfYHGC2jMCDZ3Peyrhgfb7oHLR8b1hBzU9pgM
	 pf3tFOwfMIfYUidzFoN35ulZ6wJ1BRh7BAKX1oovQMSDyHfui2zuNqtzPEe0m1Xl/FDz1
	 Rl84gw82JSz7DVKFQJw4ctWFqmsR5LsMWTxllxqA0FnEdAsPxa1Cyhlk3+sy1O1SuIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xWr1RB40JIwZVpOJiS+vB7pqs3wmlpULasqHQXr/RPU=;
	b=zKyn0G6TTW0rO/eIB4a2EXOP+CpPp0OlRkpuZYiWu1a6V3BvrOjK1RpRDrOWfJLQPe03
	 QR7KB/sMwhAYDLPdoiZEdjRN4SXiLNuNEKyoWLcm9dCStAVFZLv7zxGpxKmIJo22oNRzl
	 Yayyejh/hpSy4vCFBTYn6NZ/MVIuFNVxNLdelROlhJJZbzc27E/SlXvUEGZ4AFTKIxmKi
	 wNo4t0zlalbWCCleYIlsRraB7watajD1H5w0aS8XE96num0OxffHE0tv8H+6jRaKP7us0
	 A5+FuVJcSYbykzIUXO1qSTJcxVeyyjtNzTMCYnZGlcfaIk3xDUObuRAmM57jg86bcWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gke4vjMV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0C4606A31F
	for <linux-pci@vger.kernel.org>; Sun,  6 Dec 2026 19:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gke4vjMV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 666D31F0093B;
	Sun,  6 Dec 2026 19:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585934;
	bh=xWr1RB40JIwZVpOJiS+vB7pqs3wmlpULasqHQXr/RPU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gke4vjMV+i0zxDELn6yQbB7zD1a9afGZw6/EQ+RyxV2QL2QWjFcH3mUUuLUJtQtUl
	 TfRPagp+TxdEh1e33hlZ0x1ULm5SqqCtD/BWhLJs5xovBjk7nc6QXEgz2/QInXNZyZ
	 cIm2Dj/Atf6RD4qWP/PVC9D/ZUCxPKDVkrWECmrPEdgRLEJQtYq3nwswByducIJ0BW
	 HNdVB9a+FYJWeT+HsS5DZLFPUdNxOMEgCU1tba1BqcozyttNUfetsqfF2z5bd11Qa/
	 uiyKPWKA4eDg9pZqY1uoEmyuj3e8NLZVxz+B8S2RmgluqfHLP5UhDDlvX+dwu5u5ZC
	 29C8uhfQSIYPw==
Message-ID: <sashiko-outbox-252799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] pci: Prefer MMCONFIG for all config space accesses
 on x86-64, if available
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josh Triplett" <josh@joshtriplett.org>, linux-pci@vger.kernel.org
In-Reply-To: <70e179ed86b4e3068a2ea1e5a5ed93b0dde2c961.1796583540.git.josh@joshtriplett.org>
References: <70e179ed86b4e3068a2ea1e5a5ed93b0dde2c961.1796583540.git.josh@joshtriplett.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:38:54 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] x86/pci: negative reg offset in raw_pci_write() causes OOB
  MMCONFIG write
- [Low] x86/pci: pci_no_prefer_mmconf in .bss shares cacheline with
  pci_config_lock
- [Low] Documentation: pci=3Dno_prefer_mmconf tagged [X86] instead of
  [X86-64]
- [Low] x86/pci: pci_direct_init() logs type 1 for base access when ECAM
  is preferred
- [Low] x86/pci: data race on raw_pci_ext_ops in raw_pci_read() and
  raw_pci_write()
--

commit 3eef68c44404c9872e368e4ee5ab654a2f3d291c
Author: Josh Triplett <josh@joshtriplett.org>

pci: Prefer MMCONFIG for all config space accesses on x86-64, if available

This commit prefers MMCONFIG over I/O port accesses for base (<256) PCI
configuration space accesses on x86-64 when available, while disabling the
preference on x86-32, AMD K8 systems, pre-2015 BIOSes, or when
pci=3Dno_prefer_mmconf is passed.

> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentat=
ion/admin-guide/kernel-parameters.txt
> index e75344f4e0cde..7344a7d202d73 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -5084,6 +5084,8 @@ Kernel parameters
>  				disable the use of PCIE advanced error reporting.
>  		nodomains	[PCI] Disable support for multiple PCI
>  				root domains (aka PCI segments, in ACPI-speak).
> +		no_prefer_mmconf	[X86] Don't prefer use of MMCONFIG for
> +				base (<256) config space accesses.
>  		nommconf	[X86] Disable use of MMCONFIG for PCI
>  				Configuration
>  		check_enable_amd_mmconf [X86] check for and enable

[Severity: Low]
Should no_prefer_mmconf be tagged [X86-64] rather than [X86]?
pci_quirk_no_prefer_mmconf() unconditionally disables MMCONFIG preference on
CONFIG_X86_32, so the parameter is a no-op on 32-bit x86.

[ ... ]

> diff --git a/arch/x86/pci/common.c b/arch/x86/pci/common.c
> index 63105b29fbf54..3f3b110fae31f 100644
> --- a/arch/x86/pci/common.c
> +++ b/arch/x86/pci/common.c
> @@ -26,6 +26,9 @@ unsigned int pci_probe =3D PCI_PROBE_BIOS | PCI_PROBE_C=
ONF1 | PCI_PROBE_CONF2 |
> =20
>  static int pci_bf_sort;
>  int pci_routeirq;
> +#ifdef CONFIG_PCI_MMCONFIG
> +static int pci_no_prefer_mmconf;
> +#endif
>  int noioapicquirk;
>  #ifdef CONFIG_X86_REROUTE_FOR_BROKEN_BOOT_IRQS
>  int noioapicreroute =3D 0;

[Severity: Low]
Can pci_no_prefer_mmconf share a cacheline with pci_config_lock in .bss?

pci_no_prefer_mmconf is read on every raw_pci_read() and raw_pci_write()
call, while pci_config_lock in the same file is dirtied on every conf1,
conf2, or pcbios access.  Annotating pci_no_prefer_mmconf with
__ro_after_init (or __read_mostly, like raw_pci_ops and raw_pci_ext_ops)
would isolate it from pci_config_lock.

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

[Severity: Low]
Is there a data race on raw_pci_ext_ops in raw_pci_read() and
raw_pci_write()?

On x86, PCI_LOCKLESS_CONFIG is always enabled, so domain 0 base (<256)
config accesses now read raw_pci_ext_ops without any lock.  On a system
booted without MCFG, ACPI PCI host bridge hotplug with _CBA can update
raw_pci_ext_ops concurrently:

CPU0                                CPU1
raw_pci_read()                      acpi_pci_root_add()
  raw_pci_ext_ops =3D=3D &pci_mmcfg       ...
                                      setup_mcfg_map()
                                        raw_pci_ext_ops =3D &pci_mmcfg <-- =
race

This triggers a KCSAN data race splat.  Loading raw_pci_ext_ops once with
READ_ONCE() in raw_pci_read() and raw_pci_write() and pairing it with
WRITE_ONCE() in setup_mcfg_map() would close the race.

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

[Severity: High]
Can a negative reg offset reach pci_mmcfg_write() or pci_mmcfg_read() here
and cause an out-of-bounds MMCONFIG access?

proc_bus_pci_write() truncates loff_t *ppos into a signed int pos, so a
pwrite64() at offset 0xfffff000ULL on /proc/bus/pci/<bus>/<slot>.<func>
passes pos =3D -4096 down to raw_pci_write().  Previously, reg < 256 routed
domain 0 accesses to pci_conf1_write(), which masked reg into I/O ports.

With this patch, pci_mmcfg_write() is called first, and its bounds check
only tests reg > 4095 on signed int reg, writing to cfg->virt + reg below
the ECAM mapping.  That either panics on an unmapped vmalloc guard page
while holding pci_lock with IRQs disabled, or corrupts adjacent memory.

Checking reg < 0 in pci_mmcfg_read() and pci_mmcfg_write() (or using an
unsigned comparison) alongside fixing the truncation in
proc_bus_pci_write() would prevent this.

[ ... ]

> diff --git a/arch/x86/pci/init.c b/arch/x86/pci/init.c
> index 0bb3b8b44e4e2..f452adc25c375 100644
> --- a/arch/x86/pci/init.c
> +++ b/arch/x86/pci/init.c
> @@ -13,6 +13,8 @@ static __init int pci_arch_init(void)
> =20
>  	type =3D pci_direct_probe();
> =20
> +	pci_quirk_no_prefer_mmconf();
> +
>  	if (!(pci_probe & PCI_PROBE_NOEARLY))
>  		pci_mmcfg_early_init();
> =20

[Severity: Low]
Does pci_direct_init() now log a misleading message when MMCONFIG is
preferred for base access?

pci_arch_init() calls pci_quirk_no_prefer_mmconf() and
pci_mmcfg_early_init() before pci_direct_init(), yet pci_direct_init() still
unconditionally prints "PCI: Using configuration type %d for base access"
even when ECAM is used first for registers below 256.

Nothing logs whether MMCONFIG base-access preference is active or disabled
by quirks or pci=3Dno_prefer_mmconf, which makes dmesg misleading when
diagnosing PCI issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/70e179ed86b4e3068a2=
ea1e5a5ed93b0dde2c961.1796583540.git.josh@joshtriplett.org?part=3D1
