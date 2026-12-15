Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324450;
	b=t1+siZv4Z/NLgkiurFFYnR1YyMoDPMidICt0CA4AdtviUs3QFyEpdAw1BK74DnPTE+Sj
	 zUEUeiufGL+lZSLcOQVVSYi1Z5KiHeyhPoRnm+Obtx9Knt7y4+k18bDiSV/s6ly6F2dyS
	 IWsQ0t/BHBs9VmHOChI/mk2HLrJSxfUNoXtUxFMo2HrpiIc/B+6g7IKRV+r8QetWKUOiI
	 ZB+UF8Ya/gcWfF6TRmS/WGMC1mKSmjiQuMffK7AE4DJQ1LpVmkleClwiNTI7XxB1RKq+K
	 gEIdW1nGLkwOQZiPwzgPdZo4g2vpb7jB3OHuLzt7Gl7L94kZQND6fMInHKU0VaxC6dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zFHFgEEu150/RMqxToncqDBOLWMMaUV8f16P90JcPZ8=;
	b=nqAto8Uh5lJc3hsmToBwl9opnEY3aOaCaNGL1z0pwNj1u5Q57tWg0QSl8CR0EYHi1WEU
	 YHKJZ+ZWNdsxf66k4jhxxhf8ObjGjuNaDi9JHMJCyJkTfi4TJsIxXoJzciyaJ6ZCfRKi7
	 ErekBVrnSn2dtweuTMr9zavQvUVxSZt9YAOqEhkHIZi2gHzqVg5CGo07ROEvGlUd0kVsL
	 cwt5NGp2UY6HAIUPm5u+q+K2YITyO5LGDKf6YMM43D7QjmFUEVAM57B99GAP6Y/3xD1dY
	 9cl1cO8Wuodpxwt/AFQqk8NInlF+pz9WC4+9gPfBnJuARADphP0532xxBcA/51U+6lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQG0MoFJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B16606A31D
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 08:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQG0MoFJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1280A1F01564;
	Tue, 15 Dec 2026 08:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324449;
	bh=zFHFgEEu150/RMqxToncqDBOLWMMaUV8f16P90JcPZ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bQG0MoFJwPx6T0FucI/J45LLxpeNUzOxOIeomRpJHLM7uQa55uFQC85TrB/XZBIxK
	 fW8wncBHG8+bojh5IgEJfhxvSgeiRX0rXZHzol7+ZmiSApmQZ0z1PnOhSdn7ZANlGc
	 JlDQWAiSw3GnoK1Cezcy2ZrobJEIz400mz4O0/xMXkDWG5feu+VZVqmmMI2CAhRanj
	 ZB+1HpgEy+HTwFr+NfpsRQSGwhwuLdk+fCWcXQ0ygfFGGVVlNxORVDiFllF+c6IMy5
	 mdV8gh+L3OmDoMqzdg4fYp6lf+4iiT0ST7kjWtaGt+vhtBfeCX4Ph2wN85JnDgczwc
	 E9QUqOHM6nP7g==
Message-ID: <sashiko-outbox-270236@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/5] Bluetooth: hci_qca: Add auxiliary driver for
 PCIe M.2 modules
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manivannan Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261215-pci-m2-bt-rework-v3-1-f4b4640f886c@oss.qualcomm.com>
References: <20261215-pci-m2-bt-rework-v3-0-f4b4640f886c@oss.qualcomm.com>
 <20261215-pci-m2-bt-rework-v3-1-f4b4640f886c@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 08:47:28 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] Bluetooth: hci_qca: UAF on UART unbind due to missing
  device_link in aux probe
- [Medium] Bluetooth: hci_qca: double unregister and double-free on
  qca_init() error
- [Medium] Bluetooth: hci_qca: race setting hdev/qcadev state in
  qca_bt_aux_probe()
- [Medium] Bluetooth: hci_qca: missing device_link allows PM race with
  host UART
--

commit 01da6db18458389b5d458bcdd40ec51c97eb37cb
Author: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

Bluetooth: hci_qca: Add auxiliary driver for PCIe M.2 modules

This commit adds an auxiliary driver to hci_qca for PCIe M.2 combo modules
whose Bluetooth UART transport and power sequencing are provided at runtime,
along with a shared auxiliary device header and error unwinding in
qca_init().

> diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
> index f695fe3c70e76..8bcc484b8af98 100644
> --- a/drivers/bluetooth/hci_qca.c
> +++ b/drivers/bluetooth/hci_qca.c

[ ... ]

> @@ -2944,15 +2943,140 @@ static struct serdev_device_driver qca_serdev_dr=
iver =3D {
>  	},
>  };
> =20
> +static int qca_bt_aux_probe(struct auxiliary_device *adev,
> +			    const struct auxiliary_device_id *id)
> +{
> +	struct pcie_m2_bt_auxdev *bt_auxdev =3D to_pcie_m2_bt_auxdev(adev);
> +	struct serdev_device *serdev =3D bt_auxdev->serdev;

[Severity: High]
Can unbinding the underlying UART host controller cause a use-after-free on
serdev->ctrl while qca_bt_aux_driver is still bound?

Unlike qca_serdev_driver, adev is parented to the pwrseq platform device
rather than the UART controller, and serdev->dev has no driver bound.  When
the UART controller unbinds, serial_core_remove_one_port() ->
serdev_tty_port_unregister() removes serdev, drops the final reference on
serdev->ctrl (freeing struct serdev_controller), and shuts down the UART
port without invoking qca_bt_aux_remove().

Any later serdev_device_*() call from hci_uart_write_work(), qca_suspend(),
or qca_bt_aux_remove() then dereferences the freed serdev->ctrl.  Adding a
managed device_link from &adev->dev to the UART host controller (or serdev)
would ensure adev unbinds before the UART tears down.

[ ... ]

> +	err =3D hci_uart_register_device(&qcadev->serdev_hu, &qca_proto);
> +	if (err)
> +		return dev_err_probe(dev, err,
> +				     "failed to register hci_uart device\n");
> +
> +	hdev =3D qcadev->serdev_hu.hdev;
> +
> +	if (controllable) {
> +		hci_set_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP);
> +		hdev->shutdown =3D qca_hci_shutdown;
> +	}
> +
> +	if (data->capabilities & QCA_CAP_WIDEBAND_SPEECH)
> +		hci_set_quirk(hdev, HCI_QUIRK_WIDEBAND_SPEECH_SUPPORTED);
> +
> +	if (!(data->capabilities & QCA_CAP_VALID_LE_STATES))
> +		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_LE_STATES);
> +
> +	if (data->capabilities & QCA_CAP_HFP_HW_OFFLOAD)
> +		qcadev->support_hfp_hw_offload =3D true;

