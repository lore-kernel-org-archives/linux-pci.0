Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665342;
	b=lki2oz3QGd4SwqTBdF1T5hD517rhmpYCpJl+ITSBE+qFYwzcJ6TdwIU2YUl+NWBgRhNR
	 cwwVPsX8SRK0b9wezCiTEj363b9xV0lBt1JDxx4DN++0iXMFgRbJc0Qg41XefTyWIuRMz
	 28+tVoDMmxkdEV/ks1L+zY5nE5tHxb5q22Dn4nV4ywZqbtqZRVgtVeSmwCMyeKP/HuXbt
	 8SaNZQfLCQ3HYGU44cor2x/xV1yB3dI6W8vtJ76otkauiM41Odej7uoxZzfc2ySpX6cz3
	 xSEt2qlmEXeulj7PoSVSypt2arTA27bCrX+iVj72oOeTcszEhT31tG6s/V1ioub5bFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665342;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WZMnSR/Y8wFTFnlv2a1z4SEMZMioVxH1Pf6+VNnVJjM=;
	b=B1AB60R8z4lNhnLepGHMGQAqkV5e1nMEvXOdS8u1amlWSu1Lz4w8AY5tcVmpNXg71LsE
	 YJiwAHm4M19rNRxAthWZC0Wx0W6g4GZhtc64SzzK7vNP11bOpDyv/STcCyoyqqIrXyNVA
	 f+y0JqCsSsIIZmyqD0LV/HIHeY6G1LC3udLnean5Q0/nsUt0Qh/3zD4Jd6zpfr8IXG3aD
	 mWMo/7xF3qRTmgv3RCE4T0evQqzcQsBMg2Xk5oiGX0p0S+IIcYR/uWj5lFvgeGzY03MT/
	 LnCLFkTBeodrtLdrAgX2J95LTW3bi/Gc2ZsNg1IEzOhLYHObXVKVDI962Xrl3u0R2Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLAYWQlU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF474606A333
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 07:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLAYWQlU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 784F51F000DA;
	Sat, 19 Dec 2026 07:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797665342;
	bh=WZMnSR/Y8wFTFnlv2a1z4SEMZMioVxH1Pf6+VNnVJjM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mLAYWQlUtYavj2+yr3exwgMtRShzQKu5kxxvQTtSHlQru1tGrrL+dYJpPTMxhVbpm
	 iFBJSutM2faBWoPNAuc2mMDr66kDKWlUydn+79zgLzr5SmJVpJMC0WSsoxuUX64Vo5
	 TZaSf9GGkEo/JNBhFmNW4fj9x8i/2eMeTZmLqIRBNCOOpv/5/dRvzURcgg00vjHO3E
	 P7zrXpxCiw0MWZnOjcmWnEN90IWEnmHP+WULln+aEmLq78YgdMicbiVY/+53LTTDpR
	 HkPSygZru6gFXIk4EnzxNA9qDWLEmwQ8lBepx5Md8mql8OQ0KFBxIG90Qzr/SRmTCx
	 8t7uu8890lZQA==
Message-ID: <sashiko-outbox-279177@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/9] PCI: Add helpers for PCIe Tag capabilities and
 enabled width
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpaC1DaGllbihDQykgQ2hpZW4=?= <cchihchien@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261218072840.122022-5-cchihchien@google.com>
References: <20261218072840.122022-1-cchihchien@google.com>
 <20261218072840.122022-5-cchihchien@google.com>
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
Date: Sat, 19 Dec 2026 07:29:02 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] pci: pci_cache_tag_bits() runs before ACPI _HPX Type 3
  programming
- [Medium] pci: s390 SR-IOV VFs cache Tag widths before PF linkage
- [Medium] PCI: pci_configure_extended_tags() desyncs saved DEVCTL and
  req_tag_bits
- [Low] pci: stale req_tag_bits on SR-IOV VFs after quirk_no_ext_tags()
- [Low] pci: pci_configure_extended_tags() mis-caches tag bits on
  suspended devices
- [Low] pci: race between pci_configure_extended_tags() and
  pci_reset_function()
- [Low] PCI: pci_cache_tag_bits() ignores PCI_POSSIBLE_ERROR on
  pf->devcap2
- [Low] PCI: pcie_read_req_tag_bits() reads PCI_SRIOV_CTRL without
  capability check
--

commit d1741cfd7b5cafd2541bceb1727bd64da47e2912
Author: Chih-Chien(CC) Chien <cchihchien@google.com>

PCI: Add helpers for PCIe Tag capabilities and enabled width

