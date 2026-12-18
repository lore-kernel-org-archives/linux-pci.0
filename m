Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626928;
	b=4aql5WJuN7EXk/qj89pLyC4O32nKcSW7C3n6j0K0ab+j+sydA9uR/xkMZQ2VtoPjvvAn
	 1Y55MLweLz1nNNrhP4ZlOYWv+DZkvdI3reyQcGR9AT5UnYWsCl4ig3bH6ywQGm+qFz+WQ
	 WQfb4CK/GOLXIC1fThCZXmGuoUQE/LdtYFhoK+E3tryEnIX3ahLMZGlRFaSTlVqYjWVdv
	 Evw65zNx2dmcP6NHH/nCjAab3Km/kNy9vRr/qHr6/wMAmJu99X8v/2DIixkv3aaxUsXJI
	 DzszL6EFrl1x2Kc3JKuWtHOgUbGUZH6FGB4XX/bMxgrQDs7gHxxkfU4e1Qwo9lBQerg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=shCxMpQnWhzeHOFiOYNpD/SIteO2ZeLbTPyfAEFYJD0=;
	b=z0KdBxxfuvys8kQIPeQ7Ddlkz/bnXZUHJEICMaEg6FKF0TLrPDLl8BZ0Syd4ttuhN0Nx
	 PwpZGNfGmhTfzYp5S1Sgf6FJ2HgsFIQMl0eFVfNOrRVFmNNpmTkXgEJzNLMaXPHTfYd8k
	 JHRnqfDKlEVzAAYIvNtGm3S2oFO9/PCi44jvUeR/kWrAoE4LV0Br9YYLGgp7EmrUs2JAW
	 bINrvs1HogkS7wyhtMJjzbNkzhMxQQBV2cqSfXoSrbkGHP4BtUfwRmUzle+FpHV3e3QIX
	 qDM8UZDZT1RMrxLTo7hQ6zdUULO+yrPRdQpLsltYTLq0cJQZBPbe1aD39aMj6bllzHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y7D8MeJn;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E19606A6A7
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 20:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E19606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y7D8MeJn
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f400b34631so31349125ad.2
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 12:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797626927; x=1798231727; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=shCxMpQnWhzeHOFiOYNpD/SIteO2ZeLbTPyfAEFYJD0=;
        b=Y7D8MeJnh7V6a3t3etrrIpAr2WcUXKFy9s+2KXoh2duO7d+Wi0hQvge3jNP3GuhKR+
         P8ExTk+8/GxW5mggYD+PWstcwWo3c5L7+mFvesmcSA9yxrdri0HoMTUZembY4Ez4fLtp
         c74QMV3cO5nkrJVauiHLHLKpGjuzcULatIACKT90Bc2TtMicX0vNPt8I57gBjQP9nlp4
         W8EdmCwzWVbjat5FUFySXZ7haem+w+UhbqPiY+2rB5CbbprIS9QNpcPgSLAJh1LAc3it
         Yj+Hlg13w7lrRTjnUHQ0IkQXhb6b7pS+luHhI5N/VWIRfkHXBfGgxwjtEkb+3o4QFp+K
         sd8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626927; x=1798231727;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=shCxMpQnWhzeHOFiOYNpD/SIteO2ZeLbTPyfAEFYJD0=;
        b=knlykiW0GQV3TA927OYPsYVcLSgDzH50MeakU8j9zlXyojaV9RicKOgvajkjiiZp6v
         Y9yCabWeRWLQs+D273JTNgJ2Ocy9cE5rnGy9Bl7LiHA+ngs/BLoiIEREUzmFxNhyOnCx
         iZ7EGv3lx10JrrxQDNEtloHvZxvsG3k00TZggJ7S4iHd3O50hZzCwQ8indCvG+16GfJX
         w9BS1lfQigSrTsIrGqBo3MZ3qzuBPGm990TbQUYVW7dnWRIKKc8PLi7PrdFMrL1iwiYd
         fH2K3VjELw+lVMH7f/h8fIyXpdR2PbQzsdjFFNcilNlznfVdcse2GqNaU9NNhoftqCAc
         aLRw==
