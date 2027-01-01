Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843025;
	b=uNIbsF+IEo44v+cZM7itmzeAn8LD7DL1hJC/3vJ4tX+gRJrgju1rliYOsWviagpnTdQe
	 Va2B8M68jLQmBJ/buVYZ0KU178cCoAGErXf/l6bV8EhO1yLDs+c77kARmO0NAbjHlG3A6
	 izE8pXDHr0ZqjRpFne2m0Ugog9ZgLClcO6FEvFXVG4HaF3StxVomFEYUBiQt++K9QOUyR
	 p015RYIjZmL1aNl4+NB2v2zDRFcCSf1UvIkdeKXwwQ3dn6xJSV5SvnDsR5LdkxRMjtqdb
	 gsha95gHfpi6iVtsw9NeLhGeVmELo0J/khQdemSMSjLy2FPb7brx+6wPWDtO20PdXgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=xONGhgvMg2Bu34qI0gTrikdXygpqfCXoAu4fr5RxwYY=;
	b=R/GbrDNCaSxzPmp3+P1be4aSejYWukL15v2fY7c/9qg6JG5HpOVVhWVurP0ZyZV+7Y4U
	 1CWknEdGJy3/tJro1GeCbTINScVzFgj3Z7pJuBLPlgk0CGDzUSAsYJ1BTf2B0oz04hfal
	 Ib4QUHdvxMaPvyFq2E3jTNwbfTPq1/sprurzeA2SSK5RiQdbL8qivU43LFQUcs+9RJNl+
	 dnYM9PVIXNNzEpR+G/g0IQxbtADI8ARtZn7/IL6BEWbbr71LAWkjW4mMMJiX+OKfILBSY
	 Sa/bTWyO1QERUjKYdmsNIpEn09GcSSd9N+h6CmwbNuqEkCEk6cks+Sy91xPnriNhlAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="U3D9hiW/";
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FDB606A683
	for <linux-pci@vger.kernel.org>; Fri,  1 Jan 2027 22:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77FDB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U3D9hiW/
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bd2015ef14so1593225a91.0
        for <linux-pci@vger.kernel.org>; Fri, 01 Jan 2027 14:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798843025; x=1799447825; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xONGhgvMg2Bu34qI0gTrikdXygpqfCXoAu4fr5RxwYY=;
        b=U3D9hiW/9ZRDNweAh6vqErxjTuqTi7jl6ef8XjY3oe7S5mVfa1OtLOcog738jx9qVI
         ikLKhgsntIqqX+v2uk9bexmWxIXehr6dx+sIzPNH4tVWYGJlBEj1jPTtBPbkuro02zWf
         4hqbaW+mAOWzKkgVDgRsb55vnIiZ4SQrrRBqiqEIo3ThyZw/mDM+da7O6KaEUeHecUoy
         oqEyxyFk/8Wz+30KncT2Ez03uHA8zMAQB7EfpHqWodGoCKOn46eVdafVGPvksz1u2itd
         X7JDSfyMlwKFO176nl3lcQSAieyPN2jU9QKYeDlCT7wM2BnsWz/THVKhGYfmj2Uzn4Vz
         hTNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798843025; x=1799447825;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xONGhgvMg2Bu34qI0gTrikdXygpqfCXoAu4fr5RxwYY=;
        b=d2R4ZzbfsQ1uBQa5e9ph72NRL9QQffuCevVIrImcQCLqFjSL/T2OXd+WK8gWK0eZn/
         IRUVuVYL8IIldsFCCr/2qV65COocGI22JWf3Hh1/bUjFS6dSDvYmVWANtE9uJCzhZz1e
         7scU1MbdZFkRfqfb9O34j+95et/Imz63wjQDpsy1VXaZh9vQ7y+7IMLXAld0H0fr/0i8
         T2D+sD7VJtuE0GAr43nY/A5stfoxB0ZSyJY3TuX5BCsuPIS9pAWowudbj6RnI/kIr0+h
         Vzn0mmEgywbbLMr9nZ0KHCiscwYScgyyIO26E2VrKpKT3UM0trm0uAdlc4L5EZMU7y46
         NSUg==
X-Forwarded-Encrypted: i=1; AL+hErGfO1dhuAQD6E2g5H9sbg8xiLoJyWVorr301Cx+2YxTptIMItOAJP0SIHUO5iprdCcvalMTIQDLwAg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZmksC2Opdtp+OvGLwOBXB0wsF3/u5MYsUcRcLhhu1sPsl30na
	KJ9OjsBeyFZl4+PQTosl0u9D21fLOpN8yKTv+4ddj7c6bthOYqnBb7ortBuU1iOYGEdbX6BSN1e
	DeMyjujU/axxzPyQfOmojrVnmt24NYpDTkg==
