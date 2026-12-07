Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647242;
	b=bN+F6Vif9Q0iGRk8rsfp5fUbDmeZD50d7od/Ep0C0HO3gBFPgN8t+Y8ZJa5odsWGn1Oe
	 sBOXj/LbbkZDfmzeoBykORcKS4hLyPwvDh+1WJGxBPXLG2PdasmmKfzNAQCA/U9ul1/Bm
	 8IfsWb+Hs5CC6uEmpinv3huOB/vZk3crp7LRUo7T2Jt1UBYWciDcVXVIlCFm3PW3T1eqi
	 jaGfDjZJxJ6eRoS3ir/EJotZjtql9ieBHoZxCzjsYZR8fd1e9raryzH2SfCruHwOZOsn8
	 a9p5nrLpR6L6l+2Yaor9nAeCBIFHsZpQesYjL/2V0GA3BaTSzwMiTcHYWWs450CYhiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647242;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=800trETVgd8IkSE8qS7DIQa+ImwyCrF8952y7MMejag=;
	b=16O3qnrjiTZK2rpVK12nkm9BZwMrReFLnFmGXxWvP8/Nbpshxk/oxBQFgcJelyw/jh+H
	 4ksvrRap4V0YzdIiqHtOx5AngsOu+xzwfgjtmABEQUWi0BffB/RK0ctRqorvp45R5DiXf
	 CRbWkg240OumBXVksNEwdE1IvOblGVpqBam6qPqrbrDh0wisP1zAGMJ6iB1aLhNw52H6C
	 nhBfe6fDum3KdaNYqQDEZtAWgUcE13VjRIciJkGp9XQC8cjVZtxE6C1Pc7E7UltKE61iU
	 y8h3Bcqq5qVxyKR+BsC0lHQuXwMFkJVt4liFVFcwk7c/Lj+DyxUt8Drwz5xgmHJeYJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=KxMxI6k5;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4141A606A31D;
	Mon,  7 Dec 2026 12:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4141A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=KxMxI6k5
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=800trETVgd8IkSE8qS7DIQa+ImwyCrF8952y7MMejag=;
	b=KxMxI6k5RRGCB3sno2Qxae3vqmonhTTBL1SqGhaEFFiA6YAANMvUB1iaocB//qnIRBFm1TTLm
	ofCtZqx6xzAjZbM1pgb14u6D+Qc4J/dTJmddE+8EooyWwZu6bXcHtFJ1hJgQg+bTeqCxVG4efN/
	UjBR5z39AA8qn4SgZfsi5m0=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jjhVj1f7tzKmX4;
	Mon,  7 Dec 2026 20:39:09 +0800 (CST)
Received: from dggpemr500010.china.huawei.com (unknown [7.185.36.210])
	by mail.maildlp.com (Postfix) with ESMTPS id 742FB40565;
	Mon,  7 Dec 2026 20:40:37 +0800 (CST)
Received: from huawei.com (10.50.85.180) by dggpemr500010.china.huawei.com
 (7.185.36.210) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 20:40:36 +0800
From: Zhang Hongtao <zhanghongtao35@huawei.com>
To: Bjorn Helgaas <bhelgaas@google.com>, <linux-pci@vger.kernel.org>
CC: Zhang Hongtao <zhanghongtao35@huawei.com>, Alex Williamson
	<alex.williamson@nvidia.com>, Alex Williamson <alex@shazbot.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Dan
 Williams <djbw@kernel.org>, Keith Busch <kbusch@kernel.org>,
	<linux-kernel@vger.kernel.org>, <liuyongqiang13@huawei.com>,
	<zhangqiuhao@huawei.com>
Subject: [PATCH v2 3/3] PCI: Lock devices for slot reset from a topology snapshot
Date: Mon, 7 Dec 2026 20:57:23 +0800
Message-ID: <20261207125723.155345-4-zhanghongtao35@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207125723.155345-1-zhanghongtao35@huawei.com>
References: <20260821021626.1874602-1-zhanghongtao35@huawei.com>
 <20261207125723.155345-1-zhanghongtao35@huawei.com>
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
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 dggpemr500010.china.huawei.com (7.185.36.210)

