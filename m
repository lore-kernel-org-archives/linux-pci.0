Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600381;
	b=gNRLnX64rVrKVyF+0yXMubjpg+LvOcghKZDi+XVUQdtUNrvvIjoO41zQQ8MBvxvx6RDq
	 Ac2PXiHPbxk3NvfUZBXjyj9qo1oV9faFrlMVhU8llPTVUj1sX3Edia8jBlny/dW9DHWJ8
	 Ot+l1clNU6T9TljXIGp5f4Be4/y4YhglOdmtkAQeXTU5R7AuF8nRF5Ykkwvlz+nmrfCC7
	 DUu3HVEBxE8kIk+aQQe8Xv3Rg8AUU3ywH7cF0PXAlCRW8f+AOUlcmzfnnE2/ifZkgVfSn
	 H0SW4Mu4UPM6xvL/Ak1K9KcUXEWaxZYJIOclAsLjK5LJFqQ3oGkJEZbJ5R81GOX6wag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600381;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OFJfOQ185sA8Sgk9ODvxN0wciHkVhDfhWLW+LT0qA1g=;
	b=V6etsunECB5roKLop1p3DKGs5TdIorSdQUopfWuSGe505AVIhmsS8wpPW67Bq2BCKNij
	 vJUFyTa8NIIYGcZtPaLq9WaNMlDVhOeG7hLAfJFwWs7Y2eNUYbZdRebQBaK2d+3pGX6y7
	 P10LGEdcjd1/BFO6uvc3Kmf8fog3I8wt6/5CZwOGfNiCqQU7r2HT6ZtSlMGW/LVaT5we7
	 J0GfnZ8giM83VXlaUaTdK0jNGV323phdeYdIvg7G7SIEHiJbWgui68S9wGlEy6QLPkma9
	 VY2eqdO9UmM5bj5J1MlsYyAyzDlEEhrtxrjjiI2B8iI4UljU/BgQH4Fr/mhpCljGisA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTKy00MM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8433606A336;
	Fri, 18 Dec 2026 13:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTKy00MM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D98D1F000DD;
	Fri, 18 Dec 2026 13:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600380;
	bh=OFJfOQ185sA8Sgk9ODvxN0wciHkVhDfhWLW+LT0qA1g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JTKy00MMKpbjgOR8Km+XD9VSQpKgbwJg/LhDywTlYYHKk9yZWA3N+U1m1fSmedG70
	 PowihX5UrNsZ5v3FSg2PkSJHajobsoFtvmc3pwQG0ZQlBDW1241jQ03CbBGxRC3mMQ
	 2kNEx7CANQ0xkP9Ru/l9VrM0bP9x+KqdfFzvpAUFhXzujXt9SNYTFTEiz0S19z9KLI
	 9nE+yiL7iKT8iu3qnyYYnIMgZj+BNTSIO7TSigwJyMgaFWww05zHB7PLvBA6KUvNYZ
	 7r94lSVXsToH+6swy9mksHVnAVrZyfQQ2Od4bIXkIPRS5W51H7gRav1Omf9hALXZp2
	 QncSjKZqKRyvw==
Message-ID: <sashiko-outbox-277776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 2/2] net: enetc: Reset ENETC v4 VFs through
 the PCI core at probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Manoil" <claudiu.manoil@nxp.com>, linux-pci@vger.kernel.org
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261217132558.2526772-3-claudiu.manoil@nxp.com>
References: <20261217132558.2526772-1-claudiu.manoil@nxp.com>
 <20261217132558.2526772-3-claudiu.manoil@nxp.com>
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
Date: Fri, 18 Dec 2026 13:26:20 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] net: enetc: VFIO guest can persist poisoned SIBCAR/SICCAR
  across VF resets
- [High] net: enetc: probe reset accesses VF BAR0 with
  PCI_COMMAND_MEMORY cleared
- [Medium] net: enetc: probe reset can fall back to raw FLR bypassing
  ERR053454
- [Medium] net: enetc: pci_reset_function_locked() in probe triggers
  NUMA lockdep splat
- [Medium] net: enetc: missing pci_cfg_access_lock() around probe VF
  reset
- [Low] net: enetc: Fixes tag queues stable backport with untagged
  prerequisite
