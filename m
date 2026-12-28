Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470892;
	b=Hx3gdwX/ufdYzitdJbzLrOaB8BdFyUS/NOgIoiFPUlsc36I2Y1HOl5/zCvJGVO8uL6cz
	 DS6EzTO8qu0C+4utzYzOyGYZL1QqEWHzGCIj01WBOaMvW1DaW9SzQ8lX7602ViffnvzKS
	 OUE8SrxIscnNHBfNmcgWeRCfsh48iIxettYu6U4z/jypSdC54PgP8QudMdl4bIJR4MKdd
	 hwflDqzrXbNevbXJ/hDwrmt8mpR1dXAiiFzEQorVqfkBohZpZgYxt4DKldLZNb52geKFz
	 H3mTXXxwCTJr/fyJv+cMVhIhHyyIYy3WW1FbtXXI2dw21yYnZCxsr3batvpTAPBlHKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470892;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=MJILNuUY/sNojJSSY4IeqsIRzLSvBy1puRuPnnW/QK0=;
	b=YydmnM9YLHQtZXDQGFQCSEdBqaOujJWAgpRssd9VMgoDUj+Mkt24+/zehKwA40vsPPq7
	 kPrvX8FdqdTvH9lC5NHrFeQLiN9XYalml3LDXy4ZvTPQsoQihAT0Uaa9oMBjdjbBmT5sc
	 stndHxT7ELSukXOtTDDTz6kXHhADip0GJI4kxJzBSHav1hDOJovi/pe09TbUhNGYfRWt0
	 n1th5kFvOdmiVgZ//rvxSMtwrTZBaiqvTQtswPYMkKpejeXgukJlUViiC9hCfomjJZekM
	 ZCd4D2tHpUbIfx3QZx/EDq7BSEjyXr0CGim+cdKfKTB/xU2weE+1DCSWwuJKMeAwc4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jP5skFij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C781606A682;
	Mon, 28 Dec 2026 15:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jP5skFij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 566241F000DA;
	Mon, 28 Dec 2026 15:14:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798470892;
	bh=MJILNuUY/sNojJSSY4IeqsIRzLSvBy1puRuPnnW/QK0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jP5skFijhU0BEX4vOiQQGvBllUbyXrj7h795L0LqxzBmwHioc/j2Myph8JiYJJZXq
	 9zqT8uCiPRRp8PdSEjxCE6EA7mqxvFbx0LlkNsq2I0s6d6ra4q58IGNV3seEArwM5U
	 9ENOf6tLJ8x1eZRELQamCYdwLpNO9e2qxlCJd3k66TLgu3K1jMy0PYjKacnEcSB4Uk
	 xPSGBJcSu1LR6dL330JM43zOK6mtQMDYvlkPYj98Z0494X6STjgY/p5fsL2645toJR
	 B5AflrOIXhf+68+Mx0xv7G++D3FC6RwZqgabIG+OdQc+Ih2K5IeEutzw76fV8qKA+6
	 IfK0ftmGB9HKA==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux PCI <linux-pci@vger.kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Linux ACPI <linux-acpi@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Mika Westerberg <westeri@kernel.org>
Subject:
 [PATCH v3 1/2] PCI: acpiphp: Add requisite locking to acpiphp_enable_slot()
Date: Mon, 28 Dec 2026 16:13:06 +0100
Message-ID: <1978286.tdWV9SEqCh@rafael.j.wysocki>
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

Even though acpi_bus_scan() is required to be called under
acpi_scan_lock, acpiphp_enable_slot() calls it without that
lock by mistake.

Address that by making acpiphp_enable_slot() use a new function
called acpi_scan_lock_acquire_sysfs(), defined by analogy with
lock_device_hotplug_sysfs(), for acquiring acpi_scan_lock.

Using plain acpi_scan_lock_acquire() in acpiphp_enable_slot() might
cause it to deadlock with acpiphp_unregister_hotplug_slot() that runs
under acpi_scan_lock and acquires the kernfs lock of the "power" slot
attribute in sysfs that is held when acpiphp_enable_slot() runs.

Fixes: 3757b94802fb ("ACPI / hotplug: Fix concurrency issues and memory leaks")
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/scan.c                |   11 +++++++++++
 drivers/pci/hotplug/acpiphp_glue.c |   19 ++++++++++++++++---
 include/acpi/acpi_bus.h            |    1 +
 3 files changed, 28 insertions(+), 3 deletions(-)

--- a/drivers/acpi/scan.c
+++ b/drivers/acpi/scan.c
@@ -7,6 +7,7 @@
 
 #include <linux/async.h>
 #include <linux/auxiliary_bus.h>
+#include <linux/delay.h>
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/slab.h>
@@ -59,6 +60,16 @@ void acpi_scan_lock_acquire(void)
 }
 EXPORT_SYMBOL_GPL(acpi_scan_lock_acquire);
 
+int acpi_scan_lock_acquire_sysfs(void)
+{
+	if (mutex_trylock(&acpi_scan_lock))
+		return 0;
+
+	/* Avoid busy looping (5 ms of sleep should do). */
+	msleep(5);
+	return restart_syscall();
+}
+
 void acpi_scan_lock_release(void)
 {
 	mutex_unlock(&acpi_scan_lock);
--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -982,19 +982,32 @@ void acpiphp_remove_slots(struct pci_bus
  */
 int acpiphp_enable_slot(struct acpiphp_slot *slot)
 {
+	int ret;
+
+	/*
+	 * Ensure proper synchronization with ACPI device enumeration and
+	 * hotplug, but avoid deadlocking with acpiphp_unregister_hotplug_slot()
+	 * invoked via acpi_device_hotplug() and acpi_pci_root_remove().
+	 */
+	ret = acpi_scan_lock_acquire_sysfs();
+	if (ret)
+		return ret;
+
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
--- a/include/acpi/acpi_bus.h
+++ b/include/acpi/acpi_bus.h
@@ -639,6 +639,7 @@ static inline bool acpi_bus_can_wakeup(a
 #endif
 
 void acpi_scan_lock_acquire(void);
+int acpi_scan_lock_acquire_sysfs(void);
 void acpi_scan_lock_release(void);
 void acpi_lock_hp_context(void);
 void acpi_unlock_hp_context(void);



