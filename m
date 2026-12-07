Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647244;
	b=3feNBo7o/jyUIEp9WJEt9XNLJkFjbazYJ6U9p4qVo4cwXL4Ei+u7iZx3z1VpA5dHJTDv
	 BpGkUnT3uZ25SPXZm2WifmPfmyItYE+abCyN1ni1gYLWql2vpkvr0lyMjIBYFdFaEq2Oo
	 nocMla09lNmdkam43prawfQPdsG/T69PJTBRlXSormIBtjuPfHD3LgardKHuGb+vTLmeR
	 IEMhCnR6Hm3UJKk7JjDyaZcFwjQIlgTVuBsw3GjwjHguu5m/j+euaDfig9LOYeOmddLvn
	 Hhn24di6e2iTEjdgC04IgyxTStMzUnUw2ISn0fS79/CLfMK3OT1942XOoDN2ptagWLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647244;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=coQQcfADQsgNjuv6FxQ4hKpmHCNhIO/ZJnIBDLFNflU=;
	b=3D5HTNg1rcmKV2OcAfvWtAFZoSAF1Wdp6qGkNAgVmNW6u42ILi/psr5wIH9OPOYZiyMG
	 ohHbLlJf8shql6W2YtB7RMNyHHYGA0ruBotL2VtyNuxd4I3UM4KXfWxwq4D32vkSzoj+S
	 W/lEoT3J6AWqLXIqjd4DhaTUSQ1Kge82k9MrIpbMK/CYDGZhxAjfYCe1ZZGNkYJKtn9Wd
	 5TA+IBmgK3zL+wMCLgwIINPr5Yh/j6ZBAe4hj++Kb8S9Sqf5Lg15c2DdkzwxjJIsSQ/FY
	 13/VkZEYJvn20kTD/uHi95lSdJhhWFCEpZAQNWFdcVuhwU8nLbWcrjXDN7O6kEO2fvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=1bX8nhY1;
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA04F606A690;
	Mon,  7 Dec 2026 12:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA04F606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=1bX8nhY1
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=coQQcfADQsgNjuv6FxQ4hKpmHCNhIO/ZJnIBDLFNflU=;
	b=1bX8nhY107l+iNdNMl74+5zXZg389oPaxg6KX5aGlk3a7QVHvXiElqr88NcQGYCgp3rczYGs6
	d3eBvw0cTxEq3wKE1J38xrDdUZtdusSWDArJBMvW0M4K0E2xmC8aOvRMFvDN7/n33iIF3rXgCpG
	qqzi0bSAhnEYx7/ZZgeqsGw=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jjhVZ1XLHz1cyPF;
	Mon,  7 Dec 2026 20:39:02 +0800 (CST)
Received: from dggpemr500010.china.huawei.com (unknown [7.185.36.210])
	by mail.maildlp.com (Postfix) with ESMTPS id 750B940561;
	Mon,  7 Dec 2026 20:40:35 +0800 (CST)
Received: from huawei.com (10.50.85.180) by dggpemr500010.china.huawei.com
 (7.185.36.210) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 20:40:34 +0800
From: Zhang Hongtao <zhanghongtao35@huawei.com>
To: Bjorn Helgaas <bhelgaas@google.com>, <linux-pci@vger.kernel.org>
CC: Zhang Hongtao <zhanghongtao35@huawei.com>, Alex Williamson
	<alex.williamson@nvidia.com>, Alex Williamson <alex@shazbot.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Dan
 Williams <djbw@kernel.org>, Keith Busch <kbusch@kernel.org>,
	<linux-kernel@vger.kernel.org>, <liuyongqiang13@huawei.com>,
	<zhangqiuhao@huawei.com>
Subject: [PATCH v2 0/3] PCI: Lock reset devices from a topology snapshot
Date: Mon, 7 Dec 2026 20:57:20 +0800
Message-ID: <20261207125723.155345-1-zhanghongtao35@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260821021626.1874602-1-zhanghongtao35@huawei.com>
References: <20260821021626.1874602-1-zhanghongtao35@huawei.com>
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

The device locks taken around a bus or slot reset are taken by one walk of
bus->devices and released by a second walk, with the reset in between and
nothing holding pci_bus_sem.  A device that pci_destroy_dev() removes in
that window is never unlocked again, and a driver bind or unbind that is
concurrently looking for that device then waits forever on device_lock().