[Severity: Medium]
Can hdev->power_on race with the post-registration initialization of
qcadev->support_hfp_hw_offload, hdev->shutdown, and hdev->quirk_flags here?

Because qca_open() does not set HCI_UART_INIT_PENDING,
hci_uart_register_device() synchronously calls hci_register_dev(hdev), which
publishes hdev and queues hdev->power_on on a high-priority workqueue before
returning:

CPU0                               kworker
qca_bt_aux_probe()
  hci_uart_register_device()
    hci_register_dev(hdev)
      queue_work(..., &hdev->power_on)
                                   hci_power_on()
                                     ...
                                       qca_setup()
                                         if (qcadev->support_hfp_hw_offload)
                                           <-- reads false
  qcadev->support_hfp_hw_offload =3D true

When this happens, qca_setup() silently skips HFP hardware offload setup;
early close or management paths can similarly miss hdev->shutdown or the
quirk flags.  Setting support_hfp_hw_offload before
hci_uart_register_device() and configuring hdev before hci_register_dev()
runs (for example via HCI_UART_INIT_PENDING and hci_uart_init_ready()) would
close the race.

[ ... ]

> +static struct auxiliary_driver qca_bt_aux_driver =3D {
> +	.name =3D "qca_bt",
> +	.probe =3D qca_bt_aux_probe,
> +	.remove =3D qca_bt_aux_remove,
> +	.id_table =3D qca_bt_aux_id_table,
> +	.driver =3D {
> +		.pm =3D &qca_pm_ops,
> +#ifdef CONFIG_DEV_COREDUMP
> +		.coredump =3D hciqca_coredump,
> +#endif
> +	},
> +};

[Severity: Medium]
Without a device_link between &adev->dev and the host UART controller, can
qca_suspend() and qca_resume() race with UART port suspend and resume?

Because adev sits under the pwrseq platform device rather than the UART
controller and cyclic OF graph fw_devlinks are relaxed to
DL_FLAG_SYNC_STATE_ONLY (which dpm_wait_for_consumers() skips), the PM core
enforces no suspend/resume ordering between them when async suspend is
enabled or dpm_list ordering diverges:

CPU0                           CPU1
dpm_suspend()                  dpm_suspend()
  ...                            ...
  uart_suspend_port()            qca_suspend()
                                   serdev_device_write_buf(...)
                                   wait_event_interruptible_timeout(...)
                                     <-- UART suspended, -ETIMEDOUT

qca_suspend() can then fail with -ETIMEDOUT and abort system suspend, or
touch a suspended UART, and qca_resume() can clear QCA_SUSPENDING before
uart_resume_port() completes.

>  int __init qca_init(void)
>  {
> -	serdev_device_driver_register(&qca_serdev_driver);
> +	int err;
> +
> +	err =3D serdev_device_driver_register(&qca_serdev_driver);
> +	if (err)
> +		return err;
> +
> +	err =3D auxiliary_driver_register(&qca_bt_aux_driver);
> +	if (err)
> +		goto err_serdev;
> =20
> -	return hci_uart_register_proto(&qca_proto);
> +	err =3D hci_uart_register_proto(&qca_proto);
> +	if (err)
> +		goto err_aux;
> +
> +	return 0;
> +
> +err_aux:
> +	auxiliary_driver_unregister(&qca_bt_aux_driver);
> +err_serdev:
> +	serdev_device_driver_unregister(&qca_serdev_driver);
> +
> +	return err;
>  }
> =20
>  int __exit qca_deinit(void)
>  {
> +	auxiliary_driver_unregister(&qca_bt_aux_driver);
> +
>  	serdev_device_driver_unregister(&qca_serdev_driver);
> =20
>  	return hci_uart_unregister_proto(&qca_proto);
>  }

[Severity: Medium]
Can unwinding inside qca_init() lead to a double unregister and double free
when the hci_uart module is later unloaded?

hci_uart_init() in drivers/bluetooth/hci_ldisc.c ignores the return value of
qca_init() and still returns 0, so the module remains loaded and
hci_uart_exit() unconditionally runs qca_deinit() on unload.  If
hci_uart_register_proto() fails, bus_remove_driver() frees drv->p without
clearing it and auxiliary_driver_unregister() frees auxdrv->driver.name
without clearing it; the second unregister from qca_deinit() then uses
drv->p after free and double-frees qca_bt_aux_driver.driver.name.

Either hci_uart_init() should propagate errors from sub-protocol init
functions, or qca_init() and qca_deinit() should track which drivers remain
registered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-pci-m2-bt-=
rework-v3-0-f4b4640f886c@oss.qualcomm.com?part=3D1
