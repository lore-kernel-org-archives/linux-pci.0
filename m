Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080235;
	b=WR/diVzHGy9c5h/6s3is3kFpt2Y6ymdg6qgV7bx+CQokNesGL+V29cKS0XcwVv7RrKcx
	 zsyUQZwinEiDo4oQprOp3DGMXM5XGYQODHlVB6yBN/RjTJxOBhy4iFaLufxvDo3XQtzdU
	 A0+HJ381Wvxa2dg+PzAPRvxGvXesuXbMF30WN4Dw8kr7mAcC0zPebCdBiNyLr3luSRQ84
	 n5C69f7ZcgZDSmcpKe47X2+39KL7ATYqbFkVI0c0MVnWLk3Qq8gTbfNlzlk6DopBlg+Ay
	 x4XEbHJ4YB0xuTltZemGqSp8KgQcuff76lXucTRk8W03/GDF2gMzwqhxmWPr5WRsHaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080235;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=VBaQau3r0u47bOh5Onm+O3vDq1Pky0Yr9V1Z0sB7zoY=;
	b=PRpSPvmA5WIrF/YDVwHjHPZZne669lkebBFWmpw9dUYHV9Tqsu5GpUGnGboDjNBou7hm
	 ZpQ85sA7s1IMX+kjHelOB0Z/jV4IkvFuur0WerzzzJMz7nzcBv6/59pOoRAj+QgDwDs8V
	 8esrilxrkCIVoynpG8nZs7HU8wy8RAYCX1TR9AnV3Q0aVJLGxzi9yA1S8005IauLqrINw
	 DO+Kqi+ooPQHtfCI0qeXBDUqnecBV2BzaemyQizjH8VJvkD/5vjgK8ivF/lIIlitHZ9gf
	 QHHEWd3as6pb3Fxz2hwPYpCwNTVp1AKgv0tp6erySIUforNBTIsAgFFt2naVVeriOnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=QY8jMSLq;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7308A606A336;
	Thu, 24 Dec 2026 02:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7308A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=QY8jMSLq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1798080168;
	bh=VBaQau3r0u47bOh5Onm+O3vDq1Pky0Yr9V1Z0sB7zoY=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=QY8jMSLqH5QaPnOGo5fQ3YHfgdYpdYHDdHlfNvPRd3j8MBNw3k50AeuXJ1VHJMOZm
	 CUiuiRw2clOMEsVJOY8F1S2KqVYr3ytzU8kF8UUtYCl9kGIGsdlQDmIqvMtScE59qf
	 iXPihe/zgYvrAazvADdtRRAynIGQSWw+G4r4kZ58=
X-QQ-mid: zesmtpsz8t1798080154t6be958c2
X-QQ-Originating-IP: yTukfGB5a7lFb+zLJ7aqKxeM5TZvs/K4gvj4LAUBb1o=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 24 Dec 2026 10:42:32 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 16669152487154950814
EX-QQ-RecipientCnt: 6
From: Kun An <ankun@uniontech.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Kun An <ankun@uniontech.com>,
	stable@vger.kernel.org
