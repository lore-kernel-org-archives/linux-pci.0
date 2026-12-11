Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970882;
	b=L0Qoqp7Be0468QhCnkpT52AzqTrABfGbtMrRYQUwlQGXi7fo4P/tnOzYCEVeVKlgEMV4
	 iD/d6lNVOvcx2hGSI7348gBQ8e4ml7ilWykCAZBH0MvorkzvNYTXhlfTxLDQtu4iS8w0f
	 kcJ/DGBmUXl0PMwbYEU6PIVSmpRVW6j4dnAMVUTgYESGJ1DEFn1HcsOHjpqt8xPdUnLk3
	 i47aH3G5jtNSLuZF9idhXFOJ9EHIjqose9eQq/85SxRrieYESuKTMJ0mq9cZWceqE0B5O
	 Oe5TQv0msMH5OlxFTIYW/fzxrJiA1L0gjFTwAYZIjXWF67fQzJv12PJDFXueYxekhzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rXOjL6TZAsgXCPb/P37QvtixOUnVda32m+Hb4hKjWFU=;
	b=FamXfg5RNrJipotFhgmX/n3RBt2dVcwDHMgsHnOUny0Dx1JSQ9LufVhnuD7TP8UFMn7Z
	 JwE7PKICjd+5xMSzccNnQfgVEP0TFk8A35azddX2Y+cluftA8N0O5Tjj9dOaRqGo1jPz6
	 ktzoYebyhepuuWJ2wyJRtVsPcaEgvWQSkKUncw3RKTy8wVbJE9OMoeO6BENfKSkhg6eMb
	 oPkL981/MhEWP4GOJ6l/EOEiwJZoOuembI+3cu/Ag78UPQkVeAC1r4eQn2Za9VqMWzx1S
	 hCH+62qS39waqDwYp6I+lqyD8gs2MuVGgZf1FTrkTcYrrXLW2Wq62Y9lruXnSs4q6mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A2b7/1Ir";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE18606A325
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 06:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2b7/1Ir
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C51F31F0092B;
	Fri, 11 Dec 2026 06:34:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970881;
	bh=rXOjL6TZAsgXCPb/P37QvtixOUnVda32m+Hb4hKjWFU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=A2b7/1IreEE2B+J9iOqsj5UJll2ZAavmccK1yEyJM482bIPvDWQFj75PX7QO0tTGl
	 nhxtPjuG8ctNwuxPtAXyvTbmq+ZgOcpJu8peJ2NXcI6WbvwU+HkhxjoUkQ03Tq73l+
	 LJPhXHteFGfvEqN7C6DmdE+YiI2xpBAZ3hA5ELfaPzO8gj8uz/yMmzwqCx8j/83SMQ
	 tpIVeAf6iBxNR/ftTL+rGZ7rJFGmphV3xgszbl6RZJI4qp0M3JEeFP0W0G1du0sfr0
	 +pZfvF/4ShSHO627yv+nUn8UCOPkq8Dl7nRq+Wf0OC2PPcJFUYWJLUzyL5ddw2+sZ3
	 QN6b8v0bfMH0w==
Message-ID: <sashiko-outbox-262707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] PCI: armada8k: Add support to reset Root Port upon
 link down event
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shailesh Rokade" <srokade@marvell.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261211060925.1324058-7-srokade@marvell.com>
References: <20261211060925.1324058-1-srokade@marvell.com>
 <20261211060925.1324058-7-srokade@marvell.com>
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
Date: Fri, 11 Dec 2026 06:34:41 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] PCI: armada8k: NULL deref in armada8k_pcie_irq_thread() before
  bus init
- [High] PCI: armada8k: armada8k_pcie_reset_root_port() skips reset when
  link is up
- [Medium] PCI: armada8k: UAF and unclocked MMIO on
  armada8k_pcie_probe() error path
- [Medium] PCI: armada8k: armada8k_pcie_irq_handler() ignores MASK2 on
  shared IRQ
- [Medium] PCI: armada8k: armada8k_pcie_host_init() unmasks link-down
  IRQ too early
- [Medium] PCI: armada8k: unlocked RMW race between hardirq and thread
  on DBI regs
- [Medium] PCI: armada8k: 100 ms mdelay() busy-wait in
  armada8k_pcie_host_init()
- [Medium] PCI: armada8k: incomplete reset_gpio error check in
  armada8k_pcie_probe()
- [Medium] PCI: armada8k: unlocked unpinned bus walk in
  armada8k_pcie_irq_thread()
- [Medium] PCI: armada8k: broken pci_rescan_bus() after
  pci_host_handle_link_down()
--

commit 82fde2555b46761140009ffc7b7fd3049f5bed3f
Author: Shailesh Rokade <srokade@marvell.com>

