Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647242;
	b=Fc4E8OywO8D081k/Kzd3mwyclQwC3HTU+NnZ9yaW8yw5/gWySuWCc492xhNORUCUFCiz
	 DY5XpRXqzVgN80FhQKt9GqLuZBS0mCRcL5heIE8cRI5CCiFSZFokMKAbYUc/uofEBvy/K
	 7kDKgVKpwaAc/8lCfOr8t7yC+AWeodWRFTCTtZQZZVkREVdMyp2GRKsqmcFAsBgrx7Jky
	 I2xpHVs7zkNGgbofwwwDcje95CKnf/99yd1kAAQxETPhJMn0eIsNwQpcaT9jR1dYh0qDO
	 wTUE7LG3qN1dQnToAFRDmF7ARkUGn7dWzM0g6zI+I9a0bQijk2wKmvolQgN1mcFrrWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647242;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=PadjmJ0TMQE2KZQBwncGATZO2uoE3eHBGgPdixsJB4E=;
	b=nbfO2bQ2qFHJOXK3nfgk/MqvwbXod+wkGFbT6daqiyIzuYSLgSvlM0d0sKavCR+4BsAw
	 n6k0VJ+K/tpMA4WWyBdZYvR0j89xQeB3qQolEpIxk57/XRVVdWh1WHm3h+TMB9NPx4JFP
	 enulOkphF5ndXzC/2l6Ck8AUf4mLFsadtRFRjZBROqNRLRzHkujz81aDcYVBT7qPniXAW
	 rJEvDCsFY2KiFl+U71MNYMYRP4kzY7TjvhG56IW8waP419L/Nnc2Le7r4IFWndHLXWvpG
	 jp0QYmXThD59fkAkH68/T12oyljLbWZnyw1yuNrZeQNNRj91xv3WkFHjQB43r182sUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=qVee49UE;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430E2606A31F;
	Mon,  7 Dec 2026 12:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 430E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=qVee49UE
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=PadjmJ0TMQE2KZQBwncGATZO2uoE3eHBGgPdixsJB4E=;
	b=qVee49UEfTa0zgpyqqNpHjgN9i5llu9CLOwrrxq1gYqtFP4cYO6e30KRx11LhOmNOLEeWirtp
	EMdP/oVpoqF1DEyIwC3UGjHkImzw4XyxOW2pfrjWwZL7q6kaf3+niqiwgKE/XaKM5LxBSz9vs+S
	NFxNf5gAcecXYJcYyB4WmyI=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jjhVj05g2z1prQM;
	Mon,  7 Dec 2026 20:39:09 +0800 (CST)
Received: from dggpemr500010.china.huawei.com (unknown [7.185.36.210])
	by mail.maildlp.com (Postfix) with ESMTPS id 208A62017D;
	Mon,  7 Dec 2026 20:40:36 +0800 (CST)
Received: from huawei.com (10.50.85.180) by dggpemr500010.china.huawei.com
 (7.185.36.210) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 20:40:35 +0800
From: Zhang Hongtao <zhanghongtao35@huawei.com>
To: Bjorn Helgaas <bhelgaas@google.com>, <linux-pci@vger.kernel.org>
CC: Zhang Hongtao <zhanghongtao35@huawei.com>, Alex Williamson
	<alex.williamson@nvidia.com>, Alex Williamson <alex@shazbot.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Dan
 Williams <djbw@kernel.org>, Keith Busch <kbusch@kernel.org>,
	<linux-kernel@vger.kernel.org>, <liuyongqiang13@huawei.com>,
	<zhangqiuhao@huawei.com>
Subject: [PATCH v2 1/3] PCI: Lock devices for bus reset from a topology snapshot
Date: Mon, 7 Dec 2026 20:57:21 +0800
Message-ID: <20261207125723.155345-2-zhanghongtao35@huawei.com>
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

pci_bus_lock() and pci_bus_unlock() independently walk the devices below
a bus.  The topology may change between the walks because pci_bus_sem is
not held across the reset.

This causes a device lock leak when AER recovery, device removal, and
driver bind and unbind operations run concurrently.  The relevant order
is:

  bind/unbind                 remove                 AER recovery
  --------------------------------------------------------------------
  bus_find_device_by_name()
                              device_del()
                                                     pci_bus_lock()
                              list_del(&dev->bus_list)
                                                     bus reset
                                                     pci_bus_unlock()
  device_lock()

