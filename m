Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558692;
	b=Qyydiyp3igOjW+yB7sfj9dCTRuK/eON0K2Xcr1IiPmTpWx2poohGtx5oe0qWYpkGagtm
	 4oNMqSXm6+eynfqFzGCtdAQMQbFPz2/uyOP8xR/MaJ3sCXvKgqwGiPHlVv8Pyma1Vg+kf
	 MsPdTIEYb3EvOvL+3DICdX1E+fu+hMFkdUpwAblIJxUQ1vrBUrFYZuChAoZABK1tNqJRk
	 hOQBulFapqoremcBCcXUVKSvh7ZD4yAO2kSSQnyJs4ZuKZb3BjqTAmXJqolN1gb9hw808
	 oQC/l4i30Xnhd1MJmWHoUULjN3kgBs1BW95Hs/GvGatioTpY9g2tPGbNiV+AisCTpZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558692;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1kTaJ7paivJcUtERAy8KRwqzS+ehhFfHH80g0N5+FOY=;
	b=Fevv9EO8S97Pe7juBb7UCAoFZj+U5strGSUFHyekn9W7/r7cCwunpNo+RZBN5zbvcX0Z
	 IRQc9Xzy2+RZ8BGPf+MwafuvriGelnTGs8tQohtObUwXXYYZ9KTkTkmYkTeuPPqPnBPHd
	 WYL3BkgjPaWdiHKhylp3H7BYV4AnpYKGkgyCze8jEPUlAEO5zhMGo1y0GbtY8ACvwXK3V
	 K3tROn3o6dM7o9aykI9GZ6q704G9zNLk7FtBPY7hf0yGDaoauY4Ry75CwbKZYTcBj5d8h
	 xfy2KdGCU28CPS1psLbf4B8Y2ei3tZsuljuENSq+y4+Fs+hyDrnRdotpDC34pbkCubA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=INqbX7W3;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54AC606A32C
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 01:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C54AC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=INqbX7W3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=1k
	TaJ7paivJcUtERAy8KRwqzS+ehhFfHH80g0N5+FOY=; b=INqbX7W3Zth44R1mpO
	gea/kV9Kx1UTUUttDUQ0wUJdzMePA0eZgIN287wgPtKJhyJyT1D4zVcbiCbScG8N
	BBs++8OJBl6K8FYDjXwCEm0NvjBsej5JkDkwgfcrb26dWuNrzLSWR/WOE/buBX1P
	floUhRbSzx+8WrZ0nmDarr6kI=
Received: from Precision-7960.. (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDn7+mHkSRr0esrPg--.50119S2;
	Fri, 18 Dec 2026 09:51:05 +0800 (CST)
From: Hans Zhang <18255117159@163.com>
To: bhelgaas@google.com
Cc: westeri@kernel.org,
	mani@kernel.org,
	linux-pci@vger.kernel.org,
	Hans Zhang <18255117159@163.com>,
	Yunlong Li <lyl_131215@163.com>
Subject: [PATCH] PCI/PTM: Fix context update write buffer size
Date: Fri, 18 Dec 2026 09:51:02 +0800
Message-ID: <20261218015102.3331856-1-18255117159@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDn7+mHkSRr0esrPg--.50119S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw4DJry8JrWxGr15GryDZFb_yoW8Jr4UpF
	W5AFy8AF4kt3W5Zan0kF4xuryrAanrXry2gFWkGas3uF13AryUGw17tFWrKFyDXrZ5Ar13
	tr909r1rAF15KFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pioq2AUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7AlqDmskkYljJAAA3R

context_update_write() uses a 7-byte buffer to read the PTM context
update mode.  Writing "manual\n" via "echo manual > context_update" is
7 bytes including the newline, so count >= sizeof(buf) (7 >= 7) rejects
it.  The "auto" mode ("auto\n", 5 bytes) is accepted, and the read path
prints "manual\n", so manual mode is inconsistent.

Increase the buffer to 8 bytes so the 7-byte "manual\n" input fits with
room for the terminating NUL written by buf[count] = '\0'.

Fixes: 132833405e61 ("PCI: Add debugfs support for exposing PTM context")
Co-developed-by: Yunlong Li <lyl_131215@163.com>
Signed-off-by: Yunlong Li <lyl_131215@163.com>
Signed-off-by: Hans Zhang <18255117159@163.com>
---
 drivers/pci/pcie/ptm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/pcie/ptm.c b/drivers/pci/pcie/ptm.c
index bd3bd39f6372..18dd36c43f22 100644
--- a/drivers/pci/pcie/ptm.c
+++ b/drivers/pci/pcie/ptm.c
@@ -286,7 +286,7 @@ static ssize_t context_update_write(struct file *file, const char __user *ubuf,
 			     size_t count, loff_t *ppos)
 {
 	struct pci_ptm_debugfs *ptm_debugfs = file->private_data;
-	char buf[7];
+	char buf[8];
 	int ret;
 	u8 mode;
 
-- 
2.43.0

