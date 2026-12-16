Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423052;
	b=pGEygF1e4dGdGHw0/TUDq+cdtsKpSE0jXuWWYubtgtEWoxzXodQJ4KdP2f9ucHAPjlXN
	 BbaUjGEH3Qk/Rh88kDveL1tDPJZtfA4BFX8+GaPx0VIns/Sm58LTqFWcHjgdgpJW0573z
	 8BLPurA2GWybYrHBo3H58yDb7v7UlQgEy8DeTofh/07eiURZ+3/3/JQehqg9qBbfMZjSo
	 Hcpp1uxS3Pd1Ts5TdH53tMz1Lr6qR7C3Z9ykYtFycawLdpRITMJ3ciW8KipBJpEhMO9iw
	 x4jZiWyT+vubecCgPoNUHRO4U6QvHmzX5571Us6rdNQ5MaFUIMA/KA1khfo9WCaV+Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423052;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S8Xs5t6tczk8fF1gzNIg+/YUWSERd7Qw6wEAfWAhqws=;
	b=bc/EjHKUuwDMnZthbItLrpcPfu76HrJyFaZ2KNJaEnrXue6TY4+p+FvKTlYLSSJi7tOW
	 vMe5fnmsG6xwR3b+oVugxCFmxIe6mwnLFD54Obz+hsOO/4rMtuxT7LVrHalEQRiisTGEH
	 v2pBC1n4BfZ0HsHB2jaeR37DOAVlgZoTARfdpLLN9kxb8iHK0hQ494qqgBofLwwq56ryD
	 o28FDSrfXtQzpGwOTrYvzKOw2s5CZHekRKHjHhe7gpC0Wq2sPzWS4tfnQb4N30+dUl3SG
	 Gb5o0HxRCYMhdjzPTHoRzWvR2tkO5WKpl9d67wGi8jYsRzn7FH3Ppgn71/S4B9p2rnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZY+ZCsPs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E40606A324
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 12:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZY+ZCsPs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D829E1F01562;
	Wed, 16 Dec 2026 12:10:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423052;
	bh=S8Xs5t6tczk8fF1gzNIg+/YUWSERd7Qw6wEAfWAhqws=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZY+ZCsPspogpoUpjg5up+6Et25tfHtApqC/LAw7I7F9L/MajOsQ2l9mx8jihfg8Du
	 JmkNlN/5XyJrV+MWNGEkaGTAReO8iO+xrPH0HBhCI/tdXi3pgqog5GJfvNj3/eEbYc
	 2teB1bsJKlZTSUK4lCOuQIdzkIJHJ5ihfdKnJCa3NTL2bVPlKeiy/ElzexpQMc3g7e
	 goGWESaOaDZEbgDUCt5PzSn9y+s3Smh0yqxyUN/EPm8FldOnW+S0MqKka6y64T/VAm
	 jkuVXPGTiCO0zOE64Pa1aCmjYVNVnNke9arDBv4px9FyCfd2Px56OjqjoC5LQQrwNd
	 X72peNoQyAM/A==
Message-ID: <sashiko-outbox-272978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] PCI: bwctrl: Fix failed-link retrain leaving link
 at 2.5 GT/s
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Cercueil" <paul.cercueil@bootlin.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261216115906.103709-4-paul.cercueil@bootlin.com>
References: <20261216115906.103709-1-paul.cercueil@bootlin.com>
 <20261216115906.103709-4-paul.cercueil@bootlin.com>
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
Date: Wed, 16 Dec 2026 12:10:49 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] PCI: quirks: failed step-2 retrain leaves LNKCTL2_TLS clamped
  at 2.5 GT/s
- [Medium] PCI: bwctrl: LNKCTL2_TLS stays clamped at 2.5 GT/s on -EAGAIN
  in retrain
- [Medium] PCI: bwctrl: Unlocked LNKCTL2 save/restore race when
  port->link_bwctrl is NULL
