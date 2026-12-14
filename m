Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227448;
	b=cPN6oWaOFRs76259HptKZMybI3H3CO0kj4M/bCYPHcl8+OGziO6AUHM0tc4cJtPzoZZK
	 Am1yod0bt8zQO86XAJpK/ZOG0dWPh1/KU+k3FgKWL452EiGJe2aKbTfiuqsfkaJA4xME9
	 vELMsUUoUUg/yGwdRPi6a29Ai5PLftdtsUVUKD8Exc4E3Jdwaugw/ZInB4hZan5nsEpjy
	 IqGtTvnaO3P06crRjcyPkM4fNASH5ebafpYnHQvMlq4AiUaOu2TDbKjq5qUVzfux7PmLL
	 8WZuElhDypjLz5qvf654w5QjT9pY2D6dGQzO0nGCSmOxsJVLSxU/bldDC3WooZVx+lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227448;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=ph93Dx0RiOhMn7yJGLfpEz8Pl/9DUUdmPN0CcoBJUkc=;
	b=Nq5AdJFXzQ8noGaLfNwVyJDBAUFnrsIS/VtJ2TMPFhPUKwAazLOK1JqN5CoONTz7g6Vd
	 7n4nH96S0WW3/ll4vnOFkPEzz6INOQVTO4BMLUpn13fZX/8F1VLYa6Qio5Co9NovMcUXV
	 pm0Eo5rJZgrjcftazSQT82CKmTIJurrTpNYdrxlKhxWTqmINYVv0SUxPt+Af1Lh6/11M3
	 RxdSpL7KV8IdYYP4z4AQlDJUsboHxHBfi7n1F/8+outi+Xt3YHl9DuwdrCz0QiKA9W4jE
	 98S01CkOnF1LHhw/fmyOishvmXjgbU3heBFTb6pCUX1BVZDF1fRCQ1DDq1v+7mMjz9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=aeFF75aO;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4954A606A31D;
	Mon, 14 Dec 2026 05:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4954A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=aeFF75aO
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70cc63a69;
	Mon, 14 Dec 2026 13:50:42 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	runyu.xiao@seu.edu.cn,
	jianhao.xu@seu.edu.cn,
	stable@vger.kernel.org,
	Ziwen Wang <ziwenwang@seu.edu.cn>
Subject: [PATCH] PCI: shpchp: Fix poll timer teardown and cleanup ordering
Date: Mon, 14 Dec 2026 14:50:35 +0900
Message-Id: <20261214055035.643728-1-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa2731a701f03a1kunmb7ac207718666f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQ0JPVh9NGEJCTEsfHx0aTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=aeFF75aOekGjbBzGfcEQ7neEft9Ijd7pbLdG0/hOHO1zG/cNjEMzIYPrzDFkYFKlV0iC8T7yZMoqjMMIH6N8T+k3JMbfMHbsHJewO8J9U4woHlompKFW7mkck0PKW0LjGNV1asRdtDqYguS/sJ/UaBMdlLck+fRJX4nXOgwZjp4=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=ph93Dx0RiOhMn7yJGLfpEz8Pl/9DUUdmPN0CcoBJUkc=;
	h=date:mime-version:subject:message-id:from;

When shpchp is loaded with shpchp_poll_mode=1, int_poll_timeout()
calls shpc_isr(0, ctrl) and unconditionally rearms ctrl->poll_timer via
start_int_poll_timer() -> add_timer().  However, shpchp_release_ctlr()
cancels the timer with asynchronous timer_delete(), which neither waits
for an in-flight callback on another CPU nor prevents rearming before
iounmap(ctrl->creg) and kfree(ctrl) in shpc_remove() and shpc_probe()
error paths.

In addition, shpchp_release_ctlr() calls cleanup_slots(ctrl) before
stopping the poll timer or freeing the IRQ (and shpc_probe() also calls
cleanup_slots(ctrl) before shpchp_release_ctlr() on the sysfs creation
error path).  A concurrent poll callback or interrupt can therefore
traverse ctrl->slot_list and access freed slots or destroyed workqueues.

Finally, shpchp_poll_mode is a 0644 writable module parameter; changing
it between shpc_init() and shpchp_release_ctlr() causes teardown to skip
poll_timer deletion or run it on an uninitialized timer while leaking or
falsely freeing the IRQ.

