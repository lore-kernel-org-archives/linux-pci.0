Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778378;
	b=vVkQAVuZQmgLhDhXaNGOQhFWoGI0eifyu+wraLHl4idVQ17CALd7dz2DULxA3oXV8gTr
	 DzGYZauzBy0iugzNZuXkYh+UDWSuIn9C+9i3iGWQV6PbqGmFpB+XUM3kDrILFHdev4BPV
	 i3OoZHuLQqKWZQzftHiDQJjP8NGVtyaNunWJCOGCcX8V4ZSL8HbJ43EGBIZQQVXD8TKpi
	 +u5dEtjY3hDCr1nDOOJ1Sx0e9A2tX97LbSxJbqsOMv+2e5axMuYQIVxlJueOsEgm/iK4O
	 1mA3aa1LCBdg39mui64ztY70qmRK2PPxVHnSvEFw3O3bgruXmTi/sgpataFwTH9DhAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778378;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=gLf+EW/Ra7EvP8JaiFEXzhiH18qHTXTxokqY4mrKDLM=;
	b=K32Qfmvk45lmWxptqA5PxPfUIOkEFQ7v/1HP4qe18yCXmSG16Up0bInvaS1qS+TOLE8o
	 UdzVUKegX3wB26aHwIavRunsnShAUnqe5XhPnzT50uztSp5FwF05es8JQOS2TRrLMbOGO
	 0212hjgqGCnRkZKoJ7KueHdYD26NLh+kA4A3aRZu4F18JPf9ubFw2dB7uWHjOZXYB4chT
	 r2pVA8ShF/IsvL5uywMerAieVVhFiNJ+B5usq2GxvgUNUuAjXo+0Eztl2EHpsaOr7l5yz
	 DnGOJsrKmjfA+eh9jzDxPwWzUHgm7aG+gL2+bX3FtTdD7YSZYQZ2bBO60ncIZBb5yLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b="GrhxWiO/";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11284606A31A;
	Sun, 20 Dec 2026 14:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11284606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=GrhxWiO/
Received: from PC-202605011814.localdomain (unknown [58.241.16.34])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7192e1bb9;
	Sun, 20 Dec 2026 22:52:53 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Priyank Rathod <rathodpriyank@google.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	Ziwen Wang <ziwenwang@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH v4] PCI: shpchp: Fix poll timer teardown and cleanup ordering
Date: Sun, 20 Dec 2026 23:52:52 +0900
Message-Id: <20261220145252.12310-1-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa293f0fab403a1kunme5d2bbcbb7c83
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGE5LVkNOQhlIHUpDTx8eGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJT0pVSk1VSE9ZV1kWGg8SFR0UWUFZT0tIVUpLSEpPSE
	xVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=GrhxWiO/7OdeyboDuC5VLwGrJ3pRkXVhPRj+x1v3yNUV1CNS2VPGkqgyo/7+L6DyQJxxs80F9u/0M1mDJnT2fW8vT3Rzg+uLw+xkxAZgOyp1Iy+faA1P2Zqw/J2sKT77KVluhw7CptdKTN9X9rqxL/WZmscyeUaGWvPKhtLHgPQ=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=gLf+EW/Ra7EvP8JaiFEXzhiH18qHTXTxokqY4mrKDLM=;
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
- Masking SLOT_REG(i) and SERR_INTR_ENABLE in shpchp_release_ctlr()
  without synchronizing against shpc_isr() races with shpc_isr()'s
  read-modify-write updates to those registers.
- shpchp_poll_mode is a 0644 writable module parameter; changing it
  between shpc_init() and shpchp_release_ctlr() causes teardown to skip
  poll_timer deletion or run it on an uninitialized timer while leaking
  or falsely freeing the IRQ.

Snapshot ctrl->poll_mode and initialize ctrl->irq_lock in shpc_init().
In shpchp_release_ctlr(), serialize SLOT_REG(i) masking and setting
ctrl->releasing with shpc_isr() under ctrl->irq_lock, then call
timer_shutdown_sync() (in poll mode) or synchronize_irq() (in interrupt
mode) before cleanup_slots(ctrl) while keeping CMD_INTR_PENDING wakeups
active during drain. In cleanup_slots(), run a first pass over
ctrl->slot_list to unpublish sysfs with pci_hp_del() (keeping
slot->pci_slot valid for slot_name()), flush slot->wq, synchronously
cancel slot->work with cancel_delayed_work_sync(), and destroy slot->wq;
then run a second pass to call pci_hp_destroy(), unlink, and free all
slots. After cleanup_slots() completes, set ctrl->irq_disabled and mask
SERR_INTR_ENABLE under ctrl->irq_lock (with an MMIO readback flush)
before calling free_irq() and pci_disable_msi(). Also drop the premature
err_cleanup_slots step in shpc_probe().

