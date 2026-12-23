Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038264;
	b=VfEUnST+PWhQfGB0skQDjcymjLop5x/AQxhfxwDOLBi/gD+eVtRHRWIQKssBA8mtEmL4
	 Cr0oNzbcZ/478girF8Kx7xlu2tvr/9aEiDWGMMUo/8Vl12/qcGqM7qSvldKhsXjq3eAcG
	 FCevlRutEx7SNVYez7xfK+nPzqda8sYDEnXxCueQi1/1VCvD1wsL7DCgq8+/QRmqKk+1Z
	 COeEnUDjADcfgpsJjPphBI2Zomaz03yvW6F5ZqTfm8qgxvw0Uas434iS+nYnv5Yh16qAz
	 hunhMkV9cFxTIJ1oqv3K5+NVVEcoxOPnwmOkkYrpLN3qxsNqnVGsDFbrYue+X/mmLbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038264;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Originating-IP:X-ClientProxiedBy:Content-Type:
	 Content-Transfer-Encoding;
	bh=tLXd15um8UwXP2HmI+IwuMfzI1+B0yv6SrLc6IiRApU=;
	b=nA6RjU+5mABQXs3FR8UYyGYYr3qhfegkluRPHEYEY6Prq6H+ugGd0QW/HthgvPzrU3RU
	 nIy9Q+i2DcAkNDWipBuCXzeGWlHKq0vgvT9zs9QCrKdZtpqj3bYFYYIsdDk0zQf+o8j9I
	 XYCu8eam0rlSfzsT+pGe+TxrMFpjSXIasrf3hIT6Xx3gRXleu7fbjZSBMGllOvGhY+g6K
	 67Kd4gxmGHmW8cRWRxiHGPLMoly/Gq7yV8w1D3N7ZMl6EHvbjB9e7vp3+ens27hw5Kpea
	 zI8PyCrJy0qwHhgYBTfDmBUdqzE/hcElbjyRvWajwYkRdgN95M7awthnlVBLxeFyv+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=WEmC2uaw;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130B9606A31A;
	Wed, 23 Dec 2026 15:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 130B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=WEmC2uaw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798038264; x=1829574264;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=tLXd15um8UwXP2HmI+IwuMfzI1+B0yv6SrLc6IiRApU=;
  b=WEmC2uawQX1fKOQeUPhEk+alUezPY9XUu04jUjeX1K0l687bRUHsGxrX
   vU75rP0a0lIYnMJaPDdfNXUcl2JqVTtJRqENxtbbfNchLWP57KajFnw9y
   Lq278UfdIORTfzL54vDC2ID9iBGxtYSyiKCTz19I2FMWJ40IyvNCmcrCf
   AQLhSqxOd3UEFoh+sYManpfY6nsnOS0oEtMzGnFr9ddygbGTUjwDlPedA
   NGc8xaR44RUuqdKx+VkAqag1QMb2s+iiyOixk3SAs7HIvz0Z7jwY7MloM
   gfxsiozGptGQ8muabnWj17zSHIkz03uXwVmi9e12+E0vZhyi8HnsziFtT
   Q==;
X-CSE-ConnectionGUID: /0oDQiIHQNOv2vAUi3I0xA==
X-CSE-MsgGUID: xMcKKPB5TNuwcta+c0aC+A==
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208";a="37783508"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 15:04:22 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:16633]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id bb26ca18-49b7-4780-a503-a5ce6a29de8e; Wed, 23 Dec 2026 15:04:21 +0000 (UTC)
X-Farcaster-Flow-ID: bb26ca18-49b7-4780-a503-a5ce6a29de8e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 23 Dec 2026 15:04:21 +0000
Received: from dev-dsk-sieberf-metal-1a-7543e84d.eu-west-1.amazon.com
 (172.19.116.227) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Wed, 23 Dec 2026
 15:04:19 +0000
From: Fernand Sieber <sieberf@amazon.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: Lukas Wunner <lukas@wunner.de>, =?UTF-8?q?Ilpo=20J=C3=A4rvinen?=
	<ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>,
	Priyank Rathod <rathodpriyank@google.com>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <nh-open-source@amazon.com>, "Hendrik
 Borghorst" <hborghor@amazon.de>, Fernand Sieber <sieberf@amazon.com>
Subject: [PATCH v4 2/3] PCI: pciehp: Return -ENODEV if Power Controller Control can't be read
Date: Wed, 23 Dec 2026 17:03:36 +0200
Message-ID: <20261223150337.65562-3-sieberf@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223150337.65562-1-sieberf@amazon.com>
References: <20261223150337.65562-1-sieberf@amazon.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