Subject: [PATCH] PCI: pciehp: Avoid false device replacement on empty slots
Date: Thu, 24 Dec 2026 10:42:22 +0800
Message-Id: <20261224024222.1638187-1-ankun@uniontech.com>
X-Mailer: git-send-email 2.20.1
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: MF0gDH/xeMiq8kL1v/BdlM1F+x2HvKzNTWzNmcpbJYtLCDrzkRIh3u5W
	Y3MyJlhsz0ELdHUKK6Mmz8mLsXSjn0/ePRUzjKkhDJeFl2mbwB/CO0AUWjrKOT0yW/u8uM4
	8UPfOgOGGfjsi0bpILLWK8+3je9StmtcE7k3Oa6VDDNY8OlQYKnu48DbYf8Yb1O4WRXpCW/
	0mGhgbeRynt/Bes/8HFFBlQv9SoLP0NiHemfDmlYtizGpFIKdUBBTL5yeGE1u3Cudc4S9nP
	gP0lMOnA6xhV6KrMnZMiVQx5ljqKjYn7UXdqLmicLPlqHU9+knrAhUZtiHD1pAwv+GIo0MJ
	nNyDjK5nbVfcO7eWyX+SH8WmMkgCmDVvZpI17QTlfnR/EHsp92tEWmEvvzty7NQfHs5yHhh
	41KMbMGCyFWKZGUUzoJVAbpju/tpp2WJ0+LJ/8TPP1t8wbAclG3Nvyx3pKA0hQHEGb2ZEh6
	bfDoUR+mSfHvJubltdNuMctErZVrNxmHUn9m9TCYnIA3XVwxb/mmMrDVJBuZG9ziH4HNUYb
	JSc0IqR13movKLxynfvnyJodGY5Mt36Qk8Uwokd3dYgB7ZInyte4sJLIGXQVhngqSyU8RWR
	Bk0zImr69zjFtzdedovXABwyVHmN+x6hyPT9xZrTNqlm8yxs7hHykEzsMxHFDVY9YIgeYvR
	zi75eeqphX1ierO9vpGVYGQ2h5EWuZ1WrSeuCDHnC+4nR9lt56Tadgh6jgGnkWi6Lw8VyRo
	4EcrirrvYGWRYDtdhk4OYXqa+7CSita1H9dMg1TbS9vDqEBticechUIBowX7FrZjD4geLdu
	esZC4K3JIMclD89lDEv58Bi3Z/j/HKw1CkxW2tePazYmCxReFDmJGD5nDYP7BQKTMozNqZC
	rpUd8pxZKNU9bVHO/cozHxqpC/3p/uuI6gOXyLibT/38W+bGwo256496UHlhanfuuA5wOXh
	E2dVEeUIFOGeVykkeBAVX6LBlNN9DdhBzV21qWNlDWQxxawXn6eILAdxUdnvu6gFA9iLHvx
	4cHwD2joG2VD6DVrSC
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

The pciehp state documentation defines OFF_STATE as a powered-off slot
with no subordinate devices and ON_STATE as a powered-on slot with its
devices enumerated.  The implementation, however, does not enforce the
enumeration part of that contract: when a slot is already powered,
__pciehp_enable_slot() returns success via the "Already enabled" path
without calling board_added() or pciehp_configure_device(), and
pciehp_enable_slot() then transitions to ON_STATE.

