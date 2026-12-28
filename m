Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798494281;
	b=SIgKBMDLGO1ERzeImzO6ddBbhqYol492dlhiNzIQkDCoXSpOnli2HAVbch0plSi99BdW
	 ihfzznSxUDPxpyWa+UVHxMveEsVW1h1PGgIshRsQcatr021Bl3FpYt9GkVjOjxwLUtAfG
	 S8Pc5i/N1iuZfXVkGg2/AFe3RyAOfS57ges1ahV7GK7mKyQx1/BMr9O80+ZYps8Jl9rVG
	 ghnr9PCnCB7iiMIkJtTfDsH75VAr3LukqDocqU/70IC6PMpiy4lTz4RMcMOc4lYUjro8S
	 MK5Ja8YbxnA33r2UJptvU7CkkAdZE/+uH6jk8HXTDEhqRsnjuuIFXC4rSTvV6NXPTOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798494281;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=WShcNFYYNyV2d4A5QuS3rjvmVnweKKBADPOVjVCtfXc=;
	b=vHjRYCWKVAcfy92QGYFtkO5DBWGfzXYOpqfaC9FdS+9MnEJZkAgpNsUqJjHqHwgU0Ob/
	 CPr/RKOUot4FReYQInqsYPuBNEcNM+HX0zoE7LecCXAkRDtc7+U/2dERqW6w4mlvCVOQd
	 jc0XgNmbc6Gfw4XTlOZ/otoR4ZyS8ZeIAIEWrGgxxSAEYE419o828ceNDpBm9TpQ8P4wb
	 qLAZsldJy78/g3DQXU1pObpb26SE3L7N42Y5rKLsF0fIPoIyODhehqp2Wxbm1kdbpr2Aa
	 8YPB6CP628POJxghCes+PnYwfwe63iKmRd56hKjfgVqlZkwlJxl/CHSv6TDKGXOEC3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8h4AtDa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278F7606A31F;
	Mon, 28 Dec 2026 21:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8h4AtDa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4E1B1F000D9;
	Mon, 28 Dec 2026 21:44:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798494280;
	bh=WShcNFYYNyV2d4A5QuS3rjvmVnweKKBADPOVjVCtfXc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=A8h4AtDaElD76d+oryHMMcjPlBD0A9z/Ptx128El7LY0hSv6OweZBGtknGkgsHwl0
	 alVLtevmvymKcTNDyp05dvjc5IeXVBKxki/n93OG2da7X6j42VW/T4Ob4p1WOiQ39P
	 9L5rYU/Dqgi56MMnTAxr3xP+DPdnAlfROTnHA2wWA+sSTDguP1SaCoUtvsdi4BTFGH
	 9hU97N1m8ygA1WhRrQtSa234nMMD3R2PSImhPNjjZsSN1tT4d77SJ8+jBVMdot0R3N
	 LZi/0hCiF+ejCPFmMTspBmKtEZN0QPBeQ2Vf5Wn6LvkKxtVRsH8/54WG32bEO/zGTq
	 E+Gs7nHYzL6Mg==
From: "Mario Limonciello (AMD)" <superm1@kernel.org>
Date: Mon, 28 Dec 2026 15:44:34 -0600
Subject: [PATCH v3 2/3] PCI/PME: Allow quirks to disable PME interrupts
 while suspended
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-amd-usb4-rp-no-msi-v3-2-d97ed5239f2a@kernel.org>
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
In-Reply-To: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>, westeri@kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 "Mario Limonciello (AMD)" <superm1@kernel.org>
X-Mailer: b4 0.16.0

Add a per-device no_d3_pme_irq flag to struct pci_dev and runtime PM
callbacks to pcie_pme_driver so PCI quirks can keep native PCIe PME
enabled while a Root Port is in D0 (preserving in-band PM_PME handling
from downstream devices) while disabling PMEIE and clearing
PCI_EXP_RTSTA_PME across runtime suspend and system suspend.

On runtime resume and system resume, PCI_EXP_RTSTA_PME is cleared and
PMEIE is re-enabled, keeping ACPI runtime wakeup working cleanly.