v1 [1] converted pci_bus_reset() only and asked whether the other reset
entry points need the same treatment.  The reply was that they do:
pci_slot_reset(), pci_try_reset_slot() and pci_try_reset_bus() still lock
and unlock with __pci_bus_lock() and friends.  This version converts all
four entry points, so nothing walks bus->devices to lock or unlock it
anymore and those walkers can be removed.

A reset now records every device it has to lock, once, in locking order,
in a snapshot taken under pci_bus_sem, and holds a reference to each of
them so the snapshot stays valid if a device is removed while the reset
runs.  How many devices were actually locked is recorded too, so
releasing gives back exactly what was taken.

Changes since v1 [1]:
  - The devices are snapshotted for pci_try_reset_bus() and for slot reset
    as well, and __pci_bus_lock(), __pci_bus_unlock(),
    __pci_bus_trylock() and their wrappers are removed.
  - The snapshot is built by a single walk into an array that grows as
    needed, instead of one walk counting and another one filling.  Both
    v1 walks ran under pci_bus_sem, so v1 was not broken; with a slot
    filter added there would just be three walks to keep in step instead
    of one.
  - The number of devices actually locked is kept in the snapshot, so
    releasing never releases a device that was not locked.  That also
    removes a second leak on the try path: __pci_bus_trylock() unwinds
    with list_for_each_entry_continue_reverse(), which misses devices
    removed while it was still locking, so locks were left behind even
    when pci_try_reset_bus() returned -EAGAIN without resetting anything.
  - bus->self is only locked when there is one.  v1 took a reference
    unconditionally, which is fine for the bus reset, whose caller checks
    it first, but not for a slot on a root bus.
  - The pci_bus_sem region now covers pci_slot_resettable() as well.  It
    is taken under pci_slot_mutex, which is the order pci_create_slot()
    already uses, and released before pci_reset_hotplug_slot() and before
    the reset itself, because hotplug drivers take pci_bus_sem too.
  - Split into three patches so that each path can be reviewed on its own,
    and the RFC tag dropped.

What is still not addressed, and the question I would like answered before
sending a final version:

  A device added after the snapshot is taken is reset without its device
  lock held, and pci_bus_save_and_disable_locked(),
  pci_bus_restore_locked(), pci_bus_resettable() and
  pci_slot_resettable() still walk bus->devices, so the device state that
  gets saved and restored can still disagree with what the reset affects.
  Making that exact needs the topology excluded for the whole reset.
  Holding pci_bus_sem for read across it looks tempting, but the reset
  reaches code that takes pci_bus_sem for read again, such as
  pci_walk_bus(), and a recursive read is only safe while no writer is
  queued behind us.  A "reset in progress" state that pci_scan_slot() and
  pci_stop_bus_device() respect, or a mutex that serialises resets against
  removal, looks like the way forward, and either is a larger change than
  I want to fold into a fix.

Testing:
  Built for x86_64, checkpatch --strict clean.  The leak was reproduced on
  an unpatched kernel as described in patch 1: QEMU Q35 with an e1000e
  endpoint, a Data Link Protocol error injected through
  CONFIG_PCIEAER_INJECT, concurrent bind, unbind and remove operations,
  and artificial delays after bus_find_device_by_name(), pci_bus_lock()
  and device_del() to widen the windows.  The Q35 setup has no hotplug
  slots, so the slot reset path of patch 3 is build-tested and reviewed
  only.

Patch 1 supersedes the single patch sent as v1.  The range-diff below does
not pair them because the subject and most of the code changed.

[1] https://lore.kernel.org/all/20260821021626.1874602-1-zhanghongtao35@huawei.com/
    ("PCI: Prevent device lock leak during bus reset")

Zhang Hongtao (3):
  PCI: Lock devices for bus reset from a topology snapshot
  PCI: Lock devices for pci_try_reset_bus() from a topology snapshot
  PCI: Lock devices for slot reset from a topology snapshot

 drivers/pci/pci.c | 273 ++++++++++++++++++++++++++++++----------------
 1 file changed, 181 insertions(+), 92 deletions(-)

Range-diff against v1:
1:  e74071957e04d < -:  ------------- PCI: Prevent device lock leak during bus reset
-:  ------------- > 1:  e50dd254584c6 PCI: Lock devices for bus reset from a topology snapshot
-:  ------------- > 2:  695d6111421f6 PCI: Lock devices for pci_try_reset_bus() from a topology snapshot
-:  ------------- > 3:  3f9bf5a5761cf PCI: Lock devices for slot reset from a topology snapshot

base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.43.0

