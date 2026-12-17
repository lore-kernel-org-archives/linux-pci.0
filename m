Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495678;
	b=p5M63iVuHaa3m4v9Tl8VuVbQ0PObNWiAkv4siUoyt4ppUrZJ5Iq0AfacqxLACOWGYmNu
	 dYwlP9YM+qWIqVEdOIs2/UIDUeAuYvLLf6DT6Q25C1DRJR0xeiv4SHzJy0e98Z9a3jYOC
	 OMlj/XVXxPCpNCkoFQI79KeyNgLLigOGb84iU6gI8y9o1us50tjqNPg7QVO/07MydgwnU
	 HUlA5F7BR19FmkJ3hCYV9B6PcUpyiTMxB/N52fBonBiNNFm+T1TcI4InAwy7KBas5xEVr
	 WYFLbaynDCpxBNi+cp/66PlHthNOS921JOIIk5jup2wp4v+AVV1s6R3kl6P34q7OyFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495678;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=A5TIiYFaKMlD2C/DOAIAZQbePlh+ZOCXiqCNog4hrVM=;
	b=NDgnUILvgFAILymxl4K9CqeRqFhacOWg+qWjlbXiv1IxPP3ZW+/ZHrvrmZcpDiU04sAw
	 5GbjVKWx3fc1O+wMM/amvZlbMYyWovj6dziM+fgosObZZrTBLaXObULhXFuKXI5jlkOjU
	 7mZh5Eg1q8JNO5J5OykZjQEVQug4d/jZsyGBnSuIK5FHb3FY3AJ8vCGY++3f8c0tNZOrv
	 pXmqy1x5VedyHFpPclHuQbUB03AOopWxw9nXy29dgh7W/i5rlD1VeSZytrvI/Fozi+l+y
	 AzWrfjOAjLjd46+4inZJSu9uGBlamYTZOFonOWAb5Lrv35ngJFvdv/ruovmyWsxjbIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=fkiaQvc6;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5D5606A31D;
	Thu, 17 Dec 2026 08:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC5D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=fkiaQvc6
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71471697c;
	Thu, 17 Dec 2026 16:21:13 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Runyu Xiao <runyu.xiao@seu.edu.cn>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	Ziwen Wang <ziwenwang@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2] PCI: shpchp: Fix poll timer teardown and cleanup ordering
Date: Thu, 17 Dec 2026 17:21:06 +0900
Message-Id: <20261217082106.2056676-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214055035.643728-1-runyu.xiao@seu.edu.cn>
References: <20261214055035.643728-1-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa2831751ef03a1kunm5a95565138643
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTRpKVkIfTkgaGB9DS0NLSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=fkiaQvc6UL90PvR3w4gA/xQscVmIWMWKDZbcPAGtAoLKO2tK0su50yqAHp7dNW++iPUUGZ+n30JxfW+ZOnskOXXsv9nsR/VGYHF1fIjxdCjQ2Q6dtallMnS0SNC+n504Kw3A9idrgD0eHcaSHv/MXdBuBwpl0OFJFnr+KFNGV3Y=; c=relaxed/relaxed; s=default; d=seu.edu.cn; v=1;
	bh=A5TIiYFaKMlD2C/DOAIAZQbePlh+ZOCXiqCNog4hrVM=;
	h=date:mime-version:subject:message-id:from;

When shpchp is loaded with shpchp_poll_mode=1, int_poll_timeout()
calls shpc_isr(0, ctrl) and unconditionally rearms ctrl->poll_timer via
start_int_poll_timer() -> add_timer(). However, shpchp_release_ctlr()
cancels the timer with asynchronous timer_delete(), which neither waits
for an in-flight callback on another CPU nor prevents rearming before
iounmap(ctrl->creg) and kfree(ctrl) in shpc_remove() and shpc_probe()
error paths.

In addition, shpchp_release_ctlr() calls cleanup_slots(ctrl) before
stopping the poll timer or quiescing slot event handling (and
shpc_probe() also calls cleanup_slots(ctrl) before shpchp_release_ctlr()
on the sysfs creation error path). A concurrent poll callback or
interrupt can therefore traverse ctrl->slot_list and access freed slots
or destroyed workqueues. At the same time, freeing the IRQ before
cleanup_slots(ctrl) in default interrupt mode would break
CMD_INTR_PENDING wakeups for shpc_wait_cmd() while destroy_workqueue()
and pci_hp_deregister() drain in-flight SHPC commands.

