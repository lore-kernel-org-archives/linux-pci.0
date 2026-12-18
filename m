Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610741;
	b=M5BzOSRKQK8qSNWENF4gWXrhNWWmXNdnvWOobiYMl4HksFoZSoeWIDCyUiq0Chr0xODZ
	 njG4m+wgqHHpVUUjY1VYWL3JeqskB8q6h5QL2BuSZW8lhINlAogVxgDgf1YA7X858Ec7K
	 vioK963dz6g8J2gmDWHUOSc/IAM8vsiCe5y/5YJwI6X3pt2isA4urEy9f2WyeIbADwzFk
	 xini7OgV31UBwKd5gcI/Y+GNL3+t+FB3Kyb/tDZM7OvFUS0Q3ZQKxDLwU/gCdHCcxUceX
	 0Ut1zdQAzmP3CIPWBnLDyjRnTlsmfhj2R8TRdrRk2iWAbgx2EPVCgLMkFP+eLCNowaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=NNf595GsgSKfz42NCwlQNUiXdb/IKHWxTZFg+6lSb9Y=;
	b=S6QFGo2qdKcjhLdMKFxE/NZIF+Ylm4xuQIlR+OPA1bJ95HGkjpTfj5ewGIrytfhzxD/S
	 AxponOCinWovB5lXBWlut31jNDe5CN+aPTU5CpTnyn7ZdLqFx6cIx6ddTcX4Sj7bHDdW8
	 zFHnlcmeiV8EwMtD3NEuFEhBvu3to2WSMPuiKSAQW+GPNjXLalENejngZqNtgk7Wannr5
	 N+j41xoChrPAUTwFnHJaUKZrKWr2+o0B15A6w3f38hez0kbSscrIqIdn0SSU1a5ppYWzH
	 pP8vJx3dq5uJC5CHonufWaMCyRXOXIGL9zd4TM2NG5X5F3wAMCqzqodCghD3OUuwwvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ctwzsGFH;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72AE0606A32D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 16:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72AE0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ctwzsGFH
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b95f6de924so2283794a91.0
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 08:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797610741; x=1798215541; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNf595GsgSKfz42NCwlQNUiXdb/IKHWxTZFg+6lSb9Y=;
        b=ctwzsGFHOnmA1YEIugaODyUk9PksuvZyo8Aij5qEp4uQpd/51wOEHOaguIoIIr85I2
         WcjTqmkRIhvTYfojbeKea9p413i3mQe+/IEp3AcxSwYpTWdl3wQilamq97XVKtMqC0X0
         jQOSfcHHvMoTO61mTw6MXnBou7VBkJvjWW5gk/fl/ULtz+7Z8Xlh2W3C5Ghu+BZALkSW
         vqkmkuXMN/8rE73OHqfNIPPg52N7aT7axAY96ZQ/2af/ecYeSQ8Boep3DC0nO1sm6uJX
         +7biyVVUL45wHSNfkX7VDm6lpEICCxvIAUYytW+dqtQeQQC7YYvSeKSuu7/jUFq07g/m
         6J1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610741; x=1798215541;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NNf595GsgSKfz42NCwlQNUiXdb/IKHWxTZFg+6lSb9Y=;
        b=ELU9ZaC0kR8T3IsQrGV4f66r8u18C187cyonf4adlQPIcRPHUwchOYKJXBHKDkoTVq
         1I1pfCSCy5Gvukc0S8+exXFT+DYdoU7p3lvUEk2BqTC0glTghhFtGmP9KWj+l32vEqPb
         sxVQLBm/GU8z8IGM4eP3hdEo3B41vdqV0Er54/WYweTmkS5YYzfcl0EQbUjg4lo7GgVV
         HUr6vhxzxJPv4t+JEgwbE0WbcV0b/sVN6LbS2YOVbN+ksYAHCvnaMm5RA34RDgAmyiPa
         bR5OvEvmWODLgU/n14EFtugE4BcAADHSp/JnDaJKVgBaSv6QjXRHJSMn0Dya94Kq4T5h
         aFag==
X-Forwarded-Encrypted: i=1; AL+hErFx9pw+WCbqPIATYplyjYmaGH0MVtTY4ExLEC9/lTgprTmm9Q/366zNssRVM40O+amzuz6zWGMjLg4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7CESABv3yN87p9xOpGIkZykAo2YlGXSohDRJU2sXohOJr0gVU
	6OwJR6a09Dw8jLF0pHHYm4ACIy3+qu4CXihGerL2GyGlD/2qkuIm51W2kEACBqXpqB44IAVNLeq
	yPGKD7T1FY+jVek/Qyd9WFIPylGHSFuAbUw==
