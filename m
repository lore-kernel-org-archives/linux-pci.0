Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461862;
	b=PV44B5SktBe/1rxRmXuBu/rtSgRptAsRxIYANwCx8xIspqNJvYYkxSmDGgSJpiK5hVnL
	 0rE3WH0JIxkCWR8K6tHJJEkoaZA3nWDA5Li82RGLR6QK6/lwsxngQ5R7FkDhFJXSfflLO
	 MebKD3Dep1pZdxc78dxNUYxtbqet+1TZooUodPlp3YA3W/Vrpxqk8QBnfjXYuq3xFo4Ik
	 219iMIZdCa9lHaaMm7pYWKpknucqS5sURVLDHO+tpmaH5GfoOnkH6UL7x0qd10y26G3GA
	 wtP6dfGCl9Wyr8TQQ3U/cL9rvz4yz0tdwaq2Anp6+mc/4FCaoBDrUSJ/sjP2+2FnHLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461862;
	h=DMARC-Filter:DKIM-Signature:Cc:Message-Id:References:To:Subject:
	 X-Mailer:In-Reply-To:X-Original-From:Date:X-Lms-Return-Path:
	 Content-Transfer-Encoding:From:Mime-Version:Content-Type;
	bh=fbScSvKowoYrN1NLhUVED61ic8u/CzU0Lp+j2yGyPuo=;
	b=WJjLHFCgYmXGHHKofUdoKjJHKLP9mbwzT4uB1eqf0cm0LnWhE1YZ382f0R9BWtGdE288
	 RVQzd3Ss90wkmzYF1y3VMGf4LHkofyqCE6ch29pKK0zXbpWT1p/YhiP307Lv1hdcupdP9
	 jRqx2XSSxTtaJZFYsHyw5qb6Xdf+iYbxGySSsYsZRWlEkdHRscx62irJxbd+HLlvMeUsH
	 O1igw88vJ5th/DSyjgcR4Z6ti21VlKAODW+4k6V7Ji6tOdr2afzwx10Ax1onZR86qIzTC
	 9kmwhC/mU9b19ZdIilwuJXujbh2C7+Qy5xfDR0L/0znLZDS1vxxXtoGmCO9R92xHUNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=epzIv1Ui;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA6E606A68F
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 12:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA6E606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=epzIv1Ui
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798461857; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=fbScSvKowoYrN1NLhUVED61ic8u/CzU0Lp+j2yGyPuo=;
 b=epzIv1Ui661xW0j4TF5tbPG/NWr2+it7zpRX4JQ666n2OfhT+fYfjws2zLvckl1NuDvVhi
 JoAHg2xCpm7mG7ik7cOrR2ZLctLikrn47rFXVG/kXHlYYwgZJ6NCidf5siJdkpCFOovWPP
 dM6r2ZxtNrOgqSW4v1ZlIGTj0FWXnv/S6Vq5S4xtpWDXJ0qtOF2Fe0swUHeu+9wAL8/RK9
 YlT9IPkx4mV5zSwumxgT19bdJ2TwtNA3Fs0ZZapP5QQz5ELdNwEJLGIH/luR7q38v9Ww1U
 kY2VpS6kM5/Lpr82mzs1T+KNeYoAtZcUFgHXQniufuNMCc749s2Y8870xnqceA==
Cc: =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Kuppuswamy Sathyanarayanan" <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	"Alex Williamson" <alex.williamson@redhat.com>, 
	"Priyank Rathod" <rathodpriyank@google.com>, <linux-pci@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>
Message-Id: <20261228124405.16736-3-zhujia.zj@bytedance.com>
References: <20261228124405.16736-1-zhujia.zj@bytedance.com>
To: "Bjorn Helgaas" <bhelgaas@google.com>, "Lukas Wunner" <lukas@wunner.de>
Subject: [PATCH v2 2/2] PCI: pciehp: Fix deadlock between reset_lock and pci_rescan_remove_lock
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261228124405.16736-1-zhujia.zj@bytedance.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Date: Mon, 28 Dec 2026 20:44:05 +0800
X-Lms-Return-Path: <lba+26b32599f+228d42+vger.kernel.org+zhujia.zj@bytedance.com>
Content-Transfer-Encoding: 7bit
From: "Jia Zhu" <zhujia.zj@bytedance.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8

