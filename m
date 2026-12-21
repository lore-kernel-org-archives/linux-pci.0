Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868463;
	b=aMX6UJDDLVlK3uHDXl1r38Y1k/Abmbk8zTVh095tepsDl2+BUx/QXF69tlbsaaei4sKb
	 9YFMqDiyYFQAq/P1+Ec2f58lK/a2kGCBPQxzG5L0Ba143dRZZ/ThGx2df0HzvcP+OXCht
	 LiGKwHmLmCTUgCn7SrALEyW45PtK+3ZzotXk6mEYZD9qirr/EYdn5byCEdR3RqJJ21iAM
	 0uNNeyz7JpJDY3YfzKWM5D3oYoEom1aIAf7/fJlDUZVfoEJaaKzZmLDRI9QlzygmLy7xu
	 vyXNnxRW+akG2E/pDrlKcNVSZA4Wt179RUxra3Rs3dE1tj8ANsDaCPUrFmese7FbkAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868463;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Originating-IP:X-ClientProxiedBy:Content-Type:
	 Content-Transfer-Encoding;
	bh=uJtFw9imPO/2Omf9a9lTngHZYjOq+edOPR8F0llsEvY=;
	b=lNuweGIpyjeSbdtmD7SqonT6G46xunHvV8Ak9gLRjf4qoosM+ibLEpJnz9/zcx3+0YAx
	 T4+7B7qicaxMMVHQqGZnSnZBLcwf7Esqpu52Ygmkl8mPHq/TERGXNLfMkQSY4nD33GlYC
	 sGewmToCtsZ5kEL2Yk2srEZjaiSU2wEzLG5rYeaP8sRuyMNZCPHzW+whvIPHKPsw5qT4i
	 zKKn+z60oYmfxiaCd6ZQ7zghMmDr8pHIxrjMsXiV0mGR2KJiQVMJtR+70apDAWGWLJ4bY
	 ybFKrS9ncrrjKZ7RkuOCs6LRXz0PGBI+fyS21oXRdBk1VU2U8Jc/NC4f2SrjmOKDupg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=WLrFzrM8;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBC3606A31A;
	Mon, 21 Dec 2026 15:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBBC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=WLrFzrM8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797868462; x=1829404462;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=uJtFw9imPO/2Omf9a9lTngHZYjOq+edOPR8F0llsEvY=;
  b=WLrFzrM88eo/JkPyzUlty+dvCr9yLa5rdtAU/QelK1eGsTyYlQBf8X1/
   DX+dD7qShJ1vTmjqBTzieTDa2p4E+WPBRJgS7rVQZIw5umGUqxycwYdRQ
   n7yKLXGqKV7sGDIWkR0e4Ley3i3qKul3PaThLJvF0HHDq/5+p6HFKDRf+
   pOi9S+oGuCwdOndEy3ahhVb3BhBh+ngXdwmb9F+3uFX9O9mEGcTcnGY8U
   4NVcShPAiWRb9YVW0C5Q9H0oGm9tyJX5HON+3uMhq9rZGySTrTfE0zOCy
   +tbKJsD4WJTb6+rp2tYR92yi/r45rtRPjMRtjU9INqrWtl7ldkViysL5A
   g==;
X-CSE-ConnectionGUID: OMyvrU5HRySXm66f94a7zg==
X-CSE-MsgGUID: Gd4utJBOTAyPez+T3/qL1Q==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37435352"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 15:54:18 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:10453]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id d305b3a4-d5ed-4d13-ae67-86bb58e7b46e; Mon, 21 Dec 2026 15:54:18 +0000 (UTC)
X-Farcaster-Flow-ID: d305b3a4-d5ed-4d13-ae67-86bb58e7b46e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:54:17 +0000
Received: from dev-dsk-sieberf-metal-1a-7543e84d.eu-west-1.amazon.com
 (172.19.116.227) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Mon, 21 Dec 2026
 15:54:15 +0000
From: Fernand Sieber <sieberf@amazon.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: Lukas Wunner <lukas@wunner.de>, =?UTF-8?q?Ilpo=20J=C3=A4rvinen?=
	<ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>,
	Priyank Rathod <rathodpriyank@google.com>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <nh-open-source@amazon.com>, "Hendrik
 Borghorst" <hborghor@amazon.de>, Fernand Sieber <sieberf@amazon.com>
Subject: [PATCH v3 2/3] PCI: pciehp: Return -ENODEV if Power Controller Control can't be read
Date: Mon, 21 Dec 2026 17:53:31 +0200
Message-ID: <20261221155332.92609-3-sieberf@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221155332.92609-1-sieberf@amazon.com>
References: <20261221155332.92609-1-sieberf@amazon.com>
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
whose Power Controller Control bits decode as power off, and a read that
fails with PCIBIOS_DEVICE_NOT_FOUND leaves the value at zero, which
decodes as power on.  Callers then act on an invented power state:
__pciehp_enable_slot() tries to bring up a slot below a port that is
gone, __pciehp_disable_slot() reports "Already disabled" for it, and the
sysfs power attribute reports a value that was never read from hardware.

Check the return value and the response as pciehp_card_present() and
pciehp_check_link_active() already do, and return -ENODEV.  Bail out of
__pciehp_enable_slot() and __pciehp_disable_slot() rather than act on
the result, and propagate the error to the sysfs attribute the way
get_adapter_status() already does.

Suggested-by: Priyank Rathod <rathodpriyank@google.com>
Link: https://lore.kernel.org/all/20261218170035.1261019-1-rathodpriyank@google.com/
Signed-off-by: Fernand Sieber <sieberf@amazon.com>
---
 drivers/pci/hotplug/pciehp.h      |  2 +-
 drivers/pci/hotplug/pciehp_core.c |  5 +++--
 drivers/pci/hotplug/pciehp_ctrl.c | 10 ++++++++--
 drivers/pci/hotplug/pciehp_hpc.c  | 23 +++++++++++++++++++----
 4 files changed, 31 insertions(+), 9 deletions(-)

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
index 7805f697a02ce..780dd864e557b 100644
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
diff --git a/drivers/pci/hotplug/pciehp_hpc.c b/drivers/pci/hotplug/pciehp_hpc.c
index 3bb4d882f5164..3a63c44c565fe 100644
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
+ * Returns: %0 on success.  If the hotplug controller itself is not available
+ *	    anymore returns %-ENODEV and leaves @status untouched.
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
+	if (ret == PCIBIOS_DEVICE_NOT_FOUND || PCI_POSSIBLE_ERROR(slot_ctrl))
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