pci_reset_bridge() prefers a slot reset and only falls back to a bus
reset when the bus has no slots or one cannot be reset, so AER and DPC
recovery usually takes the slot path on systems whose devices have slots.
The leak is the same as pci_bus_reset()'s: pci_slot_lock() and
pci_slot_unlock() walk slot->bus->devices independently, so a device
removed meanwhile is not unlocked and its driver waits forever on
device_lock().

Take the slot snapshot the same way.  The walk records only devices whose
->slot is the slot being reset, and stops filtering once it descends into
a subordinate bus, because a reset behind a bridge affects everything
behind it.  The upstream bridge is recorded only when there is one: a
slot can be created on a root bus, as __pci_bus_lock() already allowed
for.

The resettable check and the snapshot are done by one helper, so both
kinds of reset do them in the same pci_bus_sem region.  pci_bus_sem is
taken under pci_slot_mutex, the order pci_create_slot() already uses, and
is released before pci_reset_hotplug_slot() because hotplug drivers take
it themselves.

Probing still asks the hotplug driver, because whether a slot can be
reset is its answer and not the result of pci_slot_resettable();
reporting every slot as resettable would make pci_reset_bridge() and
pci_reset_bus() pick a slot reset the driver does not implement instead
of falling back to a bus reset.

Nothing then uses __pci_bus_lock(), __pci_bus_unlock() and
__pci_bus_trylock(), so they go away with their wrappers.  Devices added
or removed after the snapshot are still reset without their state being
saved and restored, and are still not excluded.

Fixes: 090a3c5322e9 ("PCI: Add pci_reset_slot() and pci_reset_bus()")
Signed-off-by: Zhang Hongtao <zhanghongtao35@huawei.com>
---
 drivers/pci/pci.c | 236 ++++++++++++++++------------------------------
 1 file changed, 80 insertions(+), 156 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 2843bf8ab8496..8abceb31255b5 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5416,98 +5416,6 @@ static bool pci_bus_resettable(struct pci_bus *bus)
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
 
@@ -5558,23 +5466,34 @@ static int pci_bus_lock_snapshot_add(struct pci_bus_lock_context *context,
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
@@ -5632,19 +5551,41 @@ static void pci_bus_lock_snapshot_free(struct pci_bus_lock_context *context)
 	context->nr_locked = 0;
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
 
 	down_read(&pci_bus_sem);
@@ -5654,12 +5595,17 @@ static int pci_bus_reset_snapshot(struct pci_bus *bus,
 	context->nr_devs = 0;
 	context->nr_locked = 0;
 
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
 
@@ -5669,43 +5615,6 @@ static int pci_bus_reset_snapshot(struct pci_bus *bus,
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
@@ -5778,20 +5687,27 @@ static void pci_slot_restore_locked(struct pci_slot *slot)
 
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
@@ -5825,20 +5741,28 @@ EXPORT_SYMBOL_GPL(pci_probe_reset_slot);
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
@@ -5848,7 +5772,7 @@ static int pci_bus_reset(struct pci_bus *bus, bool probe)
 	struct pci_bus_lock_context context;
 	int ret;
 
-	ret = pci_bus_reset_snapshot(bus, &context, probe);
+	ret = pci_reset_snapshot(bus, NULL, &context, probe);
 	if (ret || probe)
 		return ret;
 
@@ -5875,7 +5799,7 @@ static int pci_try_reset_bus(struct pci_bus *bus)
 	struct pci_bus_lock_context context;
 	int rc;
 
-	rc = pci_bus_reset_snapshot(bus, &context, PCI_RESET_DO_RESET);
+	rc = pci_reset_snapshot(bus, NULL, &context, PCI_RESET_DO_RESET);
 	if (rc)
 		return rc;
 
-- 
2.43.0

