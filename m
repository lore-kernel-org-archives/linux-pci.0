Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943503;
	b=FVhmfLL0EDFembUvkd25a+Ry+F56n7OUTCXJFgfJUbE8b0pS4//ViVAU25oGgm0oKuJR
	 4775hpkRiI5PBTbkqQWnF5D9aia3sX07YT6CyqmN4guuE4uVen/ulVoPeb8xI8ScGNXv9
	 uw4l1zm0CNqd2zvvjOkuHzEnFKboWkteqDPVdf3cik724J12SOdAoda063e96zaR8I9cT
	 Pm/9HNPFdAe+WKrhLcCjbaO0kZ938kQMHCnqoiPDU/P1SJ80Et03QUZrUFawWpEbJM8+f
	 cgp0gwEP1bon3gY1dn9Zn7i2QihjB947fgzBUmWfoQxFDehlARzuiU7hN9+KmjR++Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943503;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=zbh+sihkZtBYHBcj0CR1gU2xw0uqKiCezwGPXqluQ9g=;
	b=4m/FNrOPuu/5xne51xxAIjB+bkGaf2WQu7Jb3/UXQGFt6ZUymIP5mvdRreiiwtOdjgMz
	 CHwQDPTQ7uwkxfSf4xJJK1QQaU7kGCwTLAc/53xymtWvaAncwl3OizPIIQXWxjQ5qN4Cw
	 ee9IqOpYHtUwM4ic4wYBZjUOkYg8RFk7UQV2CnlpT4C00CWDZN+IPCFmaNOvsMQ0p+5/W
	 svGpDA3PtcpDjnb/6fqrVyTbhNQmBmj/zcDqsRd8SrQzQDbS3rTE91TTam1iSWkCIXnKY
	 Fel8IoTIf29gjWW+LDJrvsAbYmNsowFo0RMdzmsh/Xc9qgKzSBJxFu5NWPw6vq3bMNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=GCGfxS9o;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFDD606A33B;
	Tue, 22 Dec 2026 12:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AFDD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=GCGfxS9o
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=zbh+sihkZtBYHBcj0CR1gU2xw0uqKiCezwGPXqluQ9g=;
	b=GCGfxS9opCAssKLNntLQYwaMp3cA4G4de36nTN6DrhP4AQ9zlV0zGoX3nA8bl1J8X/HjP8Uk7
	mpFppW7NjEtuqovbOsI1mqXbkWD5N8th6BF1hB826A4GyuIEqlW7ZRq0IPc4xFpwK633J/d/upb
	P9di/SGQciMaWjXzazzCvEo=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jtvtZ6TJZz12LKQ;
	Tue, 22 Dec 2026 20:43:18 +0800 (CST)
Received: from dggpemr500010.china.huawei.com (unknown [7.185.36.210])
	by mail.maildlp.com (Postfix) with ESMTPS id DEDFF40579;
	Tue, 22 Dec 2026 20:44:52 +0800 (CST)
Received: from huawei.com (10.50.85.180) by dggpemr500010.china.huawei.com
 (7.185.36.210) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 20:44:52 +0800
From: Zhang Hongtao <zhanghongtao35@huawei.com>
To: Bjorn Helgaas <bhelgaas@google.com>, <linux-pci@vger.kernel.org>
CC: Zhang Hongtao <zhanghongtao35@huawei.com>, Alex Williamson
	<alex.williamson@nvidia.com>, Alex Williamson <alex@shazbot.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Dan
 Williams <dan.j.williams@intel.com>, Keith Busch <kbusch@kernel.org>,
	<linux-kernel@vger.kernel.org>, <liuyongqiang13@huawei.com>,
	<zhangqiuhao@huawei.com>
Subject: [PATCH v3 3/3] PCI: Lock devices for slot reset from a topology snapshot
Date: Tue, 22 Dec 2026 21:01:10 +0800
Message-ID: <20261222130110.2516381-4-zhanghongtao35@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222130110.2516381-1-zhanghongtao35@huawei.com>
References: <20261207125723.155345-1-zhanghongtao35@huawei.com>
 <20261222130110.2516381-1-zhanghongtao35@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 dggpemr500010.china.huawei.com (7.185.36.210)

If removal unlinks a locked device from slot->bus->devices, the unlock
walk in pci_slot_reset() or pci_try_reset_slot() can miss it.  The try
path can also miss it while unwinding after contention.