This commit caches each PCIe device's Completer Tag width and enabled
Requester Tag width in struct pci_dev during enumeration, and adds
pcie_cmpl_tag_cap() and pcie_req_tag_enabled() to query those cached
values without touching config space.

> diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
> index 42d6a2bc7009d..4b09de4422894 100644
> --- a/drivers/pci/probe.c
> +++ b/drivers/pci/probe.c
> @@ -2381,6 +2381,106 @@ static void pci_configure_mrrs(struct pci_dev *de=
v)

[ ... ]

> +	if (dev->is_virtfn) {
> +#ifdef CONFIG_PCI_IOV
> +		if (pf->is_physfn && pf->sriov) {
> +			u16 sriov_ctrl;
> +
> +			ret =3D pci_read_config_word(pf,
> +						   pf->sriov->pos + PCI_SRIOV_CTRL,
> +						   &sriov_ctrl);
> +			if (ret)
> +				return pcibios_err_to_errno(ret);
> +			if (PCI_POSSIBLE_ERROR(sriov_ctrl))
> +				return -EIO;
> +			if (sriov_ctrl & PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN)
> +				return 10;
> +		}
> +#endif
> +	} else if (dev->devcap2 & PCI_EXP_DEVCAP2_10BIT_TAG_REQ) {

[Severity: Low]
Should this check pf->sriov->cap & PCI_SRIOV_CAP_VF_10BIT_TAG_REQ before
reading PCI_SRIOV_CTRL, just as the non-VF branch checks
PCI_EXP_DEVCAP2_10BIT_TAG_REQ before reading PCI_EXP_DEVCTL2?

On PFs that do not support 10-bit VF Tags, PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_=
EN
is RsvdP.  Reading PCI_SRIOV_CTRL unconditionally adds an unnecessary config
read for every VF and lets a failed read poison dev->req_tag_bits with -EIO
(or misreport 10-bit Tags on non-compliant hardware where the reserved bit
reads back as 1).

[ ... ]

> +	WRITE_ONCE(dev->cmpl_tag_bits,
> +		   (pf->devcap2 & PCI_EXP_DEVCAP2_10BIT_TAG_COMP) ? 10 : 8);
> +	req =3D pcie_read_req_tag_bits(dev);
> +	WRITE_ONCE(dev->req_tag_bits, req > 0 ? req : -EIO);

[Severity: Low]
Can pf->devcap2 contain PCI_ERROR_RESPONSE (0xffffffff) here?

set_pcie_port_type() populates devcap2 via pcie_capability_read_dword()
without checking PCI_POSSIBLE_ERROR(), and pcie_capability_read_dword()
leaves 0xffffffff in place when pci_read_config_dword() returns 0 on an
error completion.  If that happens, testing pf->devcap2 &
PCI_EXP_DEVCAP2_10BIT_TAG_COMP falsely caches cmpl_tag_bits as 10 instead
of falling back to 8 (and pcie_read_req_tag_bits() similarly treats
dev->devcap2 & PCI_EXP_DEVCAP2_10BIT_TAG_REQ as set).

[ ... ]

> @@ -2412,6 +2512,7 @@ int pci_configure_extended_tags(struct pci_dev *dev=
, void *ign)
>  			pcie_capability_clear_word(dev, PCI_EXP_DEVCTL,
>  						   PCI_EXP_DEVCTL_EXT_TAG);
>  		}
> +		pci_cache_tag_bits(dev);
>  		return 0;
>  	}

[Severity: Low]
When quirk_no_ext_tags() walks the bus and clears PCI_EXP_DEVCTL_EXT_TAG on
an SR-IOV PF, are existing VFs left with stale req_tag_bits?

