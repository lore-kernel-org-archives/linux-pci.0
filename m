Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610730;
	b=R/J7ntOkS7iCJYIg4B/IfDp2M0/6OH7LW/h2YNShpmceDAdFLvkkLlRGYPauU5zgEgBh
	 OKrtLsUmuxlH6uERLhXw/GGXPtrDW6cc+WNmuIdaFW5b8foV7Ezho1UcZ7P8/DCILkkiv
	 fD9F+jjhCLGnoyZ72iYypG+RAExN+/Zx+dVxzz3UU7lE/mmj+EjcyN/ZC90imo+Sdr/K0
	 w2pgZH/YZElymOBbun3bsln9OjOHrCRGJO/6+nwup71ClUSdgF+qbexhrKyJsrmJzWyEk
	 1zsdBjXFets1+zsuuGzVZcDMZrrhnW4qzdUO2mph+5DtnEXBxjispTpCpbxUvGfzXRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=beApOHNyZHR2OVlUq9kf8sjLSrhYlSv2/APEsMYHiZY=;
	b=DUJBeN+sEfBHiB6LBZnmsMRbjeW8q72jOZeeT6EzEYFgTylZ6j76PMd6vb4tFKsqiPc1
	 F8B0YkLYIqcHkOGYRh5uWzgIEhHCdyxVyPR321KqBXKJZDI1HGhR/9f0RO1mywdXa0Mfd
	 lQo8a1pUR9Z5nSQZOAWMVeabz46wdaae2h0ZK8iG4eMpTM2T/1NgaJ7tYYqD6QZqX3oQv
	 GsH9T96wF6+9WakYplZbuAQFI6NJO596m/jF7pOEJPMbp+FtwAoDIEqOHuz0xsHBKA+8W
	 R7EV149r58DD2n8AHJnhkah5TJ9vnzj31OPWqgV+n6cIfFPLSQCX2B5zkUDmVE4Ounw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="fTxJ/18t";
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6B3606A333
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 16:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB6B3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fTxJ/18t
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso1507473b3a.2
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 08:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797610729; x=1798215529; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=beApOHNyZHR2OVlUq9kf8sjLSrhYlSv2/APEsMYHiZY=;
        b=fTxJ/18tDHHHw1C4lq/fQeponQt+k1mYueA/mt4rtbCse9SZrGaCYVYLnoTS+i3/bO
         lt04WMTBuKo0k4YCQ9RxDY+cZtvqn9J13jn5ZsMEd48zKQZ/aFMMoOjRfxBcI4/G8uFt
         9rELR+H8vNnnvMWr0x9M/uiH1FxmMJV37R6XHrdpt/AKCtvBxID5VGkehsmbtG6EWU5Y
         +hjP286ccYdMCBLEoG5Q0QtwHa7t80O/BHvECbAhSbETm43KsVhUO/BIFUxxOFO9tp4b
         xt62JqF2YAdK8GsgSe7OUjiYuU2E56luDJ4R1oefmEIphqXcr/iumMA4Ozx5OTFWx5oj
         MBJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610729; x=1798215529;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=beApOHNyZHR2OVlUq9kf8sjLSrhYlSv2/APEsMYHiZY=;
        b=ALp0cdIm01VJ3GGceaJ10XMR+SAiTO30Eg6XP1UAkiOfLGziUFWiRfrbvSsyVxsMQA
         eiwk9W2y7r3cjCU8kH6lEgsN9QfKwRd0lv4JaV+RRnLqhI2Vi1r2gqhOxcx9ATD67D0n
         uwSoqaOUtc1PWPq9njLl/6FTyUFe7xqgwziiZUhZ4hupiHnSKNTh7UIQEPaKwvvICsq6
         7GNL2EyAL3UUhWicORiXFK/zCJB35FSzsXehc0c7Y9zusEBrActIrrcFoQICsXzfzqhq
         c/slkH6+kFk7JUu4iBBfJ/qiOnPGWEloPnaOQL3Ny+2k6ncQpoNYMpHuWGKMrPf6bBzv
         LBZQ==
