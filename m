Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796545808;
	b=xs4+3fm0P7rJ5CwfFsTF8DEp4PAshJgtwl7YhJKFqEoyqeghq37gOj4U59MnUTuEYuRT
	 1u3Onu6D6vKq3dUC34Y+A1mgnQxG/jOUnNaQrqNDuuEg8qd6Q4g3MMUl3LTa73ZgWMbwf
	 llsYrgN+n0JlPgbeBk023DDb+w9wAQ7RsKqw8SDkshc1c0cFBMkkcBGtqCFD+zGTVkHYM
	 NmT+cCcaFkeJ/egk7jbLg8/Z6Ozir8kDPLkvNmLrNf9ChxRhgWUmTCpYq3xEAFP3sbMid
	 irCcZkW8LUezznrpR/sLpD+HUeQO7qiaSbvEaG1SMU9pCqpLsme2dKnzc4OlQ/quU5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545808;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=gctpWWajVFSF6pO/zzIUD0rqVlVvyjs3K6MCIujOEsQ=;
	b=WyozC+2cY22K+NhIDpS8GE9NjLxZazzJuaf/j9kABc3AwccZEKtLY7CKSKWsl1HVlukC
	 KvCfSmrOJPtbzmSKWOsMMX7lhgk7dA3s7zt3JnE6rN/iSsFPyjlFlsZG6eQuBglaJr5KP
	 4hhwNRlqtdN0Q/Pu1LKx/gQBHwnPnWS+dFik1s4Om6i0e5BkbsCQoYdrmyNLWboIKUEr9
	 nU8s2CCSQyArFTRJ/uW1RGOiMhc2BHfYK5OoP5eh2hyZ5lVHsjNS5rrZOtlhV67NOA7bo
	 4IyjTFEDYooHFshtC35j53sPAD5g0/FD3/ScTV7FOvHfrT8tBDSzouws6GcpwAh58ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Qj/M1UTo";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C952B606A330;
	Sun,  6 Dec 2026 08:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C952B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Qj/M1UTo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=gc
	tpWWajVFSF6pO/zzIUD0rqVlVvyjs3K6MCIujOEsQ=; b=Qj/M1UToA1+4akWu/A
	s+XlDet1onv56CAiu3qyHIT/hGWhSjpXDBCnitVQVCp5Vx2rQDXDNpWOmYAr1Bay
	SVTZmDxXwQy7ZyuLGyTMYlolVRokndLiu8RosvpSgQ46FRDMuPIThV9Gkxp3w4LA
	kyOl8oRNT2/iiRsmpfF5b6lZY=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDH2pT2HBVrjJOvKA--.30494S2;
	Sun, 06 Dec 2026 16:29:43 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Kishon Vijay Abraham I <kishon@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] PCI: endpoint: check epf->epc and epf->sec_epc under locks in pci_epc_add_epf()
Date: Sun,  6 Dec 2026 16:29:42 +0800
Message-ID: <20261206082942.1296-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:QCgvCgDH2pT2HBVrjJOvKA--.30494S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr4fXryfGr18AF13Gw17KFg_yoW5GF17pr
	13JFy8Gr1kGw4xXw4UXw4DuasxZw1kWFy09w1xG3ZIkF1avF4IkF1Yv3WI9FyrtrsxXa17
	tF43K343ZrWUA3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jKdgAUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hdktGsVHPeVgQAA3o

pci_epc_add_epf() checks epf->epc and epf->sec_epc before acquiring
epc->list_lock or epf->lock.  Concurrent calls binding the same EPF via
configfs can both pass the unlocked check, allocate two function numbers,
and call list_add_tail() twice on the same list_head, corrupting
epc->pci_epf.

Acquire epc->list_lock followed by epf->lock (matching the lock order in
pci_epc_linkup() and the other EPC notification helpers) before checking
and updating epf->epc and epf->sec_epc, and hold epf->lock symmetrically
in pci_epc_remove_epf().

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 5e8cb4033807 ("PCI: endpoint: Add EP core layer to enable EP controller and EP functions")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/pci/endpoint/pci-epc-core.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/endpoint/pci-epc-core.c b/drivers/pci/endpoint/pci-epc-core.c
index 831b40458..14deff2cb 100644
--- a/drivers/pci/endpoint/pci-epc-core.c
+++ b/drivers/pci/endpoint/pci-epc-core.c
@@ -797,13 +797,15 @@ int pci_epc_add_epf(struct pci_epc *epc, struct pci_epf *epf,
 	if (IS_ERR_OR_NULL(epc) || epf->is_vf)
 		return -EINVAL;
 
-	if (type == PRIMARY_INTERFACE && epf->epc)
-		return -EBUSY;
+	mutex_lock(&epc->list_lock);
+	mutex_lock(&epf->lock);
 
-	if (type == SECONDARY_INTERFACE && epf->sec_epc)
-		return -EBUSY;
+	if ((type == PRIMARY_INTERFACE && epf->epc) ||
+	    (type == SECONDARY_INTERFACE && epf->sec_epc)) {
+		ret = -EBUSY;
+		goto ret;
+	}
 
-	mutex_lock(&epc->list_lock);
 	func_no = find_first_zero_bit(&epc->function_num_map,
 				      BITS_PER_LONG);
 	if (func_no >= BITS_PER_LONG) {
@@ -830,6 +832,7 @@ int pci_epc_add_epf(struct pci_epc *epc, struct pci_epf *epf,
 
 	list_add_tail(list, &epc->pci_epf);
 ret:
+	mutex_unlock(&epf->lock);
 	mutex_unlock(&epc->list_lock);
 
 	return ret;
@@ -855,6 +858,7 @@ void pci_epc_remove_epf(struct pci_epc *epc, struct pci_epf *epf,
 		return;
 
 	mutex_lock(&epc->list_lock);
+	mutex_lock(&epf->lock);
 	if (type == PRIMARY_INTERFACE) {
 		func_no = epf->func_no;
 		list = &epf->list;
@@ -866,6 +870,7 @@ void pci_epc_remove_epf(struct pci_epc *epc, struct pci_epf *epf,
 	}
 	clear_bit(func_no, &epc->function_num_map);
 	list_del(list);
+	mutex_unlock(&epf->lock);
 	mutex_unlock(&epc->list_lock);
 }
 EXPORT_SYMBOL_GPL(pci_epc_remove_epf);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

