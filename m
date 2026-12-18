Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626927;
	b=H6PEOFWltlIH+FO95YCa7+bPqJo3klBrs8TkYNM4Lbx791RpS5pmkRhFJBWUSxrs443u
	 liuhYRnTAC18GxaDLWl3eyyoWMuydOqRnDUXriWxtu7ae+0XFhc9LG+G+gH76xoj7U005
	 z2BqSayrp/wx5x7/TPIjqbRwaWdeEXPJYJowLkshuejA0JkOIdppDSY7FkHQUupcxhryN
	 v9/cDWO+i+sqwWDs1hE5fNlpO2xvcAxaED319WZ62lDglAdJ5gtuyXOy5uI/EcMptTdUM
	 JptMWtUKffQ9egvp2Z5MmluVjBekHuw48zcPvq+iA/9J8IAbs9VjqtOvwLnlHF4Glvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OVKCBqLca8CcctBGsV+9Q4JT9qLkrxqtZiprFcTmbmY=;
	b=HZyBKzozrT12KXkLKCdsNBOjcCeQHVDBezFer+wW7oFAZE4ltvl6mQxPbGCJPozueaxz
	 tnQ5VwaPXyVRacICR7Gt1pkJNy16YnlspWeoPaAgE9zJ2CRQ77C4mvhUT2hILfCftcnZo
	 OTdoJ44pFWzMiKBWM2JEYaOd2r2YgrW3lBS2OXQPB4YZ4NI+yWpnIMGkXc+zFZUb9LZTY
	 W+q52Jxx3EQzCeih30HOJJIiJhBAint4HzTj74MiNQimxK5CWweeG+tpVwMeD4X9O7wlV
	 +H6CSzIzNfScnlXSNn8S2JPygp3ZYeWF97XPeRb2kWztl9qIAoDS4HIGiNcFNG4umoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hPKQXAem;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52244606A692
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 20:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52244606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hPKQXAem
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce13c91257dso1625502a12.1
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 12:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797626925; x=1798231725; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OVKCBqLca8CcctBGsV+9Q4JT9qLkrxqtZiprFcTmbmY=;
        b=hPKQXAemEvT+UzbUWCe6udEWqclO83HLO8+EF9GSvx734A6VP35C31cTPvzZIGlNQS
         WqS8Oyzi3reIpB5THJ/dFzb8i3rx0GJql+3P2SoiLjYO0nKIoPFsLyTY6BP2YJ58QKtT
         8XaVoggaztFQS1pWwmUSxLTSWi0RHSg9vCMRQ0wyBA1HvhwVgnLd8k2w9K8W+9r/E/dk
         zSprc8D5jG8P/0zT0nR+qRmmPW/WG2n/LvSiKUTDJetsggpRDVaMLLT2CYJUYpUtWoKn
         WhULgshU2fF6vbypuDLIjEnK9GxwODQxtJObw5lGB0kszXOTGkznhkT/d0HxcWH1D5fP
         o38g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626925; x=1798231725;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OVKCBqLca8CcctBGsV+9Q4JT9qLkrxqtZiprFcTmbmY=;
        b=QNmT1F5t6/9K5IrTY6WhLse8bIQtVmLazK61prH3CM8K8Gu35wnKG01tzYgd2oia1G
         GEaax8TTxMrCtISNDVdQZweUpUn8UlTf1FwvtHRgh8KhGZF0pdbh13ayib/Zap1sJqw5
         EqCtjvEQN2UlcywmB8sxlv3yBN9vrA+1tn+1qFnfm0vxFSvt10wV7lrJyG1rz3lE4okC
         lmHbJgcC9v8JmdOtzkyUkFZSvZUW7KGQ5V1lQQxvNLp4nCKQZvUnUyHxbr6gIk3nhifp
         dnft67MF+VXBIb+DM+oghRwmrEYXxiq3HVEkApTmjR1InkE5hutlJMLsfXIHQUNurPuR
         34PA==