X-Received: from pjps5.prod.google.com ([2002:a17:90a:a105:b0:3b4:3183:3616])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:524d:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b98f67339cmr2199560a91.20.1797610740548;
 Fri, 18 Dec 2026 08:19:00 -0800 (PST)
Date: Fri, 18 Dec 2026 16:18:49 +0000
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
Message-ID: <20261218161849.1123932-1-rathodpriyank@google.com>
Subject: [PATCH] PCI/ERR: Don't report recovery of devices disconnected before resume
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: "Oliver O'Halloran" <oohall@gmail.com>, Sinan Kaya <okaya@kernel.org>, Keith Busch <kbusch@kernel.org>, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"

If a device is disconnected (error_state pci_channel_io_perm_failure) or
removed from the bus after error_detected() was broadcast, e.g. because
of a concurrent surprise or safe removal, report_resume() either cannot
move it back to pci_channel_io_normal or never sees it at all.  In the
former case, report_resume() silently skips ->resume() while still
emitting a PCI_ERS_RESULT_RECOVERED uevent and leaving the driver in the
frozen state it entered in error_detected(); in both cases,
pcie_do_recovery() still logs and returns success, causing
edr_handle_event() to report EDR_OST_SUCCESS to firmware even though the
hierarchy was disconnected or removed.

- Track the number of devices visited in report_error_detected().
- In pci_walk_bridge(), only fall back to invoking the callback on bridge
  itself when !pci_is_bridge(bridge) (RCEC or RCiEP).  Otherwise a
  concurrent safe removal that clears bridge->subordinate causes
  pci_walk_bridge() to invoke report_resume() on the removed bridge,
  incrementing the resumed count and emitting a spurious RECOVERED uevent.
- In report_resume(), skip devices already marked PCI_DEV_REMOVED.  When
  pci_dev_set_io_state() fails because the device is disconnected, deliver
  error_detected(pci_channel_io_perm_failure) to the driver, emit a
  PCI_ERS_RESULT_DISCONNECT uevent, and count resumed versus disconnected
  devices.
- Treat recovery as failed if bridge itself is disconnected or marked
  PCI_DEV_REMOVED (even if report_resume() raced ahead of surprise removal
  and visited a child first), or if no devices were resumed even though
  devices were visited in error_detected() or disconnected before resume
  or the error source is a subordinate device (dev != bridge).  Empty
  active ports keep their existing behavior.  When recovery fails, log and
  return PCI_ERS_RESULT_DISCONNECT so edr_handle_event() reports
  EDR_OST_FAILED to firmware.
- On fatal recovery (state == pci_channel_io_frozen), if recovery failed
  after report_resume() and host->native_aer is set, also call
  pci_aer_clear_fatal_status(dev) so sticky fatal error bits on an active
  error-reporting Port are not left latched for subsequent AER
  interrupts.  Restricting this to pci_channel_io_frozen avoids clearing
  a concurrently latched fatal error during non-fatal recovery.
- If bridge remains active and surviving siblings were resumed while
  others disconnected, keep returning PCI_ERS_RESULT_RECOVERED (logging
  the disconnected count) so edr_handle_event() still clears
  PCI_EXP_DEVSTA on the active Port and reports EDR_OST_SUCCESS rather
  than telling firmware recovery failed while surviving downstream devices
  are running live I/O.  The remaining devices have already been resumed
  at this point, so the failed: path, which notifies all devices of a
  permanent failure, is not taken.

Fixes: a6bd101b8f84 ("PCI: Unify device inaccessible")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Notes:
I verified this patch on both bare-metal hardware and QEMU q35:

1. Bare-metal x86_64 server with an isolated PCIe Root Port (supporting
   DPC Software Trigger, RP Extensions, and native AER) connected to an
   NVMe SSD bound to the nvme driver, capturing kernel uevents via
   udevadm monitor and recovery traces via ftrace function_graph. After
   triggering DPC containment via DPC Software Trigger:
   - Control (normal recovery): succeeds unchanged on both base and
     patched kernels (nvme resets and resumes,
     ERROR_EVENT=SUCCESSFUL_RECOVERY is emitted, and I/O continues).
   - Pure userspace removal of the NVMe endpoint via sysfs during
     dpc_reset_link() (after report_error_detected() visited the
     endpoint, leaving 0 devices for report_resume()): without this
     patch, pcie_do_recovery() falsely logs "device recovery successful"
     and returns PCI_ERS_RESULT_RECOVERED; with this patch, it clears
     fatal AER status on the Root Port, logs "device recovery failed",
     and returns PCI_ERS_RESULT_DISCONNECT.
   - Marking the NVMe endpoint disconnected (pci_channel_io_perm_failure)
     right after dpc_reset_link() returns and before report_resume()
     runs (via a kretprobe test module): without this patch,
     report_resume() skips ->resume() without notifying nvme of
     permanent failure, still emits ERROR_EVENT=SUCCESSFUL_RECOVERY
     (DEVICE_ONLINE=1), skips pci_aer_clear_fatal_status(), and returns
     PCI_ERS_RESULT_RECOVERED; with this patch, report_resume() invokes
     nvme's error_detected(pci_channel_io_perm_failure), emits
     ERROR_EVENT=FAILED_RECOVERY (DEVICE_ONLINE=0), clears fatal AER
     status on the Root Port, logs "device recovery failed", and returns
     PCI_ERS_RESULT_DISCONNECT (0 warnings or MCEs).

2. QEMU q35 (exact commit, pcie_ports=native, CONFIG_PROVE_LOCKING=y,
   CONFIG_DEBUG_ATOMIC_SLEEP=y) with fatal AER (MALF_TLP) injection:
   - Single endpoint disconnected before report_resume(), bridge
     safe-removed (bridge->subordinate == NULL, PCI_DEV_REMOVED set),
     endpoint marked PCI_DEV_REMOVED, partial 1-of-2 sibling disconnect
     ("device recovery successful (1 disconnected)"), and normal fatal
     AER recovery on stock e1000e all passed with 0 lockdep or
     atomic-sleep warnings.

Note on overlap: this patch touches drivers/pci/pcie/err.c alongside my
separate 4-patch PCI/ERR recovery series ("PCI/ERR: Release pci_bus_sem
around error recovery callbacks", etc.); I am happy to rebase it on top
of that series if preferred.

 drivers/pci/pcie/err.c | 87 +++++++++++++++++++++++++++++++++++-------
 1 file changed, 73 insertions(+), 14 deletions(-)

diff --git a/drivers/pci/pcie/err.c b/drivers/pci/pcie/err.c
index a450146fb285..3b5897bcb3f8 100644
--- a/drivers/pci/pcie/err.c
+++ b/drivers/pci/pcie/err.c
@@ -50,9 +50,14 @@ static pci_ers_result_t merge_result(enum pci_ers_result orig,
 	return orig;
 }
 
+struct pci_ers_detect_data {
+	pci_ers_result_t status;
+	unsigned int visited;
+};
+
 static int report_error_detected(struct pci_dev *dev,
 				 pci_channel_state_t state,
-				 enum pci_ers_result *result)
+				 struct pci_ers_detect_data *detect)
 {
 	struct pci_driver *pdrv;
 	pci_ers_result_t vote;
@@ -85,7 +90,8 @@ static int report_error_detected(struct pci_dev *dev,
 		vote = err_handler->error_detected(dev, state);
 	}
 	pci_uevent_ers(dev, vote);
-	*result = merge_result(*result, vote);
+	detect->status = merge_result(detect->status, vote);
+	detect->visited++;
 	device_unlock(&dev->dev);
 	return 0;
 }
@@ -169,21 +175,45 @@ static int report_slot_reset(struct pci_dev *dev, void *data)
 	return 0;
 }
 
+struct pci_ers_resume_data {
+	unsigned int resumed;
+	unsigned int disconnected;
+};
+
 static int report_resume(struct pci_dev *dev, void *data)
 {
+	struct pci_ers_resume_data *resume = data;
 	struct pci_driver *pdrv;
 	const struct pci_error_handlers *err_handler;
 
 	device_lock(&dev->dev);
 	pdrv = dev->driver;
-	if (!pci_dev_set_io_state(dev, pci_channel_io_normal) ||
-	    !pdrv || !pdrv->err_handler || !pdrv->err_handler->resume)
+	if (test_bit(PCI_DEV_REMOVED, &dev->priv_flags))
+		goto unlock;
+	if (!pci_dev_set_io_state(dev, pci_channel_io_normal)) {
+		/*
+		 * The device has been disconnected, e.g. by a concurrent
+		 * surprise removal.  It will not get ->resume(), so tell
+		 * its driver instead of leaving it in the frozen state.
+		 */
+		if (pdrv && pdrv->err_handler &&
+		    pdrv->err_handler->error_detected)
+			pdrv->err_handler->error_detected(dev,
+						pci_channel_io_perm_failure);
+		pci_uevent_ers(dev, PCI_ERS_RESULT_DISCONNECT);
+		resume->disconnected++;
+		goto unlock;
+	}
+
+	resume->resumed++;
+	if (!pdrv || !pdrv->err_handler || !pdrv->err_handler->resume)
 		goto out;
 
 	err_handler = pdrv->err_handler;
 	err_handler->resume(dev);
 out:
 	pci_uevent_ers(dev, PCI_ERS_RESULT_RECOVERED);
+unlock:
 	device_unlock(&dev->dev);
 	return 0;
 }