An LLM assisted with this patch.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org # v6.2+
Link: https://lore.kernel.org/r/c7d31a4.1b587.1a18b257651.Coremail.xuhx@hust.edu.cn
Co-developed-by: Ziwen Wang <ziwenwang@seu.edu.cn>
Signed-off-by: Ziwen Wang <ziwenwang@seu.edu.cn>
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
Changes in v4:
- Split pci_hp_deregister() in cleanup_slots() into pci_hp_del() before
  draining slot->wq and pci_hp_destroy() after destroy_workqueue() so
  slot->pci_slot remains valid for slot_name() in draining work items.
- Add ctrl->irq_lock and ctrl->irq_disabled to serialize SLOT_REG(i) and
  SERR_INTR_ENABLE masking with shpc_isr() and flush the posted write
  before calling free_irq() and pci_disable_msi(), avoiding both RMW
  races and unmasked shared-INTx windows.
- Link to v3: https://lore.kernel.org/all/20261220141115.4186657-1-runyu.xiao@seu.edu.cn/

Changes in v3 (addressing review feedback from Priyank Rathod):
- Reorder cleanup_slots() into two passes: unpublish sysfs,
  flush_workqueue(slot->wq), cancel_delayed_work_sync(&slot->work), and
  destroy_workqueue(slot->wq) while ctrl->slot_list stays intact, then
  unlink and free all slots.
- Avoid racing register read-modify-write updates with shpc_isr().
- Drop non-standard Assisted-by trailer (kept disclosure in prose).
- Link to v2: https://lore.kernel.org/all/20261217082106.2056676-1-runyu.xiao@seu.edu.cn/

Changes in v2:
- Keep CMD_INTR_PENDING wakeups and IRQ registration active during
  cleanup_slots() in interrupt mode.
- Add ctrl->releasing and synchronize_irq() before cleanup_slots().
- Link to v1: https://lore.kernel.org/all/20261214055035.643728-1-runyu.xiao@seu.edu.cn/

 drivers/pci/hotplug/shpchp.h      |  4 ++
 drivers/pci/hotplug/shpchp_core.c | 15 ++++---
 drivers/pci/hotplug/shpchp_hpc.c  | 69 ++++++++++++++++++++++---------
 3 files changed, 63 insertions(+), 25 deletions(-)

diff --git a/drivers/pci/hotplug/shpchp.h b/drivers/pci/hotplug/shpchp.h
index a425530e09393..86660675eee98 100644
--- a/drivers/pci/hotplug/shpchp.h
+++ b/drivers/pci/hotplug/shpchp.h
@@ -86,6 +86,10 @@ struct controller {
 	unsigned long mmio_size;
 	void __iomem *creg;
 	struct timer_list poll_timer;
+	spinlock_t irq_lock;		/* serializes shpc_isr() and teardown */
+	bool poll_mode;
+	bool releasing;
+	bool irq_disabled;
 };
 
 /* Define AMD SHPC ID  */
diff --git a/drivers/pci/hotplug/shpchp_core.c b/drivers/pci/hotplug/shpchp_core.c
index 8d6f8eea599d5..ff19b14ecafba 100644
--- a/drivers/pci/hotplug/shpchp_core.c
+++ b/drivers/pci/hotplug/shpchp_core.c
@@ -127,11 +127,16 @@ void cleanup_slots(struct controller *ctrl)
 {
 	struct slot *slot, *next;
 
+	list_for_each_entry(slot, &ctrl->slot_list, slot_list) {
+		pci_hp_del(&slot->hotplug_slot);
+		flush_workqueue(slot->wq);
+		cancel_delayed_work_sync(&slot->work);
+		destroy_workqueue(slot->wq);
+	}
+
 	list_for_each_entry_safe(slot, next, &ctrl->slot_list, slot_list) {
+		pci_hp_destroy(&slot->hotplug_slot);
 		list_del(&slot->slot_list);
-		cancel_delayed_work(&slot->work);
-		destroy_workqueue(slot->wq);
-		pci_hp_deregister(&slot->hotplug_slot);
 		kfree(slot);
 	}
 }
