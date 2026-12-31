Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744742;
	b=A15pH4EzgTO0T/CadbqPhoDfAjjVGI8R94aO29g/TaZuvxpRHKpQQfnAWkvJlEoftget
	 BFgiOZNQ6xVF7bmx2Z50+A+BQY/kaHVjfI/9UVWT35xSVacQIRkrs3+4n3vz+6IwGwgP7
	 zlcjC2CZZp65IFGP/ohK0laKKh0CHrtPs5zhGchcF5TYDSt5k3PbE88MVDcCMfXZGY82g
	 nTLN0C82wfPsnPibK6TWlPT0b4KjgIImnfe9M+P1NSruvhFCfW6DD+rrEdb3PRQq67J+r
	 O1c70G6On9uj1s64gUQGZUARfAJew1htVq8gc6HiMlLdfhEzIkXKfI5/wGv9l8oyNdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=iIgfZdc3Tr9icjdG6a3D65BBq6NQM+k9Hg/Rg3YEa8w=;
	b=Rtc8iFrRKnvg1OQyWhQ0Vdg356a9IZ/4SeS0Y9/MmB6lZgkRGeK4zyE0xpkJC7rLX3//
	 S2yTtAtJrT01PjSdU8U+5u49J58CgleB96lE7LT7QjnuSCp3gHj154aIwQeK5HfY661Gh
	 vMwdwnduHTTtxVfdbmN9i5aMBWwfFEaInd8AGrWJ0bXISo/G/S4Y8RjDyXA0Cs5jzQy8D
	 stGQeqAKti69KRvaX5nAopVHqZSeOOFjPyKxPBWNB2MoaoRgTJHa6g0JXpH/YbPl2rzU/
	 8Vlf3r+Kj8txSPtSiCCChqrDEKoG50Nvnuq2ABkNatPPJQVV7rvdIlaMCyOXeOl8gQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ihBfi0Gb;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEF9606A697
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 19:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFEF9606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ihBfi0Gb
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc7656575bso4841250a91.1
        for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 11:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798744741; x=1799349541; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iIgfZdc3Tr9icjdG6a3D65BBq6NQM+k9Hg/Rg3YEa8w=;
        b=ihBfi0GbDlnfZzQodXMSUuCLhwkmaF6BnQdGETH03PlUfDgYzQUmR/R/x1WJ7rk5EV
         n6f1exi82J0Ealr4uTqHVJo+GDb47WKmWl6bHCvXtrpFFchofIGwKLj0p6mNcfKdBCC1
         IUXO+P4tpi7BEpTVP5mCcyibq3fBggalnfGGStKhAadwg1wcCR721pTdHNfRd81Pvs7S
         tAW93U2N3oYCgzAl8kGXpwzrP6NyFPKepJ4F1RFPuG4zYOPWfQa/k8R8PAz1g4jbApnt
         zJ/GhD1ZUq+DYRYcI8KpyjOI3Cp92RRh1Slsr5J5Vn01hLQGH8Plxvvf1a5mzz0hH9cs
         s/CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798744741; x=1799349541;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iIgfZdc3Tr9icjdG6a3D65BBq6NQM+k9Hg/Rg3YEa8w=;
        b=SzfXoVCncQzesqHQh2+77aVXyuq+UdyHJfug6mrh6TGM/8UTe9dYA0/cKKABnb40TU
         gdKMRlbkZ9XyJkCROdkIZRb1d8uAWwCRKAKPhST7p3HzIZ8RO9sRk5PlSwSGOW7a4o2e
         U113NJ0Ep1CGOeJtzkO2iE241f6KhysPHdFCTzc6NPZrYMDhrhes2E5kMzIggtKseFAX
         W9pCGWJjaH9LOSN+sICGjhKIuluKCYrZqX+sK2p2R7XoPwLAJzMVYbJ7tDX3Ns4ogD7G
         CqkHqATT5FoPQtucLZA3u9jchPusnHLrzCSoTpxaCAPCiCV1X6zTYTWjHKmBJ9lvnDjt
         TWxQ==
