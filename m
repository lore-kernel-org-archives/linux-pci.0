Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083624;
	b=irzm+oOxQAEiLcMF3+r5X224YOxD+53GcAr0zHkAMHAYGPHSp4JDk+gN71nBtV2mOxu3
	 GMTa1oCgBDT562QAGBhW6yDVSOhnSs2pda14O8+wyQD1Gi/w9vMhXrKJZm+TyfNDFU9z3
	 dyIdJRUTH2yJRiPkG3JWV++P1E97/Z0naeRfljLrlYxpNnr/BvuaKYsVoCDjQ/ztXk2ER
	 RW6IFohHce8XDzmzo/293MwitnYhRKH/gu/YiiQAcfC9sujKu2tjfZMsWIApdzDHDycAB
	 M2wM90oBJqn8ZeoRl5lKGFvnKH4REzmI8qj1hBr5tWyVGofTLRrdQPkj1Cj3svK/NAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083624;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:In-Reply-To:
	 References:To:Cc:X-Mailer:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=e4x1UcfeA30moL/HJlz3wux5Ms2l1tYAV2iPGamu/a4=;
	b=2m1D49VIUE9fn86vbTB4E78deeVRBo7zwzKaA++SFcjM99VEnhHguo7LPPdvvaCIild6
	 mOij/XnLPvzhMcP1uPTM0HlOKpmKT4PA3381fNa+BesOQBjQEn43SAyQ5f4rg8oeR0iNF
	 S4omhBUP73JTejxqOFHOr8Gcb5VxXJusQX+kxRkBJlilC046P+GsI97YnbAYLz+P6ccXb
	 r/bux8dSfo7zo161Jh1x0vfK3aEeWp4vE8f+VUbPmIADHR15Unxi/KkxKCBBNWvYqZvFG
	 DjNuV5PgEShY9m8jkjjmMXjNJW1dFZl23erM4rkg+IMAPKYOJq/K6qbq9o4IGzme1sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=AiTz3VqA;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B46606A32D;
	Sat, 12 Dec 2026 13:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B46606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=AiTz3VqA
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70afe3817;
	Sat, 12 Dec 2026 21:53:39 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sat, 12 Dec 2026 21:53:40 +0800
Subject: [PATCH v2] PCI: cadence: Allocate ep->epf before publishing the
 EPC device
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-b139-v2-v2-1-e2a51222052c@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAONRHWsC/z3MywqDMBCF4VeRWTchGYuXrvoexYWaSR0KURITF
 PHdm7ro8j8cvgMCeaYAj+IAT4kDzy4H3goYp969SbDJDaiw0qhRDLpsRUKhqDHGDlTpuoH8Xjx
 Z3i7p1eWeOKyz3y846d/6N1R9R9XKMkt1q4QWe+ydjRvTM6xRLp8oyUQ5OujO8/wCe+1YoqMAA
 AA=
In-Reply-To: <20261212074209.3139790-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212074209.3139790-1-yuanfuxie@stu.pku.edu.cn>
To: lpieralisi@kernel.org
Cc: mani@kernel.org, kees+treewide@kernel.org, linux-pci@vger.kernel.org, 
 kishon@kernel.org, kwilczynski@kernel.org, stable@vger.kernel.org, 
 robh@kernel.org, linux-kernel@vger.kernel.org, adouglas@cadence.com, 
 a-garg7@ti.com, 18255117159@163.com, bhelgaas@google.com
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26a87e1bb03a1kunma49ed2e711e117
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHkpOVhhJHhgYGU5KHh5IGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=AiTz3VqAk4ddz4TqP5hWq2P2yXXD0H9W3a8lkcrwaOAbhMgI5ZnsGTIGaAlJBRcAs2R8LEEHQNmuC4oWs8qSfc2GzsSpZQj53ZXD5WI2TDaQIijUs8u7AsERxEWGVWVS8tZ1I1M/zJw5ZxjE1Y+VEyreOHhd58nxkcrEg6YDJJU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=e4x1UcfeA30moL/HJlz3wux5Ms2l1tYAV2iPGamu/a4=;
	h=date:mime-version:subject:message-id:from;

cdns_pcie_ep_setup() publishes the EPC device, together with its
configfs group, to userspace in devm_pci_epc_create(), and only then
reads "max-functions" and allocates ep->epf, the array that the
epc_ops callbacks index by function number. Once epc->max_functions
is set, a concurrent pci_epc_set_bar() call passes the func_no check
in pci_epc_function_is_valid() and reaches cdns_pcie_ep_set_bar()
while ep->epf is still NULL; the callback takes &ep->epf[fn] and
writes epf->epf_bar[bar], dereferencing address 8 (the offset of
epf_bar in struct cdns_pcie_epf).