Use the same snapshot mechanism for both paths.  Include the upstream
bridge if present.  Filter devices on the slot's bus by slot and
include the entire subtree below each matching bridge.

Check pci_slot_resettable() under pci_bus_sem.  When probing, also
ask the hotplug driver whether it supports the reset so that
pci_reset_bridge() can fall back to a bus reset if needed.  Release
the snapshot's read lock before calling the hotplug driver or taking
the device locks.

If snapshot allocation fails, return -ENOMEM before resetting this
slot.  A previous slot on the same bus may already have been reset.
The try path still saves and restores state using the live topology.

Remove the old bus and slot lock walkers and their wrappers now that
all four reset paths use the snapshot.

Fixes: 090a3c5322e9 ("PCI: Add pci_reset_slot() and pci_reset_bus()")
Fixes: 61cf16d8bd38 ("PCI: Add pci_try_reset_function(), pci_try_reset_slot(), pci_try_reset_bus()")
Signed-off-by: Zhang Hongtao <zhanghongtao35@huawei.com>
---
 drivers/pci/pci.c | 236 ++++++++++++++++------------------------------
 1 file changed, 80 insertions(+), 156 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5417,98 +5417,6 @@ static bool pci_bus_resettable(struct pci_bus *bus)
 	return true;
 }
 
-static void pci_bus_lock(struct pci_bus *bus);
-static void pci_bus_unlock(struct pci_bus *bus);
-static int pci_bus_trylock(struct pci_bus *bus);
-
-/* Lock devices from the top of the tree down */
-static void __pci_bus_lock(struct pci_bus *bus, struct pci_slot *slot)
-{
-	struct pci_dev *dev, *bridge = bus->self;
-
-	if (bridge)
-		pci_dev_lock(bridge);
-
-	list_for_each_entry(dev, &bus->devices, bus_list) {
-		if (slot && (!dev->slot || dev->slot != slot))
-			continue;
-		if (dev->subordinate)
-			pci_bus_lock(dev->subordinate);
-		else
-			pci_dev_lock(dev);
-	}
-}
-
-/* Unlock devices from the bottom of the tree up */
-static void __pci_bus_unlock(struct pci_bus *bus, struct pci_slot *slot)
-{
-	struct pci_dev *dev, *bridge = bus->self;
-
-	list_for_each_entry(dev, &bus->devices, bus_list) {
-		if (slot && (!dev->slot || dev->slot != slot))
-			continue;
-		if (dev->subordinate)
-			pci_bus_unlock(dev->subordinate);
-		else
-			pci_dev_unlock(dev);
-	}
-
-	if (bridge)
-		pci_dev_unlock(bridge);
-}
-
-/* Return 1 on successful lock, 0 on contention */
-static int __pci_bus_trylock(struct pci_bus *bus, struct pci_slot *slot)
-{
-	struct pci_dev *dev, *bridge = bus->self;
-
-	if (bridge && !pci_dev_trylock(bridge))
-		return 0;
-
-	list_for_each_entry(dev, &bus->devices, bus_list) {
-		if (slot && (!dev->slot || dev->slot != slot))
-			continue;
-		if (dev->subordinate) {
-			if (!pci_bus_trylock(dev->subordinate))
-				goto unlock;
-		} else if (!pci_dev_trylock(dev))
-			goto unlock;
-	}
-	return 1;
-
-unlock:
-	list_for_each_entry_continue_reverse(dev, &bus->devices, bus_list) {
-		if (slot && (!dev->slot || dev->slot != slot))
-			continue;
-		if (dev->subordinate)
-			pci_bus_unlock(dev->subordinate);
-		else
-			pci_dev_unlock(dev);
-	}
-
-	if (bridge)
-		pci_dev_unlock(bridge);
-	return 0;
-}
-
-/* Lock devices from the top of the tree down */
-static void pci_bus_lock(struct pci_bus *bus)
-{
-	__pci_bus_lock(bus, NULL);
-}
-
-/* Unlock devices from the bottom of the tree up */
-static void pci_bus_unlock(struct pci_bus *bus)
-{
-	__pci_bus_unlock(bus, NULL);
-}
-
-/* Return 1 on successful lock, 0 on contention */
-static int pci_bus_trylock(struct pci_bus *bus)
-{
-	return __pci_bus_trylock(bus, NULL);
-}
-
 /* Number of devices a snapshot grows by, to avoid reallocating too often */
 #define PCI_BUS_LOCK_NR_DEV_STEP 16
 
