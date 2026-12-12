Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061337;
	b=TDdUQzwsMjkVc5Kj9PvenJyw/6FSlXHWE+zJUiSUuZ9vRT3aks1Er4hN8E3m4kQ2TbQ5
	 Icf+4q/6Yd7R9jMW4u1F5BlAmXoMrBiPv3G5kz9IfO6qjApnQqF898w4aY/lyu4IomM0z
	 4rjNhoUXF0EwPQRoLJMQzBdwP/XXrMhi7080TrvNEOBV4sLhVhUou3dNMdOfkiCtjO/jq
	 HtvMCH6OB9ZWKhzwE+x8hiXqWo9o0e/6B0rCjNIJmWVxa752BN0Qn41w7H+746Te+tnSf
	 jgUCE0u04/MImNWz5v2Cp0RXXe3aTB2nyAYDv2XaRqDAvwSbkjYS33wsDkxR50lEM7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061337;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=U5LJKLNwPg0t1QfOUD5wJ0f6+1He/J1+kz7XV3MdbX8=;
	b=xvR4JNjIo/eqP/3xcSpwsoAYKRM24pBmiWlXfWZyxxzLPPC/XJdUD7lQouwxdmvkG8S9
	 VqC5zhMZ3LLBmdZSYf2qNgcPGgXbkIZ4ggrrl03UgxHwtDSgEOndxom4z3QmM/6mFNhG5
	 UQy71W0OMzbNEzsXR74mwmRk/cLMLtlFPRrGwr7Imo7aLG9+KkyD5BuTrQv+uw2cuC8Qq
	 yFjEmH37CxS0w8s+9yShhXZo8lRl23YK2oad2H57ODHv2gA+kYFLrV8sDFycF+ctrgoOM
	 dAof4MDxBPmaRFMa7ZmNvbwV15XHlhJZF2Fawlb4kRWG4M+ameJo1f1wV+WHT1yBPkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IGn4XBtU;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D88606A31A;
	Sat, 12 Dec 2026 07:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IGn4XBtU
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ac4e7da;
	Sat, 12 Dec 2026 15:42:10 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: lpieralisi@kernel.org
Cc: kwilczynski@kernel.org,
	mani@kernel.org,
	bhelgaas@google.com,
	a-garg7@ti.com,
	robh@kernel.org,
	kees+treewide@kernel.org,
	18255117159@163.com,
	kishon@kernel.org,
	adouglas@cadence.com,
	stable@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] PCI: cadence: Allocate ep->epf before publishing the EPC device
Date: Sat, 12 Dec 2026 15:42:09 +0800
Message-ID: <20261212074209.3139790-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26933c7ca03a1kunm5c40538410beba
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGk8YVh9CQ0xMQh4eGBlOQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=IGn4XBtU8dzPxeDEm4x2VNSYVM3TMrQ1R+cWEctq8tGXkQMopyEKsNom7b6m4msREGOxhsXKJ8m0GShj9fQGx42+AenU4WlXapxQTBCH+anY5LuFBcUhgVx4e/BxQ2MKPvJO6U5/QPA1sq7t0VHMqhJmz6nTOwKNu0vUfixjYRQ=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=U5LJKLNwPg0t1QfOUD5wJ0f6+1He/J1+kz7XV3MdbX8=;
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
devm_pci_epc_create() and assign epc->max_functions right after the
EPC is created. The allocation depends only on the device node and
the element size, and the new -ENOMEM exit happens before any device
is added, so devm cleanup is unchanged.

Fixes: 3ef5d16f50f8 ("PCI: cadence: Add MSI-X support to Endpoint driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested on the shared 7.3 forensic kernel (c03c1a14507d, x86_64 QEMU,
KASAN + LOCKDEP) with the equivalent 7.3-baseline form of this change
(devm_kcalloc). The race window was widened, not hit naturally: a
kprobe pre-handler module busy-waits for 3000 ms at the entry of the
devm_kmalloc() call that allocates ep->epf inside cdns_pcie_ep_setup()
(filtered to calls made from that function). The probe side ran
against a stub device: a virtual platform device with named "reg"/
"mem" memory resources, passed to the unmodified cdns_pcie_ep_setup()
by a harness module, with stub modules supplying the PCI endpoint
core symbols this kernel does not build. With the unmodified driver,
a trigger module calling pci_epc_set_bar(fn=0, BAR_0, 4K) against the
published EPC hit the null-ptr-deref shown above in 3/3 runs; with
the fix applied to the driver source and the same modules rebuilt,
the same trigger completed set_bar successfully in 2/2 runs with zero
BUG/Oops/WARNING lines. On torvalds/master b83b037f934e this ported
patch was applied and passes scripts/checkpatch.pl --strict; it was
not built there.
 drivers/pci/controller/cadence/pcie-cadence-ep.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/pci/controller/cadence/pcie-cadence-ep.c b/drivers/pci/controller/cadence/pcie-cadence-ep.c
index a967f7762283..f40bde6234e4 100644
--- a/drivers/pci/controller/cadence/pcie-cadence-ep.c
+++ b/drivers/pci/controller/cadence/pcie-cadence-ep.c
@@ -672,6 +672,7 @@ int cdns_pcie_ep_setup(struct cdns_pcie_ep *ep)
 	struct cdns_pcie_epf *epf;
 	struct resource *res;
 	struct pci_epc *epc;
+	u8 max_functions;
 	int ret;
 	int i;
 
@@ -700,6 +701,13 @@ int cdns_pcie_ep_setup(struct cdns_pcie_ep *ep)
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
@@ -707,13 +715,7 @@ int cdns_pcie_ep_setup(struct cdns_pcie_ep *ep)
 	}
 
 	epc_set_drvdata(epc, ep);
-
-	if (of_property_read_u8(np, "max-functions", &epc->max_functions) < 0)
-		epc->max_functions = 1;
-
-	ep->epf = devm_kzalloc_objs(dev, *ep->epf, epc->max_functions);
-	if (!ep->epf)
-		return -ENOMEM;
+	epc->max_functions = max_functions;
 
 	epc->max_vfs = devm_kcalloc(dev, epc->max_functions,
 				    sizeof(*epc->max_vfs), GFP_KERNEL);
-- 
2.43.0