X-Forwarded-Encrypted: i=1; AL+hErEGyohqeUl90z05BEX7zTwYrSERXH8nYwK/nFNj+3+0tubl3UnD/wZXt+Hty+AJzu4BwLYFZ5p0ReQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz/91UDnhOUTyWJi07Aqt2f+X5bTHsx690rCYrRa1cFeHRF4X7
	z0JGSVF7Z5IbykosJpGTKmLCp2x6VGsjdbdYNfRo+1mMUdsQvU2nxzpC/yEtP1Hwngf15hxZL6P
	HJ/m4a7QbOtISYiLu4zj4B8y1v5nskCT9ww==
X-Received: from pjbbb13.prod.google.com ([2002:a17:90b:8d:b0:3b9:6e27:3839])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2886:b0:3bd:268b:b314 with SMTP id 98e67ed59e1d1-3bd268bbe33mr846970a91.59.1798744740907;
 Thu, 31 Dec 2026 11:19:00 -0800 (PST)
Date: Thu, 31 Dec 2026 19:18:59 +0000
In-Reply-To: <20261231191856.396318-4-rathodpriyank@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261231191856.396318-4-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231191856.396318-6-rathodpriyank@google.com>
Subject: [PATCH 2/2] PCI/AER: Update saved state when unmasking internal errors
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Lukas Wunner <lukas@wunner.de>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, Dan Williams <djbw@kernel.org>, 
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, Dave Jiang <dave.jiang@intel.com>, 
	Terry Bowman <terry.bowman@amd.com>, Robert Richter <rrichter@amd.com>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pci_aer_unmask_internal_errors() clears the Uncorrectable and Correctable
Internal Error mask bits without holding pci_cfg_access_lock() or updating
the saved AER state, so a concurrent reset or later pci_restore_state()
may re-mask them or lose updates.

Cache the saved AER state buffer in struct aer_info when allocated, use it
in pci_save_aer_state() and pci_restore_aer_state(), and add
aer_rmw_locked() to update only the modified bits in the saved AER state
from the flushed readback under aer_info->lock.  Convert
pci_aer_unmask_internal_errors() to hold pci_cfg_access_lock() around
aer_info->lock and skip disconnected or D3cold devices.

Fixes: b7e9392d5d46 ("PCI/AER: Unmask RCEC internal errors to enable RCH downstream port error handling")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pcie/aer.c | 97 +++++++++++++++++++++++++++++++++++++-----
 1 file changed, 86 insertions(+), 11 deletions(-)

diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index bf47d01307f0..29c980c06c4e 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -28,6 +28,7 @@
 #include <linux/interrupt.h>
 #include <linux/delay.h>
 #include <linux/kfifo.h>
+#include <linux/lockdep.h>
 #include <linux/ratelimit.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
@@ -57,6 +58,15 @@ struct aer_rpc {
 	DECLARE_KFIFO(aer_fifo, struct aer_err_source, AER_ERROR_SOURCES_MAX);
 };
 