@@ -5559,23 +5467,34 @@ static int pci_bus_lock_snapshot_add(struct pci_bus_lock_context *context,
 }
 
 /*
- * Record every device a reset of @bus locks, in locking order.  Only one walk
- * builds the snapshot, so the list of devices to lock and the list of devices
- * to unlock cannot disagree with each other.
+ * Record every device a reset of @bus locks, in locking order, starting with
+ * the upstream bridge of @bus when there is one.  When @slot is set, only the
+ * devices belonging to it are recorded, but a device with a subordinate bus
+ * brings in the whole bus below it, since a reset behind that bridge affects
+ * everything behind it.
+ *
+ * Only one walk builds the snapshot, so the devices that get locked and the
+ * devices that get unlocked cannot disagree with each other.
  */
 static int pci_bus_lock_snapshot_walk(struct pci_bus *bus,
+				      struct pci_slot *slot,
 				      struct pci_bus_lock_context *context)
 {
 	struct pci_dev *dev;
 	int ret;
 
-	ret = pci_bus_lock_snapshot_add(context, bus->self);
-	if (ret)
-		return ret;
+	if (bus->self) {
+		ret = pci_bus_lock_snapshot_add(context, bus->self);
+		if (ret)
+			return ret;
+	}
 
 	list_for_each_entry(dev, &bus->devices, bus_list) {
+		if (slot && dev->slot != slot)
+			continue;
+
 		if (dev->subordinate)
-			ret = pci_bus_lock_snapshot_walk(dev->subordinate,
+			ret = pci_bus_lock_snapshot_walk(dev->subordinate, NULL,
 							 context);
 		else
 			ret = pci_bus_lock_snapshot_add(context, dev);
@@ -5629,31 +5548,58 @@ static void pci_bus_lock_snapshot_free(struct pci_bus_lock_context *context)
 	kvfree(context->devs);
 }
 
+/* Do any devices on or below this slot prevent a bus reset? */
+static bool pci_slot_resettable(struct pci_slot *slot)
+{
+	struct pci_dev *dev, *bridge = slot->bus->self;
+
+	if (bridge && (bridge->dev_flags & PCI_DEV_FLAGS_NO_BUS_RESET))
+		return false;
+
+	list_for_each_entry(dev, &slot->bus->devices, bus_list) {
+		if (!dev->slot || dev->slot != slot)
+			continue;
+		if (dev->dev_flags & PCI_DEV_FLAGS_NO_BUS_RESET ||
+		    (dev->subordinate && !pci_bus_resettable(dev->subordinate)))
+			return false;
+	}
+
+	return true;
+}
+
 /*
- * Check whether @bus can be reset and, unless this is only a probe, snapshot
- * the devices the reset has to lock.
+ * Check whether a reset of @bus, limited to @slot when it is set, is possible
+ * and, unless this is only a probe, snapshot the devices it has to lock.
  *
  * Both the check and the snapshot walk bus->devices, so they are done with
  * pci_bus_sem held, which also keeps the snapshot in step with what was
- * checked.  pci_bus_sem is released before returning because device locks are
- * taken with it released.
+ * checked.  pci_bus_sem is released before returning because the device locks
+ * are taken with it released.
+ *
+ * Nothing is allocated when @probe is set, so a caller that only probed can
+ * return without freeing @context.
  */
-static int pci_bus_reset_snapshot(struct pci_bus *bus,
-				  struct pci_bus_lock_context *context,
-				  bool probe)
+static int pci_reset_snapshot(struct pci_bus *bus, struct pci_slot *slot,
+			      struct pci_bus_lock_context *context, bool probe)
 {
+	bool resettable;
 	int ret;
 
 	*context = (struct pci_bus_lock_context){};
 
 	down_read(&pci_bus_sem);
 
-	if (!bus->self || !pci_bus_resettable(bus))
+	if (slot)
+		resettable = pci_slot_resettable(slot);
+	else
+		resettable = bus->self && pci_bus_resettable(bus);
+
+	if (!resettable)
 		ret = -ENOTTY;
 	else if (probe)
 		ret = 0;
 	else
-		ret = pci_bus_lock_snapshot_walk(bus, context);
+		ret = pci_bus_lock_snapshot_walk(bus, slot, context);
 
 	up_read(&pci_bus_sem);
 
@@ -5663,43 +5609,6 @@ static int pci_bus_reset_snapshot(struct pci_bus *bus,
 	return ret;
 }
 
-/* Do any devices on or below this slot prevent a bus reset? */
-static bool pci_slot_resettable(struct pci_slot *slot)
-{
-	struct pci_dev *dev, *bridge = slot->bus->self;
-
-	if (bridge && (bridge->dev_flags & PCI_DEV_FLAGS_NO_BUS_RESET))
-		return false;
-
-	list_for_each_entry(dev, &slot->bus->devices, bus_list) {
-		if (!dev->slot || dev->slot != slot)
-			continue;
-		if (dev->dev_flags & PCI_DEV_FLAGS_NO_BUS_RESET ||
-		    (dev->subordinate && !pci_bus_resettable(dev->subordinate)))
-			return false;
-	}
-
-	return true;
-}
-
-/* Lock devices from the top of the tree down */
-static void pci_slot_lock(struct pci_slot *slot)
-{
-	__pci_bus_lock(slot->bus, slot);
-}
-
-/* Unlock devices from the bottom of the tree up */
-static void pci_slot_unlock(struct pci_slot *slot)
-{
-	__pci_bus_unlock(slot->bus, slot);
-}
-
-/* Return 1 on successful lock, 0 on contention */
-static int pci_slot_trylock(struct pci_slot *slot)
-{
-	return __pci_bus_trylock(slot->bus, slot);
-}
-
 /*
  * Save and disable devices from the top of the tree down while holding
  * the @dev mutex lock for the entire tree.
@@ -5772,20 +5681,27 @@ static void pci_slot_restore_locked(struct pci_slot *slot)
 
 static int pci_slot_reset(struct pci_slot *slot, bool probe)
 {
+	struct pci_bus_lock_context context;
 	int rc;
 
-	if (!slot || !pci_slot_resettable(slot))
+	if (!slot)
 		return -ENOTTY;
 
-	if (!probe)
-		pci_slot_lock(slot);
+	rc = pci_reset_snapshot(slot->bus, slot, &context, probe);
+	if (rc)
+		return rc;
+
+	if (probe)
+		return pci_reset_hotplug_slot(slot->hotplug, PCI_RESET_PROBE);
+
+	pci_bus_lock_snapshot(&context);
 
 	might_sleep();
 
-	rc = pci_reset_hotplug_slot(slot->hotplug, probe);
+	rc = pci_reset_hotplug_slot(slot->hotplug, PCI_RESET_DO_RESET);
 
-	if (!probe)
-		pci_slot_unlock(slot);
+	pci_bus_unlock_snapshot(&context);
+	pci_bus_lock_snapshot_free(&context);
 
 	return rc;
 }
@@ -5819,20 +5735,28 @@ EXPORT_SYMBOL_GPL(pci_probe_reset_slot);
  */
 static int pci_try_reset_slot(struct pci_slot *slot)
 {
+	struct pci_bus_lock_context context;
 	int rc;
 
 	rc = pci_slot_reset(slot, PCI_RESET_PROBE);
 	if (rc)
 		return rc;
 
-	if (pci_slot_trylock(slot)) {
+	rc = pci_reset_snapshot(slot->bus, slot, &context, PCI_RESET_DO_RESET);
+	if (rc)
+		return rc;
+
+	if (pci_bus_trylock_snapshot(&context)) {
 		pci_slot_save_and_disable_locked(slot);
 		might_sleep();
 		rc = pci_reset_hotplug_slot(slot->hotplug, PCI_RESET_DO_RESET);
 		pci_slot_restore_locked(slot);
-		pci_slot_unlock(slot);
-	} else
+		pci_bus_unlock_snapshot(&context);
+	} else {
 		rc = -EAGAIN;
+	}
+
+	pci_bus_lock_snapshot_free(&context);
 
 	return rc;
 }
@@ -5842,7 +5766,7 @@ static int pci_bus_reset(struct pci_bus *bus, bool probe)
 	struct pci_bus_lock_context context;
 	int ret;
 
-	ret = pci_bus_reset_snapshot(bus, &context, probe);
+	ret = pci_reset_snapshot(bus, NULL, &context, probe);
 	if (ret || probe)
 		return ret;
 
@@ -5869,7 +5793,7 @@ static int pci_try_reset_bus(struct pci_bus *bus)
 	struct pci_bus_lock_context context;
 	int rc;
 
-	rc = pci_bus_reset_snapshot(bus, &context, PCI_RESET_DO_RESET);
+	rc = pci_reset_snapshot(bus, NULL, &context, PCI_RESET_DO_RESET);
 	if (rc)
 		return rc;
 
-- 
2.56.1