X-Forwarded-Encrypted: i=1; AL+hErEnVT9Ksr9+JtU4UqflmfPFpUGOLki9PIhuzU/QtHOIUgVbvrpYoAa0diWh6h1P9wxwW8wKkuWI3ak=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTN0OSGVvcPmgYf+a+Gi2rRwtS+UmNRPO1Ut6X4so9ZWabG3D9
	8s8O+xxQnY8gdvVSjHP0/jLKBCqbBjS3LWJH2kU0vmyYfHC06Qq3Mg/sEbR8+UH2K3fKJgVwbhQ
	d050d5xhJQkkhWj5F1VAOAx2H9n+hepIWqw==
X-Received: from pjnh20.prod.google.com ([2002:a17:90a:8314:b0:3b0:9fec:fbb4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4f8f:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b96ff8d486mr5661461a91.32.1797626925439;
 Fri, 18 Dec 2026 12:48:45 -0800 (PST)
Date: Fri, 18 Dec 2026 20:48:43 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218204843.2828619-1-rathodpriyank@google.com>
Subject: [PATCH v2] PCI/DPC: Handle containment triggered before port enumeration
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: "Oliver O'Halloran" <oohall@gmail.com>, linux-kernel@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"

While DPC Trigger Status is Set, a Downstream Port holds its LTSSM in
the Disabled state (PCIe r7.0 sec 7.9.14.4).  DPC interrupts are only
generated when DPC is triggered while DPC Interrupt Enable is Set, and
dpc_enable() clears DPC Interrupt Status.  If a port is already in DPC
when Linux enumerates it, e.g. because firmware triggered DPC before
handing control to the OS or because a previous failed dpc_reset_link()
left the port in DPC before the port was removed and its parent bus
rescanned, nothing ever logs or clears DPC Trigger Status, leaving the
Link below the port disabled until reboot.

Handle pre-existing containment synchronously during device capability
initialization, before scanning behind the bridge or binding port
services:

- In pci_dpc_init(), when the OS owns DPC on a Root Port or Switch
  Downstream Port (host->native_dpc && !pcie_ports_disabled), disable
  DPC triggering and interrupts until dpc_probe() binds so containment
  cannot trigger without a handler installed.  If DPC Trigger Status is
  Set, log the containment event (or handle Surprise Down on hot-plug
  ports), wait until Data Link Layer Link Active and DPC RP Busy read
  0b (leaving the port in DPC on timeout per PCIe r7.0 sec 6.2.11),
  clear stale AER, Device Status, and any residual RP PIO Status (which
  may latch while RP Busy drains or during non-RP-PIO triggers), clear
  DPC Trigger Status, and wait for the Link to retrain and satisfy reset
  timing (PCIe r7.0 sec 6.6.1 and 7.9.14.4) unless the Link is disabled
  or slot power is off.
- For Surprise Down on a hot-plug port, avoid both stalling ~2 s in
  pcie_wait_for_link() + pcie_failed_link_retrain() on empty slots and
  missing present/reinserted cards (or racing pciehp_probe() ->
  pcie_init() slot power-off) when returning immediately: when
  PCI_EXP_SLTCTL_IBPD_DISABLE is Set, return immediately if out-of-band
  PCI_EXP_SLTSTA_PDS is already Set; otherwise wait 20 ms for the LTSSM
  to leave Disabled (where in-band presence reads 1b regardless of
  occupancy, PCIe r7.0 Table 4-61) into Detect and run a bounded 100 ms
  poll for PDS, Link Training, or DLLLA before calling
  pcie_wait_for_link().
- In pcie_failed_link_retrain(), bail out when pci_dpc_pending() is
  true so pci_device_add() does not attempt doomed link retraining or
  clear LBMS while DPC still holds the Link disabled before
  pci_dpc_init() runs (if training genuinely fails after DPC clears,
  pcie_wait_for_link() invokes pcie_failed_link_retrain()).
- In pci_aer_init(), defer clearing AER and Device Status when
  pci_dpc_pending() indicates that pci_dpc_init() will handle a
  pre-existing containment event, so AER error details and Surprise Down
  status are preserved for logging and surprise-removal detection and
  cleared afterward (including on wait timeout).
- Guard dpc_process_rp_pio_error() against a NULL pdev->subordinate
  (since pci_dpc_init() runs before the subordinate bus is allocated),
  and check both config read errors and PCI_POSSIBLE_ERROR() across
  dpc_wait_rp_inactive() and the new pre-existing containment helpers.

Releasing pre-existing containment during pci_dpc_init() rather than
asynchronously in dpc_probe() avoids waking a threaded IRQ handler under
forced IRQ threading, avoids racing with port runtime autosuspend or
pciehp enumeration, allows both hot-plug (including power-controlled)
and non-hot-plug ports to enumerate their downstream devices during the
subsequent bridge scan, and avoids re-running pcie_do_recovery() on
pcieport rebind after subordinate devices have already received
pci_channel_io_perm_failure.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Changes in v2:
- dpc_wait_for_presence(): remove the dead t=0 LNKSTA read when
  PCI_EXP_SLTCTL_IBPD_DISABLE is Set.  Fast-path return true if
  out-of-band PCI_EXP_SLTSTA_PDS is already Set; otherwise fall through
  to the 20 ms Detect settle + bounded 100 ms poll for PDS, Link
  Training, or DLLLA.
- Add dpc_clear_rp_pio_status() and call it after dpc_wait_rp_inactive()
  on the non-Surprise-Down path when pdev->dpc_rp_extensions is set, so
  residual RP PIO Status bits latched while RP Busy drains (or during
  non-RP-PIO triggers) do not freeze future RP PIO Header Log / First
  Error Pointer capture.
- Avoid unnecessary capability rescans and only gate on
  pci_dpc_pending() where needed: cache non-zero pdev->dpc_cap in
  pci_dpc_pending(), check pci_dpc_pending() in pci_aer_init() at
  enable: after pci_add_ext_cap_save_buffer(), and check it in
  pcie_failed_link_retrain() only on the pcie_lbms_seen() branch.

Testing:
I verified this patch on both bare-metal hardware and QEMU q35:

1. Bare-metal x86_64 server with an isolated PCIe Root Port (supporting
   RP Extensions, Software Trigger, AER, and Data Link Layer Link Active
   Reporting) connected to a PCIe SATA AHCI endpoint (tested on v1;
   the v2 delta preserves the exact clearing sequence and adds
   post-drain RP PIO Status clearing and IBPD_DISABLE fallback polling):
   - Pre-existing DPC containment: after unbinding and removing the
     endpoint and unbinding the AER and DPC port service drivers, I
     latched DPC containment via DPC Software Trigger (DPC Trigger
     Status=1, DLLLA=0), armed DPC Trigger and Interrupt Enable, removed
     the Root Port via sysfs, and triggered a PCI bus rescan. Without
     this patch, the Root Port remains stuck in containment with the
     link down, disables its memory bridge window as unused, and fails
     to enumerate the downstream endpoint even after dpc_probe() binds.
     With this patch, pci_dpc_init() logs the pre-existing containment
     event, clears DPC Trigger Status, retrains the link (DLLLA=1),
     reassigns the memory bridge window, and allows the downstream
     endpoint to enumerate and bind ahci cleanly (0 warnings or MCEs).
   - Pre-armed DPC Control without trigger: verified via
     /sys/bus/pci_express/drivers_autoprobe=0 that pci_dpc_init() clears
     pre-armed DPC Trigger and Interrupt Enable bits before dpc_probe()
     binds.

2. QEMU q35 (exact v2 commit, CONFIG_PROVE_LOCKING=y,
   CONFIG_DEBUG_ATOMIC_SLEEP=y) with an occupied Root Port (e1000e) and
   an empty hot-plug Root Port using a pci_ops proxy emulating DPC with
   RP Extensions and RP PIO Log Size 4 (11/11 tests passed, 0 splats):
   - Pre-existing AER DLP and RP PIO + RP Busy drain (NULL subordinate),
     RP Busy / DLLLA timeouts leaving DPC Trigger Status Set while
     clearing AER/Device Status, and normal enumeration clearing stale
     Interrupt Status + pre-armed DPC Control.
   - IBPD_DISABLE=1 with PDS=1 fast-path (0 ms wait), IBPD_DISABLE=1
     with PDS=0 and delayed LT/DLLLA (35 ms) on an occupied slot
     (succeeds instead of false-bailing at t=0), and IBPD_DISABLE=1 with
     PDS=0 on an empty slot (bounded ~120 ms exit).
   - RP_PIO_STATUS re-latched during RP_BUSY drain on both RP PIO and
     non-RP-PIO triggers: cleared cleanly after dpc_wait_rp_inactive()
     before releasing DPC Trigger Status.

 drivers/pci/pci.h      |   2 +
 drivers/pci/pcie/aer.c |  11 +-
 drivers/pci/pcie/dpc.c | 284 +++++++++++++++++++++++++++++++++++++----
 drivers/pci/quirks.c   |   2 +
 4 files changed, 270 insertions(+), 29 deletions(-)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 063fd30c93f4..0d287b9807ff 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -964,6 +964,7 @@ struct rcec_ea {
 void pci_save_dpc_state(struct pci_dev *dev);
 void pci_restore_dpc_state(struct pci_dev *dev);
 void pci_dpc_init(struct pci_dev *pdev);
+bool pci_dpc_pending(struct pci_dev *pdev);
 void dpc_process_error(struct pci_dev *pdev);
 pci_ers_result_t dpc_reset_link(struct pci_dev *pdev);
 bool pci_dpc_recovered(struct pci_dev *pdev);
@@ -972,6 +973,7 @@ unsigned int dpc_tlp_log_len(struct pci_dev *dev);
 static inline void pci_save_dpc_state(struct pci_dev *dev) { }
 static inline void pci_restore_dpc_state(struct pci_dev *dev) { }
 static inline void pci_dpc_init(struct pci_dev *pdev) { }
+static inline bool pci_dpc_pending(struct pci_dev *pdev) { return false; }
 static inline bool pci_dpc_recovered(struct pci_dev *pdev) { return false; }
 #endif
 
diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index 1973b6eba6b3..1b2863a461d5 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -438,10 +438,17 @@ void pci_aer_init(struct pci_dev *dev)
 					       dev->aer_cap + PCI_ERR_COR_MASK,
 					       PCI_ERR_COR_ADV_NFAT, 0);
 
-	pci_aer_clear_status(dev);
 enable:
-	if (pcie_aer_is_native(dev))
+	/*
+	 * If OS-owned DPC is already triggered on this port, preserve AER
+	 * and Device Status registers so pci_dpc_init() can inspect and
+	 * clear them when releasing containment.
+	 */
+	if (pcie_aer_is_native(dev) && !pci_dpc_pending(dev)) {
+		if (dev->aer_cap)
+			pci_aer_clear_status(dev);
 		pcie_clear_device_status(dev);
+	}
 
 	if (pci_aer_available())
 		pci_enable_pcie_error_reporting(dev);
diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index e030811a43c7..505d371d9882 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -123,11 +123,14 @@ static int dpc_wait_rp_inactive(struct pci_dev *pdev)
 	u16 cap = pdev->dpc_cap, status;
 
 	pci_read_config_word(pdev, cap + PCI_EXP_DPC_STATUS, &status);
-	while (status & PCI_EXP_DPC_RP_BUSY &&
-					!time_after(jiffies, timeout)) {
+	while (!PCI_POSSIBLE_ERROR(status) &&
+	       (status & PCI_EXP_DPC_RP_BUSY) &&
+	       !time_after(jiffies, timeout)) {
 		msleep(10);
 		pci_read_config_word(pdev, cap + PCI_EXP_DPC_STATUS, &status);
 	}
+	if (PCI_POSSIBLE_ERROR(status))
+		return -ENODEV;
 	if (status & PCI_EXP_DPC_RP_BUSY) {
 		pci_warn(pdev, "root port still busy\n");
 		return -EBUSY;
@@ -210,7 +213,7 @@ static void dpc_process_rp_pio_error(struct pci_dev *pdev)
 	pcie_read_tlp_log(pdev, cap + PCI_EXP_DPC_RP_PIO_HEADER_LOG,
 			  cap + PCI_EXP_DPC_RP_PIO_TLPPREFIX_LOG,
 			  dpc_tlp_log_len(pdev),
-			  pdev->subordinate->flit_mode,
+			  pdev->subordinate && pdev->subordinate->flit_mode,
 			  &tlp_log);
 	pcie_print_tlp_log(pdev, &tlp_log, KERN_ERR, dev_fmt(""));
 
@@ -409,44 +412,271 @@ static irqreturn_t dpc_irq(int irq, void *context)
 	return IRQ_HANDLED;
 }
 
-void pci_dpc_init(struct pci_dev *pdev)
+static bool pci_dpc_is_native(struct pci_dev *pdev)
 {
-	u16 cap;
+	struct pci_host_bridge *host = pci_find_host_bridge(pdev->bus);
+	int type = pci_pcie_type(pdev);
 
-	pdev->dpc_cap = pci_find_ext_capability(pdev, PCI_EXT_CAP_ID_DPC);
-	if (!pdev->dpc_cap)
+	return (type == PCI_EXP_TYPE_ROOT_PORT ||
+		type == PCI_EXP_TYPE_DOWNSTREAM) &&
+	       host->native_dpc && !pcie_ports_disabled;
+}
+
+/**
+ * pci_dpc_pending - whether native DPC will handle a pre-existing trigger
+ * @pdev: PCI device
+ *
+ * Return: true if @pdev is a Downstream Port with OS-owned DPC whose DPC
+ * Trigger Status is Set.  Used during enumeration so pcie_failed_link_retrain()
+ * skips doomed retraining while DPC holds the Link disabled and pci_aer_init()
+ * preserves AER and Device Status registers until pci_dpc_init() logs and
+ * clears the containment event.
+ */
+bool pci_dpc_pending(struct pci_dev *pdev)
+{
+	u16 dpc = pdev->dpc_cap;
+	u16 status;
+
+	if (!pci_dpc_is_native(pdev))
+		return false;
+
+	if (!dpc) {
+		dpc = pci_find_ext_capability(pdev, PCI_EXT_CAP_ID_DPC);
+		if (!dpc)
+			return false;
+		pdev->dpc_cap = dpc;
+	}
+
+	if (pci_read_config_word(pdev, dpc + PCI_EXP_DPC_STATUS, &status) ||
+	    PCI_POSSIBLE_ERROR(status))
+		return false;
+
+	return status & PCI_EXP_DPC_STATUS_TRIGGER;
+}
+
+static bool dpc_wait_for_presence(struct pci_dev *pdev)
+{
+	unsigned long timeout;
+	u16 sltctl, sltsta, lnksta;
+
+	if (pcie_capability_read_word(pdev, PCI_EXP_SLTCTL, &sltctl) ||
+	    PCI_POSSIBLE_ERROR(sltctl))
+		return false;
+
+	/*
+	 * When In-Band PD Disable is Set, Presence Detect State reflects
+	 * out-of-band PRSNT# immediately (PCIe r7.0 sec 7.5.3.10, 7.5.3.11).
+	 * Return immediately if a card is already detected; otherwise fall
+	 * through to poll PDS, Link Training, and DLLLA in case PRSNT# is
+	 * unwired or still mating once the LTSSM leaves Disabled.
+	 */
+	if (sltctl & PCI_EXP_SLTCTL_IBPD_DISABLE) {
+		if (pcie_capability_read_word(pdev, PCI_EXP_SLTSTA, &sltsta) ||
+		    PCI_POSSIBLE_ERROR(sltsta))
+			return false;
+		if (sltsta & PCI_EXP_SLTSTA_PDS)
+			return true;
+	}
+
+	/*
+	 * While DPC holds the LTSSM in Disabled, in-band presence detect
+	 * reads 1b regardless of slot occupancy, then drops to 0b in Detect
+	 * until Receiver Detection moves an occupied slot into Polling
+	 * (PCIe r7.0 Table 4-61).  Give the Port time to enter Detect so an
+	 * empty slot clears PDS, then poll long enough for Detect.Quiet
+	 * (12 ms +50%) and Detect.Active (up to 12 ms +50%) to detect a
+	 * present or reinserted device (PCIe r7.0 sec 4.2.7.1, 6.6.1).
+	 */
+	msleep(20);
+	timeout = jiffies + msecs_to_jiffies(100);
+
+	for (;;) {
+		if (pcie_capability_read_word(pdev, PCI_EXP_SLTSTA, &sltsta) ||
+		    PCI_POSSIBLE_ERROR(sltsta) ||
+		    pcie_capability_read_word(pdev, PCI_EXP_LNKSTA, &lnksta) ||
+		    PCI_POSSIBLE_ERROR(lnksta))
+			return false;
+
+		if ((sltsta & PCI_EXP_SLTSTA_PDS) ||
+		    (lnksta & (PCI_EXP_LNKSTA_DLLLA | PCI_EXP_LNKSTA_LT)))
+			return true;
+
+		if (time_after(jiffies, timeout))
+			return false;
+
+		msleep(20);
+	}
+}
+
+static void dpc_clear_rp_pio_status(struct pci_dev *pdev)
+{
+	u16 cap = pdev->dpc_cap;
+	u32 status;
+
+	if (pci_read_config_dword(pdev, cap + PCI_EXP_DPC_RP_PIO_STATUS,
+				  &status) ||
+	    PCI_POSSIBLE_ERROR(status))
 		return;
 
-	pci_read_config_word(pdev, pdev->dpc_cap + PCI_EXP_DPC_CAP, &cap);
-	if (!(cap & PCI_EXP_DPC_CAP_RP_EXT))
+	if (status)
+		pci_write_config_dword(pdev, cap + PCI_EXP_DPC_RP_PIO_STATUS,
+				       status);
+}
+
+static void dpc_clear_pre_existing_containment(struct pci_dev *pdev)
+{
+	u16 cap = pdev->dpc_cap, status, ctl, lnkctl, sltctl;
+	bool surpdn;
+	u32 sltcap;
+
+	if (!pci_dpc_is_native(pdev))
+		return;
+
+	/*
+	 * Disable DPC triggering and interrupts until dpc_probe() binds so
+	 * containment cannot trigger while no DPC handler is installed.
+	 */
+	if (pci_read_config_word(pdev, cap + PCI_EXP_DPC_CTL, &ctl) ||
+	    PCI_POSSIBLE_ERROR(ctl))
+		return;
+	if (ctl & (PCI_EXP_DPC_CTL_EN_MASK | PCI_EXP_DPC_CTL_INT_EN)) {
+		ctl &= ~(PCI_EXP_DPC_CTL_EN_MASK | PCI_EXP_DPC_CTL_INT_EN);
+		pci_write_config_word(pdev, cap + PCI_EXP_DPC_CTL, ctl);
+	}
+
+	if (pci_read_config_word(pdev, cap + PCI_EXP_DPC_STATUS, &status) ||
+	    PCI_POSSIBLE_ERROR(status))
+		return;
+
+	if (!(status & PCI_EXP_DPC_STATUS_TRIGGER)) {
+		if (status & PCI_EXP_DPC_STATUS_INTERRUPT)
+			pci_write_config_word(pdev, cap + PCI_EXP_DPC_STATUS,
+					      PCI_EXP_DPC_STATUS_INTERRUPT);
+		return;
+	}
+
+	pci_info(pdev, "port already in DPC, status:%#06x\n", status);
+
+	surpdn = dpc_is_surprise_removal(pdev);
+	if (!surpdn)
+		dpc_process_error(pdev);
+
+	if (status & PCI_EXP_DPC_STATUS_INTERRUPT)
+		pci_write_config_word(pdev, cap + PCI_EXP_DPC_STATUS,
+				      PCI_EXP_DPC_STATUS_INTERRUPT);
+
+	/*
+	 * PCIe r7.0 sec 6.2.11 requires leaving the port in DPC until
+	 * Data Link Layer Link Active and DPC RP Busy read 0b.
+	 */
+	if (!pcie_wait_for_link(pdev, false)) {
+		pci_err(pdev, "Data Link Layer Link Active not cleared in 1000 msec\n");
+		goto err_clear_aer;
+	}
+
+	if (pdev->dpc_rp_extensions && dpc_wait_rp_inactive(pdev))
+		goto err_clear_aer;
+
+	if (surpdn) {
+		/*
+		 * Clear AER status unconditionally, matching
+		 * dpc_handle_surprise_removal(), because
+		 * dpc_is_surprise_removal() checks PCI_ERR_UNC_SURPDN
+		 * regardless of native AER ownership.
+		 */
+		pci_aer_raw_clear_status(pdev);
+		pci_clear_surpdn_errors(pdev);
+		if (pcie_aer_is_native(pdev))
+			pcie_clear_device_status(pdev);
+	} else {
+		if (pdev->dpc_rp_extensions)
+			dpc_clear_rp_pio_status(pdev);
+		if (pcie_aer_is_native(pdev)) {
+			pci_aer_clear_status(pdev);
+			pcie_clear_device_status(pdev);
+		}
+	}
+
+	pci_write_config_word(pdev, cap + PCI_EXP_DPC_STATUS,
+			      PCI_EXP_DPC_STATUS_TRIGGER);
+
+	/*
+	 * Wait for the Link to retrain and honor PCIe r7.0 sec 6.6.1 and
+	 * 7.9.14.4 reset timing before scanning the downstream bus, unless
+	 * the Link is disabled, slot power is off, or a hot-plug Surprise
+	 * Down left the slot empty.
+	 */
+	if (pcie_capability_read_word(pdev, PCI_EXP_LNKCTL, &lnkctl) ||
+	    PCI_POSSIBLE_ERROR(lnkctl) || (lnkctl & PCI_EXP_LNKCTL_LD))
+		return;
+
+	if (pcie_capability_read_dword(pdev, PCI_EXP_SLTCAP, &sltcap) ||
+	    PCI_POSSIBLE_ERROR(sltcap))
+		return;
+
+	if (sltcap & PCI_EXP_SLTCAP_PCP) {
+		if (pcie_capability_read_word(pdev, PCI_EXP_SLTCTL, &sltctl) ||
+		    PCI_POSSIBLE_ERROR(sltctl) ||
+		    (sltctl & PCI_EXP_SLTCTL_PCC))
+			return;
+	}
+
+	if (surpdn && !dpc_wait_for_presence(pdev))
+		return;
+
+	pcie_wait_for_link(pdev, true);
+	return;
+
+err_clear_aer:
+	if (pcie_aer_is_native(pdev)) {
+		pci_aer_clear_status(pdev);
+		pcie_clear_device_status(pdev);
+	}
+}
+
+static void dpc_init_rp_extensions(struct pci_dev *pdev)
+{
+	u16 cap, flags;
+
+	if (pci_read_config_word(pdev, pdev->dpc_cap + PCI_EXP_DPC_CAP, &cap) ||
+	    PCI_POSSIBLE_ERROR(cap) || !(cap & PCI_EXP_DPC_CAP_RP_EXT))
 		return;
 
 	pdev->dpc_rp_extensions = true;
 
 	/* Quirks may set dpc_rp_log_size if device or firmware is buggy */
-	if (!pdev->dpc_rp_log_size) {
-		u16 flags;
-		int ret;
+	if (pdev->dpc_rp_log_size)
+		return;
 
-		ret = pcie_capability_read_word(pdev, PCI_EXP_FLAGS, &flags);
-		if (ret)
-			return;
+	if (pcie_capability_read_word(pdev, PCI_EXP_FLAGS, &flags) ||
+	    PCI_POSSIBLE_ERROR(flags))
+		return;
 
-		pdev->dpc_rp_log_size =
-				FIELD_GET(PCI_EXP_DPC_RP_PIO_LOG_SIZE, cap);
-		if (FIELD_GET(PCI_EXP_FLAGS_FLIT, flags))
-			pdev->dpc_rp_log_size += FIELD_GET(PCI_EXP_DPC_RP_PIO_LOG_SIZE4,
-							   cap) << 4;
-
-		if (pdev->dpc_rp_log_size < PCIE_STD_NUM_TLP_HEADERLOG ||
-		    pdev->dpc_rp_log_size > PCIE_STD_MAX_TLP_HEADERLOG + 1) {
-			pci_err(pdev, "RP PIO log size %u is invalid\n",
-				pdev->dpc_rp_log_size);
-			pdev->dpc_rp_log_size = 0;
-		}
+	pdev->dpc_rp_log_size = FIELD_GET(PCI_EXP_DPC_RP_PIO_LOG_SIZE, cap);
+	if (FIELD_GET(PCI_EXP_FLAGS_FLIT, flags))
+		pdev->dpc_rp_log_size += FIELD_GET(PCI_EXP_DPC_RP_PIO_LOG_SIZE4,
+						   cap) << 4;
+
+	if (pdev->dpc_rp_log_size < PCIE_STD_NUM_TLP_HEADERLOG ||
+	    pdev->dpc_rp_log_size > PCIE_STD_MAX_TLP_HEADERLOG + 1) {
+		pci_err(pdev, "RP PIO log size %u is invalid\n",
+			pdev->dpc_rp_log_size);
+		pdev->dpc_rp_log_size = 0;
 	}
 }
 
+void pci_dpc_init(struct pci_dev *pdev)
+{
+	if (!pdev->dpc_cap)
+		pdev->dpc_cap = pci_find_ext_capability(pdev,
+							PCI_EXT_CAP_ID_DPC);
+	if (!pdev->dpc_cap)
+		return;
+
+	dpc_init_rp_extensions(pdev);
+	dpc_clear_pre_existing_containment(pdev);
+}
+
 static void dpc_enable(struct pcie_device *dev)
 {
 	struct pci_dev *pdev = dev->port;
diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index d48c86b0ea34..c312acd920cf 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -114,6 +114,8 @@ int pcie_failed_link_retrain(struct pci_dev *dev)
 	} else if (PCIE_LNKCTL2_TLS2SPEED(oldlnkctl2) == PCIE_SPEED_2_5GT) {
 		return ret;
 	} else if (pcie_lbms_seen(dev, lnksta)) {
+		if (pci_dpc_pending(dev))
+			return ret;
 		pci_info(dev, "broken device, retraining non-functional downstream link at 2.5GT/s\n");
 		ret = pcie_set_target_speed(dev, PCIE_SPEED_2_5GT, false);
 		if (ret)

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