X-Received: from pjkk8.prod.google.com ([2002:a17:90b:57e8:b0:3be:db9e:9962])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:48c7:b0:3b9:47e8:159a with SMTP id 98e67ed59e1d1-3bbbb48d814mr23464078a91.20.1798843024621;
 Fri, 01 Jan 2027 14:37:04 -0800 (PST)
Date: Fri,  1 Jan 2027 22:37:03 +0000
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
Message-ID: <20270101223702.2292953-2-rathodpriyank@google.com>
Subject: [PATCH] PCI/portdrv: Unlink RCiEPs from their RCEC on removal and shutdown
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Lukas Wunner <lukas@wunner.de>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, Sean V Kelley <sean.v.kelley@intel.com>, 
	Qiuxu Zhuo <qiuxu.zhuo@intel.com>, Sourabh Jain <sourabhjain@linux.ibm.com>, 
	"Oliver O'Halloran" <oohall@gmail.com>, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pcie_link_rcec() sets dev->rcec of each RCiEP associated with an RCEC,
but nothing clears it if the RCEC's portdrv probe fails or the RCEC is
removed or shut down, leaving RCiEPs with a dangling pointer to a device
that may be freed.  Existing readers in aer_root_reset() and aer_inject()
also dereference dev->rcec across sleeping calls without taking a
reference on the RCEC.

Protect struct pci_dev.rcec updates and reference acquisition with a
spinlock in rcec.c, and add pcie_unlink_rcec() to clear dev->rcec on
portdrv probe failure, removal, and shutdown (after removing port
services so active AER handlers drain first).  Clear dev->rcec under
pci_bus_sem via pcie_clear_rcec() when an RCiEP is destroyed, and convert
aer_root_reset() and aer_inject() to look up and pin the RCEC via
pcie_get_rcec() and release the reference when done.

Fixes: 507b460f8144 ("PCI/ERR: Add pcie_link_rcec() to associate RCiEPs")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Testing:
  - Reproduced before this patch in QEMU q35 (-smp 2, lockdep enabled) on
    pci/next (82b2a2eebcde): after linking an RCiEP to an RCEC and running
    pcie_portdrv_remove() via device_release_driver(), RCiEP dev->rcec
    remained dangling (dangling=1 cleared=0).
  - Verified after this patch in QEMU q35 (-smp 2, lockdep enabled,
    aer_inject=m loaded via EXPORT_SYMBOL_FOR_MODULES): pcie_portdrv_remove()
    cleared dev->rcec to NULL (dangling=0 cleared=1 get_null=1),
    pcie_unlink_rcec() preserved unrelated RCEC pointers and handled
    rcec_ea == NULL safely, pcie_clear_rcec() cleared RCiEP dev->rcec, and
    a 2-CPU 5,000-cycle link/unlink/clear vs pcie_get_rcec() stress test
    completed cleanly (got_rcec=7309 got_null=9583 bad_ptr=0) with 0
    dmesg/lockdep splats.
  - Verified W=1 C=2 KCFLAGS="-Werror" across rcec.o, portdrv.o, remove.o,
    aer.o, and aer_inject.ko (0 sparse warnings), kernel-doc -Werror,
    checkpatch --strict, and Kconfig matrix (CONFIG_PCIEPORTBUS=y/n,
    CONFIG_PCIEAER=n, CONFIG_PCIEAER_INJECT=m/y).
 drivers/pci/pci.h             | 10 +++++
 drivers/pci/pcie/aer.c        |  6 ++-
 drivers/pci/pcie/aer_inject.c |  9 ++--
 drivers/pci/pcie/portdrv.c    | 11 ++++-
 drivers/pci/pcie/rcec.c       | 81 +++++++++++++++++++++++++++++++++++
 drivers/pci/remove.c          |  1 +
 6 files changed, 112 insertions(+), 6 deletions(-)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 339ecad8c1914..14f018a05bbdd 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -979,6 +979,9 @@ static inline bool pci_dpc_recovered(struct pci_dev *pdev) { return false; }
 void pci_rcec_init(struct pci_dev *dev);
 void pci_rcec_exit(struct pci_dev *dev);
 void pcie_link_rcec(struct pci_dev *rcec);
+void pcie_unlink_rcec(struct pci_dev *rcec);
+void pcie_clear_rcec(struct pci_dev *dev);
+struct pci_dev *pcie_get_rcec(struct pci_dev *dev);
 void pcie_walk_rcec(struct pci_dev *rcec,
 		    int (*cb)(struct pci_dev *, void *),
 		    void *userdata);
@@ -987,6 +990,13 @@ bool pci_rcec_associated(struct pci_dev *rcec, u16 id);
 static inline void pci_rcec_init(struct pci_dev *dev) { }
 static inline void pci_rcec_exit(struct pci_dev *dev) { }
 static inline void pcie_link_rcec(struct pci_dev *rcec) { }