X-Forwarded-Encrypted: i=1; AL+hErG9t2cw8mgVg8v3XFVh5NXT67n5gzCYGamLIGJs+xsU88bGY7ZWxv3Z7OmmeOCrSJAYIqQeMwTjHVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEM7DiF1FDd78y0Wr/9OeUDgXwokt3tV2Dul23N0sRGBXQJHl7Q
	Eo6n17Z+om9XNgN+nS/GixMeunygcr3W1VgnPMNzwRcLTLqiMMA4iKx/6OH9+ii4koK6Uii+4EB
	G1D3ZSLXAA0LSI14dLt1zhvViUbzJZQdwjw==
X-Received: from pfbfd5.prod.google.com ([2002:a05:6a00:2e85:b0:8b5:d577:733d])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:a28:b0:8e1:fed0:8418 with SMTP id d2e1a72fcca58-8f20dbe524fmr4743163b3a.6.1797610728731;
 Fri, 18 Dec 2026 08:18:48 -0800 (PST)
Date: Fri, 18 Dec 2026 16:18:48 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218161848.1123809-1-rathodpriyank@google.com>
Subject: [PATCH] PCI/DPC: Handle containment triggered before port enumeration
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
  clear stale AER/Device Status and DPC Trigger Status, and wait for the
  Link to retrain and satisfy reset timing (PCIe r7.0 sec 6.6.1 and
  7.9.14.4) unless the Link is disabled or slot power is off.
- For Surprise Down on a hot-plug port, avoid both stalling ~2 s in
  pcie_wait_for_link() + pcie_failed_link_retrain() on empty slots and
  missing present/reinserted cards (or racing pciehp_probe() ->
  pcie_init() slot power-off) when returning immediately: check out-of-band
  PCI_EXP_SLTSTA_PDS immediately when PCI_EXP_SLTCTL_IBPD_DISABLE is Set,
  or wait 20 ms for the LTSSM to leave Disabled (where in-band presence
  reads 1b regardless of occupancy, PCIe r7.0 Table 4-61) into Detect and
  run a bounded 100 ms poll for PDS, Link Training, or DLLLA before
  calling pcie_wait_for_link().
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
Notes:
I verified this patch on both bare-metal hardware and QEMU q35:

1. Bare-metal x86_64 server with an isolated PCIe Root Port (supporting
   RP Extensions, Software Trigger, AER, and Data Link Layer Link Active
   Reporting) connected to a PCIe SATA AHCI endpoint:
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

2. QEMU q35 (exact commit, CONFIG_PROVE_LOCKING=y,
   CONFIG_DEBUG_ATOMIC_SLEEP=y) with an occupied Root Port (e1000e) and
   an empty hot-plug Root Port using a pci_ops proxy emulating DPC with
   RP Extensions and RP PIO Log Size 4:
   - Pre-existing AER DLP and RP PIO + RP Busy drain: pci_aer_init()
     defers clearing AER/Device Status; pci_dpc_init() logs the
     preserved error safely with NULL pdev->subordinate, waits for
     DLLLA=0 and RP Busy=0, clears AER/Device Status and DPC Trigger
     Status, retrains the link, and enumerates e1000e cleanly.
   - Pre-existing Surprise Down on an empty hot-plug slot (PDS=0, SURPDN
     Set): clears SURPDN and DPC Trigger Status and exits via
     dpc_wait_for_presence() (~129 ms) without stalling in
     pcie_wait_for_link(true).
   - RP Busy and DLLLA timeouts (~1000 ms): leaves DPC Trigger Status
     Set per PCIe r7.0 sec 6.2.11 while still clearing deferred AER and
     Device Status registers.
   - Non-contained port with stale DPC Interrupt Status and pre-armed
     DPC Control: clears both before dpc_probe() binds, with 0 warnings
     or lockdep splats.

