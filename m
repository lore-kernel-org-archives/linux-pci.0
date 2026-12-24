Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097492;
	b=N8HdD6dQy1gA71ct0jy2w8Qo/e6lqPZiouG4DWZw+8lZtBRokHubCN3C0Ck/wqV9eBHT
	 331X8wjLT5n5TPhty2MoF4rHAiTHUsMYnvhzzxSBmpqjaNwBx44TDFDDIMv8V+pRzXer4
	 1KJbJrjWNlTN0P9HrGvhi9EsuO973TWW5vNLiAana4wcD/0XwN6oSaqv4QmrHyiXSMUFD
	 u9tT+V82V+M3de9TmcK9aaL/HaTjpEKBabVCkYj1iRlIz9xDA/M11AlNvvIeLfhIFM8Is
	 N33dYWWtS/3h/91af0I1WlVkcXhqoVKbzX3pnyBal+GaS4Wr8pZ6qRynIV1rcgNk4OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1CKpjH4X9i66BRs5ab+DjLicoTq8TcWTZdQc4LgGoZM=;
	b=UhsYn5hIpVT7JlOl2es+d+DSHA81F3bFQxW6eKz02hT5YO+yp5dRf+C2fxmd3HkpUQIK
	 XE7mLZ40NJ8OSd4qpxSpBHUHlmVr4Q8mVo4RdO6C4/8WHryDrit9WNR+dOdlDNdGV4f6B
	 KV8D8vvkqQLK2H0b8Ltv1hTCGitgdRPnOnXOILYMUwYNAPci0vvZQYurbeg7UtYrspG1j
	 8QeV73Pkn8aev1L1vjZWjkh9+hCzK91YBRc+v8RDqryHoxkD07vuVXEjpoHmdcUqCN4jE
	 KGqzRc6Nb6jnoKm5xWjqDUjES0HZGbV8kVyImsmUUxuMviqXVZxKTZT+gPOUS2hrXOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lVhpywMT;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C879606A334
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 07:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C879606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lVhpywMT
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f7779e3249so23556135ad.1
        for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 23:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798097491; x=1798702291; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1CKpjH4X9i66BRs5ab+DjLicoTq8TcWTZdQc4LgGoZM=;
        b=lVhpywMT/ykFigweHbqdxZeM9jToXMfUYM66ix3UqmLMwJOPbUSOS2EBYYnQ8bVnOx
         jLbuWAT3+k0QdfV2cXvpNXp+i2d64C1XxwonLndmOC9aqxEre7IzcZrYcmDO1Fn7kUBn
         3Hjuqd4HBCXIin3nJGbwzxPrjMCfxwUZgwTfw4MfBENZdRp6duySCGDy/qFVtplHE827
         utTfTU0xvXomHyyb7d0ghXGEIILISPyx8GxL60Pv3JaZLEf5O8w686T9KLzHqAc1EMGm
         THKCiRJOQz+6z80aVmD8RfiMP3+v/xiy/qp03DauqFTp1ijNdRvwQXyaWgpuSAx9Kcbk
         HwqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097491; x=1798702291;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1CKpjH4X9i66BRs5ab+DjLicoTq8TcWTZdQc4LgGoZM=;
        b=BulsDewE3D7APodrY7XwQEQL6QYzmTu/2tRa17/kydXW9Dwptlp2J51HPEaQccuyPh
         8NKjT5KFbyN/aFiEJRmYaoMmFpCh/yXtdKv9ZR5xjLqaOvTZJPF6H1Eq4lxCOqEEcbk9
         39qDLwBexISYXzwWHxXuv2GSFXwpyV0+71o2/8iOqPziTJeYcs4lBkxJFlQORXN1ZYxJ
         sa03S0Cy+r/FYzKHHfmCNSpyteobUhk7y5cg0UkQDNWahH/dyr92nHrBjNfSNy/wEa6v
         DzjtPOw3npjUE/PD/niGYh6dWg6nCWYNpmfBnL7AD/IhFvXjDxNOGp0qy9N50VK5IHw2
         GruQ==
