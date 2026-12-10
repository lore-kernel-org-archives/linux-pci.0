Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889339;
	b=0jveGdn2hem21cmuMvdPWlLoepjYavibD7Eve1KLpOYmk50mxHco8PZrd3PpiICF5E1t
	 TeEbcL/UQD37owzSgdrvcUnBdgWLeSc7u+tfg40Jb+Fh3PHeu2QfiZ3K7i5e33bjcpT29
	 GcqpGhafQLvIv0I4Q8noQfhTPS6gJfichKQB5bPID55m1qjiujHAcdTiXXdV7ll2yMhOP
	 bxRdDdhJgsvuKRbB3NNBcqEMa6SEwkH5dJsl8LnrPwoWAzMob6Ks12CNqc6ygX2nTEXEH
	 WXC9E1sHmM5LnkoOq+LEGzv3BXJ9BwKwjdbRBxXw/A8CWl408koo6qEPvKNbjVk8Jiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889339;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RLKzaO7tPIrzBQIZgcms+DP8e34dilvEqVSZU8dOKbY=;
	b=0X196Rujx2rvKQGhrTImGZUojjtaXJiRbAfMMK2OivXy9S8veI9oGl/Tpo/bK1Mz8lCA
	 ST/EUE50QeggG14gHuJv3GxIoeIQVMJYWInFalrpWkMx+RTNj39f/OAul0nrRVf6ZCt2l
	 Ty42Midv0hhxmpEzqyw4Aq9+IZazY/MSy5zqChpVyiKvdVmstbi/tIqu6yz39WuWAnXfg
	 qUxzsL3Bpfv+LjURat5Bpo4DChbz0o450lz6S8niNpyp8fZ7MG9BMD6xpxAQ6M12f8hKJ
	 LKCyK8ihxprpzdhWqKPaosPGP/8eOoJN+iZasfn1RTgzhpbfFRbpqa13/cnB2Uv909g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kizs6Q72;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811AF606A327;
	Thu, 10 Dec 2026 07:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kizs6Q72
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD41F1F0092B;
	Thu, 10 Dec 2026 07:55:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889339;
	bh=RLKzaO7tPIrzBQIZgcms+DP8e34dilvEqVSZU8dOKbY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kizs6Q722lufk8lHYLwaKzjSYLIVWLWqASvkiTj6UOGZgTiE5cAIK1EwYjWuhryyS
	 NVVWjGqm9FZBnR5oEm02/bIr4H3S+Kb4rP4pWa5buesAkark4xDrQqtgASXxGTbwRZ
	 +1J9PW9IXdbP5+9WKppWcxe7M3bjBvcg5RtDoN2XDWu+jUBuwdmx2rN4YZyo8zjKQK
	 MSxMDGIue9OtNvBlCNmlzGnD8W34/otnXeZy6ehYC/Vo5oU3q9/txUMhoL99AASKtV
	 fjMcm88XWVdlnEQo5Pv+qQCBN6eKICooXuCCa3dNTCcl+iRZ3hNFpMa162dOUg7lE1
	 7ctaoMkHjzRaA==
Message-ID: <sashiko-outbox-260451@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/17] PCI: rcar-gen4: Add Root Port reset support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Koichiro Den" <den@valinux.co.jp>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261210072951.3662349-10-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
 <20261210072951.3662349-10-den@valinux.co.jp>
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
Date: Thu, 10 Dec 2026 07:55:38 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] PCI: rcar-gen4: request_firmware() called in
  rcar_gen4_pcie_reset_root_port()
- [High] PCI: rcar-gen4: Root Port reset omits core/PHY reset on V4H/V4M
- [High] PCI: rcar-gen4: unsynchronized DBI access during
  reset_root_port()
- [Medium] PCI: rcar-gen4: missing ltssm_control() unwind in
  rcar_gen4_pcie_start_link()
- [Medium] PCI: rcar-gen4: phy_powered desyncs on error in
  rcar_gen5_pcie_ltssm_control()
- [Medium] PCI: rcar-gen4: uncached request_firmware() during Root Port
  reset
