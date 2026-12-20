Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775885;
	b=KGxmUaQ3Jq/4DlEC2lVR/BdSAefoad5JM1wgH0fbMnSD6B2XNEqU0DPQfIIX/K0Cv0WB
	 rKyuq/0a7EN+GHUcz+0sXCntMDz5ToR+NTBP7mX4/7yO+1FkqpZo/WchylTxla/u6XYq4
	 3Rvk8kP2AmvOYqmRAcKmTZ0qcEZUfEmRnDQ0krQzTDx760rr9+gqmZYmQAm9wwOoRK7RV
	 cfmCT/lyxBsKzp/BRyojYCEyNCrNwqhmtVqmcZdY0XEgF2hdEZyiQSuAXUXCk1qEtLF2I
	 Pgjxet+77orv9qGLwnqb1ZOTzEctrHUo84zC9N2BIQIGFRw/+l3u8OmGnDh9a0hLK8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775885;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=GF76AAv42xu4uh7pPP7qbjjcjjCRL9FUYBKMcKyeaAo=;
	b=5Nv5EYownlvlrU7C/AdHynah87z2nluQA4uzk0AumpO0PYSQztoxlpSQx0ukMv8Xs55N
	 nZDqdTyKAPOT5rVMvYgtsbdRSyAVBkpbhmcdJ3lvUzrjKAnMUPDqp5aryECwC10TQGwj6
	 /9LkDgaA1jjfJ4u/4RZVWkNuGq31Zj6+GUwVtYhQz6DVssjPlX2n2eyUOTWhI96GYEqs+
	 C6iUinLEDqX9RDVaIkQnInmICUT5ioHz3eKCXHP+V68qovP8qkqlx6G/1IZobohf3NysD
	 cjXMKfHh1LCTW1y5jRwUqWe+zw8gFlV/kA8mZYCMpptHPQrYf0x6JlQmXbZbUn1LeRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=Tv19cRb9;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D50606A31A;
	Sun, 20 Dec 2026 14:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=Tv19cRb9
Received: from PC-202605011814.localdomain (unknown [58.241.16.34])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7192946e0;
	Sun, 20 Dec 2026 22:11:16 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Priyank Rathod <rathodpriyank@google.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	Ziwen Wang <ziwenwang@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH v3] PCI: shpchp: Fix poll timer teardown and cleanup ordering
Date: Sun, 20 Dec 2026 23:11:15 +0900
Message-Id: <20261220141115.4186657-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa293cae0b103a1kunm35f1c9a1b6167
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZThlMVh0fSB4fSkxNT0NMGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJT0pVSk1VSE9ZV1kWGg8SFR0UWUFZT0tIVUpLSEpPSE
	xVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=Tv19cRb9aCoaW3ooqYmd2sAiVit2DokvfUh4vVPNF13gsqCXsiMxcldlkUMPphYSlD4mfFuAXq0rYPzx/1G7/HeNk1XqOFIHMMlM78V4gB+cmVI3MbQ3EOPAeO4yH3JUI1QsGoSoZHTlaQVIfXevD3oUXvLJJtSMQ6V9qCVAZr4=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=GF76AAv42xu4uh7pPP7qbjjcjjCRL9FUYBKMcKyeaAo=;
	h=date:mime-version:subject:message-id:from;

When shpchp is loaded with shpchp_poll_mode=1, int_poll_timeout()
calls shpc_isr(0, ctrl) and unconditionally rearms ctrl->poll_timer via
start_int_poll_timer() -> add_timer(). However, shpchp_release_ctlr()
cancels the timer with asynchronous timer_delete(), which neither waits
for an in-flight callback on another CPU nor prevents rearming before
iounmap(ctrl->creg) and kfree(ctrl) in shpc_remove() and shpc_probe()
error paths.

In addition, teardown has several ordering races:
- shpchp_release_ctlr() calls cleanup_slots(ctrl) before stopping the
  poll timer or quiescing slot event dispatch (and shpc_probe() also
  calls cleanup_slots(ctrl) before shpchp_release_ctlr() on the sysfs
  creation error path), allowing shpc_isr() to traverse ctrl->slot_list
  and access freed slots or destroyed workqueues. Meanwhile, freeing the
  IRQ before cleanup_slots(ctrl) in default interrupt mode would break
  CMD_INTR_PENDING wakeups for shpc_wait_cmd() while draining in-flight
  SHPC commands.