X-Forwarded-Encrypted: i=1; AL+hErEPScDhQGe0Vup1oe8UiE1/rfSSGzGdZQIdxZqbFuoTO221rH1B3Q0dMnaGF/0tU3DRMGd13eptSs4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH61XxMg4ukJqqyUbV5FcQ7FSF5S294gVqPTYgWKHZov9iV7x0S
	/Dcew55kNs0wKijpFHeGLlOpyQYCwPb8z5oTFD6GkyB51WXerjNaNHbLc9IBDgutQiZdN+08YDa
	jtBSiHP/BXPlcz2/2XoHe4Xc2QlDtpcHEcA==
X-Received: from plgo14.prod.google.com ([2002:a17:902:d4ce:b0:2f5:25b0:2512])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:22ce:b0:2ed:8bce:aa38 with SMTP id d9443c01a7336-2f548899459mr61350725ad.3.1797626926671;
 Fri, 18 Dec 2026 12:48:46 -0800 (PST)
Date: Fri, 18 Dec 2026 20:48:45 +0000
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
Message-ID: <20261218204845.2828767-1-rathodpriyank@google.com>
Subject: [PATCH v2] PCI/ERR: Don't report recovery of devices disconnected
 before resume
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: "Oliver O'Halloran" <oohall@gmail.com>, Sinan Kaya <okaya@kernel.org>, Keith Busch <kbusch@kernel.org>, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"

If a device is disconnected (error_state pci_channel_io_perm_failure),
stopped, or removed from the bus after error_detected() was broadcast,
e.g. because of a concurrent surprise or safe removal, report_resume()
either cannot move it back to pci_channel_io_normal or never sees it at
all.  In the disconnected case, report_resume() silently skips ->resume()
while still emitting a PCI_ERS_RESULT_RECOVERED uevent and leaving the
driver in the frozen state it entered in error_detected(); in the removal
cases, pcie_do_recovery() still logs and returns success, causing
edr_handle_event() to report EDR_OST_SUCCESS to firmware even though the
hierarchy was disconnected or removed.

- Track the devices that entered error recovery in report_error_detected()
  (excluding devices already disconnected or whose pci_dev_set_io_state()
  fails due to a concurrent disconnect, which vote
  PCI_ERS_RESULT_DISCONNECT) in a per-invocation array backed by an inline
  buffer with GFP_NOIO fallback.  Hold a pci_dev reference on each entry
  until pcie_do_recovery() returns and sort once outside pci_bus_sem.  If
  growth fails past the inline buffer, continue notifying the remaining
  devices in report_error_detected() and set status to
  PCI_ERS_RESULT_DISCONNECT so reset_subordinates() still runs on fatal
  recovery (clearing DPC containment) before jumping to failed:.
- Skip untracked devices (via binary search) in report_mmio_enabled(),
  report_slot_reset(), report_resume(), and report_perm_failure_detected()
  (which also skips stopped or removed devices, and on OOM still notifies
  untracked non-disconnected devices past the inline buffer).  This
  prevents siblings already in pci_channel_io_perm_failure from receiving
  duplicate perm_failure callbacks or DISCONNECT uevents, prevents devices
  hot-added after report_error_detected() from receiving unpaired callbacks
  or masking failure, and avoids shared state races across concurrent
  pcie_do_recovery() invocations.
- Mark devices with PCI_DEV_STOPPED in pci_stop_dev() before
  device_release_driver() so error recovery observes a concurrent safe
  removal before pci_destroy_dev() sets PCI_DEV_REMOVED, without
  misclassifying newly probing devices before pci_dev_assign_added() runs.
- In pci_walk_bridge(), only fall back to invoking the callback on bridge
  itself when !pci_is_bridge(bridge) (RCEC or RCiEP).  Otherwise a
  concurrent safe removal that clears bridge->subordinate causes
  pci_walk_bridge() to invoke report_resume() on the removed bridge,
  incrementing the resumed count and emitting a spurious RECOVERED uevent.
- In report_resume(), skip devices marked PCI_DEV_STOPPED or
  PCI_DEV_REMOVED.  When pci_dev_set_io_state() fails because a tracked
  device disconnected mid-recovery, invoke
  error_detected(pci_channel_io_perm_failure), emit
  PCI_ERS_RESULT_DISCONNECT, and increment resume->disconnected.