pci_bus_lock() locks the device before the Secondary Bus Reset.  After
pci_destroy_dev() removes the device from bus->devices, pci_bus_unlock()
no longer finds the device and therefore does not unlock it.  The bind
and unbind paths retain references obtained by bus_find_device_by_name(),
so they can subsequently reach device_lock() and wait indefinitely for
the leaked lock.

The race was reproduced consistently on QEMU Q35 with an e1000e endpoint
and a mainline-based kernel:

  7.2.0-rc4-00366-gf9cf390f34eb

Artificial delays after bus_find_device_by_name(), pci_bus_lock(), and
device_del() widened the race windows.  Concurrent bind, unbind, and
remove operations were started, followed by an injected Data Link
Protocol AER error using CONFIG_PCIEAER_INJECT.  The hung task detector
reported both device_driver_attach() and device_release_driver_internal()
waiting on the device mutex, likely owned by irq/24-aerdrv.

Take a topology snapshot under pci_bus_sem, hold a reference to every
device in it, and lock and unlock from that snapshot instead of walking
bus->devices twice.  Every lock taken for the reset is then released
again, and no walk follows bus->devices while it is being modified.

The snapshot is filled by a single walk into an array that grows as
needed, so the devices that get locked and the devices that get unlocked
cannot disagree with each other, and the number of locks actually held is
tracked so unlocking can only release what was locked.

Filling the snapshot needs memory, so pci_bus_reset() can now return
-ENOMEM instead of performing the reset; probing does not allocate, so
pci_probe_reset_bus() cannot fail this way.  Callers already treat any
error from a reset as the reset not having been performed, so none of
them needs to change.

pci_bus_resettable() walks the same list, so whether the bus can be
reset is checked in the same pci_bus_sem region as the snapshot, which
also keeps the check in step with what is about to be locked.

pci_bus_sem is released before the device locks are taken because the
locks are held all the way down the tree and across the reset, which may
wait for the secondary bus.  As a result the reset still does not exclude
new devices: one added after the snapshot may be reset without its device
lock held.

Fixes: 090a3c5322e9 ("PCI: Add pci_reset_slot() and pci_reset_bus()")
Signed-off-by: Zhang Hongtao <zhanghongtao35@huawei.com>
---
 drivers/pci/pci.c | 158 ++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 151 insertions(+), 7 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba81443..8bfee39022af1 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5508,6 +5508,150 @@ static int pci_bus_trylock(struct pci_bus *bus)
 	return __pci_bus_trylock(bus, NULL);
 }
 