X-Forwarded-Encrypted: i=1; AL+hErGiGSOo6ZLtvzubT6Itk9QUJa4WLv683j4dj+WxlOwv1ln1XY2kU7qNINLpXP/UdsIdZbPnDyHZb58=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOf4DVwRTagoY8PLNtG/X7dbd234Uuxf96zxZH/pmPVn5B7MmB
	+xYWaywLgaX2V7+aoOccRZ/3pCO/65FaKafIAkLL2HaHOlIQvMibQ4BCGXl7ds+i3NrO+KV6xIl
	Iv9FE7lxIBklNMIKWs/Dz8A==
X-Received: from pfbhm15.prod.google.com ([2002:a05:6a00:670f:b0:898:802d:e5fa])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:e80a:b0:2f5:a229:9b2e with SMTP id d9443c01a7336-2f77237b451mr65328605ad.25.1798097491128;
 Wed, 23 Dec 2026 23:31:31 -0800 (PST)
Date: Thu, 24 Dec 2026 07:30:56 +0000
In-Reply-To: <20261224073101.757570-1-cchihchien@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224073101.757570-1-cchihchien@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261224073101.757570-10-cchihchien@google.com>
Subject: [PATCH v2 9/9] PCI: pciehp: Clear 10-Bit Tag Requester Enable on removal
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>, Logan Gunthorpe <logang@deltatee.com>, 
	Dongdong Liu <liudongdong3@huawei.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Jacob Moroni <jmoroni@google.com>, 
	Logan Odell <loganodell@google.com>, linux-kernel@vger.kernel.org, 
	"Chih-Chien(CC) Chien" <cchihchien@google.com>
Content-Type: text/plain; charset="UTF-8"

If platform firmware enabled 10-Bit Tag Requester on a Root Port for a
hot-pluggable device that is later removed and replaced by a device
supporting only 8-bit Completer Tags, the Root Port can issue 10-bit-tagged
Config Requests during enumeration of the new device, causing Completion
Timeouts or Malformed TLP errors.

Add pcie_clear_devctl2_and_saved() to atomically clear
PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN in both hardware and the Root Port's
saved PCIe capability state under dev->pcie_cap_lock (and serialize the
PCI_EXP_DEVCTL2 save/restore accesses in pci_save_pcie_state() and
pci_restore_pcie_state() under the same lock).  Call it from
pciehp_unconfigure_device() so neither a concurrent Root Port reset
(host->reset_root_port -> pci_restore_state()) nor a concurrent sibling
reset (pci_bridge_reconfigure_ltr()) can re-enable 10-Bit Tag Requester.
Return 1/0/<0 so pciehp_unconfigure_device() logs only on a successful
clear, records -EIO on config access failure, and refreshes
rp->req_tag_bits from hardware via pcie_read_req_tag_bits() otherwise.

Also serialize dev->saved_cap_space traversals and updates across
_pci_find_saved_cap(), pci_add_saved_cap(), pci_store_saved_state(), and
pci_load_saved_state() under dev->pcie_cap_lock (retrying the allocation
in pci_store_saved_state() if a concurrent port-service probe such as
DPC/AER adds a save buffer between sizing and copying).

Clearing 10-Bit Tag Requester Enable stops new requests from using 10-bit
Tags without disrupting in-flight completions to sibling devices below the
Root Port (PCIe r7.0, sec 7.5.3.16).  Leaving the Root Port without 10-Bit
Tag Requester until reboot is intentional because Linux does not enable
10-Bit Tag Requester on Root Ports; this affects only host-initiated
outbound reads and AtomicOps, not Endpoint-initiated 10-bit DMA.

Note: verified via lockdep-enabled KUnit and live QEMU pciehp hot-remove
(no physical PCIe hotplug hardware with 10-Bit Tag support available).

Suggested-by: Lukas Wunner <lukas@wunner.de>
Link: https://lore.kernel.org/linux-pci/aoAUGPdr9nKj7OZm@wunner.de/
Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 drivers/pci/hotplug/pciehp_pci.c |  25 +++++++-
 drivers/pci/pci.c                | 105 ++++++++++++++++++++++++++++---
 drivers/pci/pci.h                |   2 +
 drivers/pci/probe.c              |   2 +-
 4 files changed, 124 insertions(+), 10 deletions(-)