- [Medium] PCI: rcar-gen4: uncleared PCIEINTSTS0 latches allow DBI read
  during reset
- [Low] PCI: rcar-gen4: rcar_gen4_pcie_host_msi_init() mixes goto and
  scoped_guard()
--

commit 6c179c8e8f09cdf58bb1fc60a6ba040be35757a7
Author: Koichiro Den <den@valinux.co.jp>

PCI: rcar-gen4: Add Root Port reset support

This commit implements the host bridge reset_root_port() callback for R-Car
Gen4 and Gen5 PCIe controllers so PCI error recovery can reset and
reinitialize the controller without releasing clocks or the Gen5 PHY.  It
also adds a spinlock and flag to keep APP interrupts masked across a reset
and tracks Gen5 PHY power state to avoid double phy_power_off() calls.

> diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/co=
ntroller/dwc/pcie-rcar-gen4.c
> index e910c623549e6..4d204cc74a029 100644
> --- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> +++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c

[ ... ]

> @@ -322,6 +332,21 @@ static void rcar_gen4_pcie_common_deinit(struct rcar=
_gen4_pcie *rcar)
>  	clk_bulk_disable_unprepare(DW_PCIE_NUM_CORE_CLKS, dw->core_clks);
>  }
> =20
> +/* Reset and restore registers while clocks and PHY remain initialized. =
*/
> +static int rcar_gen4_pcie_common_reinit(struct rcar_gen4_pcie *rcar)
> +{
> +	int ret;
> +
> +	ret =3D rcar_gen4_pcie_reset(rcar);
> +	if (ret)
> +		return ret;
> +
> +	if (rcar->drvdata->configure)
> +		rcar->drvdata->configure(rcar);
> +
> +	return 0;
> +}

[Severity: High]
Does omitting DW_PCIE_CORE_RST and APP_HOLD_PHY_RST break Root Port reset on
R-Car V4H and V4M?

rcar_gen4_pcie_common_reinit() only toggles DW_PCIE_PWR_RST through
rcar_gen4_pcie_reset(), leaving DW_PCIE_CORE_RST continuously deasserted.
As documented in 295657e392df ("PCI: rcar-gen4: Add Application/Local
register reset control"), reinitializing R-Car V4H without toggling
DW_PCIE_CORE_RST causes DBI reads to return all zeroes, which lets
rcar_gen4_pcie_reset_root_port() return 0 with a wedged controller because
dw_pcie_wait_for_link() errors are ignored.

In addition, rcar_gen4_pcie_ltssm_control(rcar, false) only clears
APP_LTSSM_ENABLE without re-asserting APP_HOLD_PHY_RST, and BIT(17) in
phy_base + 0x0f8 from the initial firmware download is never cleared.  When
dw_pcie_start_link() calls rcar_gen4_pcie_ltssm_control(rcar, true), the
cold PHY register programming, BIT(18) poll, and firmware reload run against
a PHY that was never put back into reset.

[ ... ]

> @@ -563,9 +603,11 @@ static int rcar_gen4_pcie_host_msi_init(struct dw_pc=
ie_rp *pp)
>  	writel(0, rcar->base + AXIINTCCONT);
> =20
>  	/* Deconfigure MSI interrupt signal */
> -	val =3D readl(rcar->base + PCIEINTSTS0EN);
> -	val &=3D ~MSI_CTRL_INT;
> -	writel(val, rcar->base + PCIEINTSTS0EN);
> +	scoped_guard(raw_spinlock_irqsave, &rcar->app_lock) {
> +		val =3D readl(rcar->base + PCIEINTSTS0EN);
> +		val &=3D ~MSI_CTRL_INT;
> +		writel(val, rcar->base + PCIEINTSTS0EN);
> +	}
> =20
>  	return ret;
>  }

[Severity: Low]
This isn't a runtime bug, but rcar_gen4_pcie_host_msi_init() mixes goto err
with scoped_guard(), which include/linux/cleanup.h advises against.  Either
use raw_spin_lock_irqsave()/raw_spin_unlock_irqrestore() under the err label
or drop the goto.

