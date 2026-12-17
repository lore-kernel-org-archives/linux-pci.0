Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484986;
	b=vXg5/xhn24mBfGo25cAdWGRF2PaCHTQsiVNCammdsZ2qLBPpWG6MtCZ8/1VK/0Rlmm+B
	 sJHPfH9fAP72YE2Vdl4KyNlSgYodg7WR953ZLCwq6brW3usBFt2EUeJZmLdNxrVjs2Azc
	 OlhwbD8t48/ow0y8uNTv04Lt5MWre3RBKlHNyaHgH6Mzd9EIpEIOjscl/P1dVGV6KGAk1
	 +kRdG0lzv9IMikjvbpTvI53Zz9mnO562SslsXXRzosMY3TwwEqpjcV/CFu9iccLqgqi+g
	 Y8vDIsedDQBY+hru0Jes5wHew8u+vJTCs6j4c6V/TyT5/5OtjuCrUAUVwU31qf3+yWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=EaDXE3wYhUK574sr2/ZL4QIJMUgluN7BMfCbb6eUh5M=;
	b=MI7tl0RgeAJPRJjALvfBipnezmuszaB54y0w4Bejs3D08ap/lJV7qC0OIcJ9nP+JOH4m
	 TwpIpJwQySr0fpUzpcNyxm57ALYENgxaCPUjnBxh8+PXOnBiPY9WNGRLgSEttlfdWkmZf
	 6lye2vmq6wx8epgMatm+s4aBVLojEUYLikGMHRP0zYCHAu5/Z7IKCOZWyPK27Ys73/fQM
	 NEDgK5VISd1lHYLlIIDqVCIFmAMIX3WbM7SVVF4O2Lx7KaQXawI1BCyABk8nBDWoHDehS
	 xeSJmP5nSYGXI80hAonH551nKQ+/G5CRc7YiOZ+eubKlmrqWaa4RgxtPI/EBsLWMvbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jxYvFc6S;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA774606A320
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 05:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA774606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jxYvFc6S
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so328273a91.3
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 21:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797484985; x=1798089785; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EaDXE3wYhUK574sr2/ZL4QIJMUgluN7BMfCbb6eUh5M=;
        b=jxYvFc6SEmgeggQmIM8w/aqxet9mcPRRo3swknH2nL0T2bu0FImYzk4ti0AcYY9Y7O
         dIrGmuMWShS/RGD039ryQnbWivkMIoVeFsRZbieDtVolk9eUjxEls0aPPfb+4UfqUGQ1
         zWe79oR3EDKJFBWMMJRrKLxjcvINoOK+5bYtqTtkWNxBBcb+oAuk2dxQVUd5iOwnitZ6
         LAcVGsLobaErp9h8ejMp8sIe7zaEEzlq/A47l+Kg4qs7Vyhx5qXOe1FBz5h8YVlHYWao
         s6YRIviV9eCgGkFyO/2GiBR9dVyIKI/QeXzzUIuChlS/kUfFHZuRPRB19n+eInlHiJ/R
         JrSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484985; x=1798089785;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EaDXE3wYhUK574sr2/ZL4QIJMUgluN7BMfCbb6eUh5M=;
        b=WRFyKEgHgFelKANPnlUSmwsVy3j+Ydb0bqElXsKS/4Ni3xVvTnrDFocmWDNoXfUcT3
         tV90xttk+D73BwUo3Al2rNT57OGkxHNbCZ5+U3Ieqjon2DGiaS8ghjcSOj81qwmOeb5+
         BNIfm3rLkljEaaG467aZBTJJvcvEHPqMBuvVKoB+788v1frNRm1/eJJSOFSRGOn+k1d+
         0gjky80Mi9Y3eBb4iA2QjnliYrErkscV02ybDpHxfA5VA2D++F0+5i66cfHFOqj59n61
         IHf6oCu1NjogqkjPmlrjtbw8Z/Q0i4qSblWlVLM4gGTguLtab6QttFwv42e1RyxzVlIO
         XFSw==
X-Forwarded-Encrypted: i=1; AL+hErHeu6rDlWwr/lIeHmuQH6Ez1E9xmYOUJCKHxZ0TirQ3M51jiTEXJPITn/4WgEt3pr6hFoupKM05J9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4T7v9IyUdojq1ab8DzsYQO5prdZUK+acnN6j3Nc+wuaeKo3Rj
	u0tBtIJyz1IW2F9NwlYB7rHDNBaBPt3P30zNSLg9xB8c0u6OoCMblPH51fU4jodQUq0llqLWDdV
	WHOhCIoaWdz/+F1inCwSfd1iplKX7Ew1hQA==
