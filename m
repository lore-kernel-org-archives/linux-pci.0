Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344745;
	b=KTkpQw3NC2mpp28LJieSjrXsn5g2j6MfaalZq3+PAEUQ+4cRIKBbdXyLgWSgEpvCuT1d
	 vBa98tM+1pVLYkCGRmFi/OI5hjwrCNQ8oS9IOJUiUmPVQ/snZups/tQPawFU/6PeYs2oh
	 ePPNlbqW+RR4ber4o8glUp0VmZTe+lie1nPooZNBdqypfi/mNENisBDcUi8wCqkl1dLXv
	 YeR0et6sm5hAWKRKmjdqm3tk4qNX9ft2lCGRxT4G+6l7MGXhmGY9lnDgO/m49u/30b6T7
	 otFshd4E9S/eY7+Sfcv4Wb5aZtEalXNwrjcBxlkykdnG7iOQBaYW3trBulLiiolpFDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344745;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aBRv67kh7qYNsxwQRRql/iea1dALTHdRkgcUHmtGYgY=;
	b=cDbclA3FXB8iKG7tJPMyC0CRONpFGeSCyOBq/Z4zZOMG+d4R3/N4EIA8442FY+MESjAz
	 J3hy8Ttu7s41w+1JsztZq52A0ZmotbmUYbmkjXJcATqmEMgftdGzZdoSsTh/tcimKkc7y
	 +RRouI8m1C8eIXRvpO0wRt61uFftg/h+9WeFbnej/BNyykm9f2rrp8XhM/k602f2RZxoD
	 AI5rAMpjqjYK148ZoIdh9Hi3667EyIiUMWCXYM9bq6CrQnIF1gbBVt+aslf4tLrVViOSV
	 yPH+nHeTwN+dPHN2zyOInLd6KC10RSaLGWyQBVs8HTNF5X4gCQzS0J7iTZ1Pu6PGuoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5JlEDFU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC94606A31D
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 14:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5JlEDFU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16F721F00936;
	Tue, 15 Dec 2026 14:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344745;
	bh=aBRv67kh7qYNsxwQRRql/iea1dALTHdRkgcUHmtGYgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i5JlEDFUFmrP3Rw3a56Tst12hXV9BBOZQ0W+jF0e2d53xSbC9ybNiGXei8OVGt/uz
	 GgAA1OgDFJ0pUI9tgLUpg8kQ/odnYh5Ud3Qe6IwSUWSQwCqzDuaXwesEqa1tcF0Og5
	 8P/+fRPTgJu/LPcMtCHqI3vBIb8OkNG6Tlg7MxQpKIVvk1R7V85aFK7QbZ3Wlg9JOu
	 pyFgykaCEsm0/NDFTTmRWzOyXYHrmr36O1YE4d//YSDMHmEXjnEM279mCCgk4V5Ijs
	 PhP2KOAkB3FMPvkTp8F1vDwFmXEgYwluJCNDp4sREYur4jcGIQ5jil3h6mVlUcEX0E
	 mYFB7jqUeq/7Q==
Message-ID: <sashiko-outbox-270799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/2] platform/surface: surface3-wmi: Do not call
 acpi_bus_scan/trim()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: "Linux PCI" <linux-pci@vger.kernel.org>
In-Reply-To: <3989450.kQq0lBPeGt@rafael.j.wysocki>
References: <23346337.EfDdHjke4D@rafael.j.wysocki>
 <3989450.kQq0lBPeGt@rafael.j.wysocki>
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
Date: Tue, 15 Dec 2026 14:25:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] platform/surface: device_release_driver() fails to block
  acpi-button rebind
- [Medium] platform/surface: missing get_device()/put_device() for
  pnp0c0d_dev
- [Low] platform/surface: inverted device_attach() check in surface3-wmi
--

commit 92a16d16c2959b29e9ed2693149bef899c16dd1b
Author: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

platform/surface: surface3-wmi: Do not call acpi_bus_scan/trim()

This commit replaces the acpi_bus_trim() and acpi_bus_scan() calls on the
PNP0C0D lid ACPI device with device_release_driver() and device_attach() on
its platform device.

> diff --git a/drivers/platform/surface/surface3-wmi.c b/drivers/platform/s=
urface/surface3-wmi.c
> index 6c8fb7a4dde44..082681c673d0f 100644
> --- a/drivers/platform/surface/surface3-wmi.c
> +++ b/drivers/platform/surface/surface3-wmi.c

[ ... ]

> @@ -145,7 +145,7 @@ static int s3_wmi_check_platform_device(struct device=
 *dev, void *data)
> =20
>  	/* check for LID ACPI switch */
>  	if (!strcmp(ACPI_BUTTON_HID_LID, acpi_device_hid(adev))) {
> -		s3_wmi.pnp0c0d_adev =3D adev;
> +		s3_wmi.pnp0c0d_dev =3D dev;
>  		return 0;
>  	}

[Severity: Medium]
Should s3_wmi_check_platform_device() take a reference on dev with
get_device() before storing it in s3_wmi.pnp0c0d_dev?

bus_for_each_dev() does not retain iterated devices after the callback
returns.  If the PNP0C0D platform device is unregistered and freed by
acpi_platform_device_remove_notify(), later device_attach() or dev_info()
calls on s3_wmi.pnp0c0d_dev will hit a use-after-free.

Taking get_device(dev) here and calling put_device() on s3_wmi_probe()
error paths and in s3_wmi_remove() would keep the device alive.

> @@ -193,6 +193,12 @@ static int s3_wmi_create_and_register_input(struct p=
latform_device *pdev)
>  	return 0;
>  }
> =20
> +static void s3_wmi_pnp0c0d_lid_device_attach(void)
> +{
> +	if (device_attach(s3_wmi.pnp0c0d_dev))
> +		dev_info(s3_wmi.pnp0c0d_dev, "No driver\n");
> +}

[Severity: Low]
Is this device_attach() check inverted?

device_attach() returns 1 when a driver binds, 0 when no matching driver is
found, and a negative error code on failure.  As written, this logs "No
driver" on every successful re-attach and stays silent when no driver
matches.

[ ... ]

> @@ -208,7 +214,8 @@ static int __init s3_wmi_probe(struct platform_device=
 *pdev)
>  	if (!s3_wmi.touchscreen_adev)
>  		return -ENODEV;
> =20
> -	acpi_bus_trim(s3_wmi.pnp0c0d_adev);
> +	/* detach the generic PNP0C0D LID driver */
> +	device_release_driver(s3_wmi.pnp0c0d_dev);

[Severity: Medium]
Can acpi-button still bind to s3_wmi.pnp0c0d_dev after this
device_release_driver() call?

device_release_driver() only unbinds an already-attached driver and leaves
the device matchable by platform_match().  Since CONFIG_ACPI_BUTTON and
CONFIG_SURFACE3_WMI are both tristate, loading button.ko after
s3_wmi_probe() binds acpi-button anyway, causing conflicting SW_LID events.

Adding a Surface 3 ACPI_BUTTON_LID_INIT_DISABLED entry to dmi_lid_quirks in
drivers/acpi/button.c, or using driver_override to block rebinding, would
prevent acpi-button from attaching.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/23346337.EfDdHjke4D=
@rafael.j.wysocki?part=3D1
