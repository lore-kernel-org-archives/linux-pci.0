Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048486;
	b=YgKGx47NjHrYtteX+5oGUXTpclL8Qr/NXjM/A6XEMtgBZb0Az4tfjqFuEunD392M//Un
	 Z8CIvVpC2GlGw9RcVD6uMik08nnmH8Fxl7aIrMJHWGcIlNTwzZsb1IKmeCTKVS874/evm
	 FeZrq98h5oQFCq92gOkWtWApxD7P/oJ8auB1L0kTV8EbEkF6xOHRyX10VnZ+zJ1kcQysc
	 C53wpNiQx7/aMQGFnZWMZjmel6liBUnAG9rOlMkAwjl0DYH6AbB/dezGHU02OB8XjGs9R
	 Z3IOoy6iWpKmTQ0YFtZ2kK5QUhwCM8727wgJ0IosaSTvJNdg5OtZyKBL2mMdaO/mOmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048486;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GOjZ3UXg2TvpcTzLEXaWs4XqXoWX2Pz9tQ9OBAWR5So=;
	b=aGKF5seRgSfTQJ6Cc12K0vbnzSXdon3s6fOya31/8hoXMRXZmbqZenrPUGh1e79L/Kbj
	 Zl7kiG0qQ654Cr+tNtXN4KMrAgUqEGB96PyWHAf2sQTLGPRVhbMPymAUSYNbm6rkFwqEX
	 2I6AWWHhJXdxSSMeCFaOy3pYtgmgkohmsj8bXLf3d57fECgfiTp+WRvVebCBBdN+p6dXi
	 KVyrPEH8QYjoduUORoYpySZS+sMrjs5O2gHpBGlDBhANvHekzYu3lN8LZ+KV+wyJjGXT+
	 KNnmCY9Jmyzgrwd0Prry4gj4RILlEmCT62Rov7Cal72FGXU9Lnl1EldS3EiDYCB1Qdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=BwkpGDFw;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2407606A31A;
	Sat, 12 Dec 2026 04:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2407606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=BwkpGDFw
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797048476; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=GOjZ3UXg2TvpcTzLEXaWs4XqXoWX2Pz9tQ9OBAWR5So=;
	b=BwkpGDFwRonXsLfzsmclrbjEnonm+rczGKTfh0hyI8G9kNZ9TkvOpX3N/32uyJ0ysi+A23AtYsa1F0MKjsEJItGsatn7XdLHAKKpRYHTQK7Ul66tQmm0m/cMKobCCH48IxRWARF4tcXlAI1tAE7PDApmqY3V5tvsSGem+vur+Q0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R941e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=feng.tang@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XH.DQ-N_1797048474;
Received: from localhost(mailfrom:feng.tang@linux.alibaba.com fp:SMTPD_---0XH.DQ-N_1797048474 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 12 Dec 2026 12:07:55 +0800
From: Feng Tang <feng.tang@linux.alibaba.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Priyank Rathod <rathodpriyank@google.com>
Cc: Niklas Cassel <cassel@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Feng Tang <feng.tang@linux.alibaba.com>
Subject: [PATCH v2] PCI: Skip MPS/MRRS bus walk for PCIE_BUS_TUNE_OFF mode
Date: Sat, 12 Dec 2026 12:07:54 +0800
Message-Id: <20261212040754.54389-1-feng.tang@linux.alibaba.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

When pcie_bus_config is PCIE_BUS_TUNE_OFF, pcie_bus_configure_settings()
still walks the bus and calls pcie_bus_configure_set() on every device,
but each callback immediately returns 0 without configuring anything.

As TUNE_OFF doesn't touch MPS at all, and pcie_bus_configure_set() is
only called by pcie_bus_configure_settings(), make it bail out early
in pcie_bus_configure_settings(), skipping the unnecessary bus walk.

As commit 07558df913a0 ("PCI: Configure Root Port MPS after scanning its
hierarchy") handles DEFAULT mode inside pcie_bus_configure_settings()
already, remove the check for it too.

No functional change.

Signed-off-by: Feng Tang <feng.tang@linux.alibaba.com>
Reviewed-by: Priyank Rathod <rathodpriyank@google.com>
---
Changelog:

  since v1:
  * fix format issue in commit log (Priyank Rothod)
  * add Reviewed-by tag from Priyank
  * rebase against pci/enumeration branch

 drivers/pci/probe.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 9c55a0ed904d..02e7880e2f20 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -3116,10 +3116,6 @@ static int pcie_bus_configure_set(struct pci_dev *dev, void *data)
 	if (!pci_is_pcie(dev))
 		return 0;
 
-	if (pcie_bus_config == PCIE_BUS_TUNE_OFF ||
-	    pcie_bus_config == PCIE_BUS_DEFAULT)
-		return 0;
-
 	mps = 128 << *(u8 *)data;
 	orig_mps = pcie_get_mps(dev);
 
@@ -3262,6 +3258,9 @@ void pcie_bus_configure_settings(struct pci_bus *bus)
 		return;
 	}
 
+	if (pcie_bus_config == PCIE_BUS_TUNE_OFF)
+		return;
+
 	/*
 	 * FIXME - Peer to peer DMA is possible, though the endpoint would need
 	 * to be aware of the MPS of the destination.  To work around this,

base-commit: e5574b95c6b28914064450e95aff7922ca7920d4
-- 
2.43.5

