Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104989;
	b=j2jLxUEx1nurFqDMkLrAuXa7Avbt0uMsiKrXi2rYD6duJTRriwL8AmdzK0e8LmzjnqTz
	 5Wq9HFF81vbjQCe4JxWDO0sXPtsKYlIRkzYG5WC/a7cyT7+w7yjErCu8CHDhRSgJ2XhGx
	 Kp543qR+kDV7ha8yLrO5e04s2xv15ZS2Y4nwjE3Xj0Np47o0tKWT8aBa4QQLoWjlPVLUS
	 gWBqL0WwoUudTh2XKKEYcCSBJK6EF8R5zg5G3ZvX5Y8AaNn9QT10TjgHegSdM2gwzZxSl
	 O5e4ML9MF2zypbkOCd4waBF3A4Ay31thldYoSK0Wb65UVBfDtj0ayqqBxEXIZdSGARA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104989;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uQ0TahfJ42NUr/e38PvenxY5O6wQJAwmhXqJsi5KoxQ=;
	b=qKyj86bPGyk1leaqMX5k2lbY2319Muu4t1CxDDv4K8kYW94ThKSunYiQTg2f4Dqrd+4e
	 LGkDkvr6xLQZ2T/Ke6eWCTCosQnVKuVDMV6N8QyLgj36tHAA3uZpMam2mQY9zopp9Kny1
	 l1fvEAcdnSw/rbEr94zxENpfyDAi3qE8u32pDgQf0IPo3ylETAUrQiQ8zg5TL0jmpKOh+
	 eeo0UlmEdVYThQwdmCNpgCYt219zFCdRrczSEqKNZdqnnLYU+IpErGG8rGPvswP7M7P9d
	 LDvfUY/s57F//muQjXAM040sZbBO0y3Y96snk71HkCw7jyPrLO40q/Hgdj9e/MuvrAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hieco.com.cn;
	spf=pass smtp.mailfrom=hieco.com.cn;
	arc=none smtp.remote-ip=115.124.28.3