- cleanup_slots() deletes each slot from ctrl->slot_list before
  deregistering sysfs and draining slot->wq, so a draining remove_board()
  calling shpchp_find_slot() can hit NULL or traverse a removed node. It
  also uses non-sync cancel_delayed_work() before draining slot->wq,
  allowing an already-queued INT_BUTTON_PRESS item to re-arm the 5 s
  slot->work timer right before slot->wq and slot are freed.
- Masking SLOT_REG(i) or SERR_INTR_ENABLE while shpc_isr() can still run
  races with shpc_isr()'s read-modify-write updates to those registers.
- shpchp_poll_mode is a 0644 writable module parameter; changing it
  between shpc_init() and shpchp_release_ctlr() causes teardown to skip
  poll_timer deletion or run it on an uninitialized timer while leaking
  or falsely freeing the IRQ.

Snapshot ctrl->poll_mode in shpc_init(). In shpchp_release_ctlr(), set
ctrl->releasing and call timer_shutdown_sync() (in poll mode) or
synchronize_irq() (in interrupt mode) before cleanup_slots(ctrl),
skipping slot event dispatch in shpc_isr() while ctrl->releasing is set
so CMD_INTR_PENDING wakeups and RW1C slot status clears continue working
during drain. In cleanup_slots(), run a first pass over ctrl->slot_list
to deregister sysfs, flush slot->wq (draining any queued
INT_BUTTON_PRESS items), synchronously cancel slot->work with
cancel_delayed_work_sync(), and destroy slot->wq before unlinking and
freeing slots in a second pass. After cleanup_slots() finishes, free the
IRQ so shpc_isr() can no longer run, mask all slot and controller
interrupts/SERRs, and then disable MSI. Also drop the premature
err_cleanup_slots step in shpc_probe().

An LLM assisted with this patch.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org # v6.2+
Link: https://lore.kernel.org/r/c7d31a4.1b587.1a18b257651.Coremail.xuhx@hust.edu.cn
Co-developed-by: Ziwen Wang <ziwenwang@seu.edu.cn>
Signed-off-by: Ziwen Wang <ziwenwang@seu.edu.cn>
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
Changes in v3 (addressing review feedback from Priyank Rathod):
- Reorder cleanup_slots() into two passes: deregister sysfs,
  flush_workqueue(slot->wq), cancel_delayed_work_sync(&slot->work), and
  destroy_workqueue(slot->wq) while ctrl->slot_list stays intact (so
  draining remove_board() calls to shpchp_find_slot() cannot hit NULL or
  a removed list node and queued INT_BUTTON_PRESS items cannot re-arm
  slot->work after cancel), then unlink and free all slots.
- Move SLOT_REG(i) and SERR_INTR_ENABLE masking after
  timer_shutdown_sync()/free_irq() (and before pci_disable_msi()) so
  register read-modify-write updates cannot race with shpc_isr().
- Drop non-standard Assisted-by trailer (kept disclosure in prose).
- Link to v2: https://lore.kernel.org/all/20261217082106.2056676-1-runyu.xiao@seu.edu.cn/

Changes in v2:
- Keep CMD_INTR_PENDING wakeups and IRQ registration active during
  cleanup_slots() in interrupt mode so in-flight workqueue items and
  sysfs callers issuing shpc_write_cmd() do not stall for the 1000 ms
  timeout.
- Add ctrl->releasing and synchronize_irq() before cleanup_slots() to
  stop slot event dispatch while still clearing RW1C slot status bits.
- Link to v1: https://lore.kernel.org/all/20261214055035.643728-1-runyu.xiao@seu.edu.cn/

 drivers/pci/hotplug/shpchp.h      |  2 ++
 drivers/pci/hotplug/shpchp_core.c | 14 ++++----
 drivers/pci/hotplug/shpchp_hpc.c  | 55 +++++++++++++++++--------------
 3 files changed, 41 insertions(+), 30 deletions(-)

diff --git a/drivers/pci/hotplug/shpchp.h b/drivers/pci/hotplug/shpchp.h
index a425530e09393..9813231d45c4a 100644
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
index 8d6f8eea599d5..57697807a0c15 100644
--- a/drivers/pci/hotplug/shpchp_core.c
+++ b/drivers/pci/hotplug/shpchp_core.c
@@ -127,11 +127,15 @@ void cleanup_slots(struct controller *ctrl)
 {
 	struct slot *slot, *next;
 
+	list_for_each_entry(slot, &ctrl->slot_list, slot_list) {
+		pci_hp_deregister(&slot->hotplug_slot);
+		flush_workqueue(slot->wq);
+		cancel_delayed_work_sync(&slot->work);
+		destroy_workqueue(slot->wq);
+	}
+
 	list_for_each_entry_safe(slot, next, &ctrl->slot_list, slot_list) {
 		list_del(&slot->slot_list);
-		cancel_delayed_work(&slot->work);
-		destroy_workqueue(slot->wq);
-		pci_hp_deregister(&slot->hotplug_slot);
 		kfree(slot);
 	}
 }
