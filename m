Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042306;
	b=wM5sfftJHTQ3e/T1gezH0B0UqfbCYx/0d3Wwd2tV/QDhgEngdS6MXicC/oeOfjUhZu6v
	 9PRZDr1vuombmSYja6fxufmedp268dZD0VA7zn8WN5R3pJHE95C+6on+gmD4PXHb0SoTd
	 GI69U1Ic/qD6BRTSxP8kS1Ubcx+xBy7a3HvhWUeLhaou0lpDQ476HAFg2oaRi3VyxisEw
	 qTVZCNVAvPU3dHPV4O85PrEgzFW8kPQ/NoYrKR1F6Ya+43GsN/a7vlRDwug+ewiLjnM/I
	 drK8E7di2RC2jNsnY3U0JDXHOWNqHwsgAOJvs4kurD9stHtNY9FN+Or8sLzickXHfaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042306;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WtdjhH6mh3qdjzvk0406Bak19kD9r2FrtebNL4/ads4=;
	b=v5QHC4PHYYvEajkYXHbDq6HUjblj3OEUECjZGLO5U6py9agF/Zwd43z0Ip7KhPvG/IeW
	 He7kvkhgl5TrcavlT/WFaUTwh4kvcYoXDfz+Hq61b/z9UUYaaZyWXvLjE8DiKa6dxRsMD
	 WCeUoCfM25abtgslknj4/Me8n24sI/D/haTHWhd3ve3fKRa13SWZX1nUNH60VbRHTeOIt
	 MkcCQH1g9T69jj+OK8w4biK2SjiXxW+OjAA2e7tflMa9pEY8JRF6TKICP/dwvPEJS5lxm
	 HCMSsSw8S/QsC4MY+MFY46xuvJBr++1DnKa7gjy/Rv87jQXHUqfeZpqwUyuSZnPj4CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/L0vi8D";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 118A9606A334
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 12:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/L0vi8D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8928A1F00927;
	Mon, 30 Nov 2026 12:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796042305;
	bh=WtdjhH6mh3qdjzvk0406Bak19kD9r2FrtebNL4/ads4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A/L0vi8D1GokRxMyrpJQhVZO+gbllNLHupT62KjTZPl6+a6z53miL8RNKLOoj67Sk
	 uUI3+X95wKhj5ZjPCba0n6+yQklTZDQyVjpDpeAFcSdwwmtbn/jy+dlt72xh7uJidS
	 qU1npYgwIpW/elPqPeZ69rnTVomiIOsoUMDVT/zQ0j8u03+UvPSEsl7raYUd3cg8gb
	 FkFU8XT6luWgRF1K+/vJ1h8ePbtiH7Y2zOb4f+j9NUFzqr7FidoNvKKbHKOyGABw5l
	 zzZpZhTcjC7fipHFmWsmrCwTplaTaGr/v8dZsFuHtmXs4Yw/80yWbCALLHEtFTDpae
	 KzOwOuGiTUcsw==
Message-ID: <sashiko-outbox-241075@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] Bluetooth: hci_qca: Add auxiliary driver for
 PCIe M.2 modules
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manivannan Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261130-pci-m2-bt-rework-v2-1-922fcad88987@oss.qualcomm.com>
References: <20261130-pci-m2-bt-rework-v2-0-922fcad88987@oss.qualcomm.com>
 <20261130-pci-m2-bt-rework-v2-1-922fcad88987@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 12:38:25 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] Bluetooth: hci_qca: NULL dereference in qca_dmp_hdr() for aux
  devices
- [Medium] Bluetooth: hci_qca: missing PM and coredump ops on
  qca_bt_aux_driver
--

commit 28d84e9c985d5fd3edfae6434f5aa52e0b7a1125
Author: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

Bluetooth: hci_qca: Add auxiliary driver for PCIe M.2 modules

This commit adds an auxiliary driver and shared header to bind to PCIe M.2
Bluetooth auxiliary devices created by the power sequencing driver,
registering the pre-allocated serdev UART transport and driving power via
devm_pwrseq_get().

> diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
> index d51db761f5a6d..1212520ab6f07 100644
> --- a/drivers/bluetooth/hci_qca.c
> +++ b/drivers/bluetooth/hci_qca.c
[ ... ]
> @@ -2920,15 +2922,118 @@ static struct serdev_device_driver qca_serdev_dr=
iver =3D {
>  	},
>  };
> =20
> +static int qca_bt_aux_probe(struct auxiliary_device *adev,
> +			    const struct auxiliary_device_id *id)
> +{
> +	struct pcie_m2_bt_auxdev *bt_auxdev =3D to_pcie_m2_bt_auxdev(adev);
> +	struct serdev_device *serdev =3D bt_auxdev->serdev;
> +	const struct qca_device_data *data;
> +	struct device *dev =3D &adev->dev;
> +	struct qca_serdev *qcadev;
> +	struct hci_dev *hdev;
> +	bool controllable;
> +	int err;
> +
> +	data =3D (const struct qca_device_data *)id->driver_data;
> +	if (!data)
> +		return -ENODATA;
> +
> +	qcadev =3D devm_kzalloc_obj(dev, *qcadev);
> +	if (!qcadev)
> +		return -ENOMEM;
> +
> +	qcadev->serdev_hu.serdev =3D serdev;
> +	qcadev->btsoc_type =3D data->soc_type;
> +	serdev_device_set_drvdata(serdev, qcadev);

[Severity: High]
Will qca_dmp_hdr() dereference a NULL serdev->dev.driver when generating a
devcoredump for an auxiliary device?

Because qca_bt_aux_driver binds to adev->dev rather than binding a serdev
driver to serdev->dev, hu->serdev is non-NULL while hu->serdev->dev.driver
remains NULL:

drivers/bluetooth/hci_qca.c:qca_dmp_hdr() {
    ...
	snprintf(buf, sizeof(buf), "Driver: %s\n",
		 hu->serdev ? hu->serdev->dev.driver->name : "hci_ldisc_qca");
	skb_put_data(skb, buf, strlen(buf));
}

When the controller crashes or a dump is triggered via force_devcd,
hci_devcd_init() invokes qca_dmp_hdr() and causes a NULL pointer
dereference.

[ ... ]

> +static struct auxiliary_driver qca_bt_aux_driver =3D {
> +	.name =3D "qca_bt",
> +	.probe =3D qca_bt_aux_probe,
> +	.remove =3D qca_bt_aux_remove,
> +	.id_table =3D qca_bt_aux_id_table,
> +};

[Severity: Medium]
Should qca_bt_aux_driver also wire up qca_pm_ops and hciqca_coredump in
qca_bt_aux_driver.driver?

Since serdev->dev has no bound driver on auxiliary devices, qca_suspend()
and qca_resume() will not run during system suspend/resume to quiesce
in-band sleep state, timers and work items or wait for in-flight firmware
downloads and SSR dumps, and the sysfs coredump trigger will not be wired
up.  Note that qca_suspend(), qca_resume() and hciqca_coredump() currently
use to_serdev_device(dev) before calling serdev_device_get_drvdata(),
whereas dev_get_drvdata(dev) would work for both serdev and auxiliary
devices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-pci-m2-bt-=
rework-v2-0-922fcad88987@oss.qualcomm.com?part=3D1