- Treat recovery as failed if bridge itself is disconnected, stopped, or
  removed (even if report_resume() raced ahead of removal and visited a
  child first), or if no devices were resumed even though devices were
  visited in error_detected() or disconnected before resume or the error
  source is a subordinate device (dev != bridge).  Empty active ports keep
  their existing behavior.  When recovery fails, log and return
  PCI_ERS_RESULT_DISCONNECT so edr_handle_event() reports EDR_OST_FAILED
  to firmware.
- On fatal failure (both at failed: and when recovery fails after
  report_resume() with state == pci_channel_io_frozen), clear sticky fatal
  AER status bits under host->native_aer so subsequent AER interrupts are
  not stalled, while preserving PCI_ERR_UNC_SURPDN if DPC has concurrently
  triggered on a hotplug port so a queued dpc_handler() still recognizes
  surprise removal.
- If bridge remains active and surviving siblings were resumed while
  others disconnected, keep returning PCI_ERS_RESULT_RECOVERED (logging
  the disconnected count) so edr_handle_event() still clears
  PCI_EXP_DEVSTA on the active Port and reports EDR_OST_SUCCESS rather
  than telling firmware recovery failed while surviving downstream devices
  are running live I/O.

Fixes: a6bd101b8f84 ("PCI: Unify device inaccessible")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Changes in v2:
- Track the devices that actually entered recovery in
  report_error_detected() in a per-invocation array (32-entry inline
  buffer with GFP_NOIO kvmalloc_array() growth, pci_dev_get() pinning,
  sort() outside pci_bus_sem, and binary search in
  pci_ers_detect_contains()).  Skip untracked devices in
  report_mmio_enabled(), report_slot_reset(), report_resume(), and
  report_perm_failure_detected() so pre-disconnected siblings do not get
  duplicate error_detected(pci_channel_io_perm_failure) callbacks or
  DISCONNECT uevents and devices hot-added mid-recovery do not receive
  unpaired callbacks or mask failure.  If growth fails with OOM past the
  inline buffer, continue report_error_detected() across remaining
  devices, force status to PCI_ERS_RESULT_DISCONNECT (so
  reset_subordinates() still runs for pci_channel_io_frozen to release
  DPC containment before jumping to failed:), and let
  report_perm_failure_detected() still notify untracked non-removed,
  non-disconnected devices past the inline buffer.
- In report_error_detected(), treat !pci_dev_set_io_state(dev, state)
  the same as pci_dev_is_disconnected(dev) (voting
  PCI_ERS_RESULT_DISCONNECT instead of PCI_ERS_RESULT_NONE), since for
  frozen/normal states pci_dev_set_io_state() returns false only when
  the device concurrently transitioned to pci_channel_io_perm_failure;
  this avoids emitting an unpaired BEGIN_RECOVERY uevent.
- Add monotonic PCI_DEV_STOPPED in drivers/pci/pci.h, set in
  pci_stop_dev() before device_release_driver(), and check both
  PCI_DEV_STOPPED and PCI_DEV_REMOVED via pci_ers_dev_removed() in
  report_resume(), report_perm_failure_detected(), and
  pcie_do_recovery().  This closes the safe-removal window between
  pci_stop_dev() and pci_destroy_dev() without misclassifying newly
  probing devices before pci_dev_assign_added().
- Add pci_ers_clear_fatal_status() (used on both post-report_resume()
  fatal failure and failed:) to clear stale fatal AER bits on an active
  port while preserving PCI_ERR_UNC_SURPDN when a concurrent surprise
  removal has re-triggered native DPC on a hot-plug port, reading
  PCI_ERR_UNCOR_STATUS before PCI_EXP_DPC_STATUS so a surprise removal
  arriving after the read cannot be cleared by the RW1CS write.

Testing:
I verified this patch on both bare-metal hardware and QEMU q35:

1. Bare-metal x86_64 server with an isolated PCIe Root Port (supporting
   DPC Software Trigger, RP Extensions, and native AER) connected to an
   NVMe SSD bound to the nvme driver, capturing kernel uevents via
   udevadm monitor and recovery traces via ftrace function_graph
   (tested on v1; exact v2 fixes verified on QEMU q35 below):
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
     (DEVICE_ONLINE=1), skips clearing fatal AER status, and returns
     PCI_ERS_RESULT_RECOVERED; with this patch, report_resume() invokes
     nvme's error_detected(pci_channel_io_perm_failure), emits
     ERROR_EVENT=FAILED_RECOVERY (DEVICE_ONLINE=0), clears fatal AER
     status on the Root Port, logs "device recovery failed", and returns
     PCI_ERS_RESULT_DISCONNECT (0 warnings or MCEs).

2. QEMU q35 (exact v2 commit, pcie_ports=native, CONFIG_PROVE_LOCKING=y,
   CONFIG_DEBUG_ATOMIC_SLEEP=y) with fatal AER (MALF_TLP / SDN)
   injection (10/10 tests passed, 0 lockdep/WARN/atomic-sleep splats):
   - Baseline matrix: normal recovery on stock e1000e, single endpoint
     disconnected before report_resume() (verifying MALF_TLP cleared to
     0x0), bridge safe-removed (bridge->subordinate == NULL,
     PCI_DEV_REMOVED set), endpoint marked PCI_DEV_REMOVED, and partial
     1-of-2 sibling disconnect ("device recovery successful (1
     disconnected)").
   - v1-FAIL -> v2-PASS regressions:
     * Pre-disconnected sibling B stays skipped on both normal recovery
       and failed: recovery of sibling A (0 duplicate perm_failure
       callbacks or DISCONNECT uevents).
     * Safe-removal window after pci_stop_dev() and before
       pci_destroy_dev(): PCI_DEV_STOPPED prevents spurious RECOVERED
       uevent and reports "device recovery failed".
     * Device hot-added mid-recovery (e1000e): v1 triggered an unpaired
       ->resume() WARNING in __pci_enable_msix_range() (msi.c:816); v2
       skips the hot-added device cleanly with 0 splats and reports
       "device recovery failed".
     * Concurrent fatal MALF_TLP + SURPDN (0x00040020) on a hot-plug
       port with DPC Trigger Status Set: v1 wiped both to 0x0; v2 clears
       MALF_TLP and preserves SURPDN (0x00000020) for queued
       dpc_handler().