Finally, shpchp_poll_mode is a 0644 writable module parameter; changing
it between shpc_init() and shpchp_release_ctlr() causes teardown to skip
poll_timer deletion or run it on an uninitialized timer while leaking or
falsely freeing the IRQ.

Snapshot ctrl->poll_mode in shpc_init(), mark ctrl->releasing before
cleanup_slots(ctrl) with timer_shutdown_sync() in poll mode or
synchronize_irq() in interrupt mode, and skip slot event dispatch in
shpc_isr() while ctrl->releasing is set so CMD_INTR_PENDING wakeups and
RW1C slot status clears still function until cleanup_slots() completes,
then mask global/command interrupts and free the IRQ. Also drop the
premature err_cleanup_slots step in shpc_probe().

An LLM assisted with this patch.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org # v6.2+
Link: https://lore.kernel.org/r/c7d31a4.1b587.1a18b257651.Coremail.xuhx@hust.edu.cn
Assisted-by: LLM
Co-developed-by: Ziwen Wang <ziwenwang@seu.edu.cn>
Signed-off-by: Ziwen Wang <ziwenwang@seu.edu.cn>
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>

---
Changes in v2:
- Keep CMD_INTR_PENDING wakeups and IRQ registration active during
  cleanup_slots() in interrupt mode so in-flight workqueue items and sysfs
  callers issuing shpc_write_cmd() do not stall for the 1000 ms timeout.
- Add ctrl->releasing and synchronize_irq() before cleanup_slots() to stop
  slot event dispatch while still clearing RW1C slot status bits.

drivers/pci/hotplug/shpchp.h      |  2 ++
 drivers/pci/hotplug/shpchp_core.c |  4 +---
 drivers/pci/hotplug/shpchp_hpc.c  | 40 ++++++++++++++++++-------------
 3 files changed, 27 insertions(+), 19 deletions(-)

diff --git a/drivers/pci/hotplug/shpchp.h b/drivers/pci/hotplug/shpchp.h
index a425530e0..9813231d4 100644
--- a/drivers/pci/hotplug/shpchp.h
+++ b/drivers/pci/hotplug/shpchp.h
@@ -86,6 +86,8 @@ struct controller {
 	unsigned long mmio_size;
 	void __iomem *creg;
 	struct timer_list poll_timer;
+	bool poll_mode;
+	bool releasing;
 };
 
 /* Define AMD SHPC ID  */
diff --git a/drivers/pci/hotplug/shpchp_core.c b/drivers/pci/hotplug/shpchp_core.c
index 8d6f8eea5..35827be09 100644
--- a/drivers/pci/hotplug/shpchp_core.c
+++ b/drivers/pci/hotplug/shpchp_core.c
@@ -282,13 +282,11 @@ static int shpc_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 
 	rc = shpchp_create_ctrl_files(ctrl);
 	if (rc)
-		goto err_cleanup_slots;
+		goto err_out_release_ctlr;
 
 	pdev->shpc_managed = 1;
 	return 0;
 
-err_cleanup_slots:
-	cleanup_slots(ctrl);
 err_out_release_ctlr:
 	shpchp_release_ctlr(ctrl);
 err_out_free_ctrl:
diff --git a/drivers/pci/hotplug/shpchp_hpc.c b/drivers/pci/hotplug/shpchp_hpc.c
index 183bf4351..62c97da9c 100644
--- a/drivers/pci/hotplug/shpchp_hpc.c
+++ b/drivers/pci/hotplug/shpchp_hpc.c
@@ -268,7 +268,7 @@ static inline int shpc_wait_cmd(struct controller *ctrl)
 	unsigned long timeout = msecs_to_jiffies(1000);
 	int rc;
 
-	if (shpchp_poll_mode)
+	if (ctrl->poll_mode)
 		rc = shpc_poll_ctrl_busy(ctrl);
 	else
 		rc = wait_event_interruptible_timeout(ctrl->queue,
@@ -552,6 +552,12 @@ void shpchp_release_ctlr(struct controller *ctrl)
 		shpc_writel(ctrl, SLOT_REG(i), slot_reg);
 	}
 