@@ -282,13 +287,11 @@ static int shpc_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 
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
index 183bf43510a10..00c2183af5c31 100644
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
@@ -538,10 +538,15 @@ void shpchp_release_ctlr(struct controller *ctrl)
 {
 	int i;
 	u32 slot_reg, serr_int;
+	unsigned long flags;
 
 	/*
-	 * Mask event interrupts and SERRs of all slots
+	 * Mask event interrupts and SERRs of all slots and stop slot event
+	 * dispatch while serialized with shpc_isr(). Keep CMD_INTR_PENDING
+	 * active in interrupt mode so cleanup_slots() can finish commands.
 	 */
+	spin_lock_irqsave(&ctrl->irq_lock, flags);
+	ctrl->releasing = true;
 	for (i = 0; i < ctrl->num_slots; i++) {
 		slot_reg = shpc_readl(ctrl, SLOT_REG(i));
 		slot_reg |= (PRSNT_CHANGE_INTR_MASK | ISO_PFAULT_INTR_MASK |
@@ -551,21 +556,30 @@ void shpchp_release_ctlr(struct controller *ctrl)
 		slot_reg &= ~SLOT_REG_RSVDZ_MASK;
 		shpc_writel(ctrl, SLOT_REG(i), slot_reg);
 	}
+	spin_unlock_irqrestore(&ctrl->irq_lock, flags);
+
+	if (ctrl->poll_mode)
+		timer_shutdown_sync(&ctrl->poll_timer);
+	else
+		synchronize_irq(ctrl->pci_dev->irq);
 
 	cleanup_slots(ctrl);
 
 	/*
-	 * Mask SERR and System Interrupt generation
+	 * Mask SERR and System Interrupt generation while serialized with
+	 * shpc_isr(), then flush the posted write before freeing the IRQ.
 	 */
+	spin_lock_irqsave(&ctrl->irq_lock, flags);
+	ctrl->irq_disabled = true;
 	serr_int = shpc_readl(ctrl, SERR_INTR_ENABLE);
 	serr_int |= (GLOBAL_INTR_MASK  | GLOBAL_SERR_MASK |
 		     COMMAND_INTR_MASK | ARBITER_SERR_MASK);
 	serr_int &= ~SERR_INTR_RSVDZ_MASK;
 	shpc_writel(ctrl, SERR_INTR_ENABLE, serr_int);
+	shpc_readl(ctrl, SERR_INTR_ENABLE);
+	spin_unlock_irqrestore(&ctrl->irq_lock, flags);
 
-	if (shpchp_poll_mode)
-		timer_delete(&ctrl->poll_timer);
-	else {
+	if (!ctrl->poll_mode) {
 		free_irq(ctrl->pci_dev->irq, ctrl);
 		pci_disable_msi(ctrl->pci_dev);
 	}
@@ -750,16 +764,26 @@ static irqreturn_t shpc_isr(int irq, void *dev_id)
 {
 	struct controller *ctrl = (struct controller *)dev_id;
 	u32 serr_int, slot_reg, intr_loc, intr_loc2;
+	unsigned long flags;
 	int hp_slot;
 
+	spin_lock_irqsave(&ctrl->irq_lock, flags);
+
+	if (ctrl->irq_disabled) {
+		spin_unlock_irqrestore(&ctrl->irq_lock, flags);
+		return IRQ_NONE;
+	}
+
 	/* Check to see if it was our interrupt */
 	intr_loc = shpc_readl(ctrl, INTR_LOC);
-	if (!intr_loc)
+	if (!intr_loc) {
+		spin_unlock_irqrestore(&ctrl->irq_lock, flags);
 		return IRQ_NONE;
+	}
 
 	ctrl_dbg(ctrl, "%s: intr_loc = %x\n", __func__, intr_loc);
 
-	if (!shpchp_poll_mode) {
+	if (!ctrl->poll_mode) {
 		/*
 		 * Mask Global Interrupt Mask - see implementation
 		 * note on p. 139 of SHPC spec rev 1.0
@@ -798,30 +822,34 @@ static irqreturn_t shpc_isr(int irq, void *dev_id)
 		ctrl_dbg(ctrl, "Slot %x with intr, slot register = %x\n",
 			 hp_slot, slot_reg);
 
-		if (slot_reg & MRL_CHANGE_DETECTED)
-			shpchp_handle_switch_change(hp_slot, ctrl);
+		if (!ctrl->releasing) {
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
 		shpc_writel(ctrl, SERR_INTR_ENABLE, serr_int);
 	}
 
+	spin_unlock_irqrestore(&ctrl->irq_lock, flags);
+
 	return IRQ_HANDLED;
 }
 
@@ -951,6 +979,7 @@ int shpc_init(struct controller *ctrl, struct pci_dev *pdev)
 
 	mutex_init(&ctrl->crit_sect);
 	mutex_init(&ctrl->cmd_lock);
+	spin_lock_init(&ctrl->irq_lock);
 
 	/* Setup wait queue */
 	init_waitqueue_head(&ctrl->queue);
@@ -987,7 +1016,9 @@ int shpc_init(struct controller *ctrl, struct pci_dev *pdev)
 		shpc_writel(ctrl, SLOT_REG(hp_slot), slot_reg);
 	}
 
-	if (shpchp_poll_mode) {
+	ctrl->poll_mode = READ_ONCE(shpchp_poll_mode);
+
+	if (ctrl->poll_mode) {
 		/* Install interrupt polling timer. Start with 10 sec delay */
 		timer_setup(&ctrl->poll_timer, int_poll_timeout, 0);
 		start_int_poll_timer(ctrl, 10);
@@ -1028,7 +1059,7 @@ int shpc_init(struct controller *ctrl, struct pci_dev *pdev)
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