pciehp_configure_device() and pciehp_unconfigure_device() acquire
pci_rescan_remove_lock while holding ctrl->reset_lock, whereas
commit f5eff5591b8f ("PCI: pciehp: Fix AB-BA deadlock between reset_lock
and device_lock") drops and re-acquires ctrl->reset_lock under
pci_rescan_remove_lock.

Besides triggering a lockdep circular locking dependency warning, this
deadlocks when two slots assigned to one VFIO task are unplugged
concurrently (reset_A and reset_B denote each slot's ctrl->reset_lock):

  Slot B pciehp         Slot A pciehp         VFIO user task
  -------------         -------------         --------------
  down_read(reset_B)
  pci_lock_rescan_remove()
  up_read(reset_B)
  vfio_unregister_group_dev(B)
    /* waits close(fd_B) */
                        down_read(reset_A)
                        pci_lock_rescan_remove()
                          /* waits Slot B */
                                              close(fd_A)
                                                pciehp_reset_slot(A)
                                                down_write(reset_A)
                                                  /* waits Slot A */

Release ctrl->reset_lock before taking pci_rescan_remove_lock and
re-acquire it afterwards to enforce pci_rescan_remove_lock ->
ctrl->reset_lock ordering. Because pciehp_reset_slot() now waits for
link recovery and updates cur_bus_speed on an empty subordinate bus,
dropping ctrl->reset_lock before pci_scan_slot() is safe.

Fixes: 5b3f7b7d062b ("PCI: pciehp: Avoid slot access during reset")
Fixes: f5eff5591b8f ("PCI: pciehp: Fix AB-BA deadlock between reset_lock and device_lock")
Cc: stable@vger.kernel.org
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
 drivers/pci/hotplug/pciehp_pci.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/pci/hotplug/pciehp_pci.c b/drivers/pci/hotplug/pciehp_pci.c
index 65e50bee1a8c0..f6cf4247b26ca 100644
--- a/drivers/pci/hotplug/pciehp_pci.c
+++ b/drivers/pci/hotplug/pciehp_pci.c
@@ -36,7 +36,14 @@ int pciehp_configure_device(struct controller *ctrl)
 	struct pci_bus *parent = bridge->subordinate;
 	int num, ret = 0;
 
+	/*
+	 * Release reset_lock before acquiring pci_rescan_remove_lock to
+	 * maintain a consistent pci_rescan_remove_lock -> reset_lock order
+	 * and avoid deadlocks with concurrent slot resets.
+	 */
+	up_read(&ctrl->reset_lock);
 	pci_lock_rescan_remove();
+	down_read_nested(&ctrl->reset_lock, ctrl->depth);
 
 	dev = pci_get_slot(parent, PCI_DEVFN(0, 0));
 	if (dev) {
@@ -104,7 +111,14 @@ void pciehp_unconfigure_device(struct controller *ctrl, bool presence)
 	if (!presence)
 		pci_walk_bus(parent, pci_dev_set_disconnected, NULL);
 
+	/*
+	 * Release reset_lock before acquiring pci_rescan_remove_lock to
+	 * maintain a consistent pci_rescan_remove_lock -> reset_lock order
+	 * and avoid deadlocks with concurrent slot resets.
+	 */
+	up_read(&ctrl->reset_lock);
 	pci_lock_rescan_remove();
+	down_read_nested(&ctrl->reset_lock, ctrl->depth);
 
 	/*
 	 * Stopping an SR-IOV PF device removes all the associated VFs,
-- 
2.39.5 (Apple Git-154)