[ ... ]

> @@ -661,14 +703,87 @@ static int rcar_gen4_pcie_host_setup(struct dw_pcie=
_rp *pp)

[ ... ]

> +/*
> + * R-Car Gen4 SoC PCIe controllers and R-Car Gen5 SoC PCIe4 controller h=
ave
> + * a single Root Port per instance, so the 'pci_dev' is ignored and the =
whole
> + * controller is reset. The PCI core serializes the callers through its
> + * device locks.
> + */
> +static int rcar_gen4_pcie_reset_root_port(struct pci_host_bridge *bridge,
> +					  struct pci_dev *pdev)
> +{
> +	struct rcar_gen4_pcie *rcar =3D dev_get_drvdata(bridge->dev.parent);
> +	struct dw_pcie *dw =3D &rcar->dw;
> +	struct dw_pcie_rp *pp =3D &dw->pp;
> +	struct device *dev =3D dw->dev;
> +	int ret;
> +
> +	/* A failed resume may have left the controller powered down. */
> +	if (dw->suspended)
> +		return -EBUSY;
> +
> +	rcar_gen4_pcie_quiesce_irqs(rcar);
> +
> +	dw_pcie_stop_link(dw);
> +
> +	rcar_gen4_pcie_host_perst_assert(pp, true);
> +
> +	ret =3D rcar_gen4_pcie_common_reinit(rcar);
> +	if (ret)
> +		goto out;

[Severity: High]
Can concurrent Root Port config-space reads hit DBI while DW_PCIE_PWR_RST is
asserted or settling and trigger an arm64 SError?

rcar_gen4_pcie_reset() holds DW_PCIE_PWR_RST asserted for 1 ms and sleeps
another 1 ms for asynchronous reset settling, during which DBI accesses
generate an SError on R-Car V4H.  World-readable Root Port sysfs attributes
such as current_link_speed_show() call pci_bus_read_config_*() without
taking device_lock() or checking block_cfg_access:

CPU0                                CPU1
rcar_gen4_pcie_reset_root_port()
  rcar_gen4_pcie_common_reinit()
    rcar_gen4_pcie_reset()
      reset_control_assert(...)
      fsleep(1000)                  current_link_speed_show()
                                      pcie_capability_read_word(...)
                                        dw_pcie_own_conf_map_bus()
                                          readw(dbi_base + ...) <-- SError

Additionally, pci_try_reset_function() (for example via
vfio_pci_ioctl_reset()) only locks the child endpoint, leaving
root_port->block_cfg_access cleared so /sys/bus/pci/devices/<rp>/config also
reads pci->dbi_base directly during the reset.  DWC debugfs files also read
DBI without synchronizing against reset_root_port().

[Severity: Medium]
Can stale PCIEINTSTS0 link-up latches let a concurrent child config read hit
DBI during rcar_gen4_pcie_reset()?

dw_pcie_stop_link() disables LTSSM in rcar_gen4_pcie_stop_link() without
clearing RDLH_LINK_UP | SMLH_LINK_UP in PCIEINTSTS0CLR, so those latches
remain set until rcar_gen4_pcie_start_link() runs after the reset:

CPU0                                CPU1
rcar_gen4_pcie_reset_root_port()
  dw_pcie_stop_link()
    /* PCIEINTSTS0 still latched */
  rcar_gen4_pcie_reset()
    reset_control_assert(...)
    fsleep(1000)                    current_link_speed_show()
                                      dw_pcie_other_conf_map_bus()
                                        rcar_gen4_pcie_link_up()
                                          dw_pcie_link_up_debug_check()
                                            readl(dbi_base...) <-- SError

Clearing RDLH_LINK_UP | SMLH_LINK_UP via PCIEINTSTS0CLR in
rcar_gen4_pcie_stop_link() would make rcar_gen4_pcie_link_up() return false
from the APP register without touching DBI.

> +
> +	ret =3D rcar_gen4_pcie_host_setup(pp);
> +	if (ret)
> +		goto out;
> +
> +	ret =3D dw_pcie_setup_rc(pp);
> +	if (ret)
> +		goto out;
> +
> +	ret =3D dw_pcie_start_link(dw);
> +	if (ret)
> +		goto out;

[Severity: High]
Can dw_pcie_start_link() deadlock or fail permanently by invoking
request_firmware() during a runtime Root Port reset on R-Car V4H/V4M?

dw_pcie_start_link() calls rcar_gen4_pcie_ltssm_control(rcar, true) ->
rcar_gen4_pcie_download_phy_firmware(), which calls request_firmware() while
PCI bus/rescan locks are held and the link is stopped.  If /lib/firmware is
on storage behind the resetting Root Port, request_firmware() deadlocks
waiting for I/O from the frozen controller; if the firmware was only in
initramfs, the reset fails with -ENOENT and leaves rcar->reinit_pending set
with APP interrupts permanently masked.

[Severity: Medium]
Does releasing the PHY firmware buffer after probe force uncached filesystem
I/O during runtime Root Port reset?

rcar_gen4_pcie_download_phy_firmware() calls release_firmware(fw) after
probe, and the firmware loader cache is only active across system
suspend/resume (FW_LOADER_NO_CACHE at runtime), so a runtime reset performs
a synchronous filesystem read via kernel_read_file_from_path_initns().  When
error recovery or a bridge reset quiesces an NVMe drive behind the Root Port
via nvme_dev_disable(), its I/O queues remain frozen until reset_root_port()
returns, deadlocking a rootfs read for /lib/firmware/rcar_gen4_pcie.bin;
retaining the firmware image in the driver from probe would avoid filesystem
I/O during reset.

[Severity: Medium]
Does rcar_gen4_pcie_reset_root_port() leave PERST# deasserted and LTSSM
running when dw_pcie_setup_rc() or dw_pcie_start_link() fails?

Jumping directly to out leaves PERST# deasserted, LTSSM enabled, and the
Gen5 PHY powered on while rcar->reinit_pending keeps APP interrupts masked.

Similarly, in rcar_gen4_pcie_start_link(), if rcar_gen5_pcie_speed_control()
times out after rcar_gen5_pcie_ltssm_control(rcar, true) has called
phy_power_on() and set rcar->phy_powered =3D true, it returns without calli=
ng
ltssm_control(rcar, false).  Both dw_pcie_host_init() and
dw_pcie_resume_noirq() bypass err_stop_link on dw_pcie_start_link() failure
and call phy_exit() with phy->power_count still 1, leaving rcar->phy_powered
stuck at true so a subsequent resume skips phy_power_on().

[ ... ]

> @@ -944,11 +1061,17 @@ static int rcar_gen5_pcie_ltssm_control(struct rca=
r_gen4_pcie *rcar, bool enable
>  	}
>  	writel(val, rcar->base + PCIERSTCTRL1);
> =20
> +	/* A reset retry may find the PHY already powered off. */
> +	if (enable =3D=3D rcar->phy_powered)
> +		return 0;
> +
>  	if (enable)
>  		phy_power_on(rcar->phy);
>  	else
>  		phy_power_off(rcar->phy);
> =20
> +	rcar->phy_powered =3D enable;
> +
>  	return 0;
>  }

[Severity: Medium]
Can setting rcar->phy_powered unconditionally desynchronize it from
phy->power_count when phy_power_on() or phy_power_off() fails?

In drivers/phy/phy-core.c, a failed phy_power_on() rolls back regulator and
runtime PM references and leaves phy->power_count at 0, so setting
rcar->phy_powered =3D true causes the next phy_power_off() to underflow
phy->power_count to -1 with unbalanced runtime PM and regulator puts.
Conversely, a failed phy_power_off() leaves phy->power_count at 1, so
setting rcar->phy_powered =3D false skips any retry and leaks PHY power
references.  Even if the return value is ignored, rcar->phy_powered should
only be updated when the PHY call returns 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210072951.3662=
349-1-den@valinux.co.jp?part=3D9
