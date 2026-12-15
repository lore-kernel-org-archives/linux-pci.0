Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344080;
	b=cPcf/rmHVNFbykcWTniXWHZcdDrrno9MkuV5lgu4Yp2BRw3jhzdv4RjvZsWaSDOlK/Ls
	 0u5twadernBgKOpNyDdwigRDLJh2xUawjJjNepHwcmjj/pZHIgXIk8BlCKPm++HPLviEe
	 AQxSWnrN3YAhm4ouvzRxOO4d4KUt6S4MIs5nfivAWn1sHh0nzhpfPSU0kH0vvefdTEAWk
	 l483TN6DGEtXtMbSI9CXQqt02M7cSiXcX4L1i8pIiuD8jL8KKm9O/iDxBnhISeW757Bvr
	 BjTxO3cqQFCU2RaQRrNSZO52Y3JaJq1BKCOlaSDMlH9TWL33SwsdTQaVmWqZBjR87Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344080;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=tn8gZO/ZBnQoSd9I1HK5d/nekAQc/auQ4mpdAVnQsfg=;
	b=T4BnC2xzfVDCly9TL0qn8J55+G4KSyYuvRsxCGIcmZqAFssFMD7Kq/+T8iPPN065Y0fp
	 EfA7WlKEPoF0x6TxWn4PppTESCnd7CDMpdn/Ky1zcahJ7g6MHVzSKoe7pzrnzUXQNRFYw
	 jqVafjNC3xSpcZ74tJZHjOyFtc5bCSgH/Zk5yYwcWx9gSvPuxYr/oKGRwHoRSXh833GhB
	 hNwmsxeDtqBUdLdTEviQanJe8aRjGIGEgBWgQeU9iibFIqMpB2EcL6nnEeRvtAvfflFG4
	 sqTy2of/NjUkRkwYF6aTUvWwUaR+ZbtX8SBuX7ZFqgpXhMhU83di60T6phQiHdzEexw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDLf9KT2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 345A0606A31D;
	Tue, 15 Dec 2026 14:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDLf9KT2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 760061F00936;
	Tue, 15 Dec 2026 14:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344080;
	bh=tn8gZO/ZBnQoSd9I1HK5d/nekAQc/auQ4mpdAVnQsfg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PDLf9KT25wkk+3O1KQLccFmDLEQDQGeHQfVW1JdS9XHsiGwNtK3PcOcOuGPV/UXWX
	 12fOZu9SnZudkG0yeEuHPAz2h8ER8+YXLTLwuuoC+n8+fw0BAh3EJFgOHgphIbLUNf
	 xC0EbK3P00MxIb8Na42pCenNyvW/UBbAXjJewupizkM7vtUU/qj0/dFnd1ebqT66EZ
	 ZS6c1nc1iFt2zhMemeV+/g/vspIn4x70eOLKDG+WH3ula1ZSkxbxuMGeZTKBnqRXvx
	 d6E/F9tUSSiy15sudboXWM1RGq/OFyYBrYx9Iv9gTCHY4zcXT27qxdlQLFVJ9yAETJ
	 mZtIU1orePIVQ==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Hans de Goede <hansg@kernel.org>,
 Ilpo =?UTF-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
 Maximilian Luz <luzmaximilian@gmail.com>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Benjamin Tissoires <bentiss@kernel.org>,
 x86 Platform Driver <platform-driver-x86@vger.kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>, Linux PCI <linux-pci@vger.kernel.org>
Subject:
 [PATCH v1 1/2] platform/surface: surface3-wmi: Do not call
 acpi_bus_scan/trim()
Date: Tue, 15 Dec 2026 15:12:37 +0100
Message-ID: <3989450.kQq0lBPeGt@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
In-Reply-To: <23346337.EfDdHjke4D@rafael.j.wysocki>
References: <23346337.EfDdHjke4D@rafael.j.wysocki>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>