@@ -198,17 +228,19 @@ static int report_resume(struct pci_dev *dev, void *data)
  * any bridged devices on buses under this bus.  Call the provided callback
  * on each device found.
  *
- * If the device provided has no subordinate bus, e.g., an RCEC or RCiEP,
- * call the callback on the device itself.
+ * If the device provided is not a bridge, e.g., an RCEC or RCiEP, call
+ * the callback on the device itself.
  */
 static void pci_walk_bridge(struct pci_dev *bridge,
 			    int (*cb)(struct pci_dev *, void *),
 			    void *userdata)
 {
-	if (bridge->subordinate)
-		pci_walk_bus(bridge->subordinate, cb, userdata);
-	else
+	if (pci_is_bridge(bridge)) {
+		if (bridge->subordinate)
+			pci_walk_bus(bridge->subordinate, cb, userdata);
+	} else {
 		cb(bridge, userdata);
+	}
 }
 
 pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
@@ -217,8 +249,13 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 {
 	int type = pci_pcie_type(dev);
 	struct pci_dev *bridge;
-	pci_ers_result_t status = PCI_ERS_RESULT_CAN_RECOVER;
+	pci_ers_result_t status;
 	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
+	struct pci_ers_detect_data detect = {
+		.status = PCI_ERS_RESULT_CAN_RECOVER,
+	};
+	struct pci_ers_resume_data resume = {};
+	bool failed;
 
 	/*
 	 * If the error was detected by a Root Port, Downstream Port, RCEC,
@@ -241,9 +278,10 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 
 	pci_dbg(bridge, "broadcast error_detected message\n");
 	if (state == pci_channel_io_frozen)
-		pci_walk_bridge(bridge, report_frozen_detected, &status);
+		pci_walk_bridge(bridge, report_frozen_detected, &detect);
 	else
-		pci_walk_bridge(bridge, report_normal_detected, &status);
+		pci_walk_bridge(bridge, report_normal_detected, &detect);
+	status = detect.status;
 
 	if (status == PCI_ERS_RESULT_CAN_RECOVER) {
 		status = PCI_ERS_RESULT_RECOVERED;
@@ -269,7 +307,17 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 		goto failed;
 
 	pci_dbg(bridge, "broadcast resume message\n");
-	pci_walk_bridge(bridge, report_resume, &status);
+	pci_walk_bridge(bridge, report_resume, &resume);
+
+	/*
+	 * Recovery failed if the bridge itself is disconnected or removed, or
+	 * if no devices were resumed even though devices were present when
+	 * recovery started (or were disconnected before resume).
+	 */
+	failed = pci_dev_is_disconnected(bridge) ||
+		 test_bit(PCI_DEV_REMOVED, &bridge->priv_flags) ||
+		 (!resume.resumed &&
+		  (resume.disconnected || detect.visited || dev != bridge));
 
 	/*
 	 * If we have native control of AER, clear error status in the device
@@ -281,11 +329,22 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 		pcie_capability_write_word(dev, PCI_EXP_DEVSTA,
 					   PCI_EXP_DEVSTA_UNC_MASK);
 		pci_aer_clear_nonfatal_status(dev);
+		if (failed && state == pci_channel_io_frozen)
+			pci_aer_clear_fatal_status(dev);
 	}
 
 	pci_walk_bridge(bridge, pci_pm_runtime_put, NULL);
 
-	pci_info(bridge, "device recovery successful\n");
+	if (failed) {
+		pci_info(bridge, "device recovery failed\n");
+		return PCI_ERS_RESULT_DISCONNECT;
+	}
+
+	if (resume.disconnected)
+		pci_info(bridge, "device recovery successful (%u disconnected)\n",
+			 resume.disconnected);
+	else
+		pci_info(bridge, "device recovery successful\n");
 	return status;
 
 failed:

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