Clearing Extended Tag Field Enable on the PF restricts its VFs to 5-bit Tags
in hardware, but pci_configure_extended_tags() returns early when
dev->is_virtfn is set, so VF caches are not refreshed.  Even if VFs are
handled in the callback (as later done for same-bus VFs in commit "PCI:
Enable 10-Bit Tag support for PCIe Endpoints"), __pci_walk_bus() only
recurses through dev->subordinate and skips VF virtual buses created by
virtfn_add_bus() where self is NULL.  If req_tag_bits stays stale at 10,
downstream P2PDMA checks can falsely reject valid VF mappings.

[Severity: Low]
What happens if a device on the bus is runtime-suspended in D3cold when
quirk_no_ext_tags() runs pci_configure_extended_tags()?

pcie_capability_read_word() returns 0 with ctl =3D=3D 0xffff for a D3cold
device, so pci_configure_extended_tags() attempts to clear PCI_EXP_DEVCTL
and calls pci_cache_tag_bits(), which sees PCI_POSSIBLE_ERROR(ctl) and
permanently overwrites dev->req_tag_bits with -EIO even after the device
later resumes to D0.  Also, if pcie_capability_read_word() returns a
non-zero error, pci_configure_extended_tags() returns early without
updating req_tag_bits.  Follow-up commit "PCI: Enable 10-Bit Tag support
for PCIe Endpoints" handles the non-zero read error and avoids the D3cold
write, but still overwrites dev->req_tag_bits with -EIO on D3cold devices.

[Severity: Medium]
Does clearing PCI_EXP_DEVCTL_EXT_TAG here without updating saved
PCI_EXP_DEVCTL leave dev->req_tag_bits permanently out of sync with
hardware after resume?

If a peer device runtime-suspended into D3hot, pci_pm_runtime_suspend()
saved PCI_EXP_DEVCTL with Extended Tags enabled while leaving config space
accessible.  When quirk_no_ext_tags() clears PCI_EXP_DEVCTL_EXT_TAG and
caches req_tag_bits =3D 5, a later resume runs pci_restore_pcie_state() and
writes the stale saved PCI_EXP_DEVCTL back into hardware, re-enabling
Extended Tags on a no_ext_tags host bridge while pcie_req_tag_enabled()
stays stuck at 5.  Updating saved PCI_EXP_DEVCTL via
pcie_update_saved_devctl() would keep the saved state in sync.

[Severity: Low]
Can pci_configure_extended_tags() race with a concurrent
pci_reset_function() on the same device?

quirk_no_ext_tags() invokes pci_walk_bus() holding only pci_bus_sem,
whereas pci_reset_function() (e.g. via sysfs reset_store()) holds
device_lock() and pci_cfg_access_lock() without pci_bus_sem, and kernel
config accessors do not wait on block_cfg_access:

CPU0                                  CPU1
quirk_no_ext_tags()                   reset_store()
  pci_walk_bus()                        pci_reset_function()
    ...                                   pci_dev_save_and_disable()
                                          __pci_reset_function_locked()
    pci_configure_extended_tags()
      pci_cache_tag_bits()
        pcie_read_req_tag_bits()
          read PCI_EXP_DEVCTL -> 0xffff
        dev->req_tag_bits =3D -EIO  <-- poisoned permanently
                                          pci_dev_restore()

If CPU0 instead runs between pci_dev_save_and_disable() and
pci_dev_restore(), it clears PCI_EXP_DEVCTL_EXT_TAG and caches
req_tag_bits =3D 5 before CPU1 restores the pre-reset PCI_EXP_DEVCTL with
Extended Tags re-enabled.

[ ... ]

> @@ -2558,6 +2659,7 @@ static void pci_configure_device(struct pci_dev *de=
v)
>  	pci_configure_mps(dev);
>  	pci_configure_mrrs(dev);
>  	pci_configure_extended_tags(dev, NULL);
> +	pci_cache_tag_bits(dev);
>  	pci_configure_relaxed_ordering(dev);
>  	pci_configure_ltr(dev);
>  	pci_configure_aspm_l1ss(dev);

[Severity: Medium]
Can pci_acpi_program_hp_params() modify PCIe Tag control bits after
pci_cache_tag_bits() has already cached them?

pci_acpi_program_hp_params() runs at the end of pci_configure_device(),
and ACPI _HPX Type 3 records in program_hpx_type3_register() apply
unmasked updates to PCIe and Extended capability registers, including
PCI_EXP_DEVCTL, PCI_EXP_DEVCTL2, and PCI_SRIOV_CTRL.  If firmware enables
10-bit Tag Requester via _HPX Type 3 after req_tag_bits was cached as 8,
downstream P2PDMA compatibility checks will allow incompatible 10-bit to
8-bit transfers.  Moving pci_cache_tag_bits() after
pci_acpi_program_hp_params() would capture firmware-applied Tag settings.

[Severity: Medium]
Will s390 SR-IOV VFs always cache cmpl_tag_bits =3D 8 and req_tag_bits =3D 5
here before they are linked to their PF?

On s390, zpci_bus_scan_device() calls pci_scan_single_device() ->
pci_device_add() -> pci_configure_device() before pci_bus_add_device() ->
pcibios_bus_add_device() -> zpci_iov_link_virtfn() sets virtfn->is_virtfn
and virtfn->physfn.  When pci_cache_tag_bits() runs, pci_physfn(dev)
returns the VF itself and reads its RsvdP/0 registers, and the cached Tag
widths are never refreshed after PF linkage, breaking downstream P2PDMA
Tag checks for s390 VFs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218072840.1220=
22-1-cchihchien@google.com?part=3D4
