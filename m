Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700632;
	b=Pwn3m2xpJcLbpGRM8M0wnBkmxdHrahfM+48YrgYnA6XUgCU7DeD0N51DG5teCoUFjHIm
	 FYUBMHoegpN6l3BAc5uZJMWKkf8VMXaVo+Lh25haudaA2Wxvq0LYldjtTE/b8C7RdP+KR
	 w9Umy8w0ZQ1HjJRc8D7sZFHk+Jyczcj7l0C45ASzaMEAHH8LyhsfpVtWoOkg8T9EJodYq
	 JWoKu0GBahpNHroATlRID6ZxWRHtBN3Kd8HKVFtyVVLK27az1jwRDXWbLVS57sMdPFsUA
	 zGTBoBHd0VylOYGdRBqIvwuaND6P9/n9+mSkS+Zg0FLA1D8WGGHZ//CF17XcXMRJhtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700632;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=5fLZQqDTmVOK/tkSG+iey5+qaq0J1eoHgVdlnlAXCUI=;
	b=OurKG+ULML9LrXpX01tbdTFWgGdU1YO2V3QiOp7C7zj5U98D1mtqV8dNLUh1FyUFEgxj
	 2jxoZ5vfAmzzSq1r4noJKUMK+aWE0kgUBWD5HjE3o32uTm+O7iszysMo03TJSwLxvfi1w
	 ax2tZcQ9cS4mluPnil+2HNMhpNBTfRB2wf5EhNtBaoPG1m/NjBoBS5CHBaEHJ2ZSCdXeh
	 WdARrmwpDPx9ooXiJhSn7MjaJ8A75YLUkOfOjH/MR3wiUN+2cKhM2KuZWxjKcvO+tZSXl
	 20V1dAv/q85kP3z54SvvR4TkMqZFfPapqDfvTk8A8wZ4n/UVnkmJjfNA+qeeO7CPKMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=flK8Qcdb;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D67606A32F;
	Tue,  8 Dec 2026 03:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D67606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=flK8Qcdb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5f
	LZQqDTmVOK/tkSG+iey5+qaq0J1eoHgVdlnlAXCUI=; b=flK8Qcdb2/m3VbP29k
	wmDWWJJm7eXdmM+4/bnIW5IqA+FS+EA3zbJdNKBt66nwLACEADh8WYzpaJSkmyQe
	kCwlaCKFLMs8VamjAOsALTjFQQPcbMLQan32cah+htekyxlWI09Kyh0Gbin02GFo
	spFecfEaEuhZOWVh2rqJAeI9s=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wAH5SG4eRdrY_rZNA--.45248S2;
	Tue, 08 Dec 2026 11:30:01 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Kishon Vijay Abraham I <kishon@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Frank Li <Frank.li@oss.nxp.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] PCI: endpoint: check epf->epc and epf->sec_epc under locks in pci_epc_add_epf()
Date: Tue,  8 Dec 2026 11:29:59 +0800
Message-ID: <20261208032959.50429-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wAH5SG4eRdrY_rZNA--.45248S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr4DXr1kCr4UJF1xCr48Zwb_yoW5trW5pF
	y3AFyxGr4kGw48Jw47Xr4Du3Zavw1kWFy09r17C3sIkr12vF4IkF1Yv3W0gFyrtrZrZw48
	tF4Yg345Z3yqy3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jXjjkUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RotfWsXebqErQAA3x

pci_epc_add_epf() checks epf->epc and epf->sec_epc before acquiring
epc->list_lock or epf->lock.  Concurrent calls binding the same EPF via
configfs can both pass the unlocked check, allocate two function numbers,
and call list_add_tail() twice on the same list_head, corrupting
epc->pci_epf.

Acquire epc->list_lock followed by epf->lock using guard(mutex) (matching
the lock order in pci_epc_linkup() and the other EPC notification helpers)
before checking and updating epf->epc and epf->sec_epc, and hold epf->lock
symmetrically in pci_epc_remove_epf().

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 5e8cb4033807 ("PCI: endpoint: Add EP core layer to enable EP controller and EP functions")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v2:
- Use guard(mutex) in pci_epc_add_epf() and pci_epc_remove_epf() to avoid
  the goto label (suggested by Frank Li).
- Link to v1: https://lore.kernel.org/r/20261206082942.1296-1-zihengw03@163.com

 drivers/pci/endpoint/pci-epc-core.c | 27 +++++++++++----------------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/drivers/pci/endpoint/pci-epc-core.c b/drivers/pci/endpoint/pci-epc-core.c
index 831b40458..08b9dd26d 100644
--- a/drivers/pci/endpoint/pci-epc-core.c
+++ b/drivers/pci/endpoint/pci-epc-core.c
@@ -6,6 +6,7 @@
  * Author: Kishon Vijay Abraham I <kishon@ti.com>
  */
 
+#include <linux/cleanup.h>
 #include <linux/device.h>
 #include <linux/slab.h>
 #include <linux/module.h>
@@ -792,29 +793,25 @@ int pci_epc_add_epf(struct pci_epc *epc, struct pci_epf *epf,
 {
 	struct list_head *list;
 	u32 func_no;
-	int ret = 0;
 
 	if (IS_ERR_OR_NULL(epc) || epf->is_vf)
 		return -EINVAL;
 
-	if (type == PRIMARY_INTERFACE && epf->epc)
-		return -EBUSY;
+	guard(mutex)(&epc->list_lock);
+	guard(mutex)(&epf->lock);
 
-	if (type == SECONDARY_INTERFACE && epf->sec_epc)
+	if ((type == PRIMARY_INTERFACE && epf->epc) ||
+	    (type == SECONDARY_INTERFACE && epf->sec_epc))
 		return -EBUSY;
 
-	mutex_lock(&epc->list_lock);
 	func_no = find_first_zero_bit(&epc->function_num_map,
 				      BITS_PER_LONG);
-	if (func_no >= BITS_PER_LONG) {
-		ret = -EINVAL;
-		goto ret;
-	}
+	if (func_no >= BITS_PER_LONG)
+		return -EINVAL;
 
 	if (func_no > epc->max_functions - 1) {
 		dev_err(&epc->dev, "Exceeding max supported Function Number\n");
-		ret = -EINVAL;
-		goto ret;
+		return -EINVAL;
 	}
 
 	set_bit(func_no, &epc->function_num_map);
@@ -829,10 +826,8 @@ int pci_epc_add_epf(struct pci_epc *epc, struct pci_epf *epf,
 	}
 
 	list_add_tail(list, &epc->pci_epf);
-ret:
-	mutex_unlock(&epc->list_lock);
 
-	return ret;
+	return 0;
 }
 EXPORT_SYMBOL_GPL(pci_epc_add_epf);
 
@@ -854,7 +849,8 @@ void pci_epc_remove_epf(struct pci_epc *epc, struct pci_epf *epf,
 	if (IS_ERR_OR_NULL(epc) || !epf)
 		return;
 
-	mutex_lock(&epc->list_lock);
+	guard(mutex)(&epc->list_lock);
+	guard(mutex)(&epf->lock);
 	if (type == PRIMARY_INTERFACE) {
 		func_no = epf->func_no;
 		list = &epf->list;
@@ -866,7 +862,6 @@ void pci_epc_remove_epf(struct pci_epc *epc, struct pci_epf *epf,
 	}
 	clear_bit(func_no, &epc->function_num_map);
 	list_del(list);
-	mutex_unlock(&epc->list_lock);
 }
 EXPORT_SYMBOL_GPL(pci_epc_remove_epf);
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