+static inline void pcie_unlink_rcec(struct pci_dev *rcec) { }
+static inline void pcie_clear_rcec(struct pci_dev *dev) { }
+
+static inline struct pci_dev *pcie_get_rcec(struct pci_dev *dev)
+{
+	return NULL;
+}
 static inline void pcie_walk_rcec(struct pci_dev *rcec,
 				  int (*cb)(struct pci_dev *, void *),
 				  void *userdata) { }
diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index b657055772f92..41def3347cf08 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -1921,9 +1921,9 @@ static pci_ers_result_t aer_root_reset(struct pci_dev *dev)
 	 * the RCEC.
 	 */
 	if (type == PCI_EXP_TYPE_RC_END)
-		root = dev->rcec;
+		root = pcie_get_rcec(dev);
 	else
-		root = pcie_find_root_port(dev);
+		root = pci_dev_get(pcie_find_root_port(dev));
 
 	/*
 	 * If the platform retained control of AER, an RCiEP may not have
@@ -1955,6 +1955,8 @@ static pci_ers_result_t aer_root_reset(struct pci_dev *dev)
 		aer_enable_irq(root);
 	}
 
+	pci_dev_put(root);
+
 	return rc ? PCI_ERS_RESULT_DISCONNECT : PCI_ERS_RESULT_RECOVERED;
 }
 
diff --git a/drivers/pci/pcie/aer_inject.c b/drivers/pci/pcie/aer_inject.c
index a71313964c66e..1119d26c52f5a 100644
--- a/drivers/pci/pcie/aer_inject.c
+++ b/drivers/pci/pcie/aer_inject.c
@@ -25,6 +25,7 @@
 #include <linux/stddef.h>
 #include <linux/device.h>
 
+#include "../pci.h"
 #include "portdrv.h"
 
 /*
@@ -379,10 +380,11 @@ static int aer_inject(struct aer_error_inj *einj)
 	dev = pci_get_domain_bus_and_slot(einj->domain, einj->bus, devfn);
 	if (!dev)
 		return -ENODEV;
-	rpdev = pcie_find_root_port(dev);
+	rpdev = pci_dev_get(pcie_find_root_port(dev));
 	/* If Root Port not found, try to find an RCEC */
-	if (!rpdev)
-		rpdev = dev->rcec;
+	if (!rpdev && pci_is_pcie(dev) &&
+	    pci_pcie_type(dev) == PCI_EXP_TYPE_RC_END)
+		rpdev = pcie_get_rcec(dev);
 	if (!rpdev) {
 		pci_err(dev, "Neither Root Port nor RCEC found\n");
 		ret = -ENODEV;
@@ -507,6 +509,7 @@ static int aer_inject(struct aer_error_inj *einj)
 out_put:
 	kfree(err_alloc);
 	kfree(rperr_alloc);
+	pci_dev_put(rpdev);
 	pci_dev_put(dev);
 	return ret;
 }
diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
index f1beb440a3dce..92ec73093d5e7 100644
--- a/drivers/pci/pcie/portdrv.c
+++ b/drivers/pci/pcie/portdrv.c
@@ -694,8 +694,11 @@ static int pcie_portdrv_probe(struct pci_dev *dev,
 		pcie_link_rcec(dev);
 
 	status = pcie_port_device_register(dev);
-	if (status)
+	if (status) {
+		if (type == PCI_EXP_TYPE_RC_EC)
+			pcie_unlink_rcec(dev);
 		return status;
+	}
 
 	pci_save_state(dev);
 
@@ -728,6 +731,9 @@ static void pcie_portdrv_remove(struct pci_dev *dev)
 
 	pcie_port_device_remove(dev);
 
+	if (pci_pcie_type(dev) == PCI_EXP_TYPE_RC_EC)
+		pcie_unlink_rcec(dev);
+
 	pci_disable_device(dev);
 }
 
@@ -740,6 +746,9 @@ static void pcie_portdrv_shutdown(struct pci_dev *dev)
 	}
 
 	pcie_port_device_remove(dev);
