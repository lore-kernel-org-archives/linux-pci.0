Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612305;
	b=0lqdk7tI1+zp2PbQJMReVwAAQCy24Mg4CGv/jiKHelEzPcKQAdqXxYmGKK7gOzRXX+Hr
	 li1oQpxQaV4BIt67+WDPWiXbKRxJ6S9IgHQkVU2cloPsiVFpx1zZMs6iXX4syzyIJRW8f
	 n229XY3z4VeDlAX2ozvAAdPsF3YrhgO7FKPOz9LC4yP1ImbhFls0m7a8sa9IjpOdtMW+D
	 67dFvOzMq80CIN9gZ6wr7PgXw5TvYjYbk2eZswMLX7aS7WesyEiWjfDYJlWthFdIj59VU
	 XOm1KIhBkoFgCKHDcuOAF7s6QCQp+BAJ9wTcqtCeA8Ia03Yj8FBJ7CKzC+Od1olQ2fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612305;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X6RXyMMb15wFcuJ3F5dJzONhgcb9HuRJafuG8PN215s=;
	b=oDO80tpnVKKFaDrHa3FaDFFrdzoVa1G/9U6XQwv4Nm1395Ey28gBSMk2PvYtUC5n0Iew
	 r8oKVHpmrGIXDnEtkLB/oDimouv1o+8Z5W5Dow4ITNxCT5MRuuf28RLYTEAyL0hemz2nf
	 PgoQwdO1SIKm/aDCSngjaa4C/6zY8+aOYdrDA2FPf1kuR1wkQv3Yw2SWChfOfzMxqySOv
	 Mfdj9EzG97Xz97G+gFTFlSeEOOia8Rh57+iSKRO2Ulr1LLeVDcGH6Vb54z2J3pGMOq/nc
	 W03gzurkzivFqeJr4A3L+hvHMhYM0whAOuvjLOVH/cwYbLZ9U9KAkknc8oMJ2gLJ+ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOLZ7unN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96D9606A31F
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 06:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOLZ7unN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840D41F000DA;
	Wed, 30 Dec 2026 06:31:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798612304;
	bh=X6RXyMMb15wFcuJ3F5dJzONhgcb9HuRJafuG8PN215s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EOLZ7unNrdi1qP8d+YDYy/4QdCWAnAV8szr6mUzpAMR3aBooDctG2iQMeXAElrGTu
	 1Kc3OtkNb8JBYk+EzgEYAivuMuNbCeli+EPkavzQD0Bvs4VAAd87c+zXEr0+RuE0HZ
	 ULWlOlrt58rhOhE8ymKmJvCguwL5j17m3TGDYs57VqZZDX2ZCuFXJeCPg2ZvbSdMBO
	 9YvtTO4SW9VxKoBaV/P92JAwPKpmqvEbsH48X7kE6KuoLkjbooexUy0TlUGKsFGuGe
	 3qMrzydGBD7+908xupIcRJ9DD6euIANsovpAT8cp3613WFKX8lCZJizDlonCwDL91u
	 de505TEPOlB1A==
Message-ID: <sashiko-outbox-292359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] PCI/ASPM: Don't save L1SS state read from a device
 in D3cold
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261230061927.1659072-3-rosenp@gmail.com>
References: <20261230061927.1659072-1-rosenp@gmail.com>
 <20261230061927.1659072-3-rosenp@gmail.com>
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
Date: Wed, 30 Dec 2026 06:31:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI/ASPM: unsynchronized RMW of saved PCI_L1SS_CTL1 races
  with save/restore
--

commit 087bf5b8bf821af2b56f55b29d3a2c0f00540ae9
Author: Rosen Penev <rosenp@gmail.com>

PCI/ASPM: Don't save L1SS state read from a device in D3cold

This commit replaces the pci_save_aspm_l1ss_state() calls in
pcie_config_aspm_link() with a new pci_update_aspm_l1ss_saved_state()
helper called from pcie_config_aspm_l1ss(), updating only the L1SS enable
bits in the saved PCI_L1SS_CTL1 state for both ends of the link.

> diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
> index ff5239301df6a..3a4a33cc99bd4 100644
> --- a/drivers/pci/pcie/aspm.c
> +++ b/drivers/pci/pcie/aspm.c
> @@ -844,6 +844,26 @@ static void aspm_l1ss_init(struct pcie_link_state *l=
ink)
> =20
>  #define FLAG(x, y, d)	(((x) & (PCIE_LINK_STATE_##y)) ? d : "")
> =20
> +static void pci_update_aspm_l1ss_saved_state(struct pci_dev *dev, u32 en=
able)
> +{
> +	struct pci_cap_saved_state *save_state;
> +	u32 *cap;
> +
> +	save_state =3D pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_L1SS);
> +	if (!save_state)
> +		return;
> +
> +	/*
> +	 * Update only the L1SS enable bits in save_state. Don't read them
> +	 * back from the device: it may be in D3cold, where a read returns
> +	 * all ones.
> +	 *
> +	 * Depends on pci_save_aspm_l1ss_state(): cap[1] is PCI_L1SS_CTL1
> +	 */
> +	cap =3D &save_state->cap.data[0];
> +	cap[1] =3D (cap[1] & ~PCI_L1SS_CTL1_L1SS_MASK) | enable;
> +}
> +
>  /* Configure the ASPM L1 substates. Caller must disable L1 first. */
>  static void pcie_config_aspm_l1ss(struct pcie_link_state *link, u32 stat=
e)
>  {
> @@ -878,6 +898,10 @@ static void pcie_config_aspm_l1ss(struct pcie_link_s=
tate *link, u32 state)
>  				       PCI_L1SS_CTL1_L1SS_MASK, val);
>  	pci_clear_and_set_config_dword(child, child->l1ss + PCI_L1SS_CTL1,
>  				       PCI_L1SS_CTL1_L1SS_MASK, val);
> +
> +	/* Update latest L1SS configuration in saved context */
> +	pci_update_aspm_l1ss_saved_state(parent, val);
> +	pci_update_aspm_l1ss_saved_state(child, val);
>  }

[Severity: Medium]
Can this read-modify-write on save_state->cap.data[1] race with
pci_save_aspm_l1ss_state() and clobber saved L1.2 timing fields?

pcie_aspm_set_policy() holds pci_bus_sem (for read) and aspm_lock when
calling pcie_config_aspm_l1ss(), while pci_save_aspm_l1ss_state() and
pci_restore_aspm_l1ss_state() are called from pci_bus_add_device() and
runtime PM paths without either lock.

CPU0 (hotplug)                      CPU1 (ASPM policy write)
pci_scan_slot()
  pcie_aspm_init_link_state()
    ...                             /* link is now on link_list */
                                    pcie_aspm_set_policy()
                                      pcie_config_aspm_l1ss()
                                        pci_update_aspm_l1ss_saved_state()
                                          read cap[1] (still 0)
pci_bus_add_device()
  pci_save_state()
    pci_save_aspm_l1ss_state()
      writes hardware CTL1 to cap[1]
                                          write cap[1]  <-- clobbers timing

During hotplug, pci_scan_slot() publishes the link on link_list before
pci_bus_add_device() saves the child's PCI_L1SS_CTL1.  If a concurrent
policy update reads cap[1] before pci_save_aspm_l1ss_state() writes it and
stores back afterward, the saved CM_RESTORE_TIME and LTR_L1.2_THRESHOLD
fields are permanently overwritten with zero (or stale values on parent).

Because pcie_config_aspm_l1ss() also updates parent then child while
pci_restore_aspm_l1ss_state() reads child then parent with no mutual
exclusion, a concurrent runtime resume can read mismatched L1SS enable bits
and restore asymmetric L1SS settings across the link.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230061927.1659=
072-1-rosenp@gmail.com?part=3D2
