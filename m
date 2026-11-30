Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003141;
	b=sNkWzienPLBxWexIh8Fe990SKeOGmHhFy1Ui3GLKI+Eiy8k3nuqnJ9p5XMS8XBR3SWAk
	 nI7FH6ic4WBwG2e3ub3QLTbUelaxx1XBaPL0rJzHu4XzUqa2dExUdFFCfBzkhVXOMUjrq
	 0rhIEEdjQelx287a3BXDyvBZ/mhAMT8BCR4lka3fQrUxKMoMLBL0NmC/kqZgGjUWpPAUz
	 Hbzxaj/+DY0sWhgUBBQnowqbso/a7huBRWuMuEgY5MEPFpNaghoMLsCp0ItwwiVym+/ei
	 /7eDMP2dQNO9iGfECZ4y9psbAfd2Gbawi+n3vT8lHxsHiASQacfgBm9xQ1KidHgfF7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003141;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=2Kk42B3oTRTNJGaCcWrZW43FycklEUYKUsXtgMOr1l4=;
	b=MUd1C8MIzhJJrcI4gGEk6leshYkDmZ5ezNHzPqEifsQX+lB/aKnz0DKeJNCik+sW+vdn
	 CGC3mw/dWUjHehqAqvbDwcgMe+NokyG0oG74PMhZFHpe7Ww3BUXOt/Zrj9cbwXUO9C3/H
	 m6H7BJ3GtDtetbz0F8EUiAMyM6D5IBAHZzGKp4WCD3QYpjz3I24Xbt2JmM4U8cPjX+8gw
	 6gfNYL8686BJs+wnc9VvcfPHPuH9hpKlA9ouUWubctTaCLUBy2mWizZvphZ5/sPV8crgC
	 KaJuPl0FkefxC/c7/3ggzt/ahAQby1RMpNAdJPOwYbzF/Ml6UJYKjNLIfr05ZPGEsuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96966606A31C
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 01:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96966606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: bb12b790ec5f11f19a56ed5b684f684d-20261130
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, IP_UNTRUSTED, SRC_UNTRUSTED, IP_UNFAMILIAR, SRC_UNFAMILIAR
	SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF, CIE_UNKNOWN
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:ace0bd04-e00d-437e-8730-8ae0bdf74721,IP:10,
	URL:0,TC:0,Content:-25,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:ace0bd04-e00d-437e-8730-8ae0bdf74721,IP:10,UR
	L:0,TC:0,Content:-25,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:1acc6ffbdc189eaddf9219f1dcc45f9e,BulkI
	D:2611300945368MCL78AZ,BulkQuantity:0,SF:17|19|38|66|78|81|82|102|127|153|
	865|898,TC:nil,Content:0|15|50|99,EDM:5,IP:-2,URL:0,File:nil,RT:nil,Bulk:n
	il,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BR
	E:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: bb12b790ec5f11f19a56ed5b684f684d-20261130
X-User: tianyaxiong@kylinos.cn
Received: from tian-x86.. [(223.153.199.27)] by mailgw.kylinos.cn
	(envelope-from <tianyaxiong@kylinos.cn>)
	(Generic MTA)
	with ESMTP id 1656275634; Mon, 30 Nov 2026 09:45:32 +0800
From: Yaxiong Tian <tianyaxiong@kylinos.cn>
To: bhelgaas@google.com,
	mani@kernel.org,
	krishna.chundru@oss.qualcomm.com,
	ilpo.jarvinen@linux.intel.com,
	lukas@wunner.de,
	sathyanarayanan.kuppuswamy@linux.intel.com,
	david.e.box@linux.intel.com,
	vidyas@nvidia.com
Cc: linux-pci@vger.kernel.org,
	Yaxiong Tian <tianyaxiong@kylinos.cn>
Subject: [PATCH v2 4/4] PCI/ASPM: Skip links whose downstream bus has no function 0
Date: Mon, 30 Nov 2026 09:45:29 +0800
Message-ID: <20261130014529.166068-1-tianyaxiong@kylinos.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130014347.164678-1-tianyaxiong@kylinos.cn>
References: <20261130014347.164678-1-tianyaxiong@kylinos.cn>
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

alloc_pcie_link_state() stores pci_function_0() in link->downstream
without checking the result.  pci_function_0() returns NULL when the
subordinate bus has no function 0.  pci_scan_slot() normally prevents
that by stopping the slot scan, but it continues when a hypervisor
passes through individual PCI functions (s390, loongarch, Jailhouse).
pcie_aspm_cap_init() then dereferences the NULL child in the L0s/L1
support test, and pcie_config_aspm_link() would do the same in the D0
check.

A link without function 0 cannot be managed anyway: pci_function_0() is
also used to find the device that implements the L1 PM Substates
capability.  Refuse to create the link state, so every later path exits
through its existing !link check.

Found by Sashiko, and reproduced in a QEMU guest (with
hypervisor_isolated_pci_functions() forced to true) on a slot that has
only function 1: without this patch the kernel oopses in
pcie_config_aspm_link().  Not reproduced on hardware.

Fixes: 3bd7db63a841 ("PCI/ASPM: Always set link->downstream to avoid NULL dereference on remove")
Signed-off-by: Yaxiong Tian <tianyaxiong@kylinos.cn>
---
 drivers/pci/pcie/aspm.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index 2ce8e2df1063..e7cbce8ae70f 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -1200,6 +1200,15 @@ static struct pcie_link_state *alloc_pcie_link_state(struct pci_dev *pdev)
 	INIT_LIST_HEAD(&link->sibling);
 	link->pdev = pdev;
 	link->downstream = pci_function_0(pdev->subordinate);
+	if (!link->downstream) {
+		/*
+		 * Function 0 is missing, so there is no downstream device to
+		 * configure ASPM on and no device that implements the L1 PM
+		 * Substates capability.  Leave the link alone.
+		 */
+		kfree(link);
+		return NULL;
+	}
 
 	/*
 	 * Root Ports and PCI/PCI-X to PCIe Bridges are roots of PCIe
-- 
2.43.0