pciehp_get_power_status() does not check whether the config read of Slot
Control succeeded.  A port that has become inaccessible reads all ones,
whose Power Controller Control bits decode as power off, and a failed
read leaves the value at zero, which decodes as power on.  Callers then
act on an invented power state: __pciehp_enable_slot() tries to bring up
a slot below a port that is gone, __pciehp_disable_slot() reports
"Already disabled" for it, and the sysfs power attribute reports a value
that was never read from hardware.

Return -ENODEV if the read fails or the response is all ones.  Unlike
pciehp_card_present(), treat any read error as a failure, not only
PCIBIOS_DEVICE_NOT_FOUND, because a zeroed value here reads as power on
rather than as an empty slot.  Bail out of __pciehp_enable_slot() and
__pciehp_disable_slot() rather than act on the result, and propagate the
error to the sysfs attribute the way get_adapter_status() already does.
When the disable path bails out, the devices stay enumerated, so keep
the slot in ON_STATE, as pciehp_enable_slot() returns to OFF_STATE when
it fails.

Suggested-by: Priyank Rathod <rathodpriyank@google.com>
Link: https://lore.kernel.org/all/20261218170035.1261019-1-rathodpriyank@google.com/
Signed-off-by: Fernand Sieber <sieberf@amazon.com>
---
 drivers/pci/hotplug/pciehp.h      |  2 +-
 drivers/pci/hotplug/pciehp_core.c |  5 +++--
 drivers/pci/hotplug/pciehp_ctrl.c | 13 ++++++++++---
 drivers/pci/hotplug/pciehp_hpc.c  | 23 +++++++++++++++++++----
 4 files changed, 33 insertions(+), 10 deletions(-)

diff --git a/drivers/pci/hotplug/pciehp.h b/drivers/pci/hotplug/pciehp.h
index debc79b0adfb2..6548faecec0e9 100644
--- a/drivers/pci/hotplug/pciehp.h
+++ b/drivers/pci/hotplug/pciehp.h
@@ -176,7 +176,7 @@ void pcie_enable_interrupt(struct controller *ctrl);
 void pcie_disable_interrupt(struct controller *ctrl);
 int pciehp_power_on_slot(struct controller *ctrl);
 void pciehp_power_off_slot(struct controller *ctrl);
-void pciehp_get_power_status(struct controller *ctrl, u8 *status);
+int pciehp_get_power_status(struct controller *ctrl, u8 *status);
 
 #define INDICATOR_NOOP -1	/* Leave indicator unchanged */
 void pciehp_set_indicators(struct controller *ctrl, int pwr, int attn);
diff --git a/drivers/pci/hotplug/pciehp_core.c b/drivers/pci/hotplug/pciehp_core.c
index a25fbd9954247..5d09c7073d4f6 100644
--- a/drivers/pci/hotplug/pciehp_core.c
+++ b/drivers/pci/hotplug/pciehp_core.c
@@ -119,11 +119,12 @@ static int get_power_status(struct hotplug_slot *hotplug_slot, u8 *value)
 {
 	struct controller *ctrl = to_ctrl(hotplug_slot);
 	struct pci_dev *pdev = ctrl->pcie->port;
+	int ret;
 
 	pci_config_pm_runtime_get(pdev);
-	pciehp_get_power_status(ctrl, value);
+	ret = pciehp_get_power_status(ctrl, value);
 	pci_config_pm_runtime_put(pdev);
-	return 0;
+	return ret;
 }
 
 static int get_latch_status(struct hotplug_slot *hotplug_slot, u8 *value)
