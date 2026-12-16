Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422377;
	b=GxvlWqShax1jwQVStG75MZAewht4qmIdUQySwvVibGckfX3BC6WszpyQCIQLwgH8VKdL
	 JY5fP8oWpO1wt9ff4YOHMNr43gfijfCeg7SfmvyVPsngAzLgnC1GZQqSld/AISY3NR87s
	 N3z3kOJ4t4EJQ+EaoY5UXkSrWf3TAXYN8Cbg9ytoWVJ1xHB6EaSRxOGBpRDSdkWSLWb1G
	 oXhTtUHdRbrTO/bH5YLBupBh6npw7MF21HijxzQFumcnHOxRwLlykAPD6B8K8yqMih7wW
	 Hy3odpAFTHmsJvSrcHnMhFdS6S6ZPOaG09SceptB4R00kh0MmD9fCuC0QBWBoUIVMGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422377;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Aajk4usTw4NvnZqE8dN+fuQcSK1JFxzvfDmg1TouCGM=;
	b=4rNXESESmyKfWRa8o/8p/2HdfjCBZ54zuL4We92xZKQKMcy2hiOlGarqLBOmD26N8T/x
	 R2g/AtQdGvDpOqGKcZC1NjxWX1RPbPO0WezuYViP3s6aS1C2p/CIZx+NhFMrcNEjILH5D
	 MXlYoMcuGvCmYilSjqIrr1XnOZOnteMqlmGh3ZOgyA2NmoKJP9rHJ1UAUfxFnaCsvACHe
	 xgX9EMHCAJO7qMb4VRKwjJhs0ifs74FunNKUnXIfAjWyc2mM44zqmLP6JI5vWpETlOZid
	 vvEuH38f1e/VurJr7pK+upn30vvF09AO9jyvNTUX35RmUCNkdK6iYBICzlKF3ufb2WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dgqqOQSV;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33A3606A320
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 11:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A33A3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dgqqOQSV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 97D8DC07290;
	Wed, 16 Dec 2026 11:59:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8327F60887;
	Wed, 16 Dec 2026 11:59:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6F5B7103C124B;
	Wed, 16 Dec 2026 12:59:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797422369; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=Aajk4usTw4NvnZqE8dN+fuQcSK1JFxzvfDmg1TouCGM=;
	b=dgqqOQSVPFqIFyLnY61z0XNYX5yoGlpN7VeNSH262hGmcM4VSauwVdoGWhCLvvbujeyPLx
	IOPWJ/cOyMEiLbpRCrudrv1pDOMvqXNp+EWzquE59nwjeNeuwHe52cgK+7P8kK9O233UAY
	VpzxtDCs4mBTfEfDWLRbWJZVxYxk15GZ9qbDK1KkOGxP04tUY/IaSN1amBNbwNjJXJb0z1
	ylzKwVCOkJJiP+9hVkqsqbb9zi1Puk8vGWdHkr7u7YCaisnYDPPyYHHwKSm1dbRc+KaEte
	FjjDVSDN7T9UEY9lMioUCWRtlNIX8z+n88Nr4F/g3QOZgL6MHBGqjGMqaPCo3w==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-pci@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH 1/4] PCI: pciehp: Handle hotplug ports that are temporarily inaccessible
Date: Wed, 16 Dec 2026 12:59:02 +0100
Message-ID: <20261216115906.103709-2-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216115906.103709-1-paul.cercueil@bootlin.com>
References: <20261216115906.103709-1-paul.cercueil@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

On some controllers, the Root Port's config space becomes inaccessible
(returning 0xffff) while the controller handles a link-down event and
resets the port. pciehp_isr() treated this as "no response from device"
and returned IRQ_NONE, discarding the DLLSC event. The link-down was
never processed and the removed device stayed enumerated.

In case this happens, defer the status read to the IRQ thread, mask the
interrupt, and wait for the port to become accessible again before
re-reading the slot status.

If the controller reset cleared the event bits in the meantime, re-check
presence so the presence/link-change path still tears down stale devices
below the port.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---
 drivers/pci/hotplug/pciehp.h      |  1 +
 drivers/pci/hotplug/pciehp_core.c |  2 +-
 drivers/pci/hotplug/pciehp_hpc.c  | 51 +++++++++++++++++++++++++++++--
 3 files changed, 50 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/hotplug/pciehp.h b/drivers/pci/hotplug/pciehp.h
index debc79b0adfb..f6505bf18425 100644
--- a/drivers/pci/hotplug/pciehp.h
+++ b/drivers/pci/hotplug/pciehp.h
@@ -165,6 +165,7 @@ void pciehp_request(struct controller *ctrl, int action);
 void pciehp_handle_button_press(struct controller *ctrl);
 void pciehp_handle_disable_request(struct controller *ctrl);
 void pciehp_handle_presence_or_link_change(struct controller *ctrl, u32 events);
