Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744741;
	b=Hw/W8fQSTt3OZsXq1/N2eaxYhfIgsNdZ3QjwbKD89QLAZehDosK7Q3MH5gO0O8S0RFGi
	 MNnae6z7se87hhQawoIC3+eXX7s7tTdGEHWQX1sU8zMCTWjKJL/9pmlHRPVYAMUlkkMxZ
	 uTGfwwwEi+tXMJMyltLQHCWLor/Eez+WaWqHGuzsfJR2bdKKLFzgmXQrhx3ePsiRKW7Fg
	 tjeStvQAgTTX/4ilhhyVliDNBSJ3E5rlSZfbQKtKLGTrOPkOfvTVVJipHQ2/LOjCnXO7f
	 FuB2hxeVULXekEtydSAycYBoFRg/I2oGAh4urDSEMLYvI5wDja5CWi2xic6WvBzCkHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=DYw+yaD0x39gZ4wlaMu8y/t/CDzkKq5Q3ag943gzRxA=;
	b=bhRDqyavG7+GV2UWrAhtppT4hd99/tDeAuMW/QkpTtLnAdqg+kbGowg5GoZY1BvRFPVE
	 aB+uceEdw96hfmV8juMbNvvwYqXSVN0008009BPAyaVZR47fedFywJl3TpB9bTcQb6VXq
	 /uS+JLDJCzaAsap5ziUREqY55MkRO/xltP/WvRjeriqIc9W6tW5IR7aHqrQXGZwTsr5l8
	 4QdoqJbd5ukWQPHq82cU7GxPjmtOMTQ4YmdqVxgZEuvWMgA37i500jhR2fterZblSxaU3
	 W5HFFsUtxtnfvpuiT0OmIe5317ogM37/2BRTx7zXdzRd+7yt6fhO7V+S+E09fisC0qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y7DzM3yS;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E90AB606A685
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 19:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E90AB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y7DzM3yS
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc7656575bso4841247a91.1
        for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 11:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798744740; x=1799349540; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DYw+yaD0x39gZ4wlaMu8y/t/CDzkKq5Q3ag943gzRxA=;
        b=Y7DzM3ySL4DzIqm6ya+p/2zAe8TiirzUZqncID+YDPKB8FU23af/dG/vOvcSIY7YeS
         iEvhTe4ymWbhzlAtOBR6FaX1RrcEJl4AuisuFkLYuZqkTDSLJgYLjowdMlrevC8W3nCl
         /KzQmilpPsUjxI9tQCmUFnHKQPhLFCPpJG/VdFbHDp6JLJxh5Na1bBgXtVfFvAde+vmc
         8S41xWO9h6wPoMEgwDvsVoCIxm/4McNDL5jjrydBZr663iH0ptXKxAYUSPBZS8rN0+BW
         pdIrj9QL0LYtnjN94qKsGZ53hWRXaVSwaalBjsjDVVcKNGJsem6zrJMG/uA4VZj4oH0t
         UpWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798744740; x=1799349540;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DYw+yaD0x39gZ4wlaMu8y/t/CDzkKq5Q3ag943gzRxA=;
        b=qQd4EXtqetyH/5HePmyiR4B9JUB5gYnX/Qdh+rjrUtb9bTgBS+lylK8XcDQq1ZgUEb
         Hng/+mDaxnDaajKZKSRAvJrycOh+2rMjBso0EfZUNS8CggS6jWwIfgywOZKkL0OP+Yj1
         MZ+luIMt8b83Q4o2QB6d3iJe1Si2KxrRHuH0M6pHkEnAJs28o6uEO8bcwkUy0i1D03VI
         bM9H87zCh4NGNnAn7cKLpTta90rcURXDDkDsfSWV4eBKJRYmwwWxOQKso8DGcmKWx8OY
         NftlcxxSZ3wY9sLyQgVAeq/qUHIuOYC7imbAtVO9qtH0Mt265MLlLwzfDC+fjgVkbfdz
         qxQA==
X-Forwarded-Encrypted: i=1; AL+hErFJd6zXpZpTU9xsawNru3WNeYzPK64LV9FJSLMmioHsAbDFcAn11enAjjBBXfJXiR7IKvuJhx9AVO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1Ojn+mYxuL8tXfvwAvMnwQ2dmaaE/bZfevFr2972I3wjosqlx
	1h0vzoAnrCakM/+S1/Do8nj1D2y5NzqOuODu2gCwEsc17EFP3OhmJneT7pDkgwCM/BobzcQm2c2
	HmEqFvuQsGi4LBhF8vW4ui+4Gx0a8h+3BKw==
