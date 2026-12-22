Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943503;
	b=lHdBleVJVW2t9O19f5Jswo/5OFCcV1sChn3JTlAhWIoQAbTGcdmABkgE0//ckK/guEM5
	 krY7VjUaBRTAMZOK/zViT7oTZ8Nf4ieXkfCZBC1uWtxt+Yp5+pplW8lB6CAJQLQGcWzHd
	 34gGd6jkXgg2Ur6X+uFluFr7n8mQUhdzU9rHW1w+h9Tyz7zeakQrpzJ/hVnCCzmefSZye
	 H/mgOvf1NdYWxxYfnRs+lAzYz7uAoz069MRLbt2mnoc3ba10gG0rKEa26tThjAq9pOQcA
	 iUTsz3TGqZlPblxGDv86o2z6poYEkzo4bcwK6zusiKro/jX89xNhPAiK/PkvatJr8ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943503;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=CbtAax22IbNH1Z4xzuMXsPRZzs32qWi0d5Zn9ZZOeuk=;
	b=RDnCxsCyZUvjE3GHqjUPv+ERWsjmSBMHXD9/QUiOcch/nE++DJaPR+47Iy+LFwjeRjtG
	 CkS1y2EEG9ndVxjl7Cx7iL6atlnTzyH4OJP4G2rSntUkmE/XOJR66zRsAFopIwp6dXV4p
	 vAZwLmoU5xJXWQilBUY1BHij5P8rm4+NW5mD0XRei++ivm5tVgY25VbNWJGLwujx/yZDp
	 3JW5TjjtWvf7r+v9qrgrYfa+BMh+DAaqwTjDUGmbpEC6Bc3NJzwcHXapFq+z8Tz7RUgfK
	 2kQS8eGtXpe+nchPJBy99AcJeOKwp8U2wCN0JXkSNaintIyrvrfubUBaLh3/PPBEnZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="oD/KO8fW";
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C230606A33F;
	Tue, 22 Dec 2026 12:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C230606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=oD/KO8fW
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=CbtAax22IbNH1Z4xzuMXsPRZzs32qWi0d5Zn9ZZOeuk=;
	b=oD/KO8fWS+cKK2HCC2J44gtjueFn8Eww+zncoYABOdTA1ESsjD4hSlzVolyPR67ggCtAiqgWx
	u1fXjtg+XyZHxJs5SqfMLgDQw/1lJKWvb3Vs0r0iDYmNrgt65cYVAXd9yxjcAbsJ1VxXPiVjn6S
	PDXkQRDQBzjcGNyFk2x8Z70=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jtvtN6tLdz1cyPP;
	Tue, 22 Dec 2026 20:43:08 +0800 (CST)
Received: from dggpemr500010.china.huawei.com (unknown [7.185.36.210])
	by mail.maildlp.com (Postfix) with ESMTPS id 8929140563;
	Tue, 22 Dec 2026 20:44:51 +0800 (CST)
Received: from huawei.com (10.50.85.180) by dggpemr500010.china.huawei.com
 (7.185.36.210) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 20:44:50 +0800
From: Zhang Hongtao <zhanghongtao35@huawei.com>
To: Bjorn Helgaas <bhelgaas@google.com>, <linux-pci@vger.kernel.org>
CC: Zhang Hongtao <zhanghongtao35@huawei.com>, Alex Williamson
	<alex.williamson@nvidia.com>, Alex Williamson <alex@shazbot.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Dan
 Williams <dan.j.williams@intel.com>, Keith Busch <kbusch@kernel.org>,
	<linux-kernel@vger.kernel.org>, <liuyongqiang13@huawei.com>,
	<zhangqiuhao@huawei.com>
Subject: [PATCH v3 1/3] PCI: Lock devices for bus reset from a topology snapshot
Date: Tue, 22 Dec 2026 21:01:08 +0800
Message-ID: <20261222130110.2516381-2-zhanghongtao35@huawei.com>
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

pci_bus_lock() and pci_bus_unlock() walk bus->devices independently.
A concurrent pci_destroy_dev() can unlink a locked device between the
two walks, leaving it locked indefinitely.

This can happen during AER recovery in the following order.

  1. A bind or unbind gets a reference via bus_find_device_by_name().
  2. pci_destroy_dev() calls device_del(), which returns with the
     device mutex released and the device still on bus->devices.
  3. pci_bus_lock() locks the device.
  4. pci_destroy_dev() unlinks the device from bus->devices.
  5. After the reset, pci_bus_unlock() misses the device.
  6. The bind or unbind blocks in device_lock().

I reproduced this on QEMU Q35 with an e1000e endpoint and kernel
7.2.0-rc4-00366-gf9cf390f34eb.  I added delays after
bus_find_device_by_name(), pci_bus_lock() and device_del(), ran bind,
unbind and remove concurrently and injected a Data Link Protocol error
using CONFIG_PCIEAER_INJECT.  The hung task detector reported
device_driver_attach() and device_release_driver_internal() waiting
on the device mutex.

Hold pci_bus_sem for reading across both pci_bus_resettable() and the
snapshot walk.  Record the upstream bridge first and take a reference
to each device.  Lock in array order and unlock in reverse order, even
if a device has since been unlinked.

Drop the snapshot's read lock before taking the device locks.
pci_bridge_wait_for_secondary_bus() can acquire pci_bus_sem for
reading during the reset.  If a writer were queued, a nested read
could block behind it while the writer waited for the original read
lock to be released.

Use GFP_NOIO because reclaim during AER recovery could otherwise issue
I/O to a device whose driver has quiesced its queues.  If allocation
fails, drop the references collected so far and return -ENOMEM before
resetting the bus.  A probe does not allocate a snapshot.

The reset can still affect devices added after the snapshot.

Fixes: 090a3c5322e9 ("PCI: Add pci_reset_slot() and pci_reset_bus()")
Signed-off-by: Zhang Hongtao <zhanghongtao35@huawei.com>
---
 drivers/pci/pci.c | 152 +++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 145 insertions(+), 7 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -18,6 +18,7 @@
 #include <linux/msi.h>
 #include <linux/of.h>
 #include <linux/of_pci.h>
+#include <linux/overflow.h>
 #include <linux/pci.h>
 #include <linux/pm.h>
 #include <linux/slab.h>
@@ -5508,6 +5509,143 @@ static int pci_bus_trylock(struct pci_bus *bus)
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
+		size_t cap, size;
+
+		cap = size_add(context->cap, PCI_BUS_LOCK_NR_DEV_STEP);
+		size = array_size(cap, sizeof(*devs));
+		if (size == SIZE_MAX)
+			return -ENOMEM;
+
+		devs = kvrealloc(context->devs, size, GFP_NOIO);
+		if (!devs)
+			return -ENOMEM;
+
+		context->devs = devs;
+		context->cap = cap;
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
+	*context = (struct pci_bus_lock_context){};
+
+	down_read(&pci_bus_sem);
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
@@ -5684,21 +5822,21 @@ static int pci_try_reset_slot(struct pci_slot *slot)
 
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
2.56.1