Note on overlap: the two defensive guards in dpc_wait_rp_inactive() and
dpc_process_rp_pio_error() overlap with my separate standalone patches
("PCI/DPC: Avoid NULL pointer dereference if Root Port has no subordinate
bus" and "PCI/DPC: Don't act on all-ones register reads when handling DPC
events"); I am happy to rebase this patch on top of them if preferred.

 drivers/pci/pci.h      |   2 +
 drivers/pci/pcie/aer.c |  13 ++-
 drivers/pci/pcie/dpc.c | 253 ++++++++++++++++++++++++++++++++++++-----
 drivers/pci/quirks.c   |   3 +-
 4 files changed, 241 insertions(+), 30 deletions(-)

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
index 1973b6eba6b3..3c61ef80b111 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -401,6 +401,7 @@ void pci_restore_aer_state(struct pci_dev *dev)
 
 void pci_aer_init(struct pci_dev *dev)
 {
+	bool clear_status;
 	int n;
 
 	if (!pci_is_pcie(dev))
@@ -415,6 +416,13 @@ void pci_aer_init(struct pci_dev *dev)
 	ratelimit_state_init(&dev->aer_info->nonfatal_ratelimit,
 			     DEFAULT_RATELIMIT_INTERVAL, DEFAULT_RATELIMIT_BURST);
 
+	/*
+	 * If OS-owned DPC is already triggered on this port, preserve AER
+	 * and Device Status registers so pci_dpc_init() can inspect and
+	 * clear them when releasing containment.
+	 */
+	clear_status = pcie_aer_is_native(dev) && !pci_dpc_pending(dev);
+
 	dev->aer_cap = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_ERR);
 	if (!dev->aer_cap)
 		goto enable;
@@ -438,9 +446,10 @@ void pci_aer_init(struct pci_dev *dev)
 					       dev->aer_cap + PCI_ERR_COR_MASK,
 					       PCI_ERR_COR_ADV_NFAT, 0);
 
-	pci_aer_clear_status(dev);
+	if (clear_status)
+		pci_aer_clear_status(dev);
 enable:
-	if (pcie_aer_is_native(dev))
+	if (clear_status)
 		pcie_clear_device_status(dev);
 
 	if (pci_aer_available())
diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index e030811a43c7..0e9af13ea82d 100644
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
 
@@ -409,44 +412,240 @@ static irqreturn_t dpc_irq(int irq, void *context)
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
+	u16 dpc, status;
+
+	if (!pci_dpc_is_native(pdev))
+		return false;
+
+	dpc = pdev->dpc_cap ?: pci_find_ext_capability(pdev, PCI_EXT_CAP_ID_DPC);
+	if (!dpc)
+		return false;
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
+	 * out-of-band PRSNT# immediately (PCIe r7.0 sec 7.5.3.11).
+	 */
+	if (sltctl & PCI_EXP_SLTCTL_IBPD_DISABLE) {
+		if (pcie_capability_read_word(pdev, PCI_EXP_SLTSTA, &sltsta) ||
+		    PCI_POSSIBLE_ERROR(sltsta) ||
+		    pcie_capability_read_word(pdev, PCI_EXP_LNKSTA, &lnksta) ||
+		    PCI_POSSIBLE_ERROR(lnksta))
+			return false;
+
+		return (sltsta & PCI_EXP_SLTSTA_PDS) ||
+		       (lnksta & (PCI_EXP_LNKSTA_DLLLA | PCI_EXP_LNKSTA_LT));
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
+static void dpc_clear_pre_existing_containment(struct pci_dev *pdev)
+{
+	u16 cap = pdev->dpc_cap, status, ctl, lnkctl, sltctl;
+	bool surpdn;
+	u32 sltcap;
+
+	if (!pci_dpc_is_native(pdev))
 		return;
 
-	pci_read_config_word(pdev, pdev->dpc_cap + PCI_EXP_DPC_CAP, &cap);
-	if (!(cap & PCI_EXP_DPC_CAP_RP_EXT))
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
+		pci_aer_raw_clear_status(pdev);
+		pci_clear_surpdn_errors(pdev);
+		if (pcie_aer_is_native(pdev))
+			pcie_clear_device_status(pdev);
+	} else if (pcie_aer_is_native(pdev)) {
+		pci_aer_clear_status(pdev);
+		pcie_clear_device_status(pdev);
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
+	pdev->dpc_cap = pci_find_ext_capability(pdev, PCI_EXT_CAP_ID_DPC);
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
index d48c86b0ea34..da3ec2eab569 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -100,7 +100,8 @@ int pcie_failed_link_retrain(struct pci_dev *dev)
 	int ret = -ENOTTY;
 
 	if (!pci_is_pcie(dev) || !pcie_downstream_port(dev) ||
-	    !pcie_cap_has_lnkctl2(dev) || !dev->link_active_reporting)
+	    !pcie_cap_has_lnkctl2(dev) || !dev->link_active_reporting ||
+	    pci_dpc_pending(dev))
 		return ret;
 
 	speed_cap = pcie_get_speed_cap(dev);

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