diff --git a/drivers/pci/hotplug/pciehp_ctrl.c b/drivers/pci/hotplug/pciehp_ctrl.c
index 7805f697a02ce..88e29e0bb0448 100644
--- a/drivers/pci/hotplug/pciehp_ctrl.c
+++ b/drivers/pci/hotplug/pciehp_ctrl.c
@@ -317,6 +317,7 @@ void pciehp_handle_presence_or_link_change(struct controller *ctrl, u32 events)
 static int __pciehp_enable_slot(struct controller *ctrl)
 {
 	u8 getstatus = 0;
+	int ret;
 
 	if (MRL_SENS(ctrl)) {
 		pciehp_get_latch_status(ctrl, &getstatus);
@@ -328,7 +329,9 @@ static int __pciehp_enable_slot(struct controller *ctrl)
 	}
 
 	if (POWER_CTRL(ctrl)) {
-		pciehp_get_power_status(ctrl, &getstatus);
+		ret = pciehp_get_power_status(ctrl, &getstatus);
+		if (ret)
+			return ret;
 		if (getstatus) {
 			ctrl_info(ctrl, "Slot(%s): Already enabled\n",
 				  slot_name(ctrl));
@@ -361,9 +364,12 @@ static int pciehp_enable_slot(struct controller *ctrl)
 static int __pciehp_disable_slot(struct controller *ctrl, bool safe_removal)
 {
 	u8 getstatus = 0;
+	int ret;
 
 	if (POWER_CTRL(ctrl)) {
-		pciehp_get_power_status(ctrl, &getstatus);
+		ret = pciehp_get_power_status(ctrl, &getstatus);
+		if (ret)
+			return ret;
 		if (!getstatus) {
 			ctrl_info(ctrl, "Slot(%s): Already disabled\n",
 				  slot_name(ctrl));
@@ -383,8 +389,9 @@ static int pciehp_disable_slot(struct controller *ctrl, bool safe_removal)
 	ret = __pciehp_disable_slot(ctrl, safe_removal);
 	pm_runtime_put(&ctrl->pcie->port->dev);
 
+	/* Devices stay enumerated if Slot Control couldn't be read */
 	mutex_lock(&ctrl->state_lock);
-	ctrl->state = OFF_STATE;
+	ctrl->state = ret == -ENODEV ? ON_STATE : OFF_STATE;
 	mutex_unlock(&ctrl->state_lock);
 
 	return ret;
diff --git a/drivers/pci/hotplug/pciehp_hpc.c b/drivers/pci/hotplug/pciehp_hpc.c
index 3bb4d882f5164..29ebffa83bb1e 100644
--- a/drivers/pci/hotplug/pciehp_hpc.c
+++ b/drivers/pci/hotplug/pciehp_hpc.c
@@ -392,14 +392,28 @@ int pciehp_get_attention_status(struct hotplug_slot *hotplug_slot, u8 *status)
 	return 0;
 }
 
-void pciehp_get_power_status(struct controller *ctrl, u8 *status)
+/**
+ * pciehp_get_power_status() - Is the slot powered on
+ * @ctrl: PCIe hotplug controller
+ * @status: Power Controller Control, decoded to %1 for on and %0 for off
+ *
+ * Note that the bit only reflects the last value written to it, not the
+ * actual state of the power controller.
+ *
+ * Returns: %0 on success, or %-ENODEV if Slot Control can't be read, in
+ *	    which case @status is left untouched.
+ */
+int pciehp_get_power_status(struct controller *ctrl, u8 *status)
 {
 	struct pci_dev *pdev = ctrl_dev(ctrl);
 	u16 slot_ctrl;
+	int ret;
 
-	pcie_capability_read_word(pdev, PCI_EXP_SLTCTL, &slot_ctrl);
+	ret = pcie_capability_read_word(pdev, PCI_EXP_SLTCTL, &slot_ctrl);
 	ctrl_dbg(ctrl, "%s: SLOTCTRL %x value read %x\n", __func__,
 		 pci_pcie_cap(ctrl->pcie->port) + PCI_EXP_SLTCTL, slot_ctrl);
+	if (ret || PCI_POSSIBLE_ERROR(slot_ctrl))
+		return -ENODEV;
 
 	switch (slot_ctrl & PCI_EXP_SLTCTL_PCC) {
 	case PCI_EXP_SLTCTL_PWR_ON:
@@ -412,6 +426,8 @@ void pciehp_get_power_status(struct controller *ctrl, u8 *status)
 		*status = 0xFF;
 		break;
 	}
+
+	return 0;
 }
 
 void pciehp_get_latch_status(struct controller *ctrl, u8 *status)
@@ -1091,8 +1107,7 @@ struct controller *pcie_init(struct pcie_device *dev)
 	 * triggering a notification with these commands, and discard any
 	 * presence or link change that turning power on may have latched.
 	 */
-	if (POWER_CTRL(ctrl)) {
-		pciehp_get_power_status(ctrl, &poweron);
+	if (POWER_CTRL(ctrl) && !pciehp_get_power_status(ctrl, &poweron)) {
 		occupied = pciehp_card_present_or_link_active(ctrl);
 		if (!occupied && poweron) {
 			pcie_disable_notification(ctrl);
-- 
2.47.3




Amazon Development Centre (South Africa) (Proprietary) Limited
29 Gogosoa Street, Observatory, Cape Town, Western Cape, 7925, South Africa
Registration Number: 2004 / 034463 / 07

