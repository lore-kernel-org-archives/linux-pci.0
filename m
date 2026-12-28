Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461857;
	b=ueffxrT2cSqWCvKT8Qq2jXpF5LAQ3GuMJEIgMqwxSKwjmAM9xsrqTyjz4fu55a+EMXb7
	 f/3wen/bjT8X4OAXmtK1WiTjF4mznnmKenJdwNSAZ1WQGmZTT7z41WJVZz6GejO/tNFzQ
	 HWE2UFhv862c3XirA+0G1J3hU3BOFSKBxIOBZguRU6woGcbYr943MX7N7cw2tdJDrVxBn
	 N7xQohbgwjvp/xVt1E+UGdi2OK9X5sG36n7jmwXqWPCGoc5Y4jMujw/Liwetlq7w70g6D
	 HSK0MkIkoeUFuVOYmgUelanybSenMleWXgYgmOAo48T7aTVuvzcBj+IT5z1u+wmhBVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461857;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:X-Mailer:
	 Content-Type:X-Original-From:To:Message-Id:From:Subject:Date:
	 Mime-Version:X-Lms-Return-Path:Cc;
	bh=YJHkOda/zw5KhfMh5t1t98wqyHeO1RyiXbtwFTM87Tc=;
	b=uSoHWeNNRowYxYivD/bsC0qddETe34jAoRriS1n85PZM1ntbdjuY1sWCVdZzsKYnVi3K
	 KaVLsn/fV7zsvgbHdumDPAoW9ZdWUWfZDBPpWLsRhKT7LTC/+Bc5LUZaDgSrtfWUZp1eF
	 NkSN7XA4QS3AUqIJcWO0aZvLbMZjLVLs9KxqdWo8jI2qTXFRe1GP0cBGXqnMQ6+dkuBb+
	 YD80E+FdijmACpQmoc24FI3tupXNKnE3l1ZnBBmcTqjzqSftmjnRVqGQV8MhYCjvu/sbN
	 NtjemJoTrdKnqwDZaaqOl3zosOavvadB6FnDeUgsObGa38lt7it3Tv3qv4hGGczm6gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=DUtf5T5N;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D018606A31F
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 12:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D018606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=DUtf5T5N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798461850; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=YJHkOda/zw5KhfMh5t1t98wqyHeO1RyiXbtwFTM87Tc=;
 b=DUtf5T5NX0BDgOSW7KB6iPQRcnVsxJQtibn1/hDCkEpDnjpf6B75/IsZvBupy49zE6qe1B
 O3COylnqI46synRZteUYwmWX+DDBb0z6GZbPvyEs0jIXKsiu96rwMY3mNew4J17+5G6ssw
 65I8sXVoFXKpIquC7wYhw9LkmVcEBImvlQsv80+VE2zdtFKCKrmWNhnu5Zqag84gWKn4H+
 40ulO8zyqPRTnunV5UOqdtkhA8Tzmcmmn0moJ7ouvJRQ4fWBz/w3wxrHvYLgVpSN3Yn7tf
 oBqI7en/FPhNCMZYQE2ELpgRXHHWvVf3EW1qJbDN/thU1FEb8Le7Y8jzi040SA==
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Type: text/plain; charset=UTF-8
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
To: "Bjorn Helgaas" <bhelgaas@google.com>, "Lukas Wunner" <lukas@wunner.de>
Message-Id: <20261228124405.16736-1-zhujia.zj@bytedance.com>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Subject: [PATCH v2 0/2] PCI: pciehp: Fix reset_lock deadlock and slot reset races
Date: Mon, 28 Dec 2026 20:44:03 +0800
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b325999+c853f2+vger.kernel.org+zhujia.zj@bytedance.com>
Cc: =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Kuppuswamy Sathyanarayanan" <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	"Alex Williamson" <alex.williamson@redhat.com>, 
	"Priyank Rathod" <rathodpriyank@google.com>, <linux-pci@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>

This series fixes the circular locking dependency and multi-slot VFIO
unplug deadlock between ctrl->reset_lock and pci_rescan_remove_lock in
pciehp, along with the empty-bus link-wait and spurious DLLSC/PDC races
when an SBR runs concurrently with slot bring-up or teardown.

Patch 1 ensures pciehp_reset_slot() waits for link recovery and updates
cur_bus_speed when an active slot's subordinate->devices list is empty,
and discards SBR-induced spurious DLLSC/PDC events directly during
POWEROFF_STATE.

Patch 2 drops ctrl->reset_lock before acquiring pci_rescan_remove_lock
in pciehp_configure_device() and pciehp_unconfigure_device() to enforce
pci_rescan_remove_lock -> ctrl->reset_lock ordering.

Changes in v2:
- Add Patch 1 to wait for link recovery and refresh cur_bus_speed in
  pciehp_reset_slot() on an empty subordinate bus, and discard
  SBR-induced spurious DLLSC/PDC events during POWEROFF_STATE
  (Sashiko AI review, Priyank Rathod).
- Keep ctrl->reset_lock held across the final PCI_COMMAND quiesce write
  through pci_unlock_rescan_remove() and remove_board() in Patch 2.
- Link to v1: https://lore.kernel.org/r/20261221130417.85432-1-zhujia.zj@bytedance.com

Jia Zhu (2):
  PCI: pciehp: Fix empty-bus link wait and teardown events on slot reset
  PCI: pciehp: Fix deadlock between reset_lock and
    pci_rescan_remove_lock

 drivers/pci/hotplug/pciehp_hpc.c | 45 ++++++++++++++++++++++++++++++--
 drivers/pci/hotplug/pciehp_pci.c | 14 ++++++++++
 2 files changed, 57 insertions(+), 2 deletions(-)

-- 
2.39.5 (Apple Git-154)
