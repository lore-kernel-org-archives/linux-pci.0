Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104995;
	b=R6KCaOTcDlGkCwInr80OLwbcQ1vyQIu/XVDBg9jVKue8xsrnpnRM+76wNzNL/cG45QUd
	 snLchEc27jDq5+SoTTne/PbZPSeA3MUSJlv94ABr/KIoizSPu9NcfhIntVovhCMOJ/VhN
	 py6oBa+s63yk54KJ3Hes8us3QO1TYIEO5P2MS/mMIihocOhQfu5jeiWGz8YDPJ5ky/tC4
	 t3Mopnu7CGAOCC1UuoUN7C8UZ9XvMDmIigOG0DC3CJDacYO1KUDSR1uJtreYESEX4atlL
	 DLlnVPAa4xgwLW2vNh4RJ2/CTO8XCNjRJyLgYdDb5sZOljlvvHwPHkF38tSrx5ND5cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104995;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wqFvyrW+fiEgIfBQ/te3rbBdi+m3nNGVPblsYe3qCi8=;
	b=ZtL6Z1ztQH1MgY4gmFa7Tjt8owegPLCOL5BKrM3R25LqB7sSf7QUYDPMbRA9MByFplq4
	 a0iuhbSZ7xmp64AqREbr7uJn8DpRfFxRK9lL3zc2rmD6lARuxVXqK+RIdFL6yGMP5u2Ju
	 o0NDEC3twfqonznlZ7/INo+sDdkZ/583xV/nP6h9+DtXpwfm7vCwboG40639DCsnYshn8
	 A65byqer1CPBpaxVXtMSl4PFJKbIJysLz5kPnSFeVvL4hrp+9SfHg5F+EdNlhtLdXMQCQ
	 FktONj/b4C1XtrWkmyjOMFLIN1ONyarsyn21LbnlPPqD/7zpNfY7yXwyVEMOuW/CjBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hieco.com.cn;
	spf=pass smtp.mailfrom=hieco.com.cn;
	arc=none smtp.remote-ip=115.124.28.170
Received: from out28-170.mail.aliyun.com (out28-170.mail.aliyun.com [115.124.28.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C8C606A31F;
	Thu, 24 Dec 2026 09:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C8C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hieco.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hieco.com.cn
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1160073|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0107813-0.0174808-0.971738;FP=8158519208415292610|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=zhangzihao@hieco.com.cn;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kV5xlJe_1798104984;
Received: from localhost.localdomain(mailfrom:zhangzihao@hieco.com.cn fp:SMTPD_---.kV5xlJe_1798104984 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 17:36:26 +0800
From: Mouse Zhang <zhangzihao@hieco.com.cn>
To: bhelgaas@google.com,
	rafael@kernel.org
Cc: lenb@kernel.org,
	liuj97@gmail.com,
	yinghai@kernel.org,
	linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	tingyin.duan@gmail.com
Subject: [PATCH 2/2] PCI: acpiphp: Match bridges covered by a wildcard _ADR
Date: Thu, 24 Dec 2026 17:36:11 +0800
Message-Id: <20261224093611.1563820-3-zhangzihao@hieco.com.cn>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261224093611.1563820-1-zhangzihao@hieco.com.cn>
References: <20261224093611.1563820-1-zhangzihao@hieco.com.cn>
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

When enabling a slot, acpiphp calls check_hotplug_bridge() before
the PCI core sizes the bridge windows.  This function compares the
bridge's function number with the one from _ADR.  The wildcard value
0xffff never matches, so acpiphp may leave is_hotplug_bridge clear.
As a result, the PCI core may not reserve additional I/O and memory
space for hotplug devices below the bridge.

Now that acpiphp_func preserves the full _ADR Function Number, match
0xffff against every eligible bridge in the slot, including bridges
at nonzero functions.  Keep the PCIe Upstream Port exclusion.

In QEMU, with a wildcard _ADR and bridges at functions 0 and 3,
disabling and re-enabling the slot left both bridges without I/O,
memory or prefetchable memory windows.  With this change, both
bridges get all three windows.  An explicit _ADR for function 3
still reserves windows only for that function.

Fixes: 1f96a965e30d ("PCI: acpiphp: Add is_hotplug_bridge detection")
Link: https://uefi.org/specs/ACPI/6.6/06_Device_Configuration.html#adr-address
Signed-off-by: Mouse Zhang <zhangzihao@hieco.com.cn>
---
 drivers/pci/hotplug/acpiphp_glue.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
index 190a54f208f7..a3404ccc6802 100644
--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -429,7 +429,8 @@ static void check_hotplug_bridge(struct acpiphp_slot *slot, struct pci_dev *dev)
 		return;
 
 	list_for_each_entry(func, &slot->funcs, sibling) {
-		if (PCI_FUNC(dev->devfn) == func->function) {
+		if (func->function == ACPIPHP_ADR_ALL_FUNCTIONS ||
+		    PCI_FUNC(dev->devfn) == func->function) {
 			dev->is_hotplug_bridge = 1;
 			break;
 		}
-- 
2.39.3