- [Medium] PCI: bwctrl: restoring LNKCTL2 without retrain desyncs LTSSM
  and speed state
- [Low] PCI: bwctrl: Missing Fixes trailer for commit de9a6c8d5dbf
--

commit de6b3212cc15b15972b593c9cff35e45f051e862
Author: Paul Cercueil <paul.cercueil@bootlin.com>

> PCI: bwctrl: Fix failed-link retrain leaving link at 2.5 GT/s
>
> pcie_failed_link_retrain() will retry a failed link at 2.5 GT/s.
>
> If the retrain fails, it will leave the LNKCTL2 register configured for
> 2.5 GT/s while the cached "bus->cur_bus_speed" will still be set to
> whatever rate was used before the retrain.
>
> pcie_failed_link_retrain() tries to address this by re-setting the
> previous rate using pcie_set_target_speed(). However this function exits
> early when the requested rate matches "bus->cur_bus_speed", and fails to
> correct the discrepancy.
>
> Address this issue by restoring the previous value of the LNKCTL2
> register on retrain failure.
>
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>

[Severity: Low]
This fixes a regression introduced when pcie_failed_link_retrain() was
switched to pcie_set_target_speed().  Should this include:

  Fixes: de9a6c8d5dbf ("PCI/bwctrl: Add pcie_set_target_speed() to set PCIe=
 Link Speed")

> diff --git a/drivers/pci/pcie/bwctrl.c b/drivers/pci/pcie/bwctrl.c
> index 3b1122461ffd0..2a0126806797a 100644
> --- a/drivers/pci/pcie/bwctrl.c
> +++ b/drivers/pci/pcie/bwctrl.c
> @@ -88,14 +88,26 @@ static u16 pcie_bwctrl_select_speed(struct pci_dev *p=
ort, enum pci_bus_speed spe
> =20
>  static int pcie_bwctrl_change_speed(struct pci_dev *port, u16 target_spe=
ed, bool use_lt)
>  {
> +	u16 old;
>  	int ret;
> =20
> +	ret =3D pcie_capability_read_word(port, PCI_EXP_LNKCTL2, &old);
> +	if (ret !=3D PCIBIOS_SUCCESSFUL)
> +		return pcibios_err_to_errno(ret);
> +
>  	ret =3D pcie_capability_clear_and_set_word(port, PCI_EXP_LNKCTL2,
>  						 PCI_EXP_LNKCTL2_TLS, target_speed);
>  	if (ret !=3D PCIBIOS_SUCCESSFUL)
>  		return pcibios_err_to_errno(ret);
> =20
> -	return pcie_retrain_link(port, use_lt);
> +	ret =3D pcie_retrain_link(port, use_lt);
> +	if (ret) {
> +		pcie_capability_clear_and_set_word(port, PCI_EXP_LNKCTL2,
> +						   PCI_EXP_LNKCTL2_TLS,
> +						   old & PCI_EXP_LNKCTL2_TLS);
> +	}
> +
> +	return ret;
>  }

[Severity: Medium]
Can concurrent callers race on the LNKCTL2 save/restore when
port->link_bwctrl is NULL?

pcie_set_target_speed() only holds pcie_bwctrl_setspeed_rwsem for reading
and skips data->set_speed_mutex whenever port->link_bwctrl is NULL (for
example on downstream ports without PCI_EXP_LNKCAP_LBNC).  When sibling
functions of a multi-function device concurrently call pci_dev_wait() ->
pcie_failed_link_retrain() on the shared upstream bridge:

CPU0                                 CPU1
pci_dev_wait()                       pci_dev_wait()
  pcie_failed_link_retrain()           pcie_failed_link_retrain()
    pcie_set_target_speed(2.5GT)         pcie_set_target_speed(2.5GT)
      read LNKCTL2 -> old =3D 8.0GT
      write LNKCTL2 =3D 2.5GT
      pcie_retrain_link() (sleeps)
                                           read LNKCTL2 -> old =3D 2.5GT
                                           write LNKCTL2 =3D 2.5GT
                                           pcie_retrain_link() (sleeps)
      retrain fails -> restore 8.0GT
                                           retrain fails -> restore 2.5GT
                                             <-- clobbers 8.0GT with 2.5GT

CPU1 captures CPU0's transient 2.5 GT/s setting in old and writes it back
on failure, leaving PCI_EXP_LNKCTL2_TLS stuck at 2.5 GT/s.

[Severity: Medium]
What happens if pcie_retrain_link() returns 0, but pcie_set_target_speed()
subsequently turns that into -EAGAIN?

drivers/pci/pcie/bwctrl.c:pcie_set_target_speed() {
    ...
	if (!ret && bus && bus->cur_bus_speed !=3D speed_req &&
	    !list_empty(&bus->devices))
		ret =3D -EAGAIN;
    ...
}

On an unstable link with enumerated child devices, the link can briefly
assert DLLLA during step 1 of pcie_failed_link_retrain() so
pcie_retrain_link() returns 0, then drop before pcie_update_link_speed()
reads LNKSTA.  pcie_bwctrl_change_speed() does not roll back LNKCTL2_TLS,
pcie_set_target_speed() returns -EAGAIN, and pcie_failed_link_retrain()
jumps to err: leaving the port clamped at 2.5 GT/s.

[Severity: Medium]
Does restoring PCI_EXP_LNKCTL2_TLS without retraining leave link state out
of sync with hardware and bus->cur_bus_speed?

pcie_retrain_link() still calls pcie_update_link_speed() after a timeout,
so if the link finishes training to target_speed around the timeout,
restoring old leaves LNKCTL2_TLS at the higher speed while
bus->cur_bus_speed reflects target_speed.  Later calls from
pcie_cooling_set_cur_level() to pcie_set_target_speed() then return 0
early on bus->cur_bus_speed =3D=3D speed_req without restoring the throttle=
 in
LNKCTL2_TLS.

Writing LNKCTL2_TLS immediately after a timeout can also modify link
control while PCI_EXP_LNKSTA_LT is still asserted, and drops the follow-up
retrain from commit f68dea13405c ("PCI: Revert to the original speed after
PCIe failed link retraining") without updating the comment above
pcie_failed_link_retrain() that still describes it.

> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
> index c77c2c62e3593..4fbf02ae892a7 100644
> --- a/drivers/pci/quirks.c
> +++ b/drivers/pci/quirks.c
> @@ -131,7 +131,6 @@ int pcie_failed_link_retrain(struct pci_dev *dev)
>  	return ret;
>  err:
>  	pci_info(dev, "retraining failed\n");
> -	pcie_set_target_speed(dev, PCIE_LNKCTL2_TLS2SPEED(oldlnkctl2), true);
>  	return ret;
>  }

[Severity: High]
Does removing the revert at err: leave PCI_EXP_LNKCTL2_TLS permanently
clamped at 2.5 GT/s when step 2 of pcie_failed_link_retrain() fails?

After step 1 succeeds, PCI_EXP_LNKCTL2_TLS holds the temporary 2.5 GT/s
clamp.  When step 2 calls pcie_set_target_speed(dev, speed_cap, false) to
lift it, pcie_bwctrl_change_speed() saves 2.5 GT/s into old rather than
oldlnkctl2, so if step 2 fails (for example due to link noise or a
hot-unplug mid-retrain), it writes 2.5 GT/s back and err: no longer
restores oldlnkctl2.

This reintroduces the hot-plug clamping regression fixed by commit
72780f796468 ("PCI: Always lift 2.5GT/s restriction in PCIe failed link
retraining"): any device hot-plugged into the slot later establishes DLLLA
at 2.5 GT/s, so pciehp_check_link_status() -> pcie_wait_for_link()
succeeds without invoking pcie_failed_link_retrain() and leaves the device
throttled to Gen1 speed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216115906.1037=
09-1-paul.cercueil@bootlin.com?part=3D3