Snapshot ctrl->poll_mode in shpc_init(), use timer_shutdown_sync() to
synchronously stop and permanently prevent rearming of ctrl->poll_timer,
move cleanup_slots(ctrl) after stopping the timer or IRQ in
shpchp_release_ctlr(), and drop the premature err_cleanup_slots step in
shpc_probe().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org # v6.2+
Link: https://lore.kernel.org/r/c7d31a4.1b587.1a18b257651.Coremail.xuhx@hust.edu.cn
Co-developed-by: Ziwen Wang <ziwenwang@seu.edu.cn>
Signed-off-by: Ziwen Wang <ziwenwang@seu.edu.cn>
Assisted-by: LLM
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/pci/hotplug/shpchp.h      |  1 +
 drivers/pci/hotplug/shpchp_core.c |  4 +---
 drivers/pci/hotplug/shpchp_hpc.c  | 22 ++++++++++++----------
 3 files changed, 14 insertions(+), 13 deletions(-)

diff --git a/drivers/pci/hotplug/shpchp.h b/drivers/pci/hotplug/shpchp.h
index a425530e0939..cc5fcbd8df4f 100644
--- a/drivers/pci/hotplug/shpchp.h
+++ b/drivers/pci/hotplug/shpchp.h
@@ -86,6 +86,7 @@ struct controller {
 	unsigned long mmio_size;
 	void __iomem *creg;
 	struct timer_list poll_timer;
+	bool poll_mode;
 };
 
 /* Define AMD SHPC ID  */
diff --git a/drivers/pci/hotplug/shpchp_core.c b/drivers/pci/hotplug/shpchp_core.c
index 8d6f8eea599d..35827be09c8e 100644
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
index 183bf43510a1..33f44c318a75 100644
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
@@ -552,8 +552,6 @@ void shpchp_release_ctlr(struct controller *ctrl)
 		shpc_writel(ctrl, SLOT_REG(i), slot_reg);
 	}
 
-	cleanup_slots(ctrl);
-
 	/*
 	 * Mask SERR and System Interrupt generation
 	 */
@@ -563,13 +561,15 @@ void shpchp_release_ctlr(struct controller *ctrl)
 	serr_int &= ~SERR_INTR_RSVDZ_MASK;
 	shpc_writel(ctrl, SERR_INTR_ENABLE, serr_int);
 
-	if (shpchp_poll_mode)
-		timer_delete(&ctrl->poll_timer);
-	else {
+	if (ctrl->poll_mode) {
+		timer_shutdown_sync(&ctrl->poll_timer);
+	} else {
 		free_irq(ctrl->pci_dev->irq, ctrl);
 		pci_disable_msi(ctrl->pci_dev);
 	}
 
+	cleanup_slots(ctrl);
+
 	iounmap(ctrl->creg);
 	release_mem_region(ctrl->mmio_base, ctrl->mmio_size);
 }
@@ -759,7 +759,7 @@ static irqreturn_t shpc_isr(int irq, void *dev_id)
 
 	ctrl_dbg(ctrl, "%s: intr_loc = %x\n", __func__, intr_loc);
 
-	if (!shpchp_poll_mode) {
+	if (!ctrl->poll_mode) {
 		/*
 		 * Mask Global Interrupt Mask - see implementation
 		 * note on p. 139 of SHPC spec rev 1.0
@@ -815,7 +815,7 @@ static irqreturn_t shpc_isr(int irq, void *dev_id)
 		shpc_writel(ctrl, SLOT_REG(hp_slot), slot_reg);
 	}
  out:
-	if (!shpchp_poll_mode) {
+	if (!ctrl->poll_mode) {
 		/* Unmask Global Interrupt Mask */
 		serr_int = shpc_readl(ctrl, SERR_INTR_ENABLE);
 		serr_int &= ~(GLOBAL_INTR_MASK | SERR_INTR_RSVDZ_MASK);
@@ -987,7 +987,9 @@ int shpc_init(struct controller *ctrl, struct pci_dev *pdev)
 		shpc_writel(ctrl, SLOT_REG(hp_slot), slot_reg);
 	}
 
-	if (shpchp_poll_mode) {
+	ctrl->poll_mode = READ_ONCE(shpchp_poll_mode);
+
+	if (ctrl->poll_mode) {
 		/* Install interrupt polling timer. Start with 10 sec delay */
 		timer_setup(&ctrl->poll_timer, int_poll_timeout, 0);
 		start_int_poll_timer(ctrl, 10);
@@ -1028,7 +1030,7 @@ int shpc_init(struct controller *ctrl, struct pci_dev *pdev)
 			      CON_PFAULT_INTR_MASK | SLOT_REG_RSVDZ_MASK);
 		shpc_writel(ctrl, SLOT_REG(hp_slot), slot_reg);
 	}
-	if (!shpchp_poll_mode) {
+	if (!ctrl->poll_mode) {
 		/* Unmask all general input interrupts and SERR */
 		tempdword = shpc_readl(ctrl, SERR_INTR_ENABLE);
 		tempdword &= ~(GLOBAL_INTR_MASK | COMMAND_INTR_MASK |
-- 
2.55.0