X-Received: from pgha32-n2.prod.google.com ([2002:a05:6a02:8720:20b0:ce4:2d4:947f])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:48:b0:3b9:be4b:9850 with SMTP id 98e67ed59e1d1-3bbbb43f497mr22390787a91.14.1798744740124;
 Thu, 31 Dec 2026 11:19:00 -0800 (PST)
Date: Thu, 31 Dec 2026 19:18:58 +0000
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
Message-ID: <20261231191856.396318-5-rathodpriyank@google.com>
Subject: [PATCH 1/2] PCI/AER: Serialize AER register updates with saved state
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Lukas Wunner <lukas@wunner.de>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, Dan Williams <djbw@kernel.org>, 
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, Dave Jiang <dave.jiang@intel.com>, 
	Terry Bowman <terry.bowman@amd.com>, Robert Richter <rrichter@amd.com>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pci_save_aer_state() and pci_restore_aer_state() access the AER registers
and the saved AER capability state without serialization, and
pci_store_saved_state() and pci_load_saved_state() copy the saved AER
state with a plain memcpy().  Upcoming runtime updates of AER registers
need to keep the hardware and the saved state consistent.

Add a spinlock to struct aer_info and hold it while saving or restoring
the AER registers and while copying the saved AER state.  Take it with
spin_lock_irqsave() because pci_restore_state() may run in softirq
context.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci.c      | 13 ++++++++++--
 drivers/pci/pci.h      |  6 ++++++
 drivers/pci/pcie/aer.c | 48 +++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 64 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index ab4d40500bf9..bb5b10d30dc8 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -2086,7 +2086,12 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	cap = state->cap;
 	hlist_for_each_entry(tmp, &dev->saved_cap_space, next) {
 		size_t len = sizeof(struct pci_cap_saved_data) + tmp->cap.size;
-		memcpy(cap, &tmp->cap, len);
+
+		if (IS_ENABLED(CONFIG_PCIEAER) && tmp->cap.cap_extended &&
+		    tmp->cap.cap_nr == PCI_EXT_CAP_ID_ERR)
+			pci_aer_store_saved_state(dev, cap, &tmp->cap);
+		else
+			memcpy(cap, &tmp->cap, len);
 		cap = (struct pci_cap_saved_data *)((u8 *)cap + len);
 	}
 	/* Empty cap_save terminates list */
@@ -2121,7 +2126,11 @@ int pci_load_saved_state(struct pci_dev *dev,
 		if (!tmp || tmp->cap.size != cap->size)
 			return -EINVAL;
 
-		memcpy(tmp->cap.data, cap->data, tmp->cap.size);
+		if (IS_ENABLED(CONFIG_PCIEAER) && cap->cap_extended &&
+		    cap->cap_nr == PCI_EXT_CAP_ID_ERR)
+			pci_aer_load_saved_state(dev, &tmp->cap, cap);
+		else
+			memcpy(tmp->cap.data, cap->data, tmp->cap.size);
 		cap = (struct pci_cap_saved_data *)((u8 *)cap +
 		       sizeof(struct pci_cap_saved_data) + cap->size);
 	}
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 339ecad8c191..704af574e896 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -1432,6 +1432,12 @@ static inline void of_pci_make_host_bridge_node(struct pci_host_bridge *bridge)
 static inline void of_pci_remove_host_bridge_node(struct pci_host_bridge *bridge) { }
 #endif
 
+void pci_aer_store_saved_state(struct pci_dev *dev,
+			       struct pci_cap_saved_data *dst,
+			       const struct pci_cap_saved_data *src);
+void pci_aer_load_saved_state(struct pci_dev *dev,
+			      struct pci_cap_saved_data *dst,
+			      const struct pci_cap_saved_data *src);
 #ifdef CONFIG_PCIEAER
 void pci_no_aer(void);
 void pci_aer_init(struct pci_dev *dev);
diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index b657055772f9..bf47d01307f0 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -30,6 +30,7 @@
 #include <linux/kfifo.h>
 #include <linux/ratelimit.h>
 #include <linux/slab.h>
+#include <linux/spinlock.h>
 #include <linux/vmcore_info.h>
 #include <acpi/apei.h>
 #include <acpi/ghes.h>
@@ -56,7 +57,11 @@ struct aer_rpc {
 	DECLARE_KFIFO(aer_fifo, struct aer_err_source, AER_ERROR_SOURCES_MAX);
 };
 