- [Low] net: enetc: pci_reset_function_locked() in probe emits spurious
  warnings
--

commit aa38b0e20b15752a5fed9c070bac713496d659b2
Author: Claudiu Manoil <claudiu.manoil@nxp.com>

> net: enetc: Reset ENETC v4 VFs through the PCI core at probe
>
> enetc_pci_probe() issues a function level reset with pcie_flr() before
> enabling the device. pcie_flr() bypasses the device specific reset
> methods, so the work around for erratum ERR053454 is not applied: on
> ENETC v4 devices with a hardware coherent interconnect, a VSI FLR loads
> SIBCAR and SICCAR with the register map reset values instead of the
> IERB values, and the VF does not work.
>
> Reset ENETC v4 VFs with pci_reset_function_locked() instead, so that the
> PCI core uses the reset quirk for these devices, which saves SIBCAR and
> SICCAR before the FLR and restores them afterwards. The device lock is
> already held during probe, as required by this helper, and the helper
> also saves and restores the PCI state around the reset.
>
> Fail the probe if the reset fails, so that a VF is never used with the
> wrong cache attributes. All other ENETC devices keep using pcie_flr().
>
> Depends on "PCI: Add reset quirk for NXP ENETC v4 VFs (erratum
> ERR053454)".
>
> Fixes: 24579bb24660 ("net: enetc: Enable probing of version 4.4 devices")
> Signed-off-by: Claudiu Manoil <claudiu.manoil@nxp.com>

[Severity: Low]
The Fixes: 24579bb24660 ("net: enetc: Enable probing of version 4.4 devices=
")
tag queues this commit for automated stable backporting, while its
prerequisite commit "PCI: Add reset quirk for NXP ENETC v4 VFs (erratum
ERR053454)" carries neither a Fixes: nor a Cc: stable@vger.kernel.org tag.

If stable tooling picks this patch alone, it compiles cleanly but
pci_reset_function_locked() runs plain FLR without the ERR053454
SIBCAR/SICCAR workaround.  Marking the prerequisite commit for stable
inclusion avoids a silent no-op backport.

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/e=
thernet/freescale/enetc/enetc.c
> index d72e7dcbe6060..a8a946254857c 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c
> @@ -3784,7 +3784,19 @@ int enetc_pci_probe(struct pci_dev *pdev, const ch=
ar *name, int sizeof_priv)
>  	size_t alloc_size;
>  	int err, len;
> =20
> -	pcie_flr(pdev);
> +	if (pdev->revision =3D=3D ENETC_REV4 &&
> +	    pdev->device =3D=3D NXP_ENETC_VF_DEV_ID) {
> +		/* Reset through the PCI core, so that the device specific
> +		 * reset method applies the ERR053454 workaround.
> +		 */
> +		err =3D pci_reset_function_locked(pdev);
> +		if (err)
> +			return dev_err_probe(&pdev->dev, err,
> +					     "VF reset failed\n");
> +	} else {
> +		pcie_flr(pdev);
> +	}
> +
>  	err =3D pci_enable_device_mem(pdev);

[Severity: High]
Does calling pci_reset_function_locked() before pci_enable_device_mem()
break ENETC v4 VFs passed through to a guest VM via VFIO?

In a VFIO guest, vfio_config_init() virtualizes PCI_COMMAND_MEMORY so the
VMM gates BAR0 MMIO decoding on it.  pci_dev_save_and_disable() clears
PCI_COMMAND_MEMORY before __pci_reset_function_locked() invokes
reset_nxp_enetc4_vf().

reset_nxp_enetc4_vf() then accesses BAR0 with ioread32() and iowrite32()
while BAR0 decoding is disabled (and after FLR before pci_dev_restore()
restores BARs and PCI_COMMAND), causing guest synchronous external aborts
or bogus 0xffffffff reads and corrupted SIBCAR/SICCAR writes.

Enabling PCI_COMMAND_MEMORY before BAR0 accesses in reset_nxp_enetc4_vf()
(as reset_qualcomm_wlan() does) and checking PCI_POSSIBLE_ERROR() on the
reads would avoid touching an unmapped BAR.

[Severity: High]
Can an untrusted VFIO guest persist poisoned SIBCAR and SICCAR cache
attributes across VF resets and into host enetc_vf probe?

