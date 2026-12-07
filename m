Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647242;
	b=uT+IIFb4XgOj+922sSUH3QuLtwl0D1kfVeAgwKIzbRT/WW0eelgnuhoSywHUMaNwC7Cx
	 P/ntDPr5bDwhT9DM1fJ76FKxCJk81Xl7Ar6btjpzLzRb/N0Ved0ZNQMaEkQzXWVmzr0ca
	 DCLkktYGT7KHahFiYS51iSy01YO6Nea2HVcILTunEjhD6/PhevNRTAAZAaNttSYKhxcS/
	 UWhinJkX8+hXBfIfwFFr8GGjjbGqlQYoyG71XNO+pTYPcfquhs1/h+R5DovU9BQITgYGi
	 McWMVoR49GfIlaJjtoeq4JjCNXEDwfXyxyD1/uXOrqdDL0jsqioa2KXuJZKjAriEWhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647242;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=XEpw4ftMu+Td8oh5CEJjMDYurFiW75KZvYFDcMyASsE=;
	b=4CMMUu/Rn5jwHi3DeYu/ukuingDo304Sz3pUhJ8FZjQApy97OVvTA9ujkrl8vkbpJqbG
	 Krw6Xx+kArGebzYUWwBQ/5HEqKAlM+Y/lbi9D5DFSo7Lyt6pssVmu1efj7/TF90cF7vfz
	 enfuAXK4rFBU1E4PzY3xP1efTni+8kSrJ2adtKm5UKRZng7EM6IfhJUseAvWRZT6qxAmT
	 IFxABlQi+CHbPWvwvPBq5a3J3abIBx53ocfUBegQ4QosjFePuDVnAVS1gswZ1+m7BCa3n
	 qLdv9j7Sn8sLmtg3llxDTF86vPnnhNmYdA255/ZIhhydGofyrqVeN8jhVgD9cnOrirA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=txgFuq6J;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A71B1606A321;
	Mon,  7 Dec 2026 12:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A71B1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=txgFuq6J
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=XEpw4ftMu+Td8oh5CEJjMDYurFiW75KZvYFDcMyASsE=;
	b=txgFuq6JMVnm2SE2jqT5+WMChGicwyF6TUUy2kYg3hqMWNWRc+wBHOAs/QcuG1TPOl0Ncp/A7
	Dwezyr4TLZHubOAWcPHE/VwumC3sQGGDo39lQB4nF+SWUxxwgrvCciyrT0G1VX/wGhLPE1eQZIP
	dpKlo0Ir6X0nGDGCsHNNqOM=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jjhVb3801zLlvc;
	Mon,  7 Dec 2026 20:39:03 +0800 (CST)
Received: from dggpemr500010.china.huawei.com (unknown [7.185.36.210])
	by mail.maildlp.com (Postfix) with ESMTPS id C33A24057A;
	Mon,  7 Dec 2026 20:40:36 +0800 (CST)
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
Subject: [PATCH v2 2/3] PCI: Lock devices for pci_try_reset_bus() from a topology snapshot
Date: Mon, 7 Dec 2026 20:57:22 +0800
Message-ID: <20261207125723.155345-3-zhanghongtao35@huawei.com>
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

pci_try_reset_bus() locks with __pci_bus_trylock() and unlocks with
__pci_bus_unlock(), again two independent walks with the reset in
between, so a device that pci_destroy_dev() removes from bus->devices
meanwhile keeps the lock pci_try_reset_bus() took.  Unlike
pci_bus_reset(), this needs no error recovery to be reached: the
reset_subordinate sysfs attribute and pci_reset_bus(), used by VFIO,
mlx5 fw_reset, r8169 and lpfc, all get here.

It can also leak locks without resetting anything.  On contention
__pci_bus_trylock() unwinds with list_for_each_entry_continue_reverse(),
which assumes bus->devices still looks the way it did while locking; a
device removed meanwhile is skipped there too, so the devices already
locked stay locked even though pci_try_reset_bus() returns -EAGAIN.

Lock from the snapshot instead, so unwinding releases just the prefix
counted by nr_locked, and do the resettable check in the same
pci_bus_sem region as the snapshot.  Filling the snapshot can fail with
-ENOMEM, which is returned without resetting; callers already treat a
failed reset as an error.

pci_bus_save_and_disable_locked() and pci_bus_restore_locked() still walk
bus->devices, so a device added or removed after the snapshot is still
reset without its state being saved and restored.

Fixes: 090a3c5322e9 ("PCI: Add pci_reset_slot() and pci_reset_bus()")
Signed-off-by: Zhang Hongtao <zhanghongtao35@huawei.com>
---
 drivers/pci/pci.c | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 8bfee39022af1..2843bf8ab8496 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5601,6 +5601,23 @@ static void pci_bus_unlock_snapshot(struct pci_bus_lock_context *context)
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
@@ -5855,20 +5872,24 @@ static int pci_bus_reset(struct pci_bus *bus, bool probe)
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
2.43.0