-/* AER info for the device */
+/*
+ * AER info for the device.  pci_aer_init() allocates it before setting
+ * dev->aer_cap, and it is only freed when the pci_dev is released, so it is
+ * always valid when dev->aer_cap is set.
+ */
 struct aer_info {
 
 	/*
@@ -94,6 +99,13 @@ struct aer_info {
 	/* Ratelimits for errors */
 	struct ratelimit_state correctable_ratelimit;
 	struct ratelimit_state nonfatal_ratelimit;
+
+	/*
+	 * Serializes AER register RMWs with the saved AER capability state.
+	 * pci_restore_state() may run in softirq context, so use
+	 * spin_lock_irqsave().  Lock order: pci_cfg_access_lock -> lock.
+	 */
+	spinlock_t lock;
 };
 
 #define AER_ANFE			(PCI_ERR_UNC_UNX_COMP |		\
@@ -359,6 +371,7 @@ void pci_save_aer_state(struct pci_dev *dev)
 {
 	int aer = dev->aer_cap;
 	struct pci_cap_saved_state *save_state;
+	unsigned long flags;
 	u32 *cap;
 
 	if (!aer)
@@ -369,18 +382,21 @@ void pci_save_aer_state(struct pci_dev *dev)
 		return;
 
 	cap = &save_state->cap.data[0];
+	spin_lock_irqsave(&dev->aer_info->lock, flags);
 	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, cap++);
 	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_SEVER, cap++);
 	pci_read_config_dword(dev, aer + PCI_ERR_COR_MASK, cap++);
 	pci_read_config_dword(dev, aer + PCI_ERR_CAP, cap++);
 	if (pcie_cap_has_rtctl(dev))
 		pci_read_config_dword(dev, aer + PCI_ERR_ROOT_COMMAND, cap++);
+	spin_unlock_irqrestore(&dev->aer_info->lock, flags);
 }
 
 void pci_restore_aer_state(struct pci_dev *dev)
 {
 	int aer = dev->aer_cap;
 	struct pci_cap_saved_state *save_state;
+	unsigned long flags;
 	u32 *cap;
 
 	if (!aer)
@@ -391,12 +407,41 @@ void pci_restore_aer_state(struct pci_dev *dev)
 		return;
 
 	cap = &save_state->cap.data[0];
+	spin_lock_irqsave(&dev->aer_info->lock, flags);
 	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, *cap++);
 	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_SEVER, *cap++);
 	pci_write_config_dword(dev, aer + PCI_ERR_COR_MASK, *cap++);
 	pci_write_config_dword(dev, aer + PCI_ERR_CAP, *cap++);
 	if (pcie_cap_has_rtctl(dev))
 		pci_write_config_dword(dev, aer + PCI_ERR_ROOT_COMMAND, *cap++);
+	spin_unlock_irqrestore(&dev->aer_info->lock, flags);
+}
+
+/*
+ * The AER saved-state buffer is only allocated by pci_aer_init() after
+ * dev->aer_info, so dev->aer_info is valid here.
+ */
+void pci_aer_store_saved_state(struct pci_dev *dev,
+			       struct pci_cap_saved_data *dst,
+			       const struct pci_cap_saved_data *src)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&dev->aer_info->lock, flags);
+	memcpy(dst, src, sizeof(*src) + src->size);
+	spin_unlock_irqrestore(&dev->aer_info->lock, flags);
+}
+
+void pci_aer_load_saved_state(struct pci_dev *dev,
+			      struct pci_cap_saved_data *dst,
+			      const struct pci_cap_saved_data *src)
+{
+	struct aer_info *info = dev->aer_info;
+	unsigned long flags;
+
+	spin_lock_irqsave(&info->lock, flags);
+	memcpy(dst->data, src->data, dst->size);
+	spin_unlock_irqrestore(&info->lock, flags);
 }
 
 void pci_aer_init(struct pci_dev *dev)
@@ -410,6 +455,7 @@ void pci_aer_init(struct pci_dev *dev)
 	if (!dev->aer_info)
 		return;
 
+	spin_lock_init(&dev->aer_info->lock);
 	ratelimit_state_init(&dev->aer_info->correctable_ratelimit,
 			     DEFAULT_RATELIMIT_INTERVAL, DEFAULT_RATELIMIT_BURST);
 	ratelimit_state_init(&dev->aer_info->nonfatal_ratelimit,
-- 
2.98.0.rc2.307.g244b56dba8-goog