diff --git a/drivers/pci/hotplug/pciehp_pci.c b/drivers/pci/hotplug/pciehp_pci.c
index 65e50bee1a8c..6e2c2b16ebd7 100644
--- a/drivers/pci/hotplug/pciehp_pci.c
+++ b/drivers/pci/hotplug/pciehp_pci.c
@@ -94,7 +94,7 @@ int pciehp_configure_device(struct controller *ctrl)
  */
 void pciehp_unconfigure_device(struct controller *ctrl, bool presence)
 {
-	struct pci_dev *dev, *temp;
+	struct pci_dev *dev, *temp, *rp;
 	struct pci_bus *parent = ctrl->pcie->port->subordinate;
 	u16 command;
 
@@ -137,5 +137,28 @@ void pciehp_unconfigure_device(struct controller *ctrl, bool presence)
 		pci_dev_put(dev);
 	}
 
+	/*
+	 * Firmware may have enabled 10-Bit Tag Requester on the Root Port for
+	 * the removed device.  Clear it in hardware and in saved state so a
+	 * subsequently hot-added device that only supports 8-bit Completer
+	 * Tags will not receive 10-bit-tagged Config Requests during
+	 * enumeration, even after a Root Port reset and pci_restore_state().
+	 */
+	rp = pcie_find_root_port(ctrl->pcie->port);
+	if (rp && (rp->devcap2 & PCI_EXP_DEVCAP2_10BIT_TAG_REQ)) {
+		int ret;
+
+		ret = pcie_clear_devctl2_and_saved(rp,
+						   PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN);
+		if (ret > 0)
+			pci_info(rp, "disabling 10-Bit Tag Requester on hot-remove\n");
+		if (ret < 0) {
+			WRITE_ONCE(rp->req_tag_bits, -EIO);
+		} else {
+			ret = pcie_read_req_tag_bits(rp);
+			WRITE_ONCE(rp->req_tag_bits, ret > 0 ? ret : -EIO);
+		}
+	}
+
 	pci_unlock_rescan_remove();
 }
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 12144b927437..d60041fa0a93 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1638,11 +1638,13 @@ EXPORT_SYMBOL(pci_set_power_state_locked);
 
 #define PCI_EXP_SAVE_REGS	7
 
