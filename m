Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344076;
	b=y+9/F08klWCgsVPgEHYjWY+sATl67Gd60Qk9VFCBlC72pdRgqR+oFwwOfdAw0+pmWVPt
	 zIzr/b/c/F/2GQw1R6F61MTNMjjWCQD6E9piGkoj6XWb277iJ7mb65t31BO73JfBKj17k
	 JEFiBK9VfXlt5T9AR0gwYMmBPFwbSjT5SUCo1PmBBlGeNhnctY8QADjoVoD2DYmjmsn2r
	 59MOO+PsSnnmEQS2G6jVGDhNMuEewOJPWAVHhIa+2+Eosy4ERnkDhGxZdHPsGsdHmg1AJ
	 2f9FoDK0xw3G2r8324rimbyaDFeoKZCFs2ck3/vu9vt8TPzVckysuRHU7+6IjmoXqKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344076;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=TPdIwnEEIPmDiMsKO1kkMAYPgabLT4ufO2vak/aJEAI=;
	b=hz+NHy/JEi7gxuJEbexHGbrEzmCJeOjMIQduLtEfNRGKKN5tws3ReAtQcCwaMfaWeRmZ
	 teT+JrFxe47R1kwzDv/7S6w9hq3mDUKAZjpRRAuyKqcbhQCU8yAvyRdn8198qE7GRrpsj
	 S/ApyzMfIGY/AEXs4k5dm/q3s5wIkID1wKCvmj6ggMvoysUjlCW9H2mu6hQP2Et+FpsrT
	 GZJI3fYY2KsiCfI91tqi03LROZk+BwUHZV2vAH5Shp/fAkeicdSI5hQFGk5CAum3+WMSw
	 XNeBHH8ZXD0MTe0aOZSCE+sD7bVTDDkq9JeKA6zGNirzqnqPUqGL5/P5EFPoG8rgtNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRWe9JFf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E02606A324;
	Tue, 15 Dec 2026 14:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRWe9JFf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEA981F01567;
	Tue, 15 Dec 2026 14:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344076;
	bh=TPdIwnEEIPmDiMsKO1kkMAYPgabLT4ufO2vak/aJEAI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YRWe9JFf1yGv/Yq5vQSXpB8Wcmzkt4EeTVOEWrhWka5r3TKD/m5BBCCQnvN7RDqnQ
	 PifJgV8EaxnlEthzWYsLiEpuASlvBf73LrfbjQfvMBPNaxEQzJelFUtZHGKcTfNM+a
	 hJa5vb07bmUVMzSmqys7vsz1Y0ODYtE8QJ1MeIIj2owYxUggBrRDabBR1d9CDeJzU8
	 BqwyFpBLpEHpPTD41guXB6cF9YhYur8c7KzvUc3698m6Ms/jFXgPdznaGxmEfUILAM
	 QfaZ1bULV/i4V8Uy4JlV7gX/UuzWL2+2j4TkeT4+d170SehAl6QbPPghLE7/7aCbOA
	 RkMm/++YPFwbA==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Hans de Goede <hansg@kernel.org>,
 Ilpo =?UTF-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
 Maximilian Luz <luzmaximilian@gmail.com>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Benjamin Tissoires <bentiss@kernel.org>,
 x86 Platform Driver <platform-driver-x86@vger.kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>, Linux PCI <linux-pci@vger.kernel.org>,
 Mika Westerberg <westeri@kernel.org>
Subject:
 [PATCH v1 2/2] PCI: acpiphp/ACPI: scan: Add requisite locking to
 acpiphp_enable_slot()
Date: Tue, 15 Dec 2026 15:14:22 +0100
Message-ID: <9719582.CDJkKcVGEf@rafael.j.wysocki>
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

Even though acpi_bus_scan() is required to be called under
acpi_scan_lock, acpiphp_enable_slot() calls it without that
lock by mistake.

Add the requisite locking to acpiphp_enable_slot().  To avoid similar
mistakes in the future, also add lockdep assertions regarding
acpi_scan_lock to both acpi_bus_scan() and acpi_bus_trim().

Fixes: 3757b94802fb ("ACPI / hotplug: Fix concurrency issues and memory leaks")
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/scan.c                |    4 ++++
 drivers/pci/hotplug/acpiphp_glue.c |   15 ++++++++++++---
 2 files changed, 16 insertions(+), 3 deletions(-)

--- a/drivers/acpi/scan.c
+++ b/drivers/acpi/scan.c
@@ -2797,6 +2797,8 @@ int acpi_bus_scan(acpi_handle handle)
 {
 	struct acpi_device *device = NULL;
 
+	lockdep_assert_held(&acpi_scan_lock);
+
 	/* Pass 1: Avoid enumerating devices with missing dependencies. */
 
 	if (ACPI_SUCCESS(acpi_bus_check_add(handle, true, &device)))
@@ -2837,6 +2839,8 @@ void acpi_bus_trim(struct acpi_device *a
 {
 	uintptr_t flags = 0;
 
+	lockdep_assert_held(&acpi_scan_lock);
+
 	acpi_scan_check_and_detach(adev, (void *)flags);
 }
 EXPORT_SYMBOL_GPL(acpi_bus_trim);
--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -982,19 +982,28 @@ void acpiphp_remove_slots(struct pci_bus
  */
 int acpiphp_enable_slot(struct acpiphp_slot *slot)
 {
+	int ret = 0;
+
+	/*
+	 * Ensure proper synchronization with ACPI device enumeration and
+	 * system suspend-resume.
+	 */
+	acpi_scan_lock_acquire();
 	pci_lock_rescan_remove();
 
 	if (slot->flags & SLOT_IS_GOING_AWAY) {
-		pci_unlock_rescan_remove();
-		return -ENODEV;
+		ret = -ENODEV;
+		goto unlock;
 	}
 
 	/* configure all functions */
 	if (!(slot->flags & SLOT_ENABLED))
 		enable_slot(slot, false);
 
+unlock:
 	pci_unlock_rescan_remove();
-	return 0;
+	acpi_scan_lock_release();
+	return ret;
 }
 
 /**



