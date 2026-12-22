Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943501;
	b=ePS3kEPZQpI9Ml/3sxQmdMcpVzQQogZNxW3Ajrk45fwTGLclUfpKH1/eYRz6CsXZyyui
	 Sd9wv/vOMSLKvASzRCxuONRf0JWaJHNYScMpce6GTFni4ibBac25pimZBj30HvFzUIxFW
	 TPKDBKr5OUxh4SkuDuZYUVeyhChBqin+L5zrhBe2kq/DEGLaNeIZx0v4QqG111ptoQu8x
	 snoLNa3TQSboyILgFt7MHyN7eAr1ot4aTzPju+Ri7XjO7mjOhjNfu5ItMngWH6pIV9Tvs
	 ByQkGOUuw72T7juQmkBEviSwcRD30RGzzDjrACTNQWUhRD0QLjKRMo5poi28MwCgbKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943501;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=1r1YReskCyPA/CWL4jIA38CALu/D9tO7aZQIi2YHNjU=;
	b=yYGHTpaBGqEJJ+Ml1/eZgsj0UDl/Gw0ACu63O+VXYFMCHM2aSiTpTbjF6kbRIqPDqWbv
	 lxpFO/76fYavJBgjSvoNDepRVFMxWkoATjqMzviYudsu33WzDJKLTPiN72e2kShhYUteM
	 uisS+2ELX11568u3hBKJY0AaPHmzVxehHGbWYYZKzTStAtcniGA8F2/h9VKHI7YMJOSvh
	 J4xtzjy79IKRCWsZ4Hl9dT7KYhp8TznldF7zJ+55Q4lT/4EHdtMWpgE6VJvrA7js8Ty6e
	 uERX68tW7bpVGK1tSLTKJLv3lDTUWJNfmi2/IyZyCvWSovtvkfkKqBc+LzPpSt264zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=iPvw9f1+;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352E8606A681;
	Tue, 22 Dec 2026 12:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 352E8606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=iPvw9f1+
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=1r1YReskCyPA/CWL4jIA38CALu/D9tO7aZQIi2YHNjU=;
	b=iPvw9f1+K68dOrr1MGxhWJfrZfNeOMUwkUOpNK5o+wKhizRbzQuqnL6yVTloEGnbcyBYKRVMI
	hZsbSQ9vJ47ceZ8PM5JW8ujqcbolGgUi0+uRkLCzum54tV6XK6IiTTSrKUEpAHHMmlp2UkjDj5M
	SdMy0ouWcfgwKa4cfQCmfU8=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jtvtV4kJdzKm8S;
	Tue, 22 Dec 2026 20:43:14 +0800 (CST)
Received: from dggpemr500010.china.huawei.com (unknown [7.185.36.210])
	by mail.maildlp.com (Postfix) with ESMTPS id 3AEEC4056C;
	Tue, 22 Dec 2026 20:44:52 +0800 (CST)
Received: from huawei.com (10.50.85.180) by dggpemr500010.china.huawei.com
 (7.185.36.210) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 20:44:51 +0800
From: Zhang Hongtao <zhanghongtao35@huawei.com>
To: Bjorn Helgaas <bhelgaas@google.com>, <linux-pci@vger.kernel.org>
CC: Zhang Hongtao <zhanghongtao35@huawei.com>, Alex Williamson
	<alex.williamson@nvidia.com>, Alex Williamson <alex@shazbot.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Dan
 Williams <dan.j.williams@intel.com>, Keith Busch <kbusch@kernel.org>,
	<linux-kernel@vger.kernel.org>, <liuyongqiang13@huawei.com>,
	<zhangqiuhao@huawei.com>
Subject: [PATCH v3 2/3] PCI: Lock devices for pci_try_reset_bus() from a topology snapshot
Date: Tue, 22 Dec 2026 21:01:09 +0800
Message-ID: <20261222130110.2516381-3-zhanghongtao35@huawei.com>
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

pci_try_reset_bus() can leak a lock if a device is unlinked between
__pci_bus_trylock() and __pci_bus_unlock().  Both reset_subordinate
in sysfs and pci_reset_bus() can reach this path.

The same leak can occur before the reset.  If a later trylock fails,
__pci_bus_trylock() walks the live list backwards to undo earlier
locks.  It can miss a device that was locked and then unlinked.

Use the snapshot for both the normal unlock and the failure path.
On contention, release the first nr_locked devices in reverse order
and return -EAGAIN.  If snapshot allocation fails, return -ENOMEM
before taking any device locks for this reset.

The save and restore walks still use bus->devices.  They can encounter
a device added after the snapshot without holding its lock.

Fixes: 61cf16d8bd38 ("PCI: Add pci_try_reset_function(), pci_try_reset_slot(), pci_try_reset_bus()")
Signed-off-by: Zhang Hongtao <zhanghongtao35@huawei.com>
---
 drivers/pci/pci.c | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5602,6 +5602,23 @@ static void pci_bus_unlock_snapshot(struct pci_bus_lock_context *context)
 		pci_dev_unlock(context->devs[--context->nr_locked]);
 }
 
+/* Return 1 on successful lock, 0 on contention */
+static int pci_bus_trylock_snapshot(struct pci_bus_lock_context *context)
+{
+	while (context->nr_locked < context->nr_devs) {
+		if (!pci_dev_trylock(context->devs[context->nr_locked]))
+			break;
+		context->nr_locked++;
+	}
+
+	if (context->nr_locked == context->nr_devs)
+		return 1;
+
+	/* Contended: give back exactly the devices that were locked */
+	pci_bus_unlock_snapshot(context);
+	return 0;
+}
+
 static void pci_bus_lock_snapshot_free(struct pci_bus_lock_context *context)
 {
 	size_t i;
@@ -5849,20 +5866,24 @@ static int pci_bus_reset(struct pci_bus *bus, bool probe)
  */
 static int pci_try_reset_bus(struct pci_bus *bus)
 {
+	struct pci_bus_lock_context context;
 	int rc;
 
-	rc = pci_bus_reset(bus, PCI_RESET_PROBE);
+	rc = pci_bus_reset_snapshot(bus, &context, PCI_RESET_DO_RESET);
 	if (rc)
 		return rc;
 
-	if (pci_bus_trylock(bus)) {
+	if (pci_bus_trylock_snapshot(&context)) {
 		pci_bus_save_and_disable_locked(bus);
 		might_sleep();
 		rc = pci_bridge_secondary_bus_reset(bus->self);
 		pci_bus_restore_locked(bus);
-		pci_bus_unlock(bus);
-	} else
+		pci_bus_unlock_snapshot(&context);
+	} else {
 		rc = -EAGAIN;
+	}
+
+	pci_bus_lock_snapshot_free(&context);
 
 	return rc;
 }
-- 
2.56.1