Most probably, s3_wmi_probe() calls acpi_bus_trim() to get rid of the
generic PNP0C0D lid driver and it calls acpi_bus_scan() to restore
that driver on errors.  Similarly, acpi_bus_scan() is called by
s3_wmi_remove() to restore the generic lid driver.

However, the above is done by both s3_wmi_probe() and s3_wmi_remove()
without requisite locking.

Moreover, after commit 52d864019636 ("ACPI: button: Convert the driver
to a platform one"), the ACPI button driver that binds to PNP0C0D lids
by default does not bind directly to an ACPI device any more, so
calling acpi_bus_trim() to get rid of it is pointless.  It is similarly
pointless to call acpi_bus_scan() to restore that driver.

To address this, make s3_wmi_probe() call device_release_driver() to
get rid of the PNP0C0D lid platform driver and make s3_wmi_probe()
and s3_wmi_remove() call device_attach() to restore it.

While at it, fix the misspelled PNPC0C0D device ID in a comment.

Fixes: 52d864019636 ("ACPI: button: Convert the driver to a platform one")
Fixes: 3dda3b3798f9 ("platform/x86: Add custom surface3 platform device for controlling LID")
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/platform/surface/surface3-wmi.c |   19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

--- a/drivers/platform/surface/surface3-wmi.c
+++ b/drivers/platform/surface/surface3-wmi.c
@@ -43,7 +43,7 @@ static const struct dmi_system_id surfac
 
 struct surface3_wmi {
 	struct acpi_device *touchscreen_adev;
-	struct acpi_device *pnp0c0d_adev;
+	struct device *pnp0c0d_dev;
 	struct acpi_hotplug_context hp;
 	struct input_dev *input;
 };
@@ -145,7 +145,7 @@ static int s3_wmi_check_platform_device(
 
 	/* check for LID ACPI switch */
 	if (!strcmp(ACPI_BUTTON_HID_LID, acpi_device_hid(adev))) {
-		s3_wmi.pnp0c0d_adev = adev;
+		s3_wmi.pnp0c0d_dev = dev;
 		return 0;
 	}
 
@@ -193,6 +193,12 @@ static int s3_wmi_create_and_register_in
 	return 0;
 }
 
+static void s3_wmi_pnp0c0d_lid_device_attach(void)
+{
+	if (device_attach(s3_wmi.pnp0c0d_dev))
+		dev_info(s3_wmi.pnp0c0d_dev, "No driver\n");
+}
+
 static int __init s3_wmi_probe(struct platform_device *pdev)
 {
 	int error;
@@ -208,7 +214,8 @@ static int __init s3_wmi_probe(struct pl
 	if (!s3_wmi.touchscreen_adev)
 		return -ENODEV;
 
-	acpi_bus_trim(s3_wmi.pnp0c0d_adev);
+	/* detach the generic PNP0C0D LID driver */
+	device_release_driver(s3_wmi.pnp0c0d_dev);
 
 	error = s3_wmi_create_and_register_input(pdev);
 	if (error)
@@ -222,7 +229,7 @@ static int __init s3_wmi_probe(struct pl
 	return 0;
 
  restore_acpi_lid:
-	acpi_bus_scan(s3_wmi.pnp0c0d_adev->handle);
+	s3_wmi_pnp0c0d_lid_device_attach();
 	return error;
 }
 
@@ -231,8 +238,8 @@ static void s3_wmi_remove(struct platfor
 	/* remove the hotplug context from the acpi device */
 	s3_wmi.touchscreen_adev->hp = NULL;
 
-	/* reinstall the actual PNPC0C0D LID default handle */
-	acpi_bus_scan(s3_wmi.pnp0c0d_adev->handle);
+	/* restore the generic PNP0C0D LID driver */
+	s3_wmi_pnp0c0d_lid_device_attach();
 }
 
 static int __maybe_unused s3_wmi_resume(struct device *dev)