X-Received: from pjbga10.prod.google.com ([2002:a17:90b:38a:b0:3a5:f1d:43a6])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3143:b0:3ab:3437:554f with SMTP id 98e67ed59e1d1-3b9702386bamr590949a91.29.1797484984899;
 Wed, 16 Dec 2026 21:23:04 -0800 (PST)
Date: Thu, 17 Dec 2026 05:23:04 +0000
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
Message-ID: <20261217052303.3309095-2-rathodpriyank@google.com>
Subject: [PATCH] PCI/DPC: Don't act on all-ones register reads when handling
 DPC events
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Lukas Wunner <lukas@wunner.de>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Keith Busch <kbusch@kernel.org>, 
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"

If a DPC-capable port becomes inaccessible, e.g. because the switch it
belongs to was removed, config reads return ~0.  dpc_irq() filters out
an all-ones DPC Status, but other paths act on such values:

- dpc_process_error() decodes ~0 as a containment event with a reserved
  Trigger Reason Extension (DPC Trigger Reason is also only valid while
  DPC Trigger Status is Set; PCIe r7.0 sec 7.9.14.4).  Because it
  returns void, both dpc_handler() and edr_handle_event() still fall
  through to pcie_do_recovery() -> dpc_reset_link() on an inaccessible
  port.

- dpc_wait_rp_inactive() treats ~0 as DPC RP Busy and polls for 1000
  msec.  dpc_reset_link() does not abort on an inaccessible port:
  pcie_wait_for_link() does not abort on ~0, so
  pci_bridge_wait_for_secondary_bus() either treats ~0 as link active
  and stalls ~65.5s in pci_dev_wait() (blocking hot-remove teardown in
  free_irq() under pci_rescan_remove_lock) or returns 0 when the port is
  marked disconnected or has an empty subordinate bus, causing
  dpc_reset_link() to set PCI_DPC_RECOVERED and return
  PCI_ERS_RESULT_RECOVERED (suppressing pciehp link-down handling and
  allowing EDR to report EDR_OST_SUCCESS).

- dpc_process_rp_pio_error() logs and decodes a ~0 RP PIO Status as if
  every RP PIO error occurred and writes ~0 back to it.

- dpc_get_aer_uncorrect_severity() interprets ~0 Uncorrectable Error
  Status/Severity or Device Status as a fatal error and logs bogus AER
  error information.  An all-ones Uncorrectable Error Mask already
  results in no unmasked errors.

- dpc_is_surprise_removal() sees the Surprise Down bit set in a ~0
  Uncorrectable Error Status.

None of these registers can legitimately read ~0 because they contain
RsvdZ or RsvdP bits.  Ignore all-ones values in these paths, return an
error from dpc_process_error() when DPC Status reads ~0 or DPC Trigger
Status is Clear -- clearing PCI_DPC_RECOVERED and waking
dpc_completed_waitqueue so both dpc_handler() and edr_handle_event()
stay synchronized with pci_dpc_recovered() and skip recovery (with EDR
reporting EDR_OST_FAILED) -- and abort dpc_wait_rp_inactive() and
dpc_reset_link() with PCI_ERS_RESULT_DISCONNECT and PCI_DPC_RECOVERED
cleared if DPC Status reads ~0.

Fixes: abdbf4d635a9 ("PCI/DPC: Wait for Root Port busy to clear")
Fixes: f20c4ea49ec4 ("PCI/DPC: Add eDPC support")
Fixes: b09803b5e546 ("PCI/DPC: Use the generic pcie_do_fatal_recovery() path")
Fixes: 9f08a5d896ce ("PCI/DPC: Fix print AER status in DPC event handling")
Fixes: ac1c8e35a326 ("PCI/DPC: Add Error Disconnect Recover (EDR) support")
Fixes: a97396c6eb13 ("PCI: pciehp: Ignore Link Down/Up caused by DPC")
Fixes: 2ae8fbbe1cd4 ("PCI/DPC: Ignore Surprise Down error on hot removal")
Fixes: 641beba41043 ("PCI/DPC: Avoid access to non-existent AER capability")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---

I reproduced this on an arm64 system by making a Switch Downstream
Port's config space inaccessible just as dpc_handler() ran, using a
kernel whose DPC code matches pci/next.  Without this patch, DPC Status
0xffff is decoded as a reserved trigger, pcie_wait_for_link() waits 1s
and recovery is reported as successful.  With it, dpc_handler() returns
in ~20us without attempting recovery.  The RP PIO, RP Busy and EDR paths
were not exercised.

