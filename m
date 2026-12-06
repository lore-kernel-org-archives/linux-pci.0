Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573797;
	b=UAwj7uGsFNTeRKuaqnkdSyKtoQCn70D7ghQIh/93A+89PG/wvsqu8tsG4lyRturCPuA/
	 dZ8XiD/tlrjcF5kw06i5/3fB/Juhq2RylfYgSPet2EVvN6VyWFZNJmiNt7LZiJu3IvqNQ
	 MfT37iR2rzRhUS53z1caWLMZ9bsR1865kWNHyaRgbeH/GTBXce7J65Kaw0dfxjr+mDAp/
	 l/z/VmjQzVvf/9eeFLzUFZ2G+8zFZM97l2RmN69TntfcuDNdhn65PEi+dxl6lk6m5mr6R
	 vOTXwMYcbX5L1njzh9SfSnhvKh+nQ38rKJrDfub0q3pJeXV1TbBiunXLdNOtRciKkzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573797;
	h=DMARC-Filter:DKIM-Signature:To:Content-Transfer-Encoding:
	 X-Original-From:Content-Type:Cc:From:Message-Id:Mime-Version:X-Mailer:
	 X-Lms-Return-Path:Subject:Date;
	bh=9Kq0npbONv0RtEsj4TxyTHTpbAqvK0CMDiF+3l1nnCU=;
	b=tCDuo65i2zrE8gJ3w/djjiosdso9NnwQS1f02HQnZ5TnCXiukMF6RBZYVkdpoo6j4Txv
	 VlbWssPT3HXVY0YtiBS77p/9dRNi91hiwAi88Yjc6ZxjSiF6EZNekOZ+II6nqwmfQR9cD
	 uAP/MAKa4jHf91ryrK5Dn9rYVTUYRqePNDnyMwyqmKa4ebGl28tDUsxIgIjsa6vUIEvOc
	 nvM77cbyubDncVWzP/F4GWwc5b3z6Rrl3E/kEXw+CNNb9rWHUMRNVR15M8Nvgwnui7HpO
	 Bx/NBe676pds1eh2QFzvqpDWGhCwiqk7eVyDZOaGDyTgxQeO8XFa7T1iR8ozxkrzJvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Ji8W2wve;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA75606A31F
	for <linux-pci@vger.kernel.org>; Sun,  6 Dec 2026 16:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCA75606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Ji8W2wve
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796573789; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=9Kq0npbONv0RtEsj4TxyTHTpbAqvK0CMDiF+3l1nnCU=;
 b=Ji8W2wveaj+YFfJ5aP0TXWvx4hZ/NQluZIJcOhemyyxGSh0NnwUJhcgPPr1WPLjJSpcH6R
 L2n0WSLAk1budBxx3gbS6jV6lBnxJxf/+iQ0uQ/peu2WmnSMIc2YzsJaHaj9KJ+S6jpaDy
 ELFAuQT5swFetjlZvfasil196p9SdGmyztd0VG1yPKIbgGjDdp3zhJHUeiYa2KR3Hm6c4H
 wLj/jAngyPzU1U+cQO+5Am9Gs7Anj+5vR5fyLnLCdQ9GKGrFynFKxDD8Vcw3mtqmyJSF7w
 l8M/N+hmMSX9IRXYsWcmfckernWRkD4EjiV1LZj5C74I1QOGoOzH+4FndqAIfg==
To: "Bjorn Helgaas" <bhelgaas@google.com>
Content-Transfer-Encoding: 7bit
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: <linux-pci@vger.kernel.org>, <linux-kernel@vger.kernel.org>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Message-Id: <20261206161608.55780-1-zhaogongyi@bytedance.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Lms-Return-Path: <lba+26b158a5b+b426bb+vger.kernel.org+zhaogongyi@bytedance.com>
Subject: [PATCH v2] PCI/VGA: Serialize per-file resource counters and target publication
Date: Mon,  7 Dec 2026 00:16:08 +0800

Concurrent unlocks on the same file can both pass the zero check and
underflow a resource counter. On close, vga_arb_release() can then loop
over the inflated count with interrupts disabled. Syzkaller reported an
RCU stall in this loop:

  __sanitizer_cov_trace_pc+0xc/0x70
  vga_arb_release+0x1a2/0x330

