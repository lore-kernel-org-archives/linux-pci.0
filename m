Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423092;
	b=knMODY1OhGlDlMMWUeE/ilZBh8rrWlMOxBRUuay/447teDMbnAIADwe6fD034Cgvx+7W
	 E/qmOm+RxK56ydaJtl3p6MC+3LSH3aDINUkb9SbTyTcENtRJnpoT/Wbwgd96E6DQDoYRL
	 aR20NFMLjW35a0UUG9IH7RTzvV+3KfUbG5fsDLmp6uYK2Q2DotDJhaEQg2ZL669axARom
	 MN8+AjbAMNu6VLV7T58BQMIKxcHx6fuBX/CIqBgkuTP3iY2v0eWCieg8vRoLwDKND0bL3
	 tVE29RCTkpuTFd/FM7w/h6oUzSuwNwdNYtWiDXCuokED9yhNr6dVNqjmTBJ11RmPtEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423092;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ysFwC1l4pctAVQ3os3Ib9FNtjEvIgz0pwwUFXuZFJis=;
	b=KZmxEuFKlrPB4NII+hHcfJCM0bNDe6Olo0EZCdauNJiefcSSI6/MBBUyljhIb5ZfwOyB
	 CcUTAnKw3m/2iv892Akf8qptUao2RHorFQTZODXdLKdG/d9cgSbchvEv6v2/PpZVSeIfu
	 7DcbEYuyvk5kaLv4TVmmOyq0oV6PF56y7eqYGvaFCSoq3T4aG6hH9gR9e7tgjbTnwQ4b7
	 THApMRor6jUPLYvCArZNHDTOEDjixRKbX8u7ZtmKMezNDKlxSA1MG0Ev1VTW3ybDhWXQT
	 kFX1VXjzf6EVrObJACiUKpNEaoaKWPBdqPLDvbMg8exCIxUwncY8Ru+bfWfQk0AtH3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOht5oey;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EFE3606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 12:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOht5oey
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 943181F01565;
	Wed, 16 Dec 2026 12:11:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423091;
	bh=ysFwC1l4pctAVQ3os3Ib9FNtjEvIgz0pwwUFXuZFJis=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JOht5oey/s0PmuAVvCmnftLLJudew4wfqIqWlw9iNXhb86YQUkJANuCc3ghFqxDsn
	 yn6/fe5NEU6KiXYMDruvHkHwVaD22pdfYZ3N1io1ELwsDE5KxAfjrMds55lNN7smwm
	 TNZmY+6vdp9TFazNhvYWUDHNS2XWQwsd9ilJyaQ93W2D5LgRxvJOiDlYh3HThqSBHr
	 LpEqKuc/YjWdvV1W68bl68kyvmJGrqxgDkMUcJpvZbONG2JwsElpcIKCxRNSduwAPE
	 ije/btdGM1i0lgL9Uw7y3U7oTJgDMUE1LBbh0WizjkP1BHN1ulIj2V/nuV5rPiJ/r2
	 Zg7ubZVuNDL8Q==
Message-ID: <sashiko-outbox-272980@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] PCI: Skip failed-link retrain on empty hotplug
 slots
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Cercueil" <paul.cercueil@bootlin.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261216115906.103709-5-paul.cercueil@bootlin.com>
References: <20261216115906.103709-1-paul.cercueil@bootlin.com>
 <20261216115906.103709-5-paul.cercueil@bootlin.com>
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
Date: Wed, 16 Dec 2026 12:11:31 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] PCI: pcie_slot_present() breaks retrain on hotplug ports with
  zero/late PDS
- [Medium] PCI: pcie_slot_present() treats read errors and 0xffff as
  card present
- [Medium] PCI: pcie_failed_link_retrain() leaves TLS at 2.5GT/s if step
  2 fails
- [Low] PCI: commit message rationale contradicts parent commit
  de6b3212cc15
- [Low] PCI: missing Fixes trailer for empty hotplug slot retrain fix
--

commit 6bd019df9d3f6303782d431e99b434a703815c74
Author: Paul Cercueil <paul.cercueil@bootlin.com>

> PCI: Skip failed-link retrain on empty hotplug slots
>
> pcie_failed_link_retrain() retries a down link at 2.5GT/s.
> If the card is unplugged, the link retrain will fail and leave the
> controller in a state where the next insertion trains only at 2.5 GT/s.

[Severity: Low]
Is this rationale still accurate on top of commit "PCI: bwctrl: Fix
failed-link retrain leaving link at 2.5 GT/s"?