Signed-off-by: Mario Limonciello (AMD) <superm1@kernel.org>
---
 drivers/pci/pci-driver.c   |   8 +-
 drivers/pci/pci.c          |   2 +-
 drivers/pci/pci.h          |   1 +
 drivers/pci/pcie/pme.c     | 198 ++++++++++++++++++++++++++++++++++++++++-----
 drivers/pci/pcie/portdrv.c |   9 +++
 drivers/pci/pcie/portdrv.h |   3 +
 include/linux/pci.h        |   1 +
 7 files changed, 202 insertions(+), 20 deletions(-)

diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
index 2748ca22e9cf2..ea824e705d086 100644
--- a/drivers/pci/pci-driver.c
+++ b/drivers/pci/pci-driver.c
@@ -842,8 +842,12 @@ static bool pci_pm_suspend_noirq_common(struct pci_dev *pci_dev)
 		 * it needs to stay in D0, so check skip_bus_pm to avoid
 		 * putting it into a low-power state in that case.
 		 */
-		if (!pci_dev->skip_bus_pm && pci_power_manageable(pci_dev))
+		if (!pci_dev->skip_bus_pm && pci_power_manageable(pci_dev)) {
 			pci_prepare_to_sleep(pci_dev);
+			if (pci_dev->no_d3_pme_irq &&
+			    pci_dev->current_state == PCI_D0)
+				pcie_pme_d3_abort(pci_dev);
+		}
 	}
 
 	pci_dbg(pci_dev, "PCI PM: Sleep power state: %s\n",
@@ -1431,6 +1435,8 @@ static int pci_pm_runtime_suspend(struct device *dev)
 	if (!pci_dev->state_saved) {
 		pci_save_state(pci_dev);
 		pci_finish_runtime_suspend(pci_dev);
+		if (pci_dev->no_d3_pme_irq && pci_dev->current_state == PCI_D0)
+			pcie_pme_d3_abort(pci_dev);
 	}
 
 	return 0;
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 691dd3013c92f..29641cf52728e 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -2807,7 +2807,7 @@ EXPORT_SYMBOL(pci_wake_from_d3);
  * If the platform can't manage @dev, return the deepest state from which it
  * can generate wake events, based on any available PME info.
  */
-static pci_power_t pci_target_state(struct pci_dev *dev, bool wakeup)
+pci_power_t pci_target_state(struct pci_dev *dev, bool wakeup)
 {
 	if (platform_pci_power_manageable(dev)) {
 		/*
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 339ecad8c1914..6fa0e35816db0 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -280,6 +280,7 @@ void pci_refresh_power_state(struct pci_dev *dev);
 int pci_power_up(struct pci_dev *dev);
 void pci_disable_enabled_device(struct pci_dev *dev);
 int pci_finish_runtime_suspend(struct pci_dev *dev);
+pci_power_t pci_target_state(struct pci_dev *dev, bool wakeup);
 void pcie_clear_device_status(struct pci_dev *dev);
 void pcie_clear_root_pme_status(struct pci_dev *dev);
 bool pci_check_pme_status(struct pci_dev *dev);
diff --git a/drivers/pci/pcie/pme.c b/drivers/pci/pcie/pme.c
index 56c22e416788d..b21d42ee49e12 100644
--- a/drivers/pci/pcie/pme.c
+++ b/drivers/pci/pcie/pme.c
@@ -43,7 +43,9 @@ struct pcie_pme_service_data {
 	spinlock_t lock;
 	struct pcie_device *srv;
 	struct work_struct work;
-	bool noirq; /* If set, keep the PME interrupt disabled. */
+	bool noirq;	/* If set, keep the PME interrupt disabled. */
+	bool d3_noirq;	/* If set, PME interrupt was disabled for D3. */
+	bool irq_wake;	/* If set, enable_irq_wake() was called in suspend. */
 };
 
 /**
@@ -274,6 +276,11 @@ static irqreturn_t pcie_pme_irq(int irq, void *context)
 	data = get_service_data((struct pcie_device *)context);
 
 	spin_lock_irqsave(&data->lock, flags);
+	if (data->noirq) {
+		spin_unlock_irqrestore(&data->lock, flags);
+		return IRQ_NONE;
+	}
+
 	pcie_capability_read_dword(port, PCI_EXP_RTSTA, &rtsta);
 
 	if (PCI_POSSIBLE_ERROR(rtsta)) {
@@ -304,10 +311,10 @@ static irqreturn_t pcie_pme_irq(int irq, void *context)
 	}
 
 	pcie_pme_interrupt_enable(port, false);
-	spin_unlock_irqrestore(&data->lock, flags);
 
 	/* We don't use pm_wq, because it's freezable. */
 	schedule_work(&data->work);
+	spin_unlock_irqrestore(&data->lock, flags);
 
 	return IRQ_HANDLED;
 }
@@ -382,6 +389,7 @@ static int pcie_pme_probe(struct pcie_device *srv)
 	return 0;
 }
 