Use priv->lock to serialize counter updates, including the zero checks
and decrements in unlock. Drop vga_user_lock after unlinking the file,
since final release has exclusive access to its counters.

Initialize the card slot and publish priv->target under the same lock
so slot initialization cannot race with counter updates. Keep the old
target if the card table is full. In unlock, read the target and find
its slot in the same critical section as the counter update. Take a
target snapshot under priv->lock for read, lock, trylock and decodes.
Keep the VGA arbiter calls outside the per-file lock.

Fixes: deb2d2ecd43d ("PCI/GPU: implement VGA arbitration on Linux")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
Changes in v2:
- Register the card slot under priv->lock before publishing the target.
- Use priv->lock for target snapshots and the unlock slot lookup.

v1: https://lore.kernel.org/r/20261205131649.84007-1-zhaogongyi@bytedance.com
v1 review: https://lore.kernel.org/r/sashiko-outbox-251576@kernel.org

Testing on fe6ff8d5d675: the RCU stall was observed in 4/4 baseline runs
and 0/4 runs with v2.

 drivers/pci/vgaarb.c | 47 ++++++++++++++++++++++++++++++++++----------
 1 file changed, 37 insertions(+), 10 deletions(-)

diff --git a/drivers/pci/vgaarb.c b/drivers/pci/vgaarb.c
index 3e58b2c05c8546cacc00ba8b881f625c195e0c83..b2beba560fe1a52cad1ce551037c2ebd12013212 100644
--- a/drivers/pci/vgaarb.c
+++ b/drivers/pci/vgaarb.c
@@ -1085,11 +1085,14 @@ static ssize_t vga_arb_read(struct file *file, char __user *buf,
 	if (lbuf == NULL)
 		return -ENOMEM;
 
+	/* Snapshot the target before taking vga_lock. */
+	spin_lock_irqsave(&priv->lock, flags);
+	pdev = priv->target;
+	spin_unlock_irqrestore(&priv->lock, flags);
+
 	/* Protect vga_list */
 	spin_lock_irqsave(&vga_lock, flags);
 
-	/* If we are targeting the default, use it */
-	pdev = priv->target;
 	if (pdev == NULL || pdev == PCI_INVALID_CARD) {
 		spin_unlock_irqrestore(&vga_lock, flags);
 		len = sprintf(lbuf, "invalid");
@@ -1140,6 +1143,7 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
 	struct vga_arb_private *priv = file->private_data;
 	struct vga_arb_user_card *uc = NULL;
 	struct pci_dev *pdev;
+	unsigned long flags;
 
 	unsigned int io_state;
 
@@ -1172,8 +1176,11 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
 			goto done;
 		}
 
+		spin_lock_irqsave(&priv->lock, flags);
 		pdev = priv->target;
-		if (priv->target == NULL) {
+		spin_unlock_irqrestore(&priv->lock, flags);
+
+		if (!pdev) {
 			ret_val = -ENODEV;
 			goto done;
 		}
@@ -1185,6 +1192,7 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
 		}
 
 		/* Update the client's locks lists */
+		spin_lock_irqsave(&priv->lock, flags);
 		for (i = 0; i < MAX_USER_CARDS; i++) {
 			if (priv->cards[i].pdev == pdev) {
 				if (io_state & VGA_RSRC_LEGACY_IO)
@@ -1194,6 +1202,7 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
 				break;
 			}
 		}
+		spin_unlock_irqrestore(&priv->lock, flags);
 
 		ret_val = count;
 		goto done;
@@ -1219,8 +1228,10 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
 			  */
 		}
 
+		spin_lock_irqsave(&priv->lock, flags);
 		pdev = priv->target;
