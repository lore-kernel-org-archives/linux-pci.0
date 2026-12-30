Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612414;
	b=mPEjdoieGaPdqXQ/AX/2A6e5f20LwtD3Esg07knJWaM5PtVTcuhZM/S9OKfE4xnGY5Sd
	 NyxmIF0Rc5FVjdSYz/EFFhPth4AO9EEH21odAOg/29zLqydmEBiIlux5gC1Tj1PgHiuwc
	 PS6eEEcmO2wAMK40AVxrrcLP65FQI8dMREWL55k/TR5S0DrZsdtvDGnmS1cbMx0yUXZuX
	 l4pDGhezo4ODoJ2WlhzL6JNc7vR0ZTy2OvW5xiZ8FwyGEO3Aqg7ZY+cGSFs5SGFiYuj5l
	 RsvnvRirwImMpm1Id/sUI7ZxBDjHj5GZLvwQ0cgHW/6l5mgRkwSkoolv3LoAuVqDHOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cr57lsqgqXTvDDkFtMBfpLgSmTFezVVycxgtdiqfXBQ=;
	b=DnUkjXGVkCp0BU4pmzXwg08j/obPC7LKZPFonZ8VLR9UEp1cVbIzHYK6DCtdBiozloaB
	 i8uxqpOPDUFW1pmD3EobX89X3/6aI8RxRIkzyKm3DOpr2uhQsGM0j9aUEls4+TE43Yt2r
	 OHOAZJMyI2U4YpYaSzIM+KMe16WFROttJf4+PhzeKNDT/YRYW2ybPcJHglge8AYKOHgvi
	 gmI3wCnrCPAfI1IBJyCVtQLkv3+lJTzApkIC1IPfBCov6WVMkwc1/ARqM3uOhKXSHh1jW
	 CIoN51Dz7huw2WkmYkmiGnaEH97NBhEJ3mfUiyVsP6raYcNnDO/griCYSBvrhCR2DWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRQq8yP2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC46606A31F
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 06:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRQq8yP2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 247E81F000DB;
	Wed, 30 Dec 2026 06:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798612414;
	bh=cr57lsqgqXTvDDkFtMBfpLgSmTFezVVycxgtdiqfXBQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NRQq8yP2tbh5ijzRSl1aDujeVoivG179aCtb34LWNmzD28scmSo2Zq9nHRpAV2WHf
	 /zhfivLg5Lf0W00Wx9Y6DD4IiSMDub7xhGPkdiqJ7AU98JOxcMQvn7YJWwGQuh3MiC
	 Wnc93ot3vuzO7/pWrc+hP4r+2v1NkS/OVOYVaJVr18I2PfPeQO6fA2mZIl3ggwOjEs
	 rZygrqu57KTYI7rmzi1YNsqMMyURysJs811+iH+mnTC4aBMuWvNLXlkL2QQPV9yZYd
	 IBemlVUv4iNrFH/6G5pUZEe1tgR8hP5u223coHTkeCtgN1uKmNmD/4OIWeiBBEd6c1
	 vQz8HgfNK1+tw==
Message-ID: <sashiko-outbox-292363@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] PCI/ASPM: Don't save Link Disable when the ASPM
 configuration changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261230061927.1659072-2-rosenp@gmail.com>
References: <20261230061927.1659072-1-rosenp@gmail.com>
 <20261230061927.1659072-2-rosenp@gmail.com>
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
Date: Wed, 30 Dec 2026 06:33:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI/ASPM: skip parent saved CCC update in
  pcie_aspm_configure_common_clock()
- [Medium] PCI/ASPM: unlocked RMW on saved LNKCTL in
  pci_update_aspm_saved_state()
--

commit fab932977acaa866c9907e5e407fb77427d4b5ab
Author: Rosen Penev <rosenp@gmail.com>

PCI/ASPM: Don't save Link Disable when the ASPM configuration changes

This commit changes pci_update_aspm_saved_state() to update only the
modified bits in the saved LNKCTL register instead of reading the
register back from hardware, and updates the saved Common Clock
Configuration bit in pcie_aspm_configure_common_clock().

> diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
> index e7988ab309322..ff5239301df6a 100644
> --- a/drivers/pci/pcie/aspm.c
> +++ b/drivers/pci/pcie/aspm.c
> @@ -322,28 +322,25 @@ static int policy_to_clkpm_state(struct pcie_link_s=
tate *link)
>  	return 0;
>  }
> =20
> -static void pci_update_aspm_saved_state(struct pci_dev *dev)
> +static void pci_update_aspm_saved_state(struct pci_dev *dev, u16 clear, =
u16 set)
>  {
>  	struct pci_cap_saved_state *save_state;
> -	u16 *cap, lnkctl, aspm_ctl;
> +	u16 *cap;
> =20
>  	save_state =3D pci_find_saved_cap(dev, PCI_CAP_ID_EXP);
>  	if (!save_state)
>  		return;
> =20
> -	pcie_capability_read_word(dev, PCI_EXP_LNKCTL, &lnkctl);
> -
>  	/*
> -	 * Update ASPM and CLKREQ bits of LNKCTL in save_state. We only
> -	 * write PCI_EXP_LNKCTL_CCC during enumeration, so it shouldn't
> -	 * change after being captured in save_state.
> +	 * Update only the changed bits of LNKCTL in save_state. Don't read
> +	 * them back from the device: it may be in D3cold, where a read returns
> +	 * all ones, and platform firmware may have set Link Disable in the
> +	 * port above it, which must not be restored on resume.
> +	 *
> +	 * Depends on pci_save_pcie_state(): cap[1] is LNKCTL
>  	 */
> -	aspm_ctl =3D lnkctl & (PCI_EXP_LNKCTL_ASPMC | PCI_EXP_LNKCTL_CLKREQ_EN);
> -	lnkctl &=3D ~(PCI_EXP_LNKCTL_ASPMC | PCI_EXP_LNKCTL_CLKREQ_EN);
> -
> -	/* Depends on pci_save_pcie_state(): cap[1] is LNKCTL */
>  	cap =3D (u16 *)&save_state->cap.data[0];
> -	cap[1] =3D lnkctl | aspm_ctl;
> +	cap[1] =3D (cap[1] & ~clear) | set;
>  }

[Severity: Medium]
Can this unlocked read-modify-write on cap[1] race with
pci_save_pcie_state() and pci_restore_pcie_state()?

Callers of pci_update_aspm_saved_state() (such as pcie_aspm_set_policy()
and pcie_aspm_pm_state_change()) hold pci_bus_sem and aspm_lock, whereas
runtime PM save and restore paths hold neither:

CPU0                              CPU1
pcie_aspm_set_policy()
  ...
  pci_update_aspm_saved_state()
    old =3D cap[1]
                                  pci_pm_runtime_suspend()
                                    pci_save_state()
                                      pci_save_pcie_state()
                                        cap[1] =3D hw_lnkctl
    cap[1] =3D (old & ~clear) | set  <-- clobbers newly saved bits

Because pci_bus_add_device() saves initial state before port service
drivers probe, old can lack non-ASPM LNKCTL bits enabled later (such as
PCI_EXP_LNKCTL_LBMIE | PCI_EXP_LNKCTL_LABIE from pcie_bwnotif_enable()).
Writing back (old & ~clear) | set loses those freshly saved bits and
silently clears them on the next resume.

There is also a data race with pci_restore_pcie_state() during runtime
resume, which can read a stale cap[1] and revert hardware LNKCTL while
link->aspm_enabled records the new ASPM state.

[ ... ]

> @@ -471,7 +469,14 @@ static void pcie_aspm_configure_common_clock(struct =
pcie_link_state *link)
>  							   child_old_ccc[PCI_FUNC(child->devfn)]);
>  		pcie_capability_clear_and_set_word(parent, PCI_EXP_LNKCTL,
>  						   PCI_EXP_LNKCTL_CCC, parent_old_ccc);
> +		return;
>  	}
> +
> +	/*
> +	 * The state of the parent may have been saved before a hotplug. The
> +	 * state of the children is saved later, when they are added.
> +	 */
> +	pci_update_aspm_saved_state(parent, PCI_EXP_LNKCTL_CCC, ccc);
>  }

[Severity: Medium]
Does the early return in pcie_aspm_configure_common_clock() skip updating
PCI_EXP_LNKCTL_CCC in the parent's saved state when firmware already
enabled common clock?

When a hotplug port is added with an empty slot at boot,
pci_bus_add_device() and pcie_portdrv_probe() save its state with
PCI_EXP_LNKCTL_CCC clear.  If a device is later hotplugged and platform
firmware has already set PCI_EXP_LNKCTL_CCC on both parent and child,
pcie_aspm_configure_common_clock() sees consistent =3D=3D true and returns
early before reaching pci_update_aspm_saved_state().

Previously, pcie_config_aspm_link() copied the full LNKCTL register from
hardware into saved state, which kept PCI_EXP_LNKCTL_CCC in sync.  Now
the parent's saved state keeps CCC clear, so a subsequent
pcie_portdrv_slot_reset() -> pci_restore_state() clears CCC on the parent
while the child retains CCC set without retraining the link.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230061927.1659=
072-1-rosenp@gmail.com?part=3D1