+#ifdef CONFIG_PM_SLEEP
 static bool pcie_pme_check_wakeup(struct pci_bus *bus)
 {
 	struct pci_dev *dev;
@@ -396,17 +404,78 @@ static bool pcie_pme_check_wakeup(struct pci_bus *bus)
 
 	return false;
 }
+#endif
 
-static void pcie_pme_disable_interrupt(struct pci_dev *port,
-				       struct pcie_pme_service_data *data)
+static bool pcie_pme_disable_interrupt(struct pci_dev *port,
+				       struct pcie_pme_service_data *data,
+				       bool d3)
 {
-	spin_lock_irq(&data->lock);
+	guard(spinlock_irq)(&data->lock);
+
+	if (data->noirq)
+		return false;
+
 	pcie_pme_interrupt_enable(port, false);
 	pcie_clear_root_pme_status(port);
 	data->noirq = true;
-	spin_unlock_irq(&data->lock);
+	if (d3)
+		data->d3_noirq = true;
+
+	return true;
 }
 
+static void pcie_pme_reenable_interrupt(struct pci_dev *port,
+					struct pcie_pme_service_data *data)
+{
+	u32 rtsta;
+
+	lockdep_assert_held(&data->lock);
+
+	pcie_capability_read_dword(port, PCI_EXP_RTSTA, &rtsta);
+	if (!PCI_POSSIBLE_ERROR(rtsta) && (rtsta & PCI_EXP_RTSTA_PME)) {
+		u16 req_id = FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta);
+
+		if (req_id != pci_dev_id(port) ||
+		    (rtsta & PCI_EXP_RTSTA_PENDING)) {
+			if (req_id == pci_dev_id(port))
+				pcie_clear_root_pme_status(port);
+			data->noirq = false;
+			data->d3_noirq = false;
+			schedule_work(&data->work);
+			return;
+		}
+	}
+
+	pcie_clear_root_pme_status(port);
+	pcie_pme_interrupt_enable(port, true);
+	data->noirq = false;
+	data->d3_noirq = false;
+}
+
+void pcie_pme_d3_abort(struct pci_dev *port)
+{
+	struct device *dev;
+	struct pcie_pme_service_data *data;
+	bool reenabled = false;
+
+	dev = pcie_port_find_device(port, PCIE_PORT_SERVICE_PME);
+	if (!dev)
+		return;
+
+	data = get_service_data(to_pcie_device(dev));
+
+	scoped_guard(spinlock_irq, &data->lock) {
+		if (data->d3_noirq) {
+			pcie_pme_reenable_interrupt(port, data);
+			reenabled = true;
+		}
+	}
+
+	if (reenabled)
+		pci_save_state(port);
+}
+
+#ifdef CONFIG_PM_SLEEP
 /**
  * pcie_pme_suspend - Suspend PCIe PME service device.
  * @srv: PCIe service device to suspend.
@@ -418,6 +487,9 @@ static int pcie_pme_suspend(struct pcie_device *srv)
 	bool wakeup;
 	int ret;
 
+	if (port->no_d3_pme_irq && dev_pm_skip_suspend(&port->dev))
+		return 0;
+
 	if (device_may_wakeup(&port->dev)) {
 		wakeup = true;
 	} else {
@@ -427,13 +499,37 @@ static int pcie_pme_suspend(struct pcie_device *srv)
 	}
 	if (wakeup) {
 		ret = enable_irq_wake(srv->irq);
-		if (!ret)
+		if (!ret) {
+			guard(spinlock_irq)(&data->lock);
+			data->irq_wake = true;
 			return 0;
+		}
 	}
 
-	pcie_pme_disable_interrupt(port, data);
+	if (pcie_pme_disable_interrupt(port, data, false)) {
+		synchronize_hardirq(srv->irq);
+		cancel_work_sync(&data->work);
+	}
 
-	synchronize_irq(srv->irq);
+	return 0;
+}
+
+static int pcie_pme_suspend_noirq(struct pcie_device *srv)
+{
+	struct pcie_pme_service_data *data = get_service_data(srv);
+	struct pci_dev *port = srv->port;
+
+	if (!port->no_d3_pme_irq || port->skip_bus_pm ||
+	    !pci_power_manageable(port))
+		return 0;
+
+	if (pci_target_state(port, device_may_wakeup(&port->dev)) < PCI_D3hot)
+		return 0;
+
+	if (pcie_pme_disable_interrupt(port, data, true)) {
+		synchronize_hardirq(srv->irq);
+		cancel_work_sync(&data->work);
+	}
 
 	return 0;
 }
@@ -445,18 +541,76 @@ static int pcie_pme_suspend(struct pcie_device *srv)
 static int pcie_pme_resume(struct pcie_device *srv)
 {
 	struct pcie_pme_service_data *data = get_service_data(srv);
+	struct pci_dev *port = srv->port;
+	bool disable_wake;
 
-	spin_lock_irq(&data->lock);
-	if (data->noirq) {
-		struct pci_dev *port = srv->port;
+	scoped_guard(spinlock_irq, &data->lock) {
+		disable_wake = data->irq_wake;
+		data->irq_wake = false;
 
-		pcie_clear_root_pme_status(port);
-		pcie_pme_interrupt_enable(port, true);
-		data->noirq = false;
-	} else {
+		if (data->noirq &&
+		    (!port->no_d3_pme_irq || port->current_state == PCI_D0))
+			pcie_pme_reenable_interrupt(port, data);
+	}
+
+	if (disable_wake)
 		disable_irq_wake(srv->irq);
+
+	return 0;
+}
+#endif
+
+static int pcie_pme_runtime_suspend(struct pcie_device *srv)
+{
+	struct pcie_pme_service_data *data = get_service_data(srv);
+	struct pci_dev *port = srv->port;
+	u32 rtsta;
+
+	if (!port->no_d3_pme_irq)
+		return 0;
+
+	if (pci_target_state(port, device_can_wakeup(&port->dev)) < PCI_D3hot)
+		return 0;
+
+	scoped_guard(spinlock_irq, &data->lock) {
+		if (data->noirq)
+			return 0;
+
+		if (work_busy(&data->work)) {
+			pm_runtime_mark_last_busy(&port->dev);
+			return -EBUSY;
+		}
+
+		pcie_pme_interrupt_enable(port, false);
+		pcie_capability_read_dword(port, PCI_EXP_RTSTA, &rtsta);
+		if (!PCI_POSSIBLE_ERROR(rtsta) && (rtsta & PCI_EXP_RTSTA_PME)) {
+			pcie_pme_interrupt_enable(port, true);
+			pm_runtime_mark_last_busy(&port->dev);
+			return -EBUSY;
+		}
+
+		pcie_clear_root_pme_status(port);
+		data->noirq = true;
+		data->d3_noirq = true;
 	}
-	spin_unlock_irq(&data->lock);
+
+	synchronize_hardirq(srv->irq);
+
+	return 0;
+}
+
+static int pcie_pme_runtime_resume(struct pcie_device *srv)
+{
+	struct pcie_pme_service_data *data = get_service_data(srv);
+	struct pci_dev *port = srv->port;
+
+	if (!port->no_d3_pme_irq)
+		return 0;
+
+	guard(spinlock_irq)(&data->lock);
+
+	if (data->d3_noirq)
+		pcie_pme_reenable_interrupt(port, data);
 
 	return 0;
 }
@@ -469,7 +623,7 @@ static void pcie_pme_remove(struct pcie_device *srv)
 {
 	struct pcie_pme_service_data *data = get_service_data(srv);
 
-	pcie_pme_disable_interrupt(srv->port, data);
+	pcie_pme_disable_interrupt(srv->port, data, false);
 	free_irq(srv->irq, srv);
 	cancel_work_sync(&data->work);
 	kfree(data);
@@ -481,9 +635,17 @@ static struct pcie_port_service_driver pcie_pme_driver = {
 	.service	= PCIE_PORT_SERVICE_PME,
 
 	.probe		= pcie_pme_probe,
+#ifdef CONFIG_PM_SLEEP
 	.suspend	= pcie_pme_suspend,
+	.suspend_noirq	= pcie_pme_suspend_noirq,
 	.resume		= pcie_pme_resume,
+#endif
+	.runtime_suspend = pcie_pme_runtime_suspend,
+	.runtime_resume	= pcie_pme_runtime_resume,
 	.remove		= pcie_pme_remove,
+	.driver		= {
+		.suppress_bind_attrs = true,
+	},
 };
 
 /**
diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
index 97fc7e2402f4c..527e72e4e963f 100644
--- a/drivers/pci/pcie/portdrv.c
+++ b/drivers/pci/pcie/portdrv.c
@@ -403,6 +403,13 @@ static int pcie_port_device_suspend(struct device *dev)
 	return device_for_each_child(dev, &off, pcie_port_device_iter);
 }
 
+static int pcie_port_device_suspend_noirq(struct device *dev)
+{
+	size_t off = offsetof(struct pcie_port_service_driver, suspend_noirq);
+
+	return device_for_each_child(dev, &off, pcie_port_device_iter);
+}
+
 static int pcie_port_device_resume_noirq(struct device *dev)
 {
 	size_t off = offsetof(struct pcie_port_service_driver, resume_noirq);
@@ -664,11 +671,13 @@ static int pcie_port_runtime_idle(struct device *dev)
 
 static const struct dev_pm_ops pcie_portdrv_pm_ops = {
 	.suspend	= pcie_port_device_suspend,
+	.suspend_noirq	= pcie_port_device_suspend_noirq,
 	.resume_noirq	= pcie_port_device_resume_noirq,
 	.resume		= pcie_port_device_resume,
 	.freeze		= pcie_port_device_suspend,
 	.thaw		= pcie_port_device_resume,
 	.poweroff	= pcie_port_device_suspend,
+	.poweroff_noirq	= pcie_port_device_suspend_noirq,
 	.restore_noirq	= pcie_port_device_resume_noirq,
 	.restore	= pcie_port_device_resume,
 	.runtime_suspend = pcie_port_runtime_suspend,
diff --git a/drivers/pci/pcie/portdrv.h b/drivers/pci/pcie/portdrv.h
index e1b6a8af6f712..50fca9680920b 100644
--- a/drivers/pci/pcie/portdrv.h
+++ b/drivers/pci/pcie/portdrv.h
@@ -78,6 +78,7 @@ struct pcie_port_service_driver {
 	int (*probe)(struct pcie_device *dev);
 	void (*remove)(struct pcie_device *dev);
 	int (*suspend)(struct pcie_device *dev);
+	int (*suspend_noirq)(struct pcie_device *dev);
 	int (*resume_noirq)(struct pcie_device *dev);
 	int (*resume)(struct pcie_device *dev);
 	int (*runtime_suspend)(struct pcie_device *dev);
@@ -114,10 +115,12 @@ static inline bool pcie_pme_no_msi(void)
 }
 
 void pcie_pme_interrupt_enable(struct pci_dev *dev, bool enable);
+void pcie_pme_d3_abort(struct pci_dev *dev);
 #else /* !CONFIG_PCIE_PME */
 static inline void pcie_pme_disable_msi(void) {}
 static inline bool pcie_pme_no_msi(void) { return false; }
 static inline void pcie_pme_interrupt_enable(struct pci_dev *dev, bool en) {}
+static inline void pcie_pme_d3_abort(struct pci_dev *dev) {}
 #endif /* !CONFIG_PCIE_PME */
 
 struct device *pcie_port_find_device(struct pci_dev *dev, u32 service);
diff --git a/include/linux/pci.h b/include/linux/pci.h
index ce86b62546911..5a5a31bfde732 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -438,6 +438,7 @@ struct pci_dev {
 	unsigned int	clear_retrain_link:1;	/* Need to clear Retrain Link
 						   bit manually */
 	unsigned int	no_bw_notif:1;	/* BW notifications may cause issues */
+	unsigned int	no_d3_pme_irq:1; /* Disable PME interrupt while in D3 */
 	unsigned int	d3hot_delay;	/* D3hot->D0 transition time in ms */
 	unsigned int	d3cold_delay;	/* D3cold->D0 transition time in ms */
 

-- 
2.53.0

