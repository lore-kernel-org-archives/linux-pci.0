Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915462;
	b=ihhQ6fw6dJeIKawlxzDQzh0ze1jybGzOiKlqYB1D5Wr1XIdkQhHOIruajyylfNdKt+JK
	 DtIXIGa4HreEHySHFh9bl2q2zRcD4/ccMMPs2u/L5W7M9XVOp81MEU3UXYRSdcLZeoMEx
	 v6+ufzJni9wu/BhINQM1CDhPIxKemK7So3Mfo6AEhJ8U3G/tmONmIt9j6Wp9oS5O4mTBx
	 bHPzOqIHZ7LOstDn7/O0C/0G005XnXj+yTw3VHlgFJL9yRMuSsIWfq50i7MrIJHZIByPQ
	 AbHPPDXyTsb1W5mm7PDFhjf8v3TxEZpuvMvvd/PRAHKYLDIbu2auy9QJHKYEjh1PGrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915462;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sjfEwg+fye1pI9ffMAOLtsk7RiesnIqrzpHe2V2lU9Y=;
	b=0ZZ04TI8mFsEX5zX+48/x39dmr8iClLbvC/HQcg3CCngQb8bHU7yWpIeDRE7x575tlEH
	 japJHimOHGvvj6DMLSUMTpGzvhSb6GzoAKWWOraAnf6vbirLCcFmv6OqQ9SYFvN4wwFOO
	 sl3n9jgMkGY/wfpk71ZyxCOpBjeNrJqinu9pIWMYnQKP7RuQNC0r1kYle6Y5HKWYIOMwW
	 JqRw83zO6Re+iAyLaRWIJfaW0Em/nBCMEm20H8YmcBv9x8JGZcS+ggWymahByY8LOA1Dp
	 EajoFCYYg0FhRtKoV2JuXTzGR1Z/+7w74GJCKmIKROAL/q0ZHYO1V58ecpOUUBA0VEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJs9wfoJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025F5606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 04:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJs9wfoJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76A441F000D9;
	Tue, 22 Dec 2026 04:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797915461;
	bh=sjfEwg+fye1pI9ffMAOLtsk7RiesnIqrzpHe2V2lU9Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NJs9wfoJBJMJnzf8fHMlqT5MsgZAToPVL2sPRT9S+yhdyO98s7YnK6a+rlR4L0KJ4
	 VsxUdHXApSohZ3NbUDFblUYKhzi1r0RuXCDl8oIJgMHYJF9M9rFmwvaf0VvVgBewIc
	 enVSL9bl3A5UOFpeEexJTHWxnaTj0k0mjWZ4MowmXisvwx+lpeEbMguE1Ftr2TvYMM
	 V8C60pF81NYqcV2r+PIGqhWzzFUDJpIrbckjUowjilWoroZ1A90KChDocLttZ1ZTqO
	 8xKCsB1AzNinaEpT9svNfln6oPjNc5ph1f9xn288cUqLtTH2KJ+3uD8BfSXuJssLku
	 xf/tgV4oeF47Q==
Message-ID: <sashiko-outbox-283772@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] PCI/PM: Skip restoring config state after failed
 power-up
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <bc7e631b38943f7f4f693c72fb82e74d146e1675.1797914709.git.rathodpriyank@google.com>
References: <cover.1797914708.git.rathodpriyank@google.com>
 <bc7e631b38943f7f4f693c72fb82e74d146e1675.1797914709.git.rathodpriyank@google.com>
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
Date: Tue, 22 Dec 2026 04:57:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI/PM: pci_pm_power_up_and_verify_state() ignores stuck
  D1/D2/D3hot states
- [Medium] PCI/PM: pci_pm_default_resume_early() and pci_pm_thaw_noirq()
  swallow errors
--

commit 3c92b958180f9ae8939f11cc48e0b535f5955c30
Author: Priyank Rathod <rathodpriyank@google.com>

PCI/PM: Skip restoring config state after failed power-up

This commit makes pci_pm_power_up_and_verify_state() return an error when
power-up fails or leaves the device in PCI_D3cold, and updates
pci_pm_default_resume_early() and pci_pm_thaw_noirq() to clear state_saved
and skip pci_restore_state() and pci_pme_restore() on failure.

> diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
> index 7efe808cdf0cc..5290ea09e3655 100644
> --- a/drivers/pci/pci-driver.c
> +++ b/drivers/pci/pci-driver.c
> @@ -611,7 +611,11 @@ static void pci_pm_default_resume(struct pci_dev *pc=
i_dev)
> =20
>  static void pci_pm_default_resume_early(struct pci_dev *pci_dev)
>  {
> -	pci_pm_power_up_and_verify_state(pci_dev);
> +	if (pci_pm_power_up_and_verify_state(pci_dev)) {
> +		pci_dev->state_saved =3D false;
> +		return;
> +	}
> +
>  	pci_restore_state(pci_dev);
>  	pci_pme_restore(pci_dev);
>  }

[ ... ]

> @@ -1181,8 +1185,10 @@ static int pci_pm_thaw_noirq(struct device *dev)
>  	 * in case the driver's "freeze" callbacks put it into a low-power
>  	 * state.
>  	 */
> -	pci_pm_power_up_and_verify_state(pci_dev);
> -	pci_restore_state(pci_dev);
> +	if (pci_pm_power_up_and_verify_state(pci_dev))
> +		pci_dev->state_saved =3D false;
> +	else
> +		pci_restore_state(pci_dev);
> =20
>  	if (pci_has_legacy_pm_support(pci_dev))
>  		return 0;

[Severity: Medium]
Should pci_pm_default_resume_early() and pci_pm_thaw_noirq() propagate the
error from pci_pm_power_up_and_verify_state() instead of swallowing it?

Because pci_pm_default_resume_early() still returns void,
pci_pm_runtime_resume() continues into PTM, wake/PME, bridge actions, and
pm->runtime_resume() on an unrestored D3cold device; if there is no driver
or runtime_resume callback, it returns 0 and rpm_resume() marks it RPM_ACTI=
VE.

In pci_pm_resume_noirq() and pci_pm_restore_noirq(), a PCIe bridge stuck in
D3cold still runs pci_pm_bridge_power_up_actions(), where 0xffff from
PCI_EXP_LNKSTA falsely matches PCI_EXP_LNKSTA_DLLLA and stalls up to 60s in
pci_dev_wait().  pci_pm_thaw_noirq() also still invokes pm->thaw_noirq().

Propagating the error out of both functions (while marking subordinate
devices disconnected if a bridge fails to power up) would avoid these
post-failure accesses.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index e063fc88872e0..fbdab874a8089 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -3187,10 +3187,19 @@ void pci_d3cold_disable(struct pci_dev *dev)
>  }
>  EXPORT_SYMBOL_GPL(pci_d3cold_disable);
> =20
> -void pci_pm_power_up_and_verify_state(struct pci_dev *pci_dev)
> +int pci_pm_power_up_and_verify_state(struct pci_dev *pci_dev)
>  {
> -	pci_power_up(pci_dev);
> +	int ret;
> +
> +	ret =3D pci_power_up(pci_dev);
> +	if (ret < 0)
> +		return pci_dev->current_state =3D=3D PCI_D0 ? 0 : ret;
> +
>  	pci_update_current_state(pci_dev, PCI_D0);
> +	if (pci_dev->current_state =3D=3D PCI_D3cold)
> +		return -EIO;
> +
> +	return 0;
>  }

[Severity: Medium]
Should this check pci_dev->current_state !=3D PCI_D0 rather than =3D=3D PCI=
_D3cold?

A PM-capable device that refuses to leave D1, D2, or D3hot still answers
config reads, so pci_power_up() succeeds and pci_update_current_state() rea=
ds
PMCSR back as D1, D2, or D3hot.  Returning 0 in that case lets callers invo=
ke
pci_restore_state() -> __pci_restore_msix_state(), which writes to the MSI-X
table in MMIO space while MMIO decoding is disabled.

The !pm_cap branch just above already requires PCI_D0, and
pci_set_full_power_state() similarly checks dev->current_state !=3D PCI_D0
after reading PMCSR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797914708.gi=
t.rathodpriyank@google.com?part=3D5