Received: from out28-3.mail.aliyun.com (out28-3.mail.aliyun.com [115.124.28.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4EA606A31A;
	Thu, 24 Dec 2026 09:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D4EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hieco.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hieco.com.cn
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436344|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00820247-0.00136484-0.990433;FP=3584625578957368827|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=zhangzihao@hieco.com.cn;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kV5xlGI_1798104981;
Received: from localhost.localdomain(mailfrom:zhangzihao@hieco.com.cn fp:SMTPD_---.kV5xlGI_1798104981 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 17:36:23 +0800
From: Mouse Zhang <zhangzihao@hieco.com.cn>
To: bhelgaas@google.com,
	rafael@kernel.org
Cc: lenb@kernel.org,
	liuj97@gmail.com,
	yinghai@kernel.org,
	linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	tingyin.duan@gmail.com
Subject: [PATCH 1/2] PCI: acpiphp: Avoid probing function 7 for a wildcard _ADR
Date: Thu, 24 Dec 2026 17:36:10 +0800
Message-Id: <20261224093611.1563820-2-zhangzihao@hieco.com.cn>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261224093611.1563820-1-zhangzihao@hieco.com.cn>
References: <20261224093611.1563820-1-zhangzihao@hieco.com.cn>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ACPI v6.6, Section 6.1.1, Table 6.2 specifies that a PCI _ADR
Function Number of 0xffff refers to all functions of a device.

When registering slots on a newly created PCI bus, acpiphp reads
the Vendor ID to determine the initial slot state because PCI
enumeration may not have completed yet.  This works for explicit
function numbers.  However, when the _ADR function number is
0xffff, PCI_DEVFN() maps it to function 7, which may not be
implemented by the device.

On a system with a single-function PCIe storage controller
[1000:10e2], firmware describes the slot with _ADR 0x0000ffff.
After boot, the PCIe Device Status register reads 0x000c
(Fatal Error Detected and Unsupported Request Detected), and
the AER Uncorrectable Error Status register reads 0x00100000
(Unsupported Request).  With the fix, both registers read zero
after boot.

In QEMU, the same ACPI slot description causes a Vendor ID read
at function 7 during boot.  The fix eliminates this read.

Additionally, storing the function number in the u8 function field
of struct acpiphp_func truncates 0xffff to 0xff.  Consequently,
enable_slot() looks up function 7 and incorrectly clears SLOT_ENABLED
if that function is absent.  Without _STA, get_slot_status() also
issues a spurious configuration read to function 7 when userspace
reads the adapter or latch sysfs attribute.

Preserve all 16 bits of the _ADR function number.  For a wildcard,
skip the Vendor ID read in acpiphp_add_context().  On a new bus,
this callback runs before the PCI core scans the slots, so an empty
device list does not imply an empty slot.  Probing function 0 here
would duplicate the PCI core's Vendor ID read and miss devices for
which a hypervisor exposes only nonzero functions to the guest.

Use SLOT_ENABLED_PENDING to distinguish an unknown initial state
from an explicitly disabled slot.  While the flag is set, treat the
slot as enabled if the PCI core has added at least one function in
the slot and has not marked it disconnected.  Clear the flag when
enable_slot() or disable_slot() updates SLOT_ENABLED.

For a wildcard without _STA, check whether any enumerated function
in the slot still responds.  Keep the existing function 0 fallback
so a newly inserted device can be detected before it has been enumerated.

Fixes: 3b63aaa70e1c ("PCI: acpiphp: Do not use ACPI PCI subdriver mechanism")
Link: https://uefi.org/specs/ACPI/6.6/06_Device_Configuration.html#adr-address
Signed-off-by: Mouse Zhang <zhangzihao@hieco.com.cn>
---
 drivers/pci/hotplug/acpiphp.h      |  3 +-
 drivers/pci/hotplug/acpiphp_glue.c | 82 +++++++++++++++++++++++++-----
 2 files changed, 70 insertions(+), 15 deletions(-)

diff --git a/drivers/pci/hotplug/acpiphp.h b/drivers/pci/hotplug/acpiphp.h
index 5745be6018e1..0e0edd6119e4 100644
--- a/drivers/pci/hotplug/acpiphp.h
+++ b/drivers/pci/hotplug/acpiphp.h
@@ -101,7 +101,7 @@ struct acpiphp_func {
 
 	struct list_head sibling;
 
-	u8		function;	/* pci function# */
+	u16		function;	/* low 16 bits of _ADR */
 	u32		flags;		/* see below */
 };
 
@@ -161,6 +161,7 @@ struct acpiphp_attention_info {
 
 #define SLOT_ENABLED		(0x00000001)
 #define SLOT_IS_GOING_AWAY	(0x00000002)
+#define SLOT_ENABLED_PENDING	(0x00000004)
 
 /* function flags */
 
diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
index 78e3effbb32d..190a54f208f7 100644
--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -41,6 +41,9 @@
 #include "../pci.h"
 #include "acpiphp.h"
 
+/* ACPI 6.6, Table 6.2, PCI _ADR Function Number */
+#define ACPIPHP_ADR_ALL_FUNCTIONS 0xffff
+
 static LIST_HEAD(bridge_list);
 static DEFINE_MUTEX(bridge_mutex);
 
@@ -329,8 +332,14 @@ static acpi_status acpiphp_add_context(acpi_handle handle, u32 lvl, void *data,
 	newfunc->slot = slot;
 	list_add_tail(&newfunc->sibling, &slot->funcs);
 
-	if (pci_bus_read_dev_vendor_id(pbus, PCI_DEVFN(device, function),
-				       &val, 60*1000))
+	/*
+	 * PCI_DEVFN() would turn a wildcard into function 7.  Let PCI
+	 * enumeration identify the functions in this slot instead.
+	 */
+	if (function == ACPIPHP_ADR_ALL_FUNCTIONS)
+		slot->flags |= SLOT_ENABLED_PENDING;
+	else if (pci_bus_read_dev_vendor_id(pbus, PCI_DEVFN(device, function),
+					    &val, 60 * 1000))
 		slot->flags |= SLOT_ENABLED;
 
 	return AE_OK;
@@ -471,6 +480,39 @@ static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
 	}
 }
 
+/*
+ * A wildcard may cover a slot with only a nonzero function.  For power
+ * status, use the devices added by PCI enumeration.  For presence, a
+ * device may have gone away since enumeration, so check that it responds.
+ */
+static bool acpiphp_slot_has_device(struct acpiphp_slot *slot, bool check_presence)
+{
+	struct pci_dev *dev;
+
+	guard(rwsem_read)(&pci_bus_sem);
+	list_for_each_entry(dev, &slot->bus->devices, bus_list) {
+		if (PCI_SLOT(dev->devfn) != slot->device)
+			continue;
+
+		if (check_presence) {
+			if (pci_device_is_present(dev))
+				return true;
+		} else if (pci_dev_is_added(dev) && !pci_dev_is_disconnected(dev)) {
+			return true;
+		}
+	}
+	return false;
+}
+
+static bool acpiphp_slot_enabled(struct acpiphp_slot *slot)
+{
+	u32 flags = READ_ONCE(slot->flags);
+
+	return (flags & SLOT_ENABLED) ||
+	       ((flags & SLOT_ENABLED_PENDING) &&
+		acpiphp_slot_has_device(slot, false));
+}
+
 /**
  * enable_slot - enable, configure a slot
  * @slot: slot to be enabled
@@ -484,6 +526,7 @@ static void enable_slot(struct acpiphp_slot *slot, bool bridge)
 	struct pci_dev *dev;
 	struct pci_bus *bus = slot->bus;
 	struct acpiphp_func *func;
+	u32 enabled = SLOT_ENABLED;
 
 	if (bridge && bus->self && hotplug_is_native(bus->self)) {
 		/*
@@ -532,18 +575,25 @@ static void enable_slot(struct acpiphp_slot *slot, bool bridge)
 
 	pci_bus_add_devices(bus);
 
-	slot->flags |= SLOT_ENABLED;
 	list_for_each_entry(func, &slot->funcs, sibling) {
-		dev = pci_get_slot(bus, PCI_DEVFN(slot->device,
-						  func->function));
-		if (!dev) {
-			/* Do not set SLOT_ENABLED flag if some funcs
-			   are not added. */
-			slot->flags &= ~SLOT_ENABLED;
-			continue;
+		if (func->function == ACPIPHP_ADR_ALL_FUNCTIONS) {
+			if (acpiphp_slot_has_device(slot, false))
+				continue;
+		} else {
+			dev = pci_get_slot(bus, PCI_DEVFN(slot->device,
+							  func->function));
+			if (dev) {
+				pci_dev_put(dev);
+				continue;
+			}
 		}
-		pci_dev_put(dev);
+
+		/* Leave the slot disabled if any described function is missing. */
+		enabled = 0;
+		break;
 	}
+	slot->flags = (slot->flags & ~(SLOT_ENABLED | SLOT_ENABLED_PENDING)) |
+		      enabled;
 }
 
 /**
@@ -569,7 +619,7 @@ static void disable_slot(struct acpiphp_slot *slot)
 	list_for_each_entry(func, &slot->funcs, sibling)
 		acpi_bus_trim(func_to_acpi_device(func));
 
-	slot->flags &= ~SLOT_ENABLED;
+	slot->flags &= ~(SLOT_ENABLED | SLOT_ENABLED_PENDING);
 }
 
 static bool slot_no_hotplug(struct acpiphp_slot *slot)
@@ -610,6 +660,10 @@ static unsigned int get_slot_status(struct acpiphp_slot *slot)
 						       "_STA", NULL, &sta);
 			if (ACPI_SUCCESS(status) && sta)
 				break;
+		} else if (func->function == ACPIPHP_ADR_ALL_FUNCTIONS) {
+			/* Unscanned slots use the function 0 fallback below. */
+			if (acpiphp_slot_has_device(slot, true))
+				return ACPI_STA_ALL;
 		} else {
 			if (pci_bus_read_dev_vendor_id(slot->bus,
 					PCI_DEVFN(slot->device, func->function),
@@ -990,7 +1044,7 @@ int acpiphp_enable_slot(struct acpiphp_slot *slot)
 	}
 
 	/* configure all functions */
-	if (!(slot->flags & SLOT_ENABLED))
+	if (!acpiphp_slot_enabled(slot))
 		enable_slot(slot, false);
 
 	pci_unlock_rescan_remove();
@@ -1046,7 +1100,7 @@ int acpiphp_disable_slot(struct acpiphp_slot *slot)
  */
 u8 acpiphp_get_power_status(struct acpiphp_slot *slot)
 {
-	return (slot->flags & SLOT_ENABLED);
+	return acpiphp_slot_enabled(slot);
 }
 
 /*
-- 
2.39.3