commit 9d573d19547b ("PCI: pciehp: Detect device replacement during system
sleep") assumes that ON_STATE guarantees an enumerated Function 0 and
treats pci_get_slot() returning NULL as proof that the device was replaced
during sleep.  Because ON_STATE can be entered without an enumerated
device, the check is ambiguous: pci_get_slot() can return NULL for a slot
that never had an enumerated pci_dev, yet pciehp_device_replaced() returns
true and pciehp_resume_noirq() synthesizes a PDC.  The patch therefore
cannot distinguish a slot which never enumerated a device from one whose
device was removed or replaced during sleep, and misclassifies the former
as a replacement.

On platforms such as KaiTian D3000, firmware keeps an empty hotplug slot
powered while reporting Presence Detect State as set.  Probe therefore
enters ON_STATE without an enumerated pci_dev.  After S4 resume, the
false replacement synthesizes a PDC and triggers remove_board() and slot
power-off for a device that never existed, which can leave cmd_busy set
and cause hotplug command timeouts.

Fix this by tracking whether Function 0 has actually been enumerated below
the hotplug bridge.  Set device_enumerated when Function 0 is found during
probe or configuration, and clear it after unconfiguration.  When
pci_get_slot() returns NULL, report a replacement only if device_enumerated
is set.  This preserves detection of real removal or replacement during
system sleep without treating a never-enumerated slot as removed.

Fixes: 9d573d19547b ("PCI: pciehp: Detect device replacement during system sleep")
Cc: stable@vger.kernel.org
Signed-off-by: Kun An <ankun@uniontech.com>
---
 drivers/pci/hotplug/pciehp.h     | 3 +++
 drivers/pci/hotplug/pciehp_hpc.c | 6 ++++--
 drivers/pci/hotplug/pciehp_pci.c | 6 +++++-
 3 files changed, 12 insertions(+), 3 deletions(-)
diff --git a/drivers/pci/hotplug/pciehp.h b/drivers/pci/hotplug/pciehp.h
index debc79b0adfb..6be648c87d0c 100644
--- a/drivers/pci/hotplug/pciehp.h
+++ b/drivers/pci/hotplug/pciehp.h
@@ -49,6 +49,8 @@ extern int pciehp_poll_time;
  * @dsn: cached copy of Device Serial Number of Function 0 in the hotplug slot
  *	(PCIe r6.2 sec 7.9.3); used to determine whether a hotplugged device
  *	was replaced with a different one during system sleep
+ * @device_enumerated: whether Function 0 was enumerated below the hotplug
+ *	bridge
  * @slot_cap: cached copy of the Slot Capabilities register
  * @inband_presence_disabled: In-Band Presence Detect Disable supported by
  *	controller and disabled per spec recommendation (PCIe r5.0, appendix I
@@ -94,6 +96,7 @@ struct controller {
 
 	u32 slot_cap;				/* capabilities and quirks */
 	unsigned int inband_presence_disabled:1;
+	unsigned int device_enumerated:1;
 
 	u16 slot_ctrl;				/* control register access */
 	struct mutex ctrl_lock;
diff --git a/drivers/pci/hotplug/pciehp_hpc.c b/drivers/pci/hotplug/pciehp_hpc.c
index a692b92e33d1..6e7b17c6e5ea 100644
--- a/drivers/pci/hotplug/pciehp_hpc.c
+++ b/drivers/pci/hotplug/pciehp_hpc.c
@@ -584,7 +584,7 @@ bool pciehp_device_replaced(struct controller *ctrl)
 
 	pdev = pci_get_slot(ctrl->pcie->port->subordinate, PCI_DEVFN(0, 0));
 	if (!pdev)
-		return true;
+		return ctrl->device_enumerated;
 
 	if (pci_read_config_dword(pdev, PCI_VENDOR_ID, &reg) ||
 	    reg != (pdev->vendor | (pdev->device << 16)) ||
@@ -1096,8 +1096,10 @@ struct controller *pcie_init(struct pcie_device *dev)
 	}
 
 	pdev = pci_get_slot(subordinate, PCI_DEVFN(0, 0));
-	if (pdev)
+	if (pdev) {
 		ctrl->dsn = pci_get_dsn(pdev);
+		ctrl->device_enumerated = 1;
+	}
 	pci_dev_put(pdev);
 
 	return ctrl;
diff --git a/drivers/pci/hotplug/pciehp_pci.c b/drivers/pci/hotplug/pciehp_pci.c
index 65e50bee1a8c..76bbc460c105 100644
--- a/drivers/pci/hotplug/pciehp_pci.c
+++ b/drivers/pci/hotplug/pciehp_pci.c
@@ -40,6 +40,7 @@ int pciehp_configure_device(struct controller *ctrl)
 
 	dev = pci_get_slot(parent, PCI_DEVFN(0, 0));
 	if (dev) {
+		ctrl->device_enumerated = 1;
 		/*
 		 * The device is already there. Either configured by the
 		 * boot firmware or a previous hotplug event.
@@ -73,7 +74,9 @@ int pciehp_configure_device(struct controller *ctrl)
 	down_read_nested(&ctrl->reset_lock, ctrl->depth);
 
 	dev = pci_get_slot(parent, PCI_DEVFN(0, 0));
-	ctrl->dsn = pci_get_dsn(dev);
+	ctrl->device_enumerated = !!dev;
+	if (dev)
+		ctrl->dsn = pci_get_dsn(dev);
 	pci_dev_put(dev);
 
  out:
@@ -137,5 +140,6 @@ void pciehp_unconfigure_device(struct controller *ctrl, bool presence)
 		pci_dev_put(dev);
 	}
 
+	ctrl->device_enumerated = 0;
 	pci_unlock_rescan_remove();
 }
-- 
2.43.0
