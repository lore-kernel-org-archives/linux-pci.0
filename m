Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470889;
	b=pPs3yOI6KXuIdtPmPR2nRr03kWvt5xe1/lVLh7yiKcOc5mUx3nlGLQyTLl97ziSjOCsV
	 nYB7IdmM3b+ZKGClI3gz+NGN4HNG1nfSsvE8Bm74oWt/We4+R31UDfsa/7o0iK48bfLbR
	 ZtlE32oCp25ssY3mgA3TOlS11L69Az3QiMWR+KRBu6dNzlwC8cy4YxJFRc1dv/C4mstvv
	 d6BMmLOJL8rdr4OuThc7IzbioTKPTL8SRBQx9YRZSujKRVUnL7ggS+IzqGD156jlfO+ND
	 W7YDIebpYOrJr5MmePuFf7AoOs7+iePniCJ5o4au0JvJyJpYddOM2Nv/Y8tSM1cB0sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470889;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=NxE+KIsOViH8k9EHWFze081aIH4PVj/JAAToZmsZ72s=;
	b=kwRE742cOTdHaY7HciwHZ8NS0XZxL12IoonLEERIX67k3+rPBxAla7Akz8U5tRGoTgLp
	 0eSjJ9ObFExO4CgxL3E4qGchaydScWEwX3hN5XKfE3Tts0R0iSy84v5GilLZYxzT++Hnz
	 /AZmv3sX18nJlZkI3MDg9vrqNQqw/PM/awzKEOF4pxbM0Lm2rELmywI8h19k535ReBuEh
	 TOnlRiWLJ5/A/t42Cp/ckX0cvV9zwL9TSIxRQcTvDfZhFpPRvEFG4F5hbkyJ+4TkvkzmH
	 VWajXo+v9JwOF5Ge4qJs1PfhXWDw8IQxNl/nYt9Nro+7En7llJdMiFhC5q4vUZZnxZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aylKAbu7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC6AA606A31F;
	Mon, 28 Dec 2026 15:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aylKAbu7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 445D81F000D9;
	Mon, 28 Dec 2026 15:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798470889;
	bh=NxE+KIsOViH8k9EHWFze081aIH4PVj/JAAToZmsZ72s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aylKAbu7c/t8Ln5PYDAxuV2a41k9uEH0Vtf1ZeEZxzRSFL2VAWeZ8z7WFrE5RM360
	 h2QZydXqEbqjsADPDAD+Xt8T8/IV9bj7qS9hUKZVn+uj3oSn+0yJgUCDQK23kP7KSS
	 OmKWQM7iCa7UwdRKafg1JpQws6kgrUOvM+1kKMYhlJHmbSArGbZrT0IW8Gy6cgQrHo
	 glq5b3N0wMdYcEtFCIYOYTaHnHbQHllVwhMYA41br8DiaVV3XRx1drfygrduYcufJi
	 KW9jwzUMvicI5imetcQe3U4KvLesykKLyBjmDMC34MJsgdm+sgyS++8ye6fVcrUMPb
	 R8cezD947rz4w==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux PCI <linux-pci@vger.kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Linux ACPI <linux-acpi@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Mika Westerberg <westeri@kernel.org>
Subject:
 [PATCH v3 2/2] PCI: acpiphp: Avoid acpi_scan_lock deadlock in
 acpiphp_disable_slot()
Date: Mon, 28 Dec 2026 16:14:27 +0100
Message-ID: <14165301.uLZWGnKmhe@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
In-Reply-To: <2437768.ElGaqSPkdT@rafael.j.wysocki>
References: <2437768.ElGaqSPkdT@rafael.j.wysocki>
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

Acquiring acpi_scan_lock unconditionally in acpiphp_disable_slot() may
cause a deadlock with acpiphp_unregister_hotplug_slot() to occur because
the kernfs lock of the "power" slot attribute in sysfs is held when
acpiphp_disable_slot() runs.  The same kernfs lock is acquired by
acpiphp_unregister_hotplug_slot() under acpi_scan_lock.

Make acpiphp_disable_slot() use acpi_scan_lock_acquire_sysfs() instead of
acpi_scan_lock_acquire() to address that.

Fixes: 21369c77477a ("ACPI / hotplug / PCI: Execute _EJ0 under the ACPI scan lock")
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/pci/hotplug/acpiphp_glue.c |    9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -1043,9 +1043,14 @@ int acpiphp_disable_slot(struct acpiphp_
 
 	/*
 	 * Acquire acpi_scan_lock to ensure that the execution of _EJ0 in
-	 * acpiphp_disable_and_eject_slot() will be synchronized properly.
+	 * acpiphp_disable_and_eject_slot() will be synchronized properly,
+	 * but avoid deadlocking with acpiphp_unregister_hotplug_slot()
+	 * invoked via acpi_device_hotplug() and acpi_pci_root_remove().
 	 */
-	acpi_scan_lock_acquire();
+	ret = acpi_scan_lock_acquire_sysfs();
+	if (ret)
+		return ret;
+
 	pci_lock_rescan_remove();
 	ret = acpiphp_disable_and_eject_slot(slot);
 	pci_unlock_rescan_remove();



