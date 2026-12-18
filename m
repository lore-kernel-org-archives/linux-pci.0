Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611671;
	b=CHst0NUrRfJ0dOkPCf/Vd3zPWVta8buIaDb5EFK8erGXb6QaYBl6NE/bD8OEs30VOQG9
	 BhkaJpLg+76WbON+zDsBn2DFJ1yUTjH6bOpogtdg95qvO5lyoWX2n1fdh123N+ge0WiZO
	 FAslRA7zzBR8u8ILwmNIyRQfIe6mKK5pnvXTSMMWri79SRQKWwvH/L8R2XlyxbTKgZuWC
	 BImcQYgr9efXMKZmGuanJ69WvYBG4fygbW9WJkamhgxKrbviTcJR/y8yvnu5LQ+asnLB4
	 IvRv5e9m5fdlVivGkTGktsp97iNXU+hPiU1Ip9ZoAezAovZ+vvAdcXhsWqPVl6r9O8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611671;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HQjWLF5Sp10tScLRgXebF7BoeE9oTXex2C1FTxoiHhw=;
	b=dV9KBPdIy5UnWUi4rFSe8BPm/9oATynlm74XsCLzmCyL5DRmYT5DqjJ2dAH/zSmapPvK
	 3R/4IuzlsExcjBDzTfWkLu6gqXeMtmKdQF6LbEVsmAIqllHXj8hcpqt0VUUJA3WpTf0qp
	 IMNLF4OLzDfLklqqTxhcaTKd1L4Wi+ONmJK/H2CEEWVwKe7KQxsLsEvG29rbx53TcjApX
	 IgFSyzfzTDLc2KFgw1ItCbWpwx6fNUgmd2wSJXqMqJ3PNjY2zJlNwBdwnRssDONNk3v2U
	 ec/Vfj0sjE6XanA4uwBJJIQRdKqbOMVZjya7WblRJ1QdXp1xDTylXVtQD7vt/z9bacg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyXnttzx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6E0606A33A
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 16:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyXnttzx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09C511F000DE;
	Fri, 18 Dec 2026 16:34:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611671;
	bh=HQjWLF5Sp10tScLRgXebF7BoeE9oTXex2C1FTxoiHhw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TyXnttzxjKLsdqqa1haXFk04nAuQe9mrXNnl7AJQNpMXHOefZcnb8qh0yLANr1olh
	 Dn4V7x+w278uSOOewYIHTjOXrdstxZ+dqe67OdszWC37iJHa7+tAqa2WyZvlZXaaz1
	 5qCEuetar30EB4rmS8F+25gLJIl2qKONWTCBTVclQME3S5C9ExRLsai4tyuj0CegZI
	 Hvod9tPhYt9JHFZNQz84zWpfIWNNiphB8nwlUC/whDzYru5AxljIhXvrlt6WPZ7LAq
	 e2ST7uyHEbmecG+kB5S9MpGPcim5u5OMlBPB4Eh9hZIxoUW89KGFWGkTc+ydZZe9jC
	 lDS1yq0CqQOxA==
Message-ID: <sashiko-outbox-278180@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/ERR: Don't report recovery of devices disconnected
 before resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261218161849.1123932-1-rathodpriyank@google.com>
References: <20261218161849.1123932-1-rathodpriyank@google.com>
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
Date: Fri, 18 Dec 2026 16:34:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI/ERR: duplicate perm_failure callback and uevent in
  report_resume()
- [Medium] PCI/ERR: safe removal race before PCI_DEV_REMOVED in
  report_resume()
--

commit 82e3bcccde1d45080615fafc3cf3fd0bb0c7d79b
Author: Priyank Rathod <rathodpriyank@google.com>

PCI/ERR: Don't report recovery of devices disconnected before resume

This commit tracks devices visited during error_detected() and resumed or
disconnected in report_resume() so pcie_do_recovery() reports failure
instead of success when devices are disconnected or removed before resume.
It also delivers error_detected(pci_channel_io_perm_failure) and a
disconnect uevent in report_resume() for devices disconnected mid-recovery.

> diff --git a/drivers/pci/pcie/err.c b/drivers/pci/pcie/err.c
> index a450146fb285c..3b5897bcb3f89 100644
> --- a/drivers/pci/pcie/err.c
> +++ b/drivers/pci/pcie/err.c

[ ... ]