+/* Indices of the AER registers in the saved capability state */
+enum pci_aer_save_idx {
+	AER_SAVE_UNCOR_MASK,
+	AER_SAVE_UNCOR_SEVER,
+	AER_SAVE_COR_MASK,
+	AER_SAVE_CAP,
+	AER_SAVE_ROOT_COMMAND,
+};
+
 /*
  * AER info for the device.  pci_aer_init() allocates it before setting
  * dev->aer_cap, and it is only freed when the pci_dev is released, so it is
@@ -100,6 +110,9 @@ struct aer_info {
 	struct ratelimit_state correctable_ratelimit;
 	struct ratelimit_state nonfatal_ratelimit;
 
+	/* Saved AER state buffer, allocated before the device is added */
+	struct pci_cap_saved_state *save_state;
+
 	/*
 	 * Serializes AER register RMWs with the saved AER capability state.
 	 * pci_restore_state() may run in softirq context, so use
@@ -377,7 +390,7 @@ void pci_save_aer_state(struct pci_dev *dev)
 	if (!aer)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
+	save_state = dev->aer_info->save_state;
 	if (!save_state)
 		return;
 
@@ -402,7 +415,7 @@ void pci_restore_aer_state(struct pci_dev *dev)
 	if (!aer)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
+	save_state = dev->aer_info->save_state;
 	if (!save_state)
 		return;
 
@@ -444,6 +457,56 @@ void pci_aer_load_saved_state(struct pci_dev *dev,
 	spin_unlock_irqrestore(&info->lock, flags);
 }
 
+static void pci_aer_update_saved_reg_locked(struct pci_dev *dev,
+					    enum pci_aer_save_idx idx,
+					    u32 mask, u32 val)
+{
+	struct aer_info *info = dev->aer_info;
+
+	lockdep_assert_held(&info->lock);
+
+	if (!info->save_state ||
+	    (idx == AER_SAVE_ROOT_COMMAND && !pcie_cap_has_rtctl(dev)))
+		return;
+
+	info->save_state->cap.data[idx] =
+		(info->save_state->cap.data[idx] & ~mask) | (val & mask);
+}
+
+/*
+ * Read-modify-write an AER register and mirror the updated bits from the
+ * readback into the saved state.
+ */
+static int aer_rmw_locked(struct pci_dev *dev, int reg,
+			  enum pci_aer_save_idx idx, u32 clear, u32 set)
+{
+	u32 val;
+	int ret;
+
+	lockdep_assert_held(&dev->aer_info->lock);
+
+	ret = pci_read_config_dword(dev, dev->aer_cap + reg, &val);
+	if (ret)
+		return pcibios_err_to_errno(ret);
+	if (PCI_POSSIBLE_ERROR(val))
+		return -ENODEV;
+
+	ret = pci_write_config_dword(dev, dev->aer_cap + reg,
+				     (val & ~clear) | set);
+	if (ret)
+		return pcibios_err_to_errno(ret);
+
+	/* Flush the posted write and catch a surprise removal mid-update */
+	ret = pci_read_config_dword(dev, dev->aer_cap + reg, &val);
+	if (ret)
+		return pcibios_err_to_errno(ret);
+	if (PCI_POSSIBLE_ERROR(val))
+		return -ENODEV;
+
+	pci_aer_update_saved_reg_locked(dev, idx, clear | set, val);
+	return 0;
+}
+
 void pci_aer_init(struct pci_dev *dev)
 {
 	int n;
@@ -473,6 +536,8 @@ void pci_aer_init(struct pci_dev *dev)
 	 */
 	n = pcie_cap_has_rtctl(dev) ? 5 : 4;
 	pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_ERR, sizeof(u32) * n);
+	dev->aer_info->save_state =
+		pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
 
 	/*
 	 * Advisory Non-Fatal Errors are masked by default (PCIe r7.0, sec
@@ -1337,23 +1402,33 @@ static bool find_source_device(struct pci_dev *parent,
  * @dev: pointer to the pci_dev data structure
  *
  * Unmask internal errors in the Uncorrectable and Correctable Error
- * Mask registers.
+ * Mask registers and update the saved AER state.
+ *
+ * Context: Process context. May sleep. Takes pci_cfg_access_lock(@dev);
+ * callers must ensure @dev is accessible (not in D3cold) and must not hold
+ * pci_cfg_access_lock(@dev), a child device_lock(), or
+ * pci_rescan_remove_lock when @dev is a bridge with subordinate devices.
  *
  * Note: AER must be enabled and supported by the device which must be
  * checked in advance, e.g. with dev->aer_cap && pcie_aer_is_native(dev).
  */
 void pci_aer_unmask_internal_errors(struct pci_dev *dev)
 {
-	int aer = dev->aer_cap;
-	u32 mask;
+	unsigned long flags;
 
-	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, &mask);
-	mask &= ~PCI_ERR_UNC_INTN;
-	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, mask);
+	if (!dev->aer_cap || pci_dev_is_disconnected(dev))
+		return;
 
-	pci_read_config_dword(dev, aer + PCI_ERR_COR_MASK, &mask);
-	mask &= ~PCI_ERR_COR_INTERNAL;
-	pci_write_config_dword(dev, aer + PCI_ERR_COR_MASK, mask);
+	pci_cfg_access_lock(dev);
+	if (!pci_dev_is_disconnected(dev) && dev->current_state != PCI_D3cold) {
+		spin_lock_irqsave(&dev->aer_info->lock, flags);
+		aer_rmw_locked(dev, PCI_ERR_UNCOR_MASK, AER_SAVE_UNCOR_MASK,
+			       PCI_ERR_UNC_INTN, 0);
+		aer_rmw_locked(dev, PCI_ERR_COR_MASK, AER_SAVE_COR_MASK,
+			       PCI_ERR_COR_INTERNAL, 0);
+		spin_unlock_irqrestore(&dev->aer_info->lock, flags);
+	}
+	pci_cfg_access_unlock(dev);
 }
 
 /*
-- 
2.98.0.rc2.307.g244b56dba8-goog