PCI: armada8k: Add support to reset Root Port upon link down event

This commit adds handling for the PCIe PHY link-down interrupt in the
Armada 8K driver by disabling LTSSM and masking the interrupt in the
hardirq handler, then invoking pci_host_handle_link_down() and
pci_rescan_bus() from a threaded handler.  It also registers a
reset_root_port callback to reinitialize the host and retrain the link.

> diff --git a/drivers/pci/controller/dwc/pcie-armada8k.c b/drivers/pci/con=
troller/dwc/pcie-armada8k.c
> index 49e79fadb2fbf..f1e0a24463a59 100644
> --- a/drivers/pci/controller/dwc/pcie-armada8k.c
> +++ b/drivers/pci/controller/dwc/pcie-armada8k.c

[ ... ]

> @@ -192,6 +200,36 @@ static void armada8k_pcie_mac_reset(struct dw_pcie *=
pci)
>  	udelay(1);
>  }
> =20
> +static int armada8k_pcie_reset_root_port(struct pci_host_bridge *bridge,
> +					 struct pci_dev *pdev)
> +{
> +	struct pci_bus *bus =3D pdev->bus;
> +	struct dw_pcie_rp *pp =3D bus->sysdata;
> +	struct dw_pcie *pci =3D to_dw_pcie_from_pp(pp);
> +	struct armada8k_pcie *pcie =3D to_armada8k_pcie(pci);
> +	struct device *dev =3D pcie->pci->dev;
> +	int ret;
> +
> +	ret =3D armada8k_pcie_host_init(pp);
> +	if (ret) {
> +		dev_err(dev, "failed to initialize host\n");
> +		return ret;
> +	}

[Severity: Medium]
Should armada8k_pcie_host_init() use msleep(100) instead of mdelay(100)
when pcie->reset_gpio is NULL?

The mdelay(100) added in commit "PCI: armada8k: Add support for MAC reset"
is now also executed at runtime on every link-down or secondary bus reset
via armada8k_pcie_reset_root_port().  The if (pcie->reset_gpio) branch
right above it already calls msleep(100), so spinning a CPU for 100 ms in
sleepable context while holding pci_rescan_remove_lock is unnecessary on
boards without reset-gpios.

[Severity: Medium]
Can armada8k_pcie_host_init() pass an error pointer to
gpiod_set_value_cansleep() when reset GPIO acquisition fails?

In armada8k_pcie_probe() (from commit "PCI: armada8k: Add support for
device reset"), devm_gpiod_get_optional() is only checked against
ERR_PTR(-EPROBE_DEFER) rather than IS_ERR().  Any other error pointer is
stored in pcie->reset_gpio, so if (pcie->reset_gpio) in
armada8k_pcie_host_init() evaluates true during probe and on every runtime
Root Port reset, triggering gpiolib warnings and skipping #PERST.

> +	ret =3D dw_pcie_setup_rc(pp);
> +	if (ret) {
> +		dev_err(dev, "failed to setup rc\n");
> +		return ret;
> +	}
> +
> +	dw_pcie_start_link(pci);
> +	dw_pcie_wait_for_link(pci);

[Severity: High]
Does armada8k_pcie_reset_root_port() skip the actual reset whenever the
link is currently up?

Registering pp->bridge->reset_root_port causes
pcibios_reset_secondary_bus() to route all Root Port secondary bus resets
(including sysfs reset, AER recovery, and VFIO device resets) here instead
of pci_reset_secondary_bus().  Because armada8k_pcie_host_init() guards
LTSSM disable, #PERST toggling, and armada8k_pcie_mac_reset() under
if (!dw_pcie_link_up(pci)), calling this on an active link skips the reset,
reprograms live RC registers in dw_pcie_setup_rc(), and returns 0.

Unconditionally stopping the link and resetting the port (after masking
PCIE_INT2_PHY_RST_LINK_DOWN so a caller-initiated reset does not trigger
armada8k_pcie_irq_thread()) would match the expected callback contract.

[ ... ]

> @@ -252,6 +290,13 @@ static int armada8k_pcie_host_init(struct dw_pcie_rp=
 *pp)
>  	       PCIE_INT_C_ASSERT_MASK | PCIE_INT_D_ASSERT_MASK;
>  	dw_pcie_writel_dbi(pci, PCIE_GLOBAL_INT_MASK1_REG, reg);
> =20
> +	/* Also enable link down interrupts */
> +	reg =3D dw_pcie_readl_dbi(pci, PCIE_GLOBAL_INT_MASK2_REG);
> +	reg |=3D PCIE_INT2_PHY_RST_LINK_DOWN;
> +	dw_pcie_writel_dbi(pci, PCIE_GLOBAL_INT_MASK2_REG, reg);

[Severity: Medium]
Is PCIE_INT2_PHY_RST_LINK_DOWN unmasked too early here?

armada8k_pcie_host_init() enables this interrupt without clearing
PCIE_GLOBAL_INT_CAUSE2_REG and before dw_pcie_setup_rc(),
dw_pcie_start_link(), and dw_pcie_wait_for_link() run.  Because the IRQ is
not IRQF_ONESHOT, and armada8k_pcie_irq_handler() clears CAUSE2 before
disabling LTSSM and masking the interrupt, any pending cause bit or
transient bounce during retraining fires the hardirq handler mid-recovery,
clearing PCIE_APP_LTSSM_EN and queuing another reset cycle.

[ ... ]

> @@ -269,6 +314,56 @@ static irqreturn_t armada8k_pcie_irq_handler(int irq=
, void *arg)
>  	val =3D dw_pcie_readl_dbi(pci, PCIE_GLOBAL_INT_CAUSE1_REG);
>  	dw_pcie_writel_dbi(pci, PCIE_GLOBAL_INT_CAUSE1_REG, val);
> =20
> +	/* Now clear the second interrupt cause. */
> +	val =3D dw_pcie_readl_dbi(pci, PCIE_GLOBAL_INT_CAUSE2_REG);
> +	dw_pcie_writel_dbi(pci, PCIE_GLOBAL_INT_CAUSE2_REG, val);
> +
> +	if (PCIE_INT2_PHY_RST_LINK_DOWN & val) {

[Severity: Medium]
Should this test mask PCIE_GLOBAL_INT_CAUSE2_REG with
PCIE_GLOBAL_INT_MASK2_REG?

pp->irq is requested with IRQF_SHARED and is shared with legacy PCI INTx
interrupts on Armada 8K.  Because hardware latches raw cause bits even when
masked, a shared interrupt arriving while PCIE_INT2_PHY_RST_LINK_DOWN is
masked will still enter this branch, disable LTSSM, and wake
armada8k_pcie_irq_thread().

> +		/*
> +		 * The link went down. Disable LTSSM immediately to kick
> +		 * off the flush mode.
> +		 */
> +		val =3D dw_pcie_readl_dbi(pci, PCIE_GLOBAL_CONTROL_REG);
> +		val &=3D ~(PCIE_APP_LTSSM_EN);
> +		dw_pcie_writel_dbi(pci, PCIE_GLOBAL_CONTROL_REG, val);
> +
> +		/*
> +		 * Mask link down interrupts. They can be re-enabled once
> +		 * the link is retrained.
> +		 */
> +		val =3D dw_pcie_readl_dbi(pci, PCIE_GLOBAL_INT_MASK2_REG);
> +		val &=3D ~PCIE_INT2_PHY_RST_LINK_DOWN;
> +		dw_pcie_writel_dbi(pci, PCIE_GLOBAL_INT_MASK2_REG, val);

[Severity: Medium]
Can these unlocked read-modify-write updates race with
armada8k_pcie_start_link() and armada8k_pcie_host_init()?

CPU0 (thread)                         CPU1 (<hardirq>)
armada8k_pcie_start_link()
  read PCIE_GLOBAL_CONTROL_REG
                                      armada8k_pcie_irq_handler()
                                        read PCIE_GLOBAL_CONTROL_REG
                                        clear PCIE_APP_LTSSM_EN
                                        write PCIE_GLOBAL_CONTROL_REG
  set PCIE_APP_LTSSM_EN
  write PCIE_GLOBAL_CONTROL_REG  <-- clobbers LTSSM disable

The same lost-update race applies to PCIE_GLOBAL_INT_MASK2_REG between
armada8k_pcie_host_init() and armada8k_pcie_irq_handler().  In addition,
armada8k_pcie_mac_reset() holds the MAC in soft reset while the shared
hardirq handler can concurrently perform DBI register accesses.

[ ... ]

> +static irqreturn_t armada8k_pcie_irq_thread(int irq, void *arg)
> +{
> +	struct armada8k_pcie *pcie =3D arg;
> +	struct dw_pcie *pci =3D pcie->pci;
> +	struct dw_pcie_rp *pp =3D &pci->pp;
> +	struct device *dev =3D pci->dev;
> +	struct pci_dev *port;
> +
> +	dev_dbg(dev, "hot reset or link-down reset\n");
> +	for_each_pci_bridge(port, pp->bridge->bus) {
> +		if (pci_pcie_type(port) =3D=3D PCI_EXP_TYPE_ROOT_PORT)
> +			pci_host_handle_link_down(port);
> +	}

[Severity: Medium]
Can this unlocked bus walk race with sysfs Root Port removal and cause a
use-after-free on port?

for_each_pci_bridge() iterates pp->bridge->bus->devices without holding
pci_bus_sem and passes an unpinned port to sleeping
pci_host_handle_link_down().

CPU0 (irq thread)                     CPU1 (sysfs remove)
for_each_pci_bridge(port, ...)
  pci_host_handle_link_down(port)
                                      remove_store()
                                        ... -> pci_destroy_dev(port)
                                          list_del(&port->bus_list)
                                          put_device(&port->dev) -> kfree
    pcie_do_recovery(port, ...)  <-- use-after-free
  list_next_entry(port, ...)     <-- list-poison dereference

Looking up and pinning the Root Port under down_read(&pci_bus_sem) with
pci_dev_get() (or pci_get_slot()), dropping the lock before calling
pci_host_handle_link_down(), and releasing with pci_dev_put() would avoid
this.

> +	if (armada8k_pcie_link_up(pci)) {
> +		msleep(PCIE_RESET_CONFIG_WAIT_MS);
> +		dev_dbg(dev, "Link is recovered. Starting enumeration!\n");
> +		/* Rescan the bus to enumerate endpoint devices */
> +		pci_lock_rescan_remove();
> +		pci_rescan_bus(pp->bridge->bus);
> +		pci_unlock_rescan_remove();
> +	}

[Severity: Medium]
Does calling pci_rescan_bus() after pci_host_handle_link_down() actually
re-enumerate endpoints as described in the commit message?

pci_host_handle_link_down() performs in-place recovery without removing
downstream pci_dev instances.  When pci_rescan_bus() runs afterward,
pci_scan_single_device() finds the existing device via pci_get_slot() and
returns it immediately, so existing or replaced endpoints are not
re-enumerated and BARs wiped by #PERST are not restored when AER recovery
does not run.

Under CONFIG_PCIEAER, pcie_do_recovery() has already resumed the Root Port
before pci_rescan_bus() touches PCI_BRIDGE_CONTROL and PCI_SEC_STATUS on
the active bridge.  Even on a previously empty bus, pcieport has already
enabled the Root Port, so __pci_bus_assign_resources_one() skips
pci_setup_bridge() and leaves the hardware bridge windows disabled for a
newly discovered endpoint.

[ ... ]

> @@ -290,8 +385,9 @@ static int armada8k_add_pcie_port(struct armada8k_pci=
e *pcie,
>  	if (pp->irq < 0)
>  		return pp->irq;
> =20
> -	ret =3D devm_request_irq(dev, pp->irq, armada8k_pcie_irq_handler,
> -			       IRQF_SHARED, "armada8k-pcie", pcie);
> +	ret =3D devm_request_threaded_irq(dev, pp->irq, armada8k_pcie_irq_handl=
er,
> +					armada8k_pcie_irq_thread,
> +					IRQF_SHARED, "armada8k-pcie", pcie);
>  	if (ret) {
>  		dev_err(dev, "failed to request irq %d\n", pp->irq);
>  		return ret;

[Severity: High]
Can armada8k_pcie_irq_thread() trigger a NULL pointer dereference if a
link-down interrupt arrives before dw_pcie_host_init() finishes?

The threaded IRQ is registered before dw_pcie_host_init() allocates
pp->bridge, and armada8k_pcie_host_init() unmasks
PCIE_INT2_PHY_RST_LINK_DOWN without clearing PCIE_GLOBAL_INT_CAUSE2_REG
while pp->bridge->bus is still NULL until pci_host_probe() ->
pci_register_host_bridge() assigns it.  If a link-down cause is already
latched or fires during initial link training, armada8k_pcie_irq_thread()
dereferences NULL pp->bridge or pp->bridge->bus in for_each_pci_bridge().

Requesting or unmasking link-down interrupts only after
dw_pcie_host_init() succeeds would avoid this window.

[Severity: Medium]
Can probe failure after dw_pcie_host_init() cause unclocked DBI accesses
and a use-after-free on pp->bridge?

Because devm_request_threaded_irq() is registered before
dw_pcie_host_init() calls devm_pci_alloc_host_bridge(), a failure in
dw_pcie_host_init() after armada8k_pcie_host_init() unmasks
PCIE_INT2_PHY_RST_LINK_DOWN returns to armada8k_pcie_probe() with the IRQ
still active.  The disable_phy error path powers off the PHYs and disables
the clocks before probe returns, allowing a triggered or shared IRQ to
perform unclocked DBI accesses, and LIFO devres teardown then frees
pp->bridge via devm_pci_alloc_host_bridge_release() before free_irq()
synchronizes with armada8k_pcie_irq_thread().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211060925.1324=
058-1-srokade@marvell.com?part=3D6