One limitation: an all-ones read can't tell a Port that's gone from one
that's only temporarily unreachable, e.g. behind an ancestor Port that's
itself in DPC.  In that case the child's DPC Trigger Status (RW1CS) stays
Set after the ancestor recovers.  Today dpc_reset_link() only releases
the child if the ancestor happens to recover within the ~1s poll, which
is an unserialized race between the two recoveries; otherwise it stalls
for up to ~65s.  Handling nested containment properly needs overlapping
recoveries to be serialized, which I'm treating as a separate change.

This complements "PCI/EDR: Don't take all-ones DPC Status for a DPC
trigger", which covers the EDR entry check:
https://lore.kernel.org/linux-pci/20261216040921.1060098-1-rathodpriyank@google.com/

 drivers/pci/pci.h      |  2 +-
 drivers/pci/pcie/dpc.c | 59 +++++++++++++++++++++++++++++++-----------
 drivers/pci/pcie/edr.c |  3 ++-
 3 files changed, 47 insertions(+), 17 deletions(-)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 063fd30c93f4..55091399bb03 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -964,7 +964,7 @@ struct rcec_ea {
 void pci_save_dpc_state(struct pci_dev *dev);
 void pci_restore_dpc_state(struct pci_dev *dev);
 void pci_dpc_init(struct pci_dev *pdev);
-void dpc_process_error(struct pci_dev *pdev);
+int dpc_process_error(struct pci_dev *pdev);
 pci_ers_result_t dpc_reset_link(struct pci_dev *pdev);
 bool pci_dpc_recovered(struct pci_dev *pdev);
 unsigned int dpc_tlp_log_len(struct pci_dev *dev);
diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index e030811a43c7..bc94271f34e5 100644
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
@@ -137,8 +140,8 @@ static int dpc_wait_rp_inactive(struct pci_dev *pdev)
 
 pci_ers_result_t dpc_reset_link(struct pci_dev *pdev)
 {
-	pci_ers_result_t ret;
-	u16 cap;
+	pci_ers_result_t ret = PCI_ERS_RESULT_DISCONNECT;
+	u16 cap, status;
 
 	set_bit(PCI_DPC_RECOVERING, &pdev->priv_flags);
 
@@ -148,6 +151,10 @@ pci_ers_result_t dpc_reset_link(struct pci_dev *pdev)
 	 */
 	cap = pdev->dpc_cap;
 
+	pci_read_config_word(pdev, cap + PCI_EXP_DPC_STATUS, &status);
+	if (PCI_POSSIBLE_ERROR(status))
+		goto out;
+
 	/*
 	 * Wait until the Link is inactive, then clear DPC Trigger Status
 	 * to allow the Port to leave DPC.
@@ -155,23 +162,27 @@ pci_ers_result_t dpc_reset_link(struct pci_dev *pdev)
 	if (!pcie_wait_for_link(pdev, false))
 		pci_info(pdev, "Data Link Layer Link Active not cleared in 1000 msec\n");
 
-	if (pdev->dpc_rp_extensions && dpc_wait_rp_inactive(pdev)) {
-		clear_bit(PCI_DPC_RECOVERED, &pdev->priv_flags);
-		ret = PCI_ERS_RESULT_DISCONNECT;
+	if (pdev->dpc_rp_extensions && dpc_wait_rp_inactive(pdev))
+		goto out;
+
+	pci_read_config_word(pdev, cap + PCI_EXP_DPC_STATUS, &status);
+	if (PCI_POSSIBLE_ERROR(status))
 		goto out;
-	}
 
 	pci_write_config_word(pdev, cap + PCI_EXP_DPC_STATUS,
 			      PCI_EXP_DPC_STATUS_TRIGGER);
 
-	if (pci_bridge_wait_for_secondary_bus(pdev, "DPC")) {
-		clear_bit(PCI_DPC_RECOVERED, &pdev->priv_flags);
-		ret = PCI_ERS_RESULT_DISCONNECT;
-	} else {
+	if (pci_bridge_wait_for_secondary_bus(pdev, "DPC"))
+		goto out;
+
+	pci_read_config_word(pdev, cap + PCI_EXP_DPC_STATUS, &status);
+	if (!PCI_POSSIBLE_ERROR(status)) {
 		set_bit(PCI_DPC_RECOVERED, &pdev->priv_flags);
 		ret = PCI_ERS_RESULT_RECOVERED;
 	}
 out:
+	if (ret != PCI_ERS_RESULT_RECOVERED)
+		clear_bit(PCI_DPC_RECOVERED, &pdev->priv_flags);
 	clear_bit(PCI_DPC_RECOVERING, &pdev->priv_flags);
 	wake_up_all(&dpc_completed_waitqueue);
 	return ret;
@@ -185,6 +196,8 @@ static void dpc_process_rp_pio_error(struct pci_dev *pdev)
 	int i;
 
 	pci_read_config_dword(pdev, cap + PCI_EXP_DPC_RP_PIO_STATUS, &status);
+	if (PCI_POSSIBLE_ERROR(status))
+		return;
 	pci_read_config_dword(pdev, cap + PCI_EXP_DPC_RP_PIO_MASK, &mask);
 	pci_err(pdev, "rp_pio_status: %#010x, rp_pio_mask: %#010x\n",
 		status, mask);
@@ -237,12 +250,16 @@ static int dpc_get_aer_uncorrect_severity(struct pci_dev *dev,
 	 */
 	if (pos) {
 		pci_read_config_dword(dev, pos + PCI_ERR_UNCOR_STATUS, &status);
+		if (PCI_POSSIBLE_ERROR(status))
+			return 0;
 		pci_read_config_dword(dev, pos + PCI_ERR_UNCOR_MASK, &mask);
 		status &= ~mask;
 		if (!status)
 			return 0;
 
 		pci_read_config_dword(dev, pos + PCI_ERR_UNCOR_SEVER, &sev);
+		if (PCI_POSSIBLE_ERROR(sev))
+			return 0;
 		status &= sev;
 		if (status)
 			info->severity = AER_FATAL;
@@ -250,6 +267,8 @@ static int dpc_get_aer_uncorrect_severity(struct pci_dev *dev,
 			info->severity = AER_NONFATAL;
 	} else {
 		pcie_capability_read_word(dev, PCI_EXP_DEVSTA, &devsta);
+		if (PCI_POSSIBLE_ERROR(devsta))
+			return 0;
 		if (devsta & PCI_EXP_DEVSTA_FED)
 			info->severity = AER_FATAL;
 		else if (devsta & PCI_EXP_DEVSTA_NFED)
@@ -267,12 +286,18 @@ static int dpc_get_aer_uncorrect_severity(struct pci_dev *dev,
 	return 1;
 }
 
-void dpc_process_error(struct pci_dev *pdev)
+int dpc_process_error(struct pci_dev *pdev)
 {
 	u16 cap = pdev->dpc_cap, status, source, reason, ext_reason;
 	struct aer_err_info info = {};
 
 	pci_read_config_word(pdev, cap + PCI_EXP_DPC_STATUS, &status);
+	if (PCI_POSSIBLE_ERROR(status) ||
+	    !(status & PCI_EXP_DPC_STATUS_TRIGGER)) {
+		clear_bit(PCI_DPC_RECOVERED, &pdev->priv_flags);
+		wake_up_all(&dpc_completed_waitqueue);
+		return PCI_POSSIBLE_ERROR(status) ? -ENODEV : -ENOENT;
+	}
 
 	reason = status & PCI_EXP_DPC_STATUS_TRIGGER_RSN;
 
@@ -313,6 +338,8 @@ void dpc_process_error(struct pci_dev *pdev)
 			dpc_process_rp_pio_error(pdev);
 		break;
 	}
+
+	return 0;
 }
 
 static void pci_clear_surpdn_errors(struct pci_dev *pdev)
@@ -366,7 +393,7 @@ static bool dpc_is_surprise_removal(struct pci_dev *pdev)
 				 &status))
 		return false;
 
-	return status & PCI_ERR_UNC_SURPDN;
+	return !PCI_POSSIBLE_ERROR(status) && (status & PCI_ERR_UNC_SURPDN);
 }
 
 static irqreturn_t dpc_handler(int irq, void *context)
@@ -383,11 +410,13 @@ static irqreturn_t dpc_handler(int irq, void *context)
 	}
 
 	pci_dev_get(pdev);
-	dpc_process_error(pdev);
+	if (dpc_process_error(pdev))
+		goto out;
 
 	/* We configure DPC so it only triggers on ERR_FATAL */
 	pcie_do_recovery(pdev, pci_channel_io_frozen, dpc_reset_link);
 
+out:
 	pci_dev_put(pdev);
 	return IRQ_HANDLED;
 }
diff --git a/drivers/pci/pcie/edr.c b/drivers/pci/pcie/edr.c
index e86298dbbcff..d7adc46a6593 100644
--- a/drivers/pci/pcie/edr.c
+++ b/drivers/pci/pcie/edr.c
@@ -190,7 +190,8 @@ static void edr_handle_event(acpi_handle handle, u32 event, void *data)
 		goto send_ost;
 	}
 
-	dpc_process_error(edev);
+	if (dpc_process_error(edev))
+		goto send_ost;
 	pci_aer_raw_clear_status(edev);
 
 	/*

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