Generic vfio-pci permits unrestricted guest writes to VF BAR0, including
SIBCAR and SICCAR.  On VM teardown, vfio_pci_core_disable() calls
__pci_reset_function_locked() -> reset_nxp_enetc4_vf(), which reads the
live BAR0 values before FLR and writes them back afterwards.

When the VF is later rebound to host enetc_vf (or assigned to another
guest), enetc_pci_probe() preserves those same poisoned values via
pci_reset_function_locked(), and enetc_configure_si() never reprograms
cache attributes on ENETC v4.

On a hardware-coherent interconnect, this allows an untrusted guest to
cause persistent VF denial of service or silent DMA data corruption across
VM and host boundaries until a PF or SoC reset.  Restoring host-trusted
initial values captured before guest exposure would prevent this.

[Severity: Medium]
Does calling pci_reset_function_locked() without pci_cfg_access_lock()
leave userspace PCI config accesses unblocked during the VF reset?

pci_reset_function_locked() expects the full lock acquired by
pci_dev_lock() (both device_lock() and pci_cfg_access_lock()), but driver
core probe only holds device_lock(&pdev->dev), leaving
pdev->block_cfg_access clear.

Because the VF sysfs config attribute is already exposed before probe
runs, concurrent userspace reads (such as udev or lspci) during the 100 ms
FLR window can observe transient or invalid config data, and privileged
config writes can be lost when pci_dev_restore() overwrites config space.

Bracketing the reset with pci_cfg_access_lock(pdev) and
pci_cfg_access_unlock(pdev), as netc_switch_reset() does, serializes these
accesses.

[Severity: Medium]
Can calling pci_reset_function_locked() in enetc_pci_probe() trigger
lockdep warnings on NUMA systems?

When dev_to_node(&dev->dev) is an online NUMA node and
pci_physfn_is_probed(dev) is false (such as when VFs are created after PF
probe completes), pci_call_probe() dispatches local_pci_probe() to a
pci_probe_wq kworker while the lock holder waits in flush_work():

Caller                        kworker (pci_probe_wq)
__device_attach()
  device_lock(&pdev->dev)
  pci_call_probe()
    queue_work_on(...)
                              local_pci_probe_callback()
                                enetc_vf_probe()
                                  enetc_pci_probe()
                                    pci_reset_function_locked()
                                      device_lock_assert()  <-- lockdep warn
    flush_work(&arg.work)

Because lockdep checks current->held_locks on the kworker thread, the
device_lock_assert() calls in pci_reset_function_locked(),
pci_dev_save_and_disable(), and __pci_reset_function_locked() fire three
lockdep warnings (and panic kernels with panic_on_warn).

[Severity: Medium]
Can pci_reset_function_locked() silently fall back to raw FLR and succeed
without applying the ERR053454 workaround?

If pcie_reset_flr() returns -ENOTTY inside reset_nxp_enetc4_vf() (for
example on a pci_dev_wait() timeout), reset_nxp_enetc4_vf() skips
restoring SIBCAR/SICCAR and propagates -ENOTTY.

__pci_reset_function_locked() treats -ENOTTY as an unsupported method and
falls through to the raw flr entry in dev->reset_methods[].  If that
second FLR succeeds, enetc_pci_probe() proceeds with wrong cache
attributes.

The same fallback occurs when CONFIG_PCI_QUIRKS is disabled (FSL_ENETC_VF
does not depend on PCI_QUIRKS) or if userspace removes device_specific via
sysfs reset_method before VF bind.

[Severity: Low]
Does calling pci_reset_function_locked() during probe emit spurious
warnings on every ENETC v4 VF?

local_pci_probe() sets pci_dev->driver before calling enetc_vf_probe(),
and enetc_vf_driver has no err_handler.  pci_dev_save_and_disable() and
pci_dev_restore() therefore log pci_warn() "resetting" and "reset done"
messages on every VF probe, with "reset done" logged even on failure.

Adding err_handler reset callbacks to enetc_vf_driver later would also
invoke them before pci_set_drvdata() is called.  Calling pci_save_state(),
__pci_reset_function_locked(), and pci_restore_state() directly (as
mlxsw_pci_reset_at_pci_disable() does) avoids these warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217132558.2526=
772-1-claudiu.manoil@nxp.com?part=3D2