> @@ -169,21 +175,45 @@ static int report_slot_reset(struct pci_dev *dev, v=
oid *data)
>  	return 0;
>  }
> =20
> +struct pci_ers_resume_data {
> +	unsigned int resumed;
> +	unsigned int disconnected;
> +};
> +
>  static int report_resume(struct pci_dev *dev, void *data)
>  {
> +	struct pci_ers_resume_data *resume =3D data;
>  	struct pci_driver *pdrv;
>  	const struct pci_error_handlers *err_handler;
> =20
>  	device_lock(&dev->dev);
>  	pdrv =3D dev->driver;
> -	if (!pci_dev_set_io_state(dev, pci_channel_io_normal) ||
> -	    !pdrv || !pdrv->err_handler || !pdrv->err_handler->resume)
> +	if (test_bit(PCI_DEV_REMOVED, &dev->priv_flags))
> +		goto unlock;

[Severity: Medium]
Does checking PCI_DEV_REMOVED miss devices that are already stopped and
unbound during a concurrent safe removal?

During pci_stop_and_remove_bus_device(), pci_stop_bus_device() runs
pci_stop_dev() across the entire subtree before pci_remove_bus_device()
calls pci_destroy_dev() on any device.  pci_stop_dev() clears
PCI_DEV_ADDED and unbinds the driver via device_release_driver() without
marking the device disconnected or setting PCI_DEV_REMOVED:

CPU0                                  CPU1
pci_stop_and_remove_bus_device()
  pci_stop_dev(dev)
    pci_dev_test_and_clear_added(dev)
    device_release_driver(&dev->dev)
                                      report_resume(dev)
                                        device_lock(&dev->dev)
                                        test_bit(PCI_DEV_REMOVED, ...)
                                          -> false
                                        resume->resumed++
                                        pci_uevent_ers(..., RECOVERED)
                                          <-- spurious RECOVERED uevent
  pci_destroy_dev(dev)
    pci_dev_test_and_set_removed(dev)

In addition, pci_destroy_dev() sets PCI_DEV_REMOVED without holding
device_lock(&dev->dev), so this check is not serialized with it.

The same window affects test_bit(PCI_DEV_REMOVED, &bridge->priv_flags) in
pcie_do_recovery(), because pci_destroy_dev(bridge) runs last.  When
stopped children increment resume.resumed, pcie_do_recovery() returns
PCI_ERS_RESULT_RECOVERED and edr_handle_event() reports EDR_OST_SUCCESS.

Checking !pci_dev_is_added(dev) under device_lock(&dev->dev) or
serializing with pci_rescan_remove_lock would close this window.

> +	if (!pci_dev_set_io_state(dev, pci_channel_io_normal)) {
> +		/*
> +		 * The device has been disconnected, e.g. by a concurrent
> +		 * surprise removal.  It will not get ->resume(), so tell
> +		 * its driver instead of leaving it in the frozen state.
> +		 */
> +		if (pdrv && pdrv->err_handler &&
> +		    pdrv->err_handler->error_detected)
> +			pdrv->err_handler->error_detected(dev,
> +						pci_channel_io_perm_failure);
> +		pci_uevent_ers(dev, PCI_ERS_RESULT_DISCONNECT);
> +		resume->disconnected++;
> +		goto unlock;
> +	}

[Severity: Medium]
Can this invoke error_detected(pci_channel_io_perm_failure) and emit a
PCI_ERS_RESULT_DISCONNECT uevent repeatedly for a sibling that was
already disconnected before pcie_do_recovery() started?

If sibling B is already in pci_channel_io_perm_failure while still bound
under the same bridge, report_error_detected() sees
pci_dev_is_disconnected(B), votes PCI_ERS_RESULT_DISCONNECT, and emits a
disconnect uevent.

When a healthy sibling A votes PCI_ERS_RESULT_NEED_RESET, merge_result()
upgrades the combined status to PCI_ERS_RESULT_NEED_RESET, so recovery
proceeds to report_resume().

Because report_resume() cannot distinguish B from a device disconnected
after being frozen in this recovery, it invokes error_detected() with
pci_channel_io_perm_failure again, emits a duplicate disconnect uevent,
and increments resume->disconnected on every later error on A.

Drivers whose perm_failure handler is not idempotent, such as
sym2_io_error_detected() calling sym2_remove(), can suffer double
teardown or corrupted state from repeated callbacks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218161849.1123=
932-1-rathodpriyank@google.com?part=3D1