That earlier patch already updated pcie_bwctrl_change_speed() to restore
PCI_EXP_LNKCTL2_TLS whenever pcie_retrain_link() fails, which happens on
an unplugged slot when waiting for DLLLA times out.  Unless specific
hardware still latches 2.5 GT/s after TLS is restored, this patch mainly
avoids the 1000 ms retrain timeout and spurious log messages on empty
slots.

> For hotplug-capable ports, skip the retry when we don't detect the
> presence of a PCIe card, since the retry mechanism is intended for a
> present but broken device.
>
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>

[Severity: Low]
This looks like a bug fix for empty hotplug slots in
pcie_failed_link_retrain().  Should this include:

  Fixes: a89c82249c37 ("PCI: Work around PCIe link training failures")

> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
> index 4fbf02ae892a7..85c7d97549ff1 100644
> --- a/drivers/pci/quirks.c
> +++ b/drivers/pci/quirks.c
> @@ -46,6 +46,16 @@ static bool pcie_lbms_seen(struct pci_dev *dev, u16 ln=
ksta)
>  	return lnksta & PCI_EXP_LNKSTA_LBMS;
>  }
> =20
> +static bool pcie_slot_present(struct pci_dev *dev)
> +{
> +	u16 slot_status;
> +
> +	if (pcie_capability_read_word(dev, PCI_EXP_SLTSTA, &slot_status))
> +		return true;
> +
> +	return slot_status & PCI_EXP_SLTSTA_PDS;
> +}

[Severity: Medium]
Should pcie_slot_present() return false on config read errors and when
PCI_POSSIBLE_ERROR(slot_status) is true, matching pciehp_card_present()?

pcie_capability_read_word() already returns 0 with PCI_EXP_SLTSTA_PDS set
on downstream ports that do not implement slot registers, so a non-zero
return means an actual config read failure.  When a port is temporarily
inaccessible and returns 0xffff, slot_status & PCI_EXP_SLTSTA_PDS also
evaluates to true; if PCI_LINK_LBMS_SEEN is set, pcie_failed_link_retrain()
calls pcie_bwctrl_change_speed(), which reads old =3D 0xffff, stalls for
1000 ms in pcie_retrain_link(), and writes reserved TLS value 0xf into
PCI_EXP_LNKCTL2 on recovery.

[ ... ]

> @@ -111,6 +121,8 @@ int pcie_failed_link_retrain(struct pci_dev *dev)
>  	pcie_capability_read_word(dev, PCI_EXP_LNKCTL2, &oldlnkctl2);
>  	if (lnksta & PCI_EXP_LNKSTA_DLLLA) {
>  		;
> +	} else if (dev->is_pciehp && !pcie_slot_present(dev)) {
> +		return ret;
>  	} else if (PCIE_LNKCTL2_TLS2SPEED(oldlnkctl2) =3D=3D PCIE_SPEED_2_5GT) {
>  		return ret;
>  	} else if (pcie_lbms_seen(dev, lnksta)) {

[Severity: Medium]
Can this break failed-link retraining on hotplug ports where an occupied
slot reports PCI_EXP_SLTSTA_PDS as 0 while DLLLA is 0?

On ports where pcie_init() sets PCI_EXP_SLTCTL_IBPD_DISABLE (any port
advertising PCI_EXP_SLTCAP2_IBPD or listed in the Dell DMI table),
pciehp_check_link_status() calls pcie_wait_for_link() before
pcie_wait_for_presence() waits for out-of-band PRSNT# to assert.  If link
training fails before PRSNT# settles, or on broken hotplug ports that
hardwire PCI_EXP_SLTSTA_PDS to zero such as Wilocity [1ae9:0200],
pcie_failed_link_retrain() now skips recovery and leaves the downstream
device without a link and unenumerated.

[Severity: Medium]
Can pcie_failed_link_retrain() still leave PCI_EXP_LNKCTL2_TLS clamped at
2.5 GT/s if the card is unplugged between step 1 and step 2?

Commit "PCI: bwctrl: Fix failed-link retrain leaving link at 2.5 GT/s"
removed oldlnkctl2 restoration from the err label here and moved rollback
into pcie_bwctrl_change_speed().  Once step 1 succeeds and sets TLS to
2.5 GT/s, step 2 calls pcie_set_target_speed(dev, speed_cap, false), where
pcie_bwctrl_change_speed() saves old as 2.5 GT/s; if pcie_retrain_link()
then fails, rollback restores 2.5 GT/s instead of oldlnkctl2, leaving
subsequent hotplug insertions throttled to 2.5 GT/s.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216115906.1037=
09-1-paul.cercueil@bootlin.com?part=3D4