+/* Number of devices a snapshot grows by, to avoid reallocating too often */
+#define PCI_BUS_LOCK_NR_DEV_STEP 16
+
+/*
+ * struct pci_bus_lock_context - devices to lock across a reset
+ * @devs: devices to lock, in locking order: first the upstream bridge, then
+ *	  the devices below it from the top of the tree down
+ * @cap: allocated size of @devs
+ * @nr_devs: number of devices recorded in @devs
+ * @nr_locked: number of devices of @devs currently locked
+ *
+ * The snapshot is built with pci_bus_sem held and a reference is held on
+ * every device it contains, so it stays valid even if a device is removed
+ * from bus->devices while the reset is in progress.  @nr_locked records how
+ * many devices are actually locked, so unlocking can only ever release what
+ * was locked.
+ */
+struct pci_bus_lock_context {
+	struct pci_dev **devs;
+	size_t cap;
+	size_t nr_devs;
+	size_t nr_locked;
+};
+
+static int pci_bus_lock_snapshot_add(struct pci_bus_lock_context *context,
+				     struct pci_dev *dev)
+{
+	if (context->nr_devs == context->cap) {
+		struct pci_dev **devs;
+
+		devs = kvmalloc_array(context->cap + PCI_BUS_LOCK_NR_DEV_STEP,
+				      sizeof(*devs), GFP_KERNEL);
+		if (!devs)
+			return -ENOMEM;
+
+		if (context->devs) {
+			memcpy(devs, context->devs,
+			       context->nr_devs * sizeof(*devs));
+			kvfree(context->devs);
+		}
+		context->devs = devs;
+		context->cap += PCI_BUS_LOCK_NR_DEV_STEP;
+	}
+
+	context->devs[context->nr_devs++] = pci_dev_get(dev);
+
+	return 0;
+}
+
+/*
+ * Record every device a reset of @bus locks, in locking order.  Only one walk
+ * builds the snapshot, so the list of devices to lock and the list of devices
+ * to unlock cannot disagree with each other.
+ */
+static int pci_bus_lock_snapshot_walk(struct pci_bus *bus,
+				      struct pci_bus_lock_context *context)
+{
+	struct pci_dev *dev;
+	int ret;
+
+	ret = pci_bus_lock_snapshot_add(context, bus->self);
+	if (ret)
+		return ret;
+
+	list_for_each_entry(dev, &bus->devices, bus_list) {
+		if (dev->subordinate)
+			ret = pci_bus_lock_snapshot_walk(dev->subordinate,
+							 context);
+		else
+			ret = pci_bus_lock_snapshot_add(context, dev);
+
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static void pci_bus_lock_snapshot(struct pci_bus_lock_context *context)
+{
+	while (context->nr_locked < context->nr_devs) {
+		pci_dev_lock(context->devs[context->nr_locked]);
+		context->nr_locked++;
+	}
+}
+
+/* Unlock devices from the bottom of the tree up */
+static void pci_bus_unlock_snapshot(struct pci_bus_lock_context *context)
+{
+	while (context->nr_locked > 0)
+		pci_dev_unlock(context->devs[--context->nr_locked]);
+}
+
+static void pci_bus_lock_snapshot_free(struct pci_bus_lock_context *context)
+{
+	size_t i;
+
+	for (i = 0; i < context->nr_devs; i++)
+		pci_dev_put(context->devs[i]);
+
+	kvfree(context->devs);
+	context->devs = NULL;
+	context->cap = 0;
+	context->nr_devs = 0;
+	context->nr_locked = 0;
+}
+
+/*
+ * Check whether @bus can be reset and, unless this is only a probe, snapshot
+ * the devices the reset has to lock.
+ *
+ * Both the check and the snapshot walk bus->devices, so they are done with
+ * pci_bus_sem held, which also keeps the snapshot in step with what was
+ * checked.  pci_bus_sem is released before returning because device locks are
+ * taken with it released.
+ */
+static int pci_bus_reset_snapshot(struct pci_bus *bus,
+				  struct pci_bus_lock_context *context,
+				  bool probe)
+{
+	int ret;
+
+	down_read(&pci_bus_sem);
+
+	context->devs = NULL;
+	context->cap = 0;
+	context->nr_devs = 0;
+	context->nr_locked = 0;
+
+	if (!bus->self || !pci_bus_resettable(bus))
+		ret = -ENOTTY;
+	else if (probe)
+		ret = 0;
+	else
+		ret = pci_bus_lock_snapshot_walk(bus, context);
+
+	up_read(&pci_bus_sem);
+
+	if (ret)
+		pci_bus_lock_snapshot_free(context);
+
+	return ret;
+}
+
 /* Do any devices on or below this slot prevent a bus reset? */
 static bool pci_slot_resettable(struct pci_slot *slot)
 {
@@ -5684,21 +5828,21 @@ static int pci_try_reset_slot(struct pci_slot *slot)
 
 static int pci_bus_reset(struct pci_bus *bus, bool probe)
 {
+	struct pci_bus_lock_context context;
 	int ret;
 
-	if (!bus->self || !pci_bus_resettable(bus))
-		return -ENOTTY;
-
-	if (probe)
-		return 0;
+	ret = pci_bus_reset_snapshot(bus, &context, probe);
+	if (ret || probe)
+		return ret;
 
-	pci_bus_lock(bus);
+	pci_bus_lock_snapshot(&context);
 
 	might_sleep();
 
 	ret = pci_bridge_secondary_bus_reset(bus->self);
 
-	pci_bus_unlock(bus);
+	pci_bus_unlock_snapshot(&context);
+	pci_bus_lock_snapshot_free(&context);
 
 	return ret;
 }
-- 
2.43.0

