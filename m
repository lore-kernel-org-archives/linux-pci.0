Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763037;
	b=BR5a9FPe384McOCymIt82IEzz3aHdpVzI9ZHtcAIiIJIoEKQX4p0t8MrYspJ08nG/mV1
	 /qutjxp9Yil6hQweIqLCRfiMVk1r3st4pELs9EJIjvBEGMzKnVg9Uo3HWxMBuuwiZt4f6
	 XH55Z503QOpzRgzebGyfe7BpNy3UGwGB8fgUlSpzZ1DZupbzLXNqXdbRjym96WCX11PCz
	 3qpGl7q4chTIDofTDvCdjH24Wuh7VVyLKtUgm3BCPmbRJzO+mO0UgYSBBXW+b+SbkFpM/
	 R1M4oJUuLMEfY+zW6xKiTuNWwc6Qdm4hyDCKw3a/BbRFNkzLfx/SU4fMLCXVi9/Scfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763037;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0HwhZ+24m9bmq7rm6DSTEKsQuOKtg48EaU28QUZNEkY=;
	b=uonohXtsTCqHy1b7x9yIQWSH39zeRmZWJVgNNgOQ1R3Ivi2anKmJa0km6dvVrCN8eNAQ
	 hvViL+O3zXIX+LS4zr9uzoLWPxVfCe0G5lRZASFJ0laH3P/lSBGD9ESpFKg1aTFtCpRjK
	 Gjh2wnZOGmTEMYhx8uuBlyNaTcFuCpZt8p4phVN2eWIlWx8+ti+PaX3Mc4PTkO822VmPN
	 azuxOWtpbPswru+Z+xSpiqTHcwdtlFN3lGbSNApISpXhaF1teMgAxdaFTq7g1LCxuheGt
	 kKcSAe4nBYcpGvEf03EeqlqV6mxsPqJl4AqNoiDzSbohs4l2cbaQCTR8Hlkcfqape8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nuaE0+OH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FEC606A31F
	for <linux-pci@vger.kernel.org>; Fri,  1 Jan 2027 00:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nuaE0+OH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D329C1F000CA;
	Fri,  1 Jan 2027 00:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798763036;
	bh=0HwhZ+24m9bmq7rm6DSTEKsQuOKtg48EaU28QUZNEkY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nuaE0+OHtnn5us6/eVzZ5QrkomrkWUFS5aVPKwbHqIctanTkNMJ56so1eyQA/rd5C
	 7J1QdjyLow4KjVStC3fbd8uyTMKd23NdC0Ztp6QWijqOtJrAug53lWnsTVuRAJiasU
	 eD1onlg4pKsD37PqqQokyMIe5/Q1BLAarx5G2/hZwBc+Z+6r6I1RyzxJ6WjmRbisHM
	 sTXv3xtemSmMpy1hbDQseB4K9X+vcH4sn6mOQE3k/UbhP0RIIozyYaG3VX86oApNAo
	 bw+Xa/+O0DoSDAHLcIkwFDjU2TI3pehuTUKPL/DQdbQDFZ/cPVAKSRs+a20tU5xKEM
	 0GsPpHgVtpJ+A==
Message-ID: <sashiko-outbox-294372@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] PCI/ASPM: Don't save L1SS state read from a
 device in D3cold
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20270101001008.28142-3-rosenp@gmail.com>
References: <20270101001008.28142-1-rosenp@gmail.com>
 <20270101001008.28142-3-rosenp@gmail.com>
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
Date: Fri, 01 Jan 2027 00:23:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI/ASPM: unsynchronized L1SS saved state in
  restore/store/load paths
--

commit a39e92dd5fd1bcaef3a86bb86d4459184058588c
Author: Rosen Penev <rosenp@gmail.com>

PCI/ASPM: Don't save L1SS state read from a device in D3cold

This commit updates only the L1SS enable bits in the saved L1SS
capability state during pcie_config_aspm_l1ss() instead of calling
pci_save_aspm_l1ss_state(), and serializes updates to the saved L1SS
registers with pcie_cap_lock.

> diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
> index 22cc873423a41..b9186f0cb9dae 100644
> --- a/drivers/pci/pcie/aspm.c
> +++ b/drivers/pci/pcie/aspm.c

[ ... ]

> @@ -838,6 +843,27 @@ static void aspm_l1ss_init(struct pcie_link_state *l=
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
> +	guard(spinlock_irqsave)(&dev->pcie_cap_lock);
> +	cap =3D &save_state->cap.data[0];
> +	cap[1] =3D (cap[1] & ~PCI_L1SS_CTL1_L1SS_MASK) | enable;
> +}
> +
>  /* Configure the ASPM L1 substates. Caller must disable L1 first. */
>  static void pcie_config_aspm_l1ss(struct pcie_link_state *link, u32 stat=
e)
>  {
> @@ -872,6 +898,10 @@ static void pcie_config_aspm_l1ss(struct pcie_link_s=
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
Can pci_update_aspm_l1ss_saved_state() still race with
pci_restore_aspm_l1ss_state() and the saved-state load/store helpers on the
L1SS save_state buffer?

pci_restore_aspm_l1ss_state() reads the child and parent L1SS saved
capability data without holding pcie_cap_lock or aspm_lock, and in the
opposite order (child then parent) from pcie_config_aspm_l1ss() (parent then
child).  When an ASPM policy change runs concurrently with runtime resume:

CPU0 (ASPM policy change)             CPU1 (runtime resume)
pcie_aspm_set_policy()                pci_pm_runtime_resume()
  pcie_config_aspm_l1ss()               pci_restore_aspm_l1ss_state()
                                          read child cap[1] (old)
    pci_update_aspm_l1ss_saved_state(parent, val)
                                          read parent cap[1] (new)
    pci_update_aspm_l1ss_saved_state(child, val)
                                          program mismatched L1SS
                                            <-- asymmetric L1SS config

Besides the data race on cap.data[1], this can restore mismatched L1SS
enable bits onto the parent and child hardware registers, risking L1.2 link
instability.

In drivers/pci/pci.c, pci_store_saved_state() and pci_load_saved_state()
(for example via vfio_pci_set_power_state_locked()) also copy or overwrite
tmp->cap.data via unlocked memcpy().  A concurrent pci_load_saved_state()
racing with the read-modify-write in pci_update_aspm_l1ss_saved_state() can
clobber the CM_RESTORE_TIME and LTR_L1.2_THRESHOLD timing fields or lose
the updated L1SS enable bits.

Taking pcie_cap_lock in pci_restore_aspm_l1ss_state(),
pci_store_saved_state(), and pci_load_saved_state() (and synchronizing L1SS
restore with aspm_lock or matching update/read order) would close these
races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101001008.2814=
2-1-rosenp@gmail.com?part=3D2
