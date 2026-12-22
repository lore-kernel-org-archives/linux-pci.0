Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943497;
	b=PsPweIBAxugq80o/S8Ii42TiDW+ClqpvWkGH7fzjZXTpowxua0lrjdg6BbWBB5SP39xT
	 aw/MvIwC3EtZRUGzWDVC9ESPttzatZu1VeoMYx2jNc+3xrsOV9tSPZHIk0NYUp3TzgdDf
	 kWG76nyjjOeoTdydsLp3nm/Jxx4OUieAqZfp4ciO5vD4LY0AM8orucRM7N/QNb6rRMq2G
	 AT6x5xTtr+U7h6nZughC24x/MvPsX1hcM+5FJw+VwMdRgxAoBQfS5jahA0qUO72xuLARi
	 Ry64DueZIxBu6hxeJI/KazITk6XESCP7PJvbgL85MFmElbwKKAG2nIRRRlGGlDle0dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943497;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=3HLhk06DymifuEjwRKSkkrizKsp7elOzewJ8Ue91VDY=;
	b=F9hctKHzAsQiX1WVYLoolHDW055EVL4on70Q7/93XoiVTDMaHK/JNn7K5DPym6/l9P1Z
	 zHC477EqueRlYkSA3dCEOBJDjv8zj6S2+mLweGJq4wCtMbLeST3pAd5lIIWiV5msX2Yi3
	 zSTkCKHc1dVL09Lg3oTAOWCY23XS7oBGNhpXfciUt+hzMRBjSOGYjsFKaq/VAwMUPXbAF
	 /IuJqFqD8hugp2mQu1tzVavArI8IkPrmPOAHRmTtmPN+oaz7qhHxSiwlr+l6iPff453Q0
	 A9XY05Rc8SuUdi4HChRn5GydDIKTTW67hp4o8lK+RBvrcnOdxRg2BoKwOHqYEGcvXAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Gaa944oo;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9AE3606A31A;
	Tue, 22 Dec 2026 12:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9AE3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Gaa944oo
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=3HLhk06DymifuEjwRKSkkrizKsp7elOzewJ8Ue91VDY=;
	b=Gaa944ooSfPPb4X6r5PwNjSOCpeaH9laVP6Gpka/q96tUelxK5PO9ZwxUKqCIZ82fYUNLSVak
	FIfGFV3M6BdyNjRlrnAiqGSXgJv6WrEqPyv8IIx5+6YoF3IxcOQ87pZd2wYpFfHmQxfGakPh+z/
	VN0PVgjci1wkz8OMBSQKwiU=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jtvt721sDzcZxt;
	Tue, 22 Dec 2026 20:42:55 +0800 (CST)
Received: from dggpemr500010.china.huawei.com (unknown [7.185.36.210])
	by mail.maildlp.com (Postfix) with ESMTPS id DCEA14056D;
	Tue, 22 Dec 2026 20:44:50 +0800 (CST)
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
Subject: [PATCH v3 0/3] PCI: Lock reset devices from a topology snapshot
Date: Tue, 22 Dec 2026 21:01:07 +0800
Message-ID: <20261222130110.2516381-1-zhanghongtao35@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207125723.155345-1-zhanghongtao35@huawei.com>
References: <20261207125723.155345-1-zhanghongtao35@huawei.com>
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

A concurrent removal can leave a PCI device locked after a bus or slot
reset.  The reset path walks bus->devices to take the locks and walks it
again to release them.  If pci_destroy_dev() unlinks a locked device
between the walks, the second walk misses it.  A bind or unbind that
already holds a reference to the device can then wait indefinitely in
device_lock().

Record the devices in locking order under pci_bus_sem and take a
reference to each one.  Use the same array to acquire and release the
locks, including when a trylock fails partway through.  A reference keeps
the pci_dev alive even if removal unlinks it from bus->devices.

Patch 1 converts pci_bus_reset() and describes the AER reproducer.
Patch 2 converts pci_try_reset_bus(), including its error path.
Patch 3 converts both slot reset paths and removes the old lock walkers.

Scope

The snapshot fixes lock pairing.  It does not serialize hotplug with
reset.  The set of devices to lock is now fixed before the first device
lock is taken.  A device added later may be affected by the reset
without its lock being held.

The try paths still walk the live device lists to save and restore
state.  A device added after the snapshot may be visited by either
walk without its lock being held.  A device unlinked after its state
was saved may be missed by the restore walk.  Concurrent changes to
the lists during those walks remain a separate issue.

Allocation failure

If the snapshot cannot be built, the reset helper drops any references
it acquired and returns -ENOMEM before resetting that bus or slot.
Probing does not allocate a snapshot.  When pci_reset_bridge() resets
several slots in sequence, earlier slots may already have been reset.
If the error reaches aer_root_reset() via pci_bus_error_reset(), it
results in PCI_ERS_RESULT_DISCONNECT.

Changes since v2 [2]

  - Use GFP_NOIO to avoid I/O during reclaim in error recovery.
  - Grow the array with kvrealloc() and check the size calculation.
  - Initialize the snapshot once and omit clearing it after freeing it.
  - Clarify the scope of pci_bus_sem, the live save and restore walks
    and the consequences of allocation failure.
  - Update the Fixes tags for the try paths.

Changes since v1 [1]

  - Cover the try and slot paths and remove the old lock walkers.
  - Collect device references in one pass and track the number of
    locks acquired so a failed trylock can release exactly that prefix.
  - Check reset eligibility under the same read lock as the snapshot
    walk.  Handle slots on root buses without an upstream bridge.
  - Split the series into three patches and drop the RFC tag.

Testing

I reproduced the hang on an unpatched kernel with QEMU Q35, an e1000e
endpoint and an injected AER error as described in patch 1.  The Q35
setup did not exercise the slot reset paths.

[1] https://lore.kernel.org/all/20260821021626.1874602-1-zhanghongtao35@huawei.com/
[2] https://lore.kernel.org/all/20261207125723.155345-1-zhanghongtao35@huawei.com/

Zhang Hongtao (3):
  PCI: Lock devices for bus reset from a topology snapshot
  PCI: Lock devices for pci_try_reset_bus() from a topology snapshot
  PCI: Lock devices for slot reset from a topology snapshot

 drivers/pci/pci.c | 267 ++++++++++++++++++++++++++++++----------------
 1 file changed, 175 insertions(+), 92 deletions(-)

-- 
2.56.1