+void pciehp_check_presence(struct controller *ctrl);
 int pciehp_configure_device(struct controller *ctrl);
 void pciehp_unconfigure_device(struct controller *ctrl, bool presence);
 void pciehp_queue_pushbutton_work(struct work_struct *work);
diff --git a/drivers/pci/hotplug/pciehp_core.c b/drivers/pci/hotplug/pciehp_core.c
index a25fbd995424..c7947d8f3b3b 100644
--- a/drivers/pci/hotplug/pciehp_core.c
+++ b/drivers/pci/hotplug/pciehp_core.c
@@ -164,7 +164,7 @@ static int get_adapter_status(struct hotplug_slot *hotplug_slot, u8 *value)
  * interrupt generation is disabled [when] interrupt generation is subsequently
  * enabled" is optional per PCIe r4.0, sec 6.7.3.4.
  */
-static void pciehp_check_presence(struct controller *ctrl)
+void pciehp_check_presence(struct controller *ctrl)
 {
 	int occupied;
 
diff --git a/drivers/pci/hotplug/pciehp_hpc.c b/drivers/pci/hotplug/pciehp_hpc.c
index 4c62140a3cb4..d804e5bda77e 100644
--- a/drivers/pci/hotplug/pciehp_hpc.c
+++ b/drivers/pci/hotplug/pciehp_hpc.c
@@ -626,6 +626,7 @@ static irqreturn_t pciehp_isr(int irq, void *dev_id)
 	struct pci_dev *pdev = ctrl_dev(ctrl);
 	struct device *parent = pdev->dev.parent;
 	u16 status, events = 0;
+	int ret;
 
 	/*
 	 * Interrupts only occur in D3hot or shallower and only if enabled
@@ -651,11 +652,23 @@ static irqreturn_t pciehp_isr(int irq, void *dev_id)
 	}
 
 read_status:
-	pcie_capability_read_word(pdev, PCI_EXP_SLTSTA, &status);
-	if (PCI_POSSIBLE_ERROR(status)) {
+	ret = pcie_capability_read_word(pdev, PCI_EXP_SLTSTA, &status);
+	if (ret || PCI_POSSIBLE_ERROR(status)) {
 		ctrl_info(ctrl, "%s: no response from device\n", __func__);
 		if (parent)
 			pm_runtime_put(parent);
+
+		if (in_hardirq()) {
+			/*
+			 * The port might be inaccessible; this can happen on
+			 * link down. Wake up the thread to wait until the
+			 * controller is back up.
+			 */
+			disable_irq_nosync(irq);
+			atomic_or(RERUN_ISR, &ctrl->pending_events);
+			return IRQ_WAKE_THREAD;
+		}
+
 		return IRQ_NONE;
 	}
 
@@ -725,6 +738,23 @@ static irqreturn_t pciehp_isr(int irq, void *dev_id)
 	return IRQ_WAKE_THREAD;
 }
 
+static bool pciehp_wait_for_port_access(struct pci_dev *pdev)
+{
+	int timeout_ms = PCIE_LINK_RETRAIN_TIMEOUT_MS;
+	u16 status;
+	int ret;
+
+	do {
+		ret = pcie_capability_read_word(pdev, PCI_EXP_SLTSTA, &status);
+		if (!ret && !PCI_POSSIBLE_ERROR(status))
+			return true;
+		msleep(20);
+		timeout_ms -= 20;
+	} while (timeout_ms > 0);
+
+	return false;
+}
+
 static irqreturn_t pciehp_ist(int irq, void *dev_id)
 {
 	struct controller *ctrl = (struct controller *)dev_id;
@@ -737,10 +767,25 @@ static irqreturn_t pciehp_ist(int irq, void *dev_id)
 
 	/* rerun pciehp_isr() if the port was inaccessible on interrupt */
 	if (atomic_fetch_and(~RERUN_ISR, &ctrl->pending_events) & RERUN_ISR) {
+		/* The port may be temporarily inaccessible during link down. */
+		if (!pciehp_wait_for_port_access(pdev)) {
+			ctrl_info(ctrl, "%s: port inaccessible\n", __func__);
+			enable_irq(irq);
+			ret = IRQ_HANDLED;
+			goto out;
+		}
+
 		ret = pciehp_isr(irq, dev_id);
 		enable_irq(irq);
-		if (ret != IRQ_WAKE_THREAD)
+		if (ret != IRQ_WAKE_THREAD) {
+			/*
+			 * The controller reset may have cleared the event bits
+			 * while the port was inaccessible. Check presence to
+			 * catch any link change that occurred in the meantime.
+			 */
+			pciehp_check_presence(ctrl);
 			goto out;
+		}
 	}
 
 	synchronize_hardirq(irq);
-- 
2.47.3