The trace below was taken on 7.3.0 (QEMU x86_64, KASAN + LOCKDEP)
with the unmodified driver, while a concurrent pci_epc_set_bar()
reached cdns_pcie_ep_set_bar() during the window:

    BUG: KASAN: null-ptr-deref in cdns_pcie_ep_set_bar+0x1b8/0x2b0 [pcie_cadence_ep_mod]
    Write of size 8 at addr ...
    CPU: 1 UID: 0 PID: 82 Comm: insmod Tainted: G        W  O        7.3.0 #1 PREEMPT(lazy)

    Call Trace:
     <TASK>
     cdns_pcie_ep_set_bar+0x1b8/0x2b0 [pcie_cadence_ep_mod]
     pci_epc_set_bar+0x19b/0x210 [pci_epc_core_mod]
     cdns_trigger_init+0x114/0xff0 [trigger_r1]
     do_one_initcall+0xbb/0x3c0
     do_init_module+0x18f/0x490
     load_module+0x32dc/0x34e0
     init_module_from_file+0x15d/0x180
     </TASK>

    BUG: kernel NULL pointer dereference, address ...
    RIP: 0010:cdns_pcie_ep_set_bar+0x1b8/0x2b0 [pcie_cadence_ep_mod]

Move the "max-functions" read and the ep->epf allocation ahead of
devm_pci_epc_create(), and store epc->max_functions together with
epc_set_drvdata() under epc->lock. Every epc_ops callback runs under
that lock, so a concurrent pci_epc_set_bar() that passes the
lockless func_no check in pci_epc_function_is_valid() either blocks
until both stores are visible or acquires the lock after them, and
never calls into cdns_pcie_ep_set_bar() ahead of epc_set_drvdata().
The allocation depends only on the device node and the element size,
and the new -ENOMEM exit happens before any device is added, so devm
cleanup is unchanged.

Fixes: 3ef5d16f50f8 ("PCI: cadence: Add MSI-X support to Endpoint driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Changes in v2:
- Do the epc_set_drvdata() and max_functions stores under epc->lock, so a
  pci_epc_set_bar() that passes the lockless function check either blocks
  until setup completes or fails validation with -EINVAL.
- Add the linux/mutex.h include, now used directly.

Link to v1: https://lore.kernel.org/r/20261212074209.3139790-1-yuanfuxie@stu.pku.edu.cn

Testing: v1 was tested on the shared 7.3 forensic kernel (7.3 tree,
x86_64 QEMU, KASAN + LOCKDEP) with the 7.3-baseline form of the change,
using a 3000 ms kprobe delay at the ep->epf allocation: with the
unmodified driver a trigger calling pci_epc_set_bar(fn=0, BAR_0, 4K) on
the published EPC hit the null-ptr-deref in 3/3 runs; with the fix the
same trigger completed set_bar successfully in 2/2 runs with no
BUG/Oops/WARNING. v2 compile-tested with default and W=1; v2 runtime negative control was not rerun.

A reproducer is available privately on request.
---
 drivers/pci/controller/cadence/pcie-cadence-ep.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/pci/controller/cadence/pcie-cadence-ep.c b/drivers/pci/controller/cadence/pcie-cadence-ep.c
index a967f7762283..934cedd80c72 100644
--- a/drivers/pci/controller/cadence/pcie-cadence-ep.c
+++ b/drivers/pci/controller/cadence/pcie-cadence-ep.c
@@ -7,6 +7,7 @@
 #include <linux/delay.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/pci-epc.h>
 #include <linux/platform_device.h>
@@ -672,6 +673,7 @@ int cdns_pcie_ep_setup(struct cdns_pcie_ep *ep)
 	struct cdns_pcie_epf *epf;
 	struct resource *res;
 	struct pci_epc *epc;
+	u8 max_functions;
 	int ret;
 	int i;
 
@@ -700,20 +702,23 @@ int cdns_pcie_ep_setup(struct cdns_pcie_ep *ep)
 	/* Disable all but function 0 (anyway BIT(0) is hardwired to 1). */
 	cdns_pcie_writel(pcie, CDNS_PCIE_LM_EP_FUNC_CFG, BIT(0));
 
+	max_functions = 1;
+	if (of_property_read_u8(np, "max-functions", &max_functions) < 0)
+		max_functions = 1;
+	ep->epf = devm_kzalloc_objs(dev, *ep->epf, max_functions);
+	if (!ep->epf)
+		return -ENOMEM;
+
 	epc = devm_pci_epc_create(dev, &cdns_pcie_epc_ops);
 	if (IS_ERR(epc)) {
 		dev_err(dev, "failed to create epc device\n");
 		return PTR_ERR(epc);
 	}
 
+	mutex_lock(&epc->lock);
 	epc_set_drvdata(epc, ep);
-
-	if (of_property_read_u8(np, "max-functions", &epc->max_functions) < 0)
-		epc->max_functions = 1;
-
-	ep->epf = devm_kzalloc_objs(dev, *ep->epf, epc->max_functions);
-	if (!ep->epf)
-		return -ENOMEM;
+	epc->max_functions = max_functions;
+	mutex_unlock(&epc->lock);
 
 	epc->max_vfs = devm_kcalloc(dev, epc->max_functions,
 				    sizeof(*epc->max_vfs), GFP_KERNEL);

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261212-b139-v2-0e8ddfbe6178

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