-static struct pci_cap_saved_state *_pci_find_saved_cap(struct pci_dev *pci_dev,
-						       u16 cap, bool extended)
+static struct pci_cap_saved_state *
+__pci_find_saved_cap_locked(struct pci_dev *pci_dev, u16 cap, bool extended)
 {
 	struct pci_cap_saved_state *tmp;
 
+	lockdep_assert_held(&pci_dev->pcie_cap_lock);
+
 	hlist_for_each_entry(tmp, &pci_dev->saved_cap_space, next) {
 		if (tmp->cap.cap_extended == extended && tmp->cap.cap_nr == cap)
 			return tmp;
@@ -1650,6 +1652,19 @@ static struct pci_cap_saved_state *_pci_find_saved_cap(struct pci_dev *pci_dev,
 	return NULL;
 }
 
+static struct pci_cap_saved_state *_pci_find_saved_cap(struct pci_dev *pci_dev,
+						       u16 cap, bool extended)
+{
+	struct pci_cap_saved_state *tmp;
+	unsigned long flags;
+
+	spin_lock_irqsave(&pci_dev->pcie_cap_lock, flags);
+	tmp = __pci_find_saved_cap_locked(pci_dev, cap, extended);
+	spin_unlock_irqrestore(&pci_dev->pcie_cap_lock, flags);
+
+	return tmp;
+}
+
 struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap)
 {
 	return _pci_find_saved_cap(dev, cap, false);
@@ -1664,6 +1679,7 @@ static int pci_save_pcie_state(struct pci_dev *dev)
 {
 	int i = 0;
 	struct pci_cap_saved_state *save_state;
+	unsigned long flags;
 	u16 *cap;
 
 	if (!pci_is_pcie(dev))
@@ -1680,7 +1696,9 @@ static int pci_save_pcie_state(struct pci_dev *dev)
 	pcie_capability_read_word(dev, PCI_EXP_LNKCTL, &cap[i++]);
 	pcie_capability_read_word(dev, PCI_EXP_SLTCTL, &cap[i++]);
 	pcie_capability_read_word(dev, PCI_EXP_RTCTL,  &cap[i++]);
+	spin_lock_irqsave(&dev->pcie_cap_lock, flags);
 	pcie_capability_read_word(dev, PCI_EXP_DEVCTL2, &cap[i++]);
+	spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
 	pcie_capability_read_word(dev, PCI_EXP_LNKCTL2, &cap[i++]);
 	pcie_capability_read_word(dev, PCI_EXP_SLTCTL2, &cap[i++]);
 
@@ -1694,6 +1712,7 @@ static void pci_restore_pcie_state(struct pci_dev *dev)
 {
 	int i = 0;
 	struct pci_cap_saved_state *save_state;
+	unsigned long flags;
 	u16 *cap;
 
 	/*
@@ -1719,7 +1738,9 @@ static void pci_restore_pcie_state(struct pci_dev *dev)
 	pcie_capability_write_word(dev, PCI_EXP_LNKCTL, cap[i++]);
 	pcie_capability_write_word(dev, PCI_EXP_SLTCTL, cap[i++]);
 	pcie_capability_write_word(dev, PCI_EXP_RTCTL, cap[i++]);
+	spin_lock_irqsave(&dev->pcie_cap_lock, flags);
 	pcie_capability_write_word(dev, PCI_EXP_DEVCTL2, cap[i++]);
+	spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
 	pcie_capability_write_word(dev, PCI_EXP_LNKCTL2, cap[i++]);
 	pcie_capability_write_word(dev, PCI_EXP_SLTCTL2, cap[i++]);
 }
@@ -1742,6 +1763,48 @@ static void pcie_update_saved_devctl(struct pci_dev *dev, u16 clear, u16 set)
 	*devctl = (*devctl & ~clear) | set;
 }
 
+/*
+ * Clear bits in PCI_EXP_DEVCTL2 in both hardware and the saved PCIe
+ * capability state under dev->pcie_cap_lock, serializing against
+ * pci_save_pcie_state(), pci_restore_pcie_state(), and concurrent RMW
+ * writers.  Device Control 2 is the fifth register saved by
+ * pci_save_pcie_state().
+ *
+ * Return: 1 if any bit in @clear was set in hardware and cleared,
+ * 0 if all bits in @clear were already clear, or a negative errno on
+ * config space read/write failure.
+ */
+int pcie_clear_devctl2_and_saved(struct pci_dev *dev, u16 clear)
+{
+	struct pci_cap_saved_state *save_state;
+	unsigned long flags;
+	int ret;
+	u16 ctl2;
+
+	spin_lock_irqsave(&dev->pcie_cap_lock, flags);
+	save_state = __pci_find_saved_cap_locked(dev, PCI_CAP_ID_EXP, false);
+	if (save_state && save_state->cap.size >= 5 * sizeof(u16)) {
+		u16 *cap = (u16 *)&save_state->cap.data[0];
+
+		cap[4] &= ~clear;
+	}
+	ret = pcie_capability_read_word(dev, PCI_EXP_DEVCTL2, &ctl2);
+	if (ret) {
+		ret = pcibios_err_to_errno(ret);
+	} else if (PCI_POSSIBLE_ERROR(ctl2)) {
+		ret = -EIO;
+	} else if (ctl2 & clear) {
+		ret = pcie_capability_write_word(dev, PCI_EXP_DEVCTL2,
+						 ctl2 & ~clear);
+		ret = ret ? pcibios_err_to_errno(ret) : 1;
+	} else {
+		ret = 0;
+	}
+	spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
+
+	return ret;
+}
+
 static int pci_save_pcix_state(struct pci_dev *dev)
 {
 	int pos;
@@ -1907,15 +1970,19 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	struct pci_saved_state *state;
 	struct pci_cap_saved_state *tmp;
 	struct pci_cap_saved_data *cap;
-	size_t size;
+	unsigned long flags;
+	size_t size, cur_size;
 
 	if (!dev->state_saved)
 		return NULL;
 
+retry:
 	size = sizeof(*state) + sizeof(struct pci_cap_saved_data);
 
+	spin_lock_irqsave(&dev->pcie_cap_lock, flags);
 	hlist_for_each_entry(tmp, &dev->saved_cap_space, next)
 		size += sizeof(struct pci_cap_saved_data) + tmp->cap.size;
+	spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
 
 	state = kzalloc(size, GFP_KERNEL);
 	if (!state)
@@ -1924,12 +1991,22 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	memcpy(state->config_space, dev->saved_config_space,
 	       sizeof(state->config_space));
 
+	cur_size = sizeof(*state) + sizeof(struct pci_cap_saved_data);
 	cap = state->cap;
+	spin_lock_irqsave(&dev->pcie_cap_lock, flags);
 	hlist_for_each_entry(tmp, &dev->saved_cap_space, next) {
 		size_t len = sizeof(struct pci_cap_saved_data) + tmp->cap.size;
+
+		cur_size += len;
+		if (cur_size > size) {
+			spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
+			kfree(state);
+			goto retry;
+		}
 		memcpy(cap, &tmp->cap, len);
 		cap = (struct pci_cap_saved_data *)((u8 *)cap + len);
 	}
+	spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
 	/* Empty cap_save terminates list */
 
 	return state;
@@ -1945,6 +2022,8 @@ int pci_load_saved_state(struct pci_dev *dev,
 			 struct pci_saved_state *state)
 {
 	struct pci_cap_saved_data *cap;
+	unsigned long flags;
+	int ret = 0;
 
 	dev->state_saved = false;
 
@@ -1954,21 +2033,27 @@ int pci_load_saved_state(struct pci_dev *dev,
 	memcpy(dev->saved_config_space, state->config_space,
 	       sizeof(state->config_space));
 
+	spin_lock_irqsave(&dev->pcie_cap_lock, flags);
 	cap = state->cap;
 	while (cap->size) {
 		struct pci_cap_saved_state *tmp;
 
-		tmp = _pci_find_saved_cap(dev, cap->cap_nr, cap->cap_extended);
-		if (!tmp || tmp->cap.size != cap->size)
-			return -EINVAL;
+		tmp = __pci_find_saved_cap_locked(dev, cap->cap_nr,
+						  cap->cap_extended);
+		if (!tmp || tmp->cap.size != cap->size) {
+			ret = -EINVAL;
+			break;
+		}
 
 		memcpy(tmp->cap.data, cap->data, tmp->cap.size);
 		cap = (struct pci_cap_saved_data *)((u8 *)cap +
 		       sizeof(struct pci_cap_saved_data) + cap->size);
 	}
+	spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
 
-	dev->state_saved = true;
-	return 0;
+	if (!ret)
+		dev->state_saved = true;
+	return ret;
 }
 EXPORT_SYMBOL_GPL(pci_load_saved_state);
 
@@ -3480,7 +3565,11 @@ void pci_ea_init(struct pci_dev *dev)
 static void pci_add_saved_cap(struct pci_dev *pci_dev,
 	struct pci_cap_saved_state *new_cap)
 {
+	unsigned long flags;
+
+	spin_lock_irqsave(&pci_dev->pcie_cap_lock, flags);
 	hlist_add_head(&new_cap->next, &pci_dev->saved_cap_space);
+	spin_unlock_irqrestore(&pci_dev->pcie_cap_lock, flags);
 }
 
 /**
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 61f772e64bd6..aabd94986590 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -270,6 +270,7 @@ int pci_add_ext_cap_save_buffer(struct pci_dev *dev,
 struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
 struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
 						   u16 cap);
+int pcie_clear_devctl2_and_saved(struct pci_dev *dev, u16 clear);
 
 /*
  * Tag size for PCIe Requesters from "pci=pcie_tag_bits=": 8 or 10.
@@ -548,6 +549,7 @@ int __must_check pci_reassign_resource(struct pci_dev *dev, int i, resource_size
 int pci_configure_tags(struct pci_dev *dev, void *ign);
 bool pcie_10bit_tag_path_supported(struct pci_dev *dev);
 int pcie_cmpl_tag_cap(struct pci_dev *dev);
+int pcie_read_req_tag_bits(struct pci_dev *dev);
 int pcie_req_tag_enabled(struct pci_dev *dev);
 bool pci_bus_read_dev_vendor_id(struct pci_bus *bus, int devfn, u32 *pl,
 				int rrs_timeout);
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 9fb811ba5459..c925b5a7d898 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2406,7 +2406,7 @@ int pcie_cmpl_tag_cap(struct pci_dev *dev)
  *
  * Return: 10, 8, 5, or a negative errno on config read error.
  */
-static int pcie_read_req_tag_bits(struct pci_dev *dev)
+int pcie_read_req_tag_bits(struct pci_dev *dev)
 {
 	struct pci_dev *pf = pci_physfn(dev);
 	u16 ctl, ctl2;
-- 
2.98.0.rc2.307.g244b56dba8-goog

