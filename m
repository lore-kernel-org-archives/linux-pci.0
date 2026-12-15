Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324473;
	b=H4FQzSWQQAb1I2p25pLJEAW6zHz861rogKLTWD2W/SrzpA5BmbC9OA6feaG9/xOxMe89
	 wECZ79uBJF9bZD9NbDwrwp8XzHamNxnfqRVwrT+OOUZAt1zH4f3kwVKW98iFSN7rBdCK7
	 RkyhQ1kzuVlPuYJtjL2PA6r+9wmRtwrH7FMtNWX4F4kzDDoXbWKq4TCb13GEeqTLKNMEp
	 t84AFe1AaWjf9gzLP1/c8rD9fOycep/F/rIPYoODzsVJU8pwsU4g47IiTOwPribwImluH
	 Qw8wWsiMLBJnQEuwnD1ru3+HQmYDN+VutKkDLRUsdodg+3nUjG+MXXyeO26mHEYCp6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aLXlGEO5Jlybxp2rwlot1nC5MwqhVIOc7m+wGr/ghik=;
	b=twTuLizZmxrYwnI8IM/woI/o0XKGCaHK4l4ZJrlHiPWzko1fBGjeOhev87oUg5jpcyDP
	 aTaJXhJXqy8SIwWihxbdu66vhwlDp8TqSbD56gy5wyWK2hn/l1gNcu50c8kQCtxrgl8bN
	 MoKome48MRiy620b4lu0zJceUK1QOMMAeNE012PMvSRsfY/XEKTyRcCNgmSwljX/Mwx9g
	 edRf6duLfMjG2klUqfeE01oDsYl7BTvok0hOK/YDoKAhuTHEjueWQytK03oTvRJN4D7pY
	 d+RTobAzqjHuo2CHOsOLKfAL4npq2vdaeR6ElKSU+Tubqc+i0XyPgYLmrVLk5rVU6mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBTQxk+5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C43606A33A
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 08:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBTQxk+5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00E191F01564;
	Tue, 15 Dec 2026 08:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324473;
	bh=aLXlGEO5Jlybxp2rwlot1nC5MwqhVIOc7m+wGr/ghik=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PBTQxk+5Po90fGEW3DMsiPAqHtxxXq+ag3BDPKiNL8Xnw3ylnfIJc9TRMFWZx7lf/
	 cJlIK6lp4V0NLe+X274QNcx13btERUfX/E8/o4Qsx5JNwmmyLmZifU8HE0OhEwbjIg
	 3t3T9gOAxhjrsmYxKhNn+Z+G5dPDGNmlVQTmj5gh+JeNgcnnqrfW3bbbVkmEasj59E
	 UWR8atIcofIs6Amu0hdyB2+YintMfj2qPQZhvoR65yJhBA4rBXC3t7teEZFASIswjZ
	 66FAvnOspDEupV4sIpwADddKboixe6UPb6FJYrtGKI8S315ywmZpzw6EJFS0JY8R4E
	 6T1XDKgooYOsw==
Message-ID: <sashiko-outbox-270237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/5] Bluetooth: btnxpuart: Add auxiliary driver for
 PCIe M.2 modules
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manivannan Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261215-pci-m2-bt-rework-v3-2-f4b4640f886c@oss.qualcomm.com>
References: <20261215-pci-m2-bt-rework-v3-0-f4b4640f886c@oss.qualcomm.com>
 <20261215-pci-m2-bt-rework-v3-2-f4b4640f886c@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 08:47:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] Bluetooth: btnxpuart: missing PM ordering link between auxdev
  and serdev
--

commit a73cb412eaa0f10dc5002b723c3d4036082041b1
Author: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

Bluetooth: btnxpuart: Add auxiliary driver for PCIe M.2 modules

This commit adds an auxiliary driver to btnxpuart so 88W8987 PCIe M.2
modules discovered by the power sequencing driver can reuse the serdev
UART transport, power sequence, PM callbacks, and coredump support.

> diff --git a/drivers/bluetooth/btnxpuart.c b/drivers/bluetooth/btnxpuart.c
> index 5c730e3361141..482992e64477e 100644
> --- a/drivers/bluetooth/btnxpuart.c
> +++ b/drivers/bluetooth/btnxpuart.c

[ ... ]

> +static int nxp_bt_aux_probe(struct auxiliary_device *adev,
> +			    const struct auxiliary_device_id *id)
> +{
> +	struct pcie_m2_bt_auxdev *bt_auxdev =3D to_pcie_m2_bt_auxdev(adev);
> +	struct device *dev =3D &adev->dev;
> +	struct btnxpuart_dev *nxpdev;
> +	struct pwrseq_desc *pwrseq;
> +	int err;
> +
> +	nxpdev =3D devm_kzalloc_obj(dev, *nxpdev);
> +	if (!nxpdev)
> +		return -ENOMEM;
> +
> +	nxpdev->nxp_data =3D (const struct btnxpuart_data *)id->driver_data;
> +	if (!nxpdev->nxp_data)
> +		return -ENODATA;
> +
> +	nxpdev->serdev =3D bt_auxdev->serdev;
> +	auxiliary_set_drvdata(adev, nxpdev);

[ ... ]

> +static struct auxiliary_driver nxp_bt_aux_driver =3D {
> +	.name =3D "nxp_bt",
> +	.probe =3D nxp_bt_aux_probe,
> +	.remove =3D nxp_bt_aux_remove,
> +	.id_table =3D nxp_bt_aux_id_table,
> +	.driver =3D {
> +		.pm =3D &nxp_pm_ops,
> +#ifdef CONFIG_DEV_COREDUMP
> +		.coredump =3D nxp_serdev_coredump,
> +#endif
> +	},
> +};

[Severity: Medium]
Can nxp_serdev_suspend() and nxp_serdev_resume() run out of order with the
underlying UART controller when bound via nxp_bt_aux_driver?

On the serdev path, nxp_pm_ops is attached to serdev->dev (a child of
serdev->ctrl->dev), so the PM core orders Bluetooth suspend before UART
suspend and resume after UART resume.

On the auxiliary path, nxp_pm_ops is attached to adev->dev under the M.2
connector device, and no device_link connects adev->dev to serdev->dev
(nxp_register_dev() also still parents hdev->dev under serdev->dev).

With asynchronous PM (for example on PCI-attached UARTs), the UART
controller can suspend while nxp_serdev_suspend() is still driving break
or TIOCM lines in ps_control(), and nxp_serdev_resume() can call
ps_control() before the UART has resumed, failing sleep/wakeup transitions.

Adding a device_link with adev->dev as consumer and serdev->dev as
supplier in nxp_bt_aux_probe() (or in the auxiliary device producer) would
preserve PM ordering with the UART controller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-pci-m2-bt-=
rework-v3-0-f4b4640f886c@oss.qualcomm.com?part=3D2