Note on overlap: this patch touches drivers/pci/pcie/err.c alongside my
separate 4-patch PCI/ERR recovery series ("PCI/ERR: Release pci_bus_sem
around error recovery callbacks", etc.); I am happy to rebase it on top
of that series if preferred.

 drivers/pci/pci.h      |   1 +
 drivers/pci/pcie/err.c | 321 +++++++++++++++++++++++++++++++++++------
 drivers/pci/remove.c   |   2 +
 3 files changed, 280 insertions(+), 44 deletions(-)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 063fd30c93f4..f59d6ab047a1 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -846,6 +846,7 @@ static inline int pci_dev_set_disconnected(struct pci_dev *dev, void *unused)
 #define PCI_LINK_CHANGING 5
 #define PCI_LINK_LBMS_SEEN	6
 #define PCI_DEV_ALLOW_BINDING 7
+#define PCI_DEV_STOPPED 8
 
 static inline void pci_dev_assign_added(struct pci_dev *dev)
 {
diff --git a/drivers/pci/pcie/err.c b/drivers/pci/pcie/err.c
index a450146fb285..d2825d49fc36 100644
--- a/drivers/pci/pcie/err.c
+++ b/drivers/pci/pcie/err.c
@@ -18,6 +18,8 @@
 #include <linux/kernel.h>
 #include <linux/errno.h>
 #include <linux/aer.h>
+#include <linux/slab.h>
+#include <linux/sort.h>
 #include "portdrv.h"
 #include "../pci.h"
 
@@ -50,9 +52,151 @@ static pci_ers_result_t merge_result(enum pci_ers_result orig,
 	return orig;
 }
 
+static bool pci_ers_dev_removed(const struct pci_dev *dev)
+{
+	return test_bit(PCI_DEV_STOPPED, &dev->priv_flags) ||
+	       test_bit(PCI_DEV_REMOVED, &dev->priv_flags);
+}
+
+#ifdef CONFIG_PCIE_DPC
+static bool pci_ers_dpc_triggered(struct pci_dev *dev)
+{
+	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
+	u16 status;
+
+	if (!dev->is_hotplug_bridge || !dev->dpc_cap || !host->native_dpc)
+		return false;
+
+	if (pci_read_config_word(dev, dev->dpc_cap + PCI_EXP_DPC_STATUS,
+				 &status) || PCI_POSSIBLE_ERROR(status))
+		return false;
+
+	return status & PCI_EXP_DPC_STATUS_TRIGGER;
+}
+#else
+static bool pci_ers_dpc_triggered(struct pci_dev *dev)
+{
+	return false;
+}
+#endif
+
+static void pci_ers_clear_fatal_status(struct pci_dev *dev)
+{
+	int aer = dev->aer_cap;
+	u32 status, sev;
+
+	if (!aer || !pcie_aer_is_native(dev))
+		return;
+
+	/* Clear status bits for ERR_FATAL errors only */
+	if (pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_STATUS, &status) ||
+	    PCI_POSSIBLE_ERROR(status))
+		return;
+	if (pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_SEVER, &sev) ||
+	    PCI_POSSIBLE_ERROR(sev))
+		return;
+
+	status &= sev;
+
+	/*
+	 * Preserve PCI_ERR_UNC_SURPDN when a concurrent surprise removal
+	 * has triggered DPC, so a queued dpc_handler() still recognizes it
+	 * in dpc_is_surprise_removal().  Read UNCOR_STATUS above before
+	 * checking DPC trigger so a surprise removal arriving after the
+	 * read cannot have its newly latched SURPDN cleared here.
+	 */
+	if ((status & PCI_ERR_UNC_SURPDN) && pci_ers_dpc_triggered(dev))
+		status &= ~PCI_ERR_UNC_SURPDN;
+
+	if (status)
+		pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_STATUS, status);
+}
+
+#define PCI_ERS_INLINE_DEVS 32
+
+struct pci_ers_detect_data {
+	pci_ers_result_t status;
+	unsigned int visited;
+	struct pci_dev *inline_devs[PCI_ERS_INLINE_DEVS];
+	struct pci_dev **devs;
+	unsigned int nr_devs;
+	unsigned int cap;
+	bool oom;
+};
+
+static void pci_ers_detect_add(struct pci_ers_detect_data *detect,
+			       struct pci_dev *dev)
+{
+	struct pci_dev **new_devs;
+	unsigned int new_cap;
+
+	if (detect->oom)
+		return;
+
+	if (detect->nr_devs == detect->cap) {
+		if (detect->cap > UINT_MAX / 2) {
+			detect->oom = true;
+			return;
+		}
+		new_cap = detect->cap * 2;
+		new_devs = kvmalloc_array(new_cap, sizeof(*new_devs), GFP_NOIO);
+		if (!new_devs) {
+			detect->oom = true;
+			return;
+		}
+		memcpy(new_devs, detect->devs,
+		       detect->nr_devs * sizeof(*new_devs));
+		if (detect->devs != detect->inline_devs)
+			kvfree(detect->devs);
+		detect->devs = new_devs;
+		detect->cap = new_cap;
+	}
+
+	detect->devs[detect->nr_devs++] = pci_dev_get(dev);
+}
+
+static int pci_ers_cmp_dev_ptr(const void *a, const void *b)
+{
+	unsigned long pa = (unsigned long)*(const struct pci_dev * const *)a;
+	unsigned long pb = (unsigned long)*(const struct pci_dev * const *)b;
+
+	return cmp_int(pa, pb);
+}
+
+static bool pci_ers_detect_contains(const struct pci_ers_detect_data *detect,
+				    const struct pci_dev *dev)
+{
+	unsigned long target = (unsigned long)dev;
+	unsigned int lo = 0, hi = detect->nr_devs;
+
+	while (lo < hi) {
+		unsigned int mid = lo + (hi - lo) / 2;
+		unsigned long cur = (unsigned long)detect->devs[mid];
+
+		if (cur == target)
+			return true;
+		if (cur < target)
+			lo = mid + 1;
+		else
+			hi = mid;
+	}
+
+	return false;
+}
+
+static void pci_ers_detect_cleanup(struct pci_ers_detect_data *detect)
+{
+	unsigned int i;
+
+	for (i = 0; i < detect->nr_devs; i++)
+		pci_dev_put(detect->devs[i]);
+	if (detect->devs != detect->inline_devs)
+		kvfree(detect->devs);
+}
+
 static int report_error_detected(struct pci_dev *dev,
 				 pci_channel_state_t state,
-				 enum pci_ers_result *result)
+				 struct pci_ers_detect_data *detect)
 {
 	struct pci_driver *pdrv;
 	pci_ers_result_t vote;
@@ -60,32 +204,33 @@ static int report_error_detected(struct pci_dev *dev,
 
 	device_lock(&dev->dev);
 	pdrv = dev->driver;
-	if (pci_dev_is_disconnected(dev)) {
+	if (pci_dev_is_disconnected(dev) || !pci_dev_set_io_state(dev, state)) {
 		vote = PCI_ERS_RESULT_DISCONNECT;
-	} else if (!pci_dev_set_io_state(dev, state)) {
-		pci_info(dev, "can't recover (state transition %u -> %u invalid)\n",
-			dev->error_state, state);
-		vote = PCI_ERS_RESULT_NONE;
-	} else if (!pdrv || !pdrv->err_handler ||
-		   !pdrv->err_handler->error_detected) {
-		/*
-		 * If any device in the subtree does not have an error_detected
-		 * callback, PCI_ERS_RESULT_NO_AER_DRIVER prevents subsequent
-		 * error callbacks of "any" device in the subtree, and will
-		 * exit in the disconnected error state.
-		 */
-		if (dev->hdr_type != PCI_HEADER_TYPE_BRIDGE) {
-			vote = PCI_ERS_RESULT_NO_AER_DRIVER;
-			pci_info(dev, "can't recover (no error_detected callback)\n");
+	} else {
+		pci_ers_detect_add(detect, dev);
+		if (!pdrv || !pdrv->err_handler ||
+		    !pdrv->err_handler->error_detected) {
+			/*
+			 * If any device in the subtree does not have an
+			 * error_detected callback, PCI_ERS_RESULT_NO_AER_DRIVER
+			 * prevents subsequent error callbacks of "any" device
+			 * in the subtree, and will exit in the disconnected
+			 * error state.
+			 */
+			if (dev->hdr_type != PCI_HEADER_TYPE_BRIDGE) {
+				vote = PCI_ERS_RESULT_NO_AER_DRIVER;
+				pci_info(dev, "can't recover (no error_detected callback)\n");
+			} else {
+				vote = PCI_ERS_RESULT_NONE;
+			}
 		} else {
-			vote = PCI_ERS_RESULT_NONE;
+			err_handler = pdrv->err_handler;
+			vote = err_handler->error_detected(dev, state);
 		}
-	} else {
-		err_handler = pdrv->err_handler;
-		vote = err_handler->error_detected(dev, state);
 	}
 	pci_uevent_ers(dev, vote);
-	*result = merge_result(*result, vote);
+	detect->status = merge_result(detect->status, vote);
+	detect->visited++;
 	device_unlock(&dev->dev);
 	return 0;
 }
@@ -114,10 +259,19 @@ static int report_normal_detected(struct pci_dev *dev, void *data)
 
 static int report_perm_failure_detected(struct pci_dev *dev, void *data)
 {
+	const struct pci_ers_detect_data *detect = data;
 	struct pci_driver *pdrv;
 	const struct pci_error_handlers *err_handler;
 
+	if (!detect->oom && !pci_ers_detect_contains(detect, dev))
+		return 0;
+
 	device_lock(&dev->dev);
+	if (pci_ers_dev_removed(dev))
+		goto unlock;
+	if (detect->oom && pci_dev_is_disconnected(dev) &&
+	    !pci_ers_detect_contains(detect, dev))
+		goto unlock;
 	pdrv = dev->driver;
 	if (!pdrv || !pdrv->err_handler || !pdrv->err_handler->error_detected)
 		goto out;
@@ -126,16 +280,21 @@ static int report_perm_failure_detected(struct pci_dev *dev, void *data)
 	err_handler->error_detected(dev, pci_channel_io_perm_failure);
 out:
 	pci_uevent_ers(dev, PCI_ERS_RESULT_DISCONNECT);
+unlock:
 	device_unlock(&dev->dev);
 	return 0;
 }
 
 static int report_mmio_enabled(struct pci_dev *dev, void *data)
 {
+	struct pci_ers_detect_data *detect = data;
 	struct pci_driver *pdrv;
-	pci_ers_result_t vote, *result = data;
+	pci_ers_result_t vote;
 	const struct pci_error_handlers *err_handler;
 
+	if (!pci_ers_detect_contains(detect, dev))
+		return 0;
+
 	device_lock(&dev->dev);
 	pdrv = dev->driver;
 	if (!pdrv || !pdrv->err_handler || !pdrv->err_handler->mmio_enabled)
@@ -143,7 +302,7 @@ static int report_mmio_enabled(struct pci_dev *dev, void *data)
 
 	err_handler = pdrv->err_handler;
 	vote = err_handler->mmio_enabled(dev);
-	*result = merge_result(*result, vote);
+	detect->status = merge_result(detect->status, vote);
 out:
 	device_unlock(&dev->dev);
 	return 0;
@@ -151,10 +310,14 @@ static int report_mmio_enabled(struct pci_dev *dev, void *data)
 
 static int report_slot_reset(struct pci_dev *dev, void *data)
 {
+	struct pci_ers_detect_data *detect = data;
 	struct pci_driver *pdrv;
-	pci_ers_result_t vote, *result = data;
+	pci_ers_result_t vote;
 	const struct pci_error_handlers *err_handler;
 
+	if (!pci_ers_detect_contains(detect, dev))
+		return 0;
+
 	device_lock(&dev->dev);
 	pdrv = dev->driver;
 	if (!pci_dev_set_io_state(dev, pci_channel_io_normal) ||
@@ -163,27 +326,55 @@ static int report_slot_reset(struct pci_dev *dev, void *data)
 
 	err_handler = pdrv->err_handler;
 	vote = err_handler->slot_reset(dev);
-	*result = merge_result(*result, vote);
+	detect->status = merge_result(detect->status, vote);
 out:
 	device_unlock(&dev->dev);
 	return 0;
 }
 
+struct pci_ers_resume_data {
+	const struct pci_ers_detect_data *detect;
+	unsigned int resumed;
+	unsigned int disconnected;
+};
+
 static int report_resume(struct pci_dev *dev, void *data)
 {
+	struct pci_ers_resume_data *resume = data;
 	struct pci_driver *pdrv;
 	const struct pci_error_handlers *err_handler;
 
+	if (!pci_ers_detect_contains(resume->detect, dev))
+		return 0;
+
 	device_lock(&dev->dev);
 	pdrv = dev->driver;
-	if (!pci_dev_set_io_state(dev, pci_channel_io_normal) ||
-	    !pdrv || !pdrv->err_handler || !pdrv->err_handler->resume)
+	if (pci_ers_dev_removed(dev))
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
+					pci_channel_io_perm_failure);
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
@@ -198,17 +389,19 @@ static int report_resume(struct pci_dev *dev, void *data)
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
@@ -217,8 +410,18 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 {
 	int type = pci_pcie_type(dev);
 	struct pci_dev *bridge;
-	pci_ers_result_t status = PCI_ERS_RESULT_CAN_RECOVER;
+	pci_ers_result_t status;
 	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
+	struct pci_ers_detect_data detect = {
+		.status = PCI_ERS_RESULT_CAN_RECOVER,
+	};
+	struct pci_ers_resume_data resume = {
+		.detect = &detect,
+	};
+	bool failed;
+
+	detect.devs = detect.inline_devs;
+	detect.cap = ARRAY_SIZE(detect.inline_devs);
 
 	/*
 	 * If the error was detected by a Root Port, Downstream Port, RCEC,
@@ -241,14 +444,19 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 
 	pci_dbg(bridge, "broadcast error_detected message\n");
 	if (state == pci_channel_io_frozen)
-		pci_walk_bridge(bridge, report_frozen_detected, &status);
+		pci_walk_bridge(bridge, report_frozen_detected, &detect);
 	else
-		pci_walk_bridge(bridge, report_normal_detected, &status);
+		pci_walk_bridge(bridge, report_normal_detected, &detect);
+	if (detect.nr_devs > 1)
+		sort(detect.devs, detect.nr_devs, sizeof(*detect.devs),
+		     pci_ers_cmp_dev_ptr, NULL);
+	status = detect.oom ? PCI_ERS_RESULT_DISCONNECT : detect.status;
 
 	if (status == PCI_ERS_RESULT_CAN_RECOVER) {
-		status = PCI_ERS_RESULT_RECOVERED;
+		detect.status = PCI_ERS_RESULT_RECOVERED;
 		pci_dbg(bridge, "broadcast mmio_enabled message\n");
-		pci_walk_bridge(bridge, report_mmio_enabled, &status);
+		pci_walk_bridge(bridge, report_mmio_enabled, &detect);
+		status = detect.status;
 	}
 
 	if (status == PCI_ERS_RESULT_NEED_RESET ||
@@ -260,16 +468,27 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 	}
 
 	if (status == PCI_ERS_RESULT_NEED_RESET) {
-		status = PCI_ERS_RESULT_RECOVERED;
+		detect.status = PCI_ERS_RESULT_RECOVERED;
 		pci_dbg(bridge, "broadcast slot_reset message\n");
-		pci_walk_bridge(bridge, report_slot_reset, &status);
+		pci_walk_bridge(bridge, report_slot_reset, &detect);
+		status = detect.status;
 	}
 
 	if (status != PCI_ERS_RESULT_RECOVERED)
 		goto failed;
 
 	pci_dbg(bridge, "broadcast resume message\n");
-	pci_walk_bridge(bridge, report_resume, &status);
+	pci_walk_bridge(bridge, report_resume, &resume);
+
+	/*
+	 * Recovery failed if the bridge itself is disconnected, stopped, or
+	 * removed, or if no devices were resumed even though devices were
+	 * present when recovery started (or were disconnected before resume).
+	 */
+	failed = pci_dev_is_disconnected(bridge) ||
+		 pci_ers_dev_removed(bridge) ||
+		 (!resume.resumed &&
+		  (resume.disconnected || detect.visited || dev != bridge));
 
 	/*
 	 * If we have native control of AER, clear error status in the device
@@ -281,11 +500,23 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 		pcie_capability_write_word(dev, PCI_EXP_DEVSTA,
 					   PCI_EXP_DEVSTA_UNC_MASK);
 		pci_aer_clear_nonfatal_status(dev);
+		if (failed && state == pci_channel_io_frozen)
+			pci_ers_clear_fatal_status(dev);
 	}
 
 	pci_walk_bridge(bridge, pci_pm_runtime_put, NULL);
+	pci_ers_detect_cleanup(&detect);
 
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
@@ -293,12 +524,14 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 		pcie_capability_write_word(dev, PCI_EXP_DEVSTA,
 					   PCI_EXP_DEVSTA_UNC_MASK);
 		pci_aer_clear_nonfatal_status(dev);
-		pci_aer_clear_fatal_status(dev);
+		pci_ers_clear_fatal_status(dev);
 	}
 
 	pci_walk_bridge(bridge, pci_pm_runtime_put, NULL);
 
-	pci_walk_bridge(bridge, report_perm_failure_detected, NULL);
+	pci_walk_bridge(bridge, report_perm_failure_detected, &detect);
+
+	pci_ers_detect_cleanup(&detect);
 
 	pci_info(bridge, "device recovery failed\n");
 
diff --git a/drivers/pci/remove.c b/drivers/pci/remove.c
index e711ac1d4e38..40032d3bc03b 100644
--- a/drivers/pci/remove.c
+++ b/drivers/pci/remove.c
@@ -21,6 +21,8 @@ static void pci_stop_dev(struct pci_dev *dev)
 {
 	pci_pme_active(dev, false);
 
+	set_bit(PCI_DEV_STOPPED, &dev->priv_flags);
+
 	if (!pci_dev_test_and_clear_added(dev))
 		return;
 

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