-		if (priv->target == NULL) {
+		if (!pdev) {
+			spin_unlock_irqrestore(&priv->lock, flags);
 			ret_val = -ENODEV;
 			goto done;
 		}
@@ -1230,26 +1241,30 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
 		}
 
 		if (!uc) {
+			spin_unlock_irqrestore(&priv->lock, flags);
 			ret_val = -EINVAL;
 			goto done;
 		}
 
 		if (io_state & VGA_RSRC_LEGACY_IO && uc->io_cnt == 0) {
+			spin_unlock_irqrestore(&priv->lock, flags);
 			ret_val = -EINVAL;
 			goto done;
 		}
 
 		if (io_state & VGA_RSRC_LEGACY_MEM && uc->mem_cnt == 0) {
+			spin_unlock_irqrestore(&priv->lock, flags);
 			ret_val = -EINVAL;
 			goto done;
 		}
 
-		vga_put(pdev, io_state);
-
 		if (io_state & VGA_RSRC_LEGACY_IO)
 			uc->io_cnt--;
 		if (io_state & VGA_RSRC_LEGACY_MEM)
 			uc->mem_cnt--;
+		spin_unlock_irqrestore(&priv->lock, flags);
+
+		vga_put(pdev, io_state);
 
 		ret_val = count;
 		goto done;
@@ -1270,14 +1285,18 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
 		   }
 		 */
 
+		spin_lock_irqsave(&priv->lock, flags);
 		pdev = priv->target;
-		if (priv->target == NULL) {
+		spin_unlock_irqrestore(&priv->lock, flags);
+
+		if (!pdev) {
 			ret_val = -ENODEV;
 			goto done;
 		}
 
 		if (vga_tryget(pdev, io_state)) {
 			/* Update the client's locks lists... */
+			spin_lock_irqsave(&priv->lock, flags);
 			for (i = 0; i < MAX_USER_CARDS; i++) {
 				if (priv->cards[i].pdev == pdev) {
 					if (io_state & VGA_RSRC_LEGACY_IO)
@@ -1287,6 +1306,7 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
 					break;
 				}
 			}
+			spin_unlock_irqrestore(&priv->lock, flags);
 			ret_val = count;
 			goto done;
 		} else {
@@ -1336,7 +1356,7 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
 			goto done;
 		}
 
-		priv->target = pdev;
+		spin_lock_irqsave(&priv->lock, flags);
 		for (i = 0; i < MAX_USER_CARDS; i++) {
 			if (priv->cards[i].pdev == pdev)
 				break;
@@ -1348,6 +1368,7 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
 			}
 		}
 		if (i == MAX_USER_CARDS) {
+			spin_unlock_irqrestore(&priv->lock, flags);
 			vgaarb_dbg(&pdev->dev, "maximum user cards (%d) number reached, ignoring this one!\n",
 				MAX_USER_CARDS);
 			pci_dev_put(pdev);
@@ -1355,6 +1376,8 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
 			ret_val =  -ENOMEM;
 			goto done;
 		}
+		priv->target = pdev;
+		spin_unlock_irqrestore(&priv->lock, flags);
 
 		ret_val = count;
 		pci_dev_put(pdev);
@@ -1370,8 +1393,11 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
 			ret_val = -EPROTO;
 			goto done;
 		}
+		spin_lock_irqsave(&priv->lock, flags);
 		pdev = priv->target;
-		if (priv->target == NULL) {
+		spin_unlock_irqrestore(&priv->lock, flags);
+
+		if (!pdev) {
 			ret_val = -ENODEV;
 			goto done;
 		}
@@ -1432,6 +1458,8 @@ static int vga_arb_release(struct inode *inode, struct file *file)
 
 	spin_lock_irqsave(&vga_user_lock, flags);
 	list_del(&priv->list);
+	spin_unlock_irqrestore(&vga_user_lock, flags);
+
 	for (i = 0; i < MAX_USER_CARDS; i++) {
 		uc = &priv->cards[i];
 		if (uc->pdev == NULL)
@@ -1443,7 +1471,6 @@ static int vga_arb_release(struct inode *inode, struct file *file)
 		while (uc->mem_cnt--)
 			vga_put(uc->pdev, VGA_RSRC_LEGACY_MEM);
 	}
-	spin_unlock_irqrestore(&vga_user_lock, flags);
 
 	kfree(priv);
 

base-commit: 85a0cf7926b9e6883cbc515b8b5f77090d3b1889
-- 
2.39.5 (Apple Git-154)