+	WRITE_ONCE(ctrl->releasing, true);
+	if (ctrl->poll_mode)
+		timer_shutdown_sync(&ctrl->poll_timer);
+	else
+		synchronize_irq(ctrl->pci_dev->irq);
+
 	cleanup_slots(ctrl);
 
 	/*
@@ -563,9 +569,7 @@ void shpchp_release_ctlr(struct controller *ctrl)
 	serr_int &= ~SERR_INTR_RSVDZ_MASK;
 	shpc_writel(ctrl, SERR_INTR_ENABLE, serr_int);
 
-	if (shpchp_poll_mode)
-		timer_delete(&ctrl->poll_timer);
-	else {
+	if (!ctrl->poll_mode) {
 		free_irq(ctrl->pci_dev->irq, ctrl);
 		pci_disable_msi(ctrl->pci_dev);
 	}
@@ -759,7 +763,7 @@ static irqreturn_t shpc_isr(int irq, void *dev_id)
 
 	ctrl_dbg(ctrl, "%s: intr_loc = %x\n", __func__, intr_loc);
 
-	if (!shpchp_poll_mode) {
+	if (!ctrl->poll_mode) {
 		/*
 		 * Mask Global Interrupt Mask - see implementation
 		 * note on p. 139 of SHPC spec rev 1.0
@@ -798,24 +802,26 @@ static irqreturn_t shpc_isr(int irq, void *dev_id)
 		ctrl_dbg(ctrl, "Slot %x with intr, slot register = %x\n",
 			 hp_slot, slot_reg);
 
-		if (slot_reg & MRL_CHANGE_DETECTED)
-			shpchp_handle_switch_change(hp_slot, ctrl);
+		if (!READ_ONCE(ctrl->releasing)) {
+			if (slot_reg & MRL_CHANGE_DETECTED)
+				shpchp_handle_switch_change(hp_slot, ctrl);
 
-		if (slot_reg & BUTTON_PRESS_DETECTED)
-			shpchp_handle_attention_button(hp_slot, ctrl);
+			if (slot_reg & BUTTON_PRESS_DETECTED)
+				shpchp_handle_attention_button(hp_slot, ctrl);
 
-		if (slot_reg & PRSNT_CHANGE_DETECTED)
-			shpchp_handle_presence_change(hp_slot, ctrl);
+			if (slot_reg & PRSNT_CHANGE_DETECTED)
+				shpchp_handle_presence_change(hp_slot, ctrl);
 
-		if (slot_reg & (ISO_PFAULT_DETECTED | CON_PFAULT_DETECTED))
-			shpchp_handle_power_fault(hp_slot, ctrl);
+			if (slot_reg & (ISO_PFAULT_DETECTED | CON_PFAULT_DETECTED))
+				shpchp_handle_power_fault(hp_slot, ctrl);
+		}
 
 		/* Clear all slot events */
 		slot_reg &= ~SLOT_REG_RSVDZ_MASK;
 		shpc_writel(ctrl, SLOT_REG(hp_slot), slot_reg);
 	}
  out:
-	if (!shpchp_poll_mode) {
+	if (!ctrl->poll_mode) {
 		/* Unmask Global Interrupt Mask */
 		serr_int = shpc_readl(ctrl, SERR_INTR_ENABLE);
 		serr_int &= ~(GLOBAL_INTR_MASK | SERR_INTR_RSVDZ_MASK);
@@ -987,7 +993,9 @@ int shpc_init(struct controller *ctrl, struct pci_dev *pdev)
 		shpc_writel(ctrl, SLOT_REG(hp_slot), slot_reg);
 	}
 
-	if (shpchp_poll_mode) {
+	ctrl->poll_mode = READ_ONCE(shpchp_poll_mode);
+
+	if (ctrl->poll_mode) {
 		/* Install interrupt polling timer. Start with 10 sec delay */
 		timer_setup(&ctrl->poll_timer, int_poll_timeout, 0);
 		start_int_poll_timer(ctrl, 10);
@@ -1028,7 +1036,7 @@ int shpc_init(struct controller *ctrl, struct pci_dev *pdev)
 			      CON_PFAULT_INTR_MASK | SLOT_REG_RSVDZ_MASK);
 		shpc_writel(ctrl, SLOT_REG(hp_slot), slot_reg);
 	}
-	if (!shpchp_poll_mode) {
+	if (!ctrl->poll_mode) {
 		/* Unmask all general input interrupts and SERR */
 		tempdword = shpc_readl(ctrl, SERR_INTR_ENABLE);
 		tempdword &= ~(GLOBAL_INTR_MASK | COMMAND_INTR_MASK |