@@ -282,13 +286,11 @@ static int shpc_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 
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
index 183bf43510a10..b4d1bf6e2187c 100644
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
@@ -539,8 +539,20 @@ void shpchp_release_ctlr(struct controller *ctrl)
 	int i;
 	u32 slot_reg, serr_int;
 
+	WRITE_ONCE(ctrl->releasing, true);
+	if (ctrl->poll_mode)
+		timer_shutdown_sync(&ctrl->poll_timer);
+	else
+		synchronize_irq(ctrl->pci_dev->irq);
+
+	cleanup_slots(ctrl);
+
+	if (!ctrl->poll_mode)
+		free_irq(ctrl->pci_dev->irq, ctrl);
+
 	/*
-	 * Mask event interrupts and SERRs of all slots
+	 * Mask event interrupts and SERRs of all slots and controller after
+	 * shpc_isr() can no longer run and race on register read-modify-write.
 	 */
 	for (i = 0; i < ctrl->num_slots; i++) {
 		slot_reg = shpc_readl(ctrl, SLOT_REG(i));
@@ -552,23 +564,14 @@ void shpchp_release_ctlr(struct controller *ctrl)
 		shpc_writel(ctrl, SLOT_REG(i), slot_reg);
 	}
 
-	cleanup_slots(ctrl);
-
-	/*
-	 * Mask SERR and System Interrupt generation
-	 */
 	serr_int = shpc_readl(ctrl, SERR_INTR_ENABLE);
 	serr_int |= (GLOBAL_INTR_MASK  | GLOBAL_SERR_MASK |
 		     COMMAND_INTR_MASK | ARBITER_SERR_MASK);
 	serr_int &= ~SERR_INTR_RSVDZ_MASK;
 	shpc_writel(ctrl, SERR_INTR_ENABLE, serr_int);
 
-	if (shpchp_poll_mode)
-		timer_delete(&ctrl->poll_timer);
-	else {
-		free_irq(ctrl->pci_dev->irq, ctrl);
+	if (!ctrl->poll_mode)
 		pci_disable_msi(ctrl->pci_dev);
-	}
 
 	iounmap(ctrl->creg);
 	release_mem_region(ctrl->mmio_base, ctrl->mmio_size);
@@ -759,7 +762,7 @@ static irqreturn_t shpc_isr(int irq, void *dev_id)
 
 	ctrl_dbg(ctrl, "%s: intr_loc = %x\n", __func__, intr_loc);
 
-	if (!shpchp_poll_mode) {
+	if (!ctrl->poll_mode) {
 		/*
 		 * Mask Global Interrupt Mask - see implementation
 		 * note on p. 139 of SHPC spec rev 1.0
@@ -798,24 +801,26 @@ static irqreturn_t shpc_isr(int irq, void *dev_id)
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
@@ -987,7 +992,9 @@ int shpc_init(struct controller *ctrl, struct pci_dev *pdev)
 		shpc_writel(ctrl, SLOT_REG(hp_slot), slot_reg);
 	}
 
-	if (shpchp_poll_mode) {
+	ctrl->poll_mode = READ_ONCE(shpchp_poll_mode);
+
+	if (ctrl->poll_mode) {
 		/* Install interrupt polling timer. Start with 10 sec delay */
 		timer_setup(&ctrl->poll_timer, int_poll_timeout, 0);
 		start_int_poll_timer(ctrl, 10);
@@ -1028,7 +1035,7 @@ int shpc_init(struct controller *ctrl, struct pci_dev *pdev)
 			      CON_PFAULT_INTR_MASK | SLOT_REG_RSVDZ_MASK);
 		shpc_writel(ctrl, SLOT_REG(hp_slot), slot_reg);
 	}
-	if (!shpchp_poll_mode) {
+	if (!ctrl->poll_mode) {
 		/* Unmask all general input interrupts and SERR */
 		tempdword = shpc_readl(ctrl, SERR_INTR_ENABLE);
 		tempdword &= ~(GLOBAL_INTR_MASK | COMMAND_INTR_MASK |
-- 
2.34.1