+
+	if (pci_pcie_type(dev) == PCI_EXP_TYPE_RC_EC)
+		pcie_unlink_rcec(dev);
 }
 
 static pci_ers_result_t pcie_portdrv_error_detected(struct pci_dev *dev,
diff --git a/drivers/pci/pcie/rcec.c b/drivers/pci/pcie/rcec.c
index 88070ef0019c4..c833908fb3d66 100644
--- a/drivers/pci/pcie/rcec.c
+++ b/drivers/pci/pcie/rcec.c
@@ -9,12 +9,17 @@
  * Copyright (C) 2020 Intel Corp.
  */
 
+#include <linux/export.h>
 #include <linux/kernel.h>
 #include <linux/pci.h>
 #include <linux/pci_regs.h>
+#include <linux/spinlock.h>
 
 #include "../pci.h"
 
+/* Protects pci_dev.rcec updates and reference acquisition */
+static DEFINE_SPINLOCK(rcec_lock);
+
 struct walk_rcec_data {
 	struct pci_dev *rcec;
 	int (*user_callback)(struct pci_dev *dev, void *data);
@@ -59,7 +64,11 @@ static int link_rcec_helper(struct pci_dev *dev, void *data)
 
 	if ((pci_pcie_type(dev) == PCI_EXP_TYPE_RC_END) &&
 	    rcec_assoc_rciep(rcec, dev)) {
+		unsigned long flags;
+
+		spin_lock_irqsave(&rcec_lock, flags);
 		dev->rcec = rcec;
+		spin_unlock_irqrestore(&rcec_lock, flags);
 		pci_dbg(dev, "PME & error events signaled via %s\n",
 			pci_name(rcec));
 	}
@@ -67,6 +76,23 @@ static int link_rcec_helper(struct pci_dev *dev, void *data)
 	return 0;
 }
 
+static int unlink_rcec_helper(struct pci_dev *dev, void *data)
+{
+	struct walk_rcec_data *rcec_data = data;
+	struct pci_dev *rcec = rcec_data->rcec;
+
+	if (pci_is_pcie(dev) && pci_pcie_type(dev) == PCI_EXP_TYPE_RC_END) {
+		unsigned long flags;
+
+		spin_lock_irqsave(&rcec_lock, flags);
+		if (dev->rcec == rcec)
+			dev->rcec = NULL;
+		spin_unlock_irqrestore(&rcec_lock, flags);
+	}
+
+	return 0;
+}
+
 static int walk_rcec_helper(struct pci_dev *dev, void *data)
 {
 	struct walk_rcec_data *rcec_data = data;
@@ -135,6 +161,61 @@ void pcie_link_rcec(struct pci_dev *rcec)
 	walk_rcec(link_rcec_helper, &rcec_data);
 }
 
+/**
+ * pcie_unlink_rcec - Unlink RCiEP devices associated with RCEC.
+ * @rcec: RCEC whose RCiEP devices should be unlinked.
+ *
+ * Clear @rcec from each associated RCiEP device under rcec_lock.
+ */
+void pcie_unlink_rcec(struct pci_dev *rcec)
+{
+	struct walk_rcec_data rcec_data;
+
+	if (!rcec->rcec_ea)
+		return;
+
+	rcec_data.rcec = rcec;
+	rcec_data.user_callback = NULL;
+	rcec_data.user_data = NULL;
+
+	walk_rcec(unlink_rcec_helper, &rcec_data);
+}
+
+/**
+ * pcie_clear_rcec - Clear the associated RCEC pointer on a removed device.
+ * @dev: PCI device being removed from its bus.
+ */
+void pcie_clear_rcec(struct pci_dev *dev)
+{
+	unsigned long flags;
+
+	if (!pci_is_pcie(dev) || pci_pcie_type(dev) != PCI_EXP_TYPE_RC_END)
+		return;
+
+	spin_lock_irqsave(&rcec_lock, flags);
+	dev->rcec = NULL;
+	spin_unlock_irqrestore(&rcec_lock, flags);
+}
+
+/**
+ * pcie_get_rcec - Look up and pin the RCEC associated with an RCiEP.
+ * @dev: RCiEP device.
+ *
+ * Return: a referenced pointer to the associated RCEC, or NULL if none.
+ */
+struct pci_dev *pcie_get_rcec(struct pci_dev *dev)
+{
+	struct pci_dev *rcec;
+	unsigned long flags;
+
+	spin_lock_irqsave(&rcec_lock, flags);
+	rcec = pci_dev_get(dev->rcec);
+	spin_unlock_irqrestore(&rcec_lock, flags);
+
+	return rcec;
+}
+EXPORT_SYMBOL_FOR_MODULES(pcie_get_rcec, "aer_inject");
+
 /**
  * pcie_walk_rcec - Walk RCiEP devices associating with RCEC and call callback.
  * @rcec:	RCEC whose RCiEP devices should be walked
diff --git a/drivers/pci/remove.c b/drivers/pci/remove.c
index e711ac1d4e38a..b63e171d39072 100644
--- a/drivers/pci/remove.c
+++ b/drivers/pci/remove.c
@@ -48,6 +48,7 @@ static void pci_destroy_dev(struct pci_dev *dev)
 
 	down_write(&pci_bus_sem);
 	list_del(&dev->bus_list);
+	pcie_clear_rcec(dev);
 	up_write(&pci_bus_sem);
 
 	pci_doe_destroy(dev);

base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.98.0.rc2.307.g244b56dba8-goog

