Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796476650;
	b=4kP46GbDhnFieDP2UU+ghnYFSkDV+NixtUDwVvN1mPsOaA8Er18wX8fAemhyTZx5SK2B
	 Twap2rXBntQhe52ISEh6xwymfLrd4q/U2k44GWg/OKa5fwFFzBPAkKyzxK30IbZeRHSlw
	 RBVZ9YOCdMd+OtcqFks0npPtgkswhhM8CxjpYsbsSp5EyClxev1Z9r+dVRw+4fzTPZVGy
	 W+i0NDlANKWaSWbGhUf8i6mBBW1ejlvelhEEztJAl4wIKOtnm0tBETtgq19qmrnJ3tIGP
	 FQOsRGUgK1UtlYKU5HY7686B31Qoe6UdA9NMeHI1cZVGWPEsml3BXrw8LliqzBQy6/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476650;
	h=DMARC-Filter:DKIM-Signature:Mime-Version:X-Mailer:From:Date:
	 Message-Id:X-Lms-Return-Path:Content-Type:Subject:
	 Content-Transfer-Encoding:X-Original-From:To:Cc;
	bh=It/CxyZQjXzeWJLoEukqiGBrcvWqT/ai+maAQXr0Mu4=;
	b=0BjEYzgAI9MJdOb4WufhCvQB57nrt707NWBVrUjOZeuxsVKGCWrNI9c81otzZwqvVFFj
	 THII8UZmOY2yHyUtKb+Sj9I3gEp98T/f+VhlBEfewUOWnKWmsEagPLAIjxtG5aWI+J1Pn
	 uVWPA+u1A51L4cN1fz5UNjNzCUCPggVidcumewCWsehhyw4OThrMrqirNXRrFZQJhBEb2
	 IM2FXrwK6IW41xd9vtMgE/n9uICvEpSxViEBr+z74nQ2YBkL790XkoNTHO50zZRKb1yD9
	 UTASy12cOtSNg1BGPwTqUgAi6AsTrkoZsxYK5rr6E7q1JB17F1QFGMQgIyC2pm2mTUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=FGeG5Pxx;
	arc=none smtp.remote-ip=209.127.231.111
Received: from va-2-111.ptr.blmpb.com (va-2-111.ptr.blmpb.com [209.127.231.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51260606A330
	for <linux-pci@vger.kernel.org>; Sat,  5 Dec 2026 13:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51260606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=FGeG5Pxx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796476643; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=It/CxyZQjXzeWJLoEukqiGBrcvWqT/ai+maAQXr0Mu4=;
 b=FGeG5PxxZyO0FhExqCH9l+K8xDds9hszJOd9YgAxXg5sQYxqiQp8mjdcpO6naGBloNwGTc
 w717NbIqLlSXHKTolIb/qrW/kOjKDwr8aaghHRtseqKGlvJTAunxrVGhZA0yE/eUoNtig1
 QLdLimo3mdmJnYCzhb4loxsBkZxS0tKWVo1eV++cQW4bfV5TBZWL+4gYTW6xsceVV5JalZ
 19bmxhOFbsZxk6QE+oFEvHu2BK1AUGvZEaeGd6f3ghyuSlcj/0ZRDfqmlFfB6Yihk4F782
 3bHkPH4DSLTWReVxphGmlA5Bds+toLI7tfgYrXDJ1Mn18YF+CjdHhTZmxlbaYg==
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
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Date: Sat,  5 Dec 2026 21:16:49 +0800
Message-Id: <20261205131649.84007-1-zhaogongyi@bytedance.com>
X-Lms-Return-Path: <lba+26b140ee1+2c2858+vger.kernel.org+zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Subject: [PATCH] PCI/VGA: Serialize per-file resource counters
Content-Transfer-Encoding: 7bit
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
To: "Bjorn Helgaas" <bhelgaas@google.com>
Cc: <linux-pci@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>, "Zhao Gongyi" <zhaogongyi@bytedance.com>

Concurrent unlocks on the same file can both pass the zero check and
underflow a resource counter. On close, vga_arb_release() can then spend
a long time releasing resources with interrupts disabled.

Syzkaller reported an RCU stall during the release loop:

  __sanitizer_cov_trace_pc+0xc/0x70
  vga_arb_release+0x1a2/0x330

Serialize updates to the counters, including the unlock checks and
decrements, with the per-file lock. Drop vga_user_lock after unlinking
the file. The final release has exclusive access to its counters.

Fixes: deb2d2ecd43d ("PCI/GPU: implement VGA arbitration on Linux")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>

diff --git a/drivers/pci/vgaarb.c b/drivers/pci/vgaarb.c
index 3e58b2c05c8546cacc00ba8b881f625c195e0c83..5d30a6d0df584b61431e8d604ac18b4d4e1c94d2 100644
--- a/drivers/pci/vgaarb.c
+++ b/drivers/pci/vgaarb.c
@@ -1140,6 +1140,7 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
 	struct vga_arb_private *priv = file->private_data;
 	struct vga_arb_user_card *uc = NULL;
 	struct pci_dev *pdev;
+	unsigned long flags;
 
 	unsigned int io_state;
 
@@ -1185,6 +1186,7 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
 		}
 
 		/* Update the client's locks lists */
+		spin_lock_irqsave(&priv->lock, flags);
 		for (i = 0; i < MAX_USER_CARDS; i++) {
 			if (priv->cards[i].pdev == pdev) {
 				if (io_state & VGA_RSRC_LEGACY_IO)
@@ -1194,6 +1196,7 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
 				break;
 			}
 		}
+		spin_unlock_irqrestore(&priv->lock, flags);
 
 		ret_val = count;
 		goto done;
@@ -1234,22 +1237,26 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
 			goto done;
 		}
 
+		spin_lock_irqsave(&priv->lock, flags);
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
@@ -1278,6 +1285,7 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
 
 		if (vga_tryget(pdev, io_state)) {
 			/* Update the client's locks lists... */
+			spin_lock_irqsave(&priv->lock, flags);
 			for (i = 0; i < MAX_USER_CARDS; i++) {
 				if (priv->cards[i].pdev == pdev) {
 					if (io_state & VGA_RSRC_LEGACY_IO)
@@ -1287,6 +1295,7 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
 					break;
 				}
 			}
+			spin_unlock_irqrestore(&priv->lock, flags);
 			ret_val = count;
 			goto done;
 		} else {
@@ -1432,6 +1441,8 @@ static int vga_arb_release(struct inode *inode, struct file *file)
 
 	spin_lock_irqsave(&vga_user_lock, flags);
 	list_del(&priv->list);
+	spin_unlock_irqrestore(&vga_user_lock, flags);
+
 	for (i = 0; i < MAX_USER_CARDS; i++) {
 		uc = &priv->cards[i];
 		if (uc->pdev == NULL)
@@ -1443,7 +1454,6 @@ static int vga_arb_release(struct inode *inode, struct file *file)
 		while (uc->mem_cnt--)
 			vga_put(uc->pdev, VGA_RSRC_LEGACY_MEM);
 	}
-	spin_unlock_irqrestore(&vga_user_lock, flags);
 
 	kfree(priv);
 

base-commit: 85a0cf7926b9e6883cbc515b8b5f77090d3b1889
-- 
2.39.5 (Apple Git-154)
