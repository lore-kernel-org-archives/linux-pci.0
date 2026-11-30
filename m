Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003117;
	b=DwMuKaYIREpBoaH04+oRFOmRxQ/SRHcHDOa0mI8fJg5+IToo2hTvo0Ds2Kj+h7mtdnkx
	 TvbMvuh9NGmoXAqygk8iJCJMMTL3AUrABDmLxAJs1vMadyENiYFiFj5aoDrRIIk9OhiB4
	 ZxMWnn+VYl13Y/PQORpcXSshNPrn2rcDOYKhCu8g/nSYe1iFTLLej3CefrGO1naWJLZpd
	 6m6AE2B4VzXqVeXPcWmsywmgsBlLHXxpOwbh8InjxuHkuftmdG1jCCK9ElJ3A4ow/0spG
	 m6wRa9kKGW0VztjpLep20jUxFi737zSoLBUqOHmIvr6DyEWT8VzZORELXzboPng80Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003117;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=tmAMRT5gnO7o7dZsfloEhQo766cmZulzh/sCdHNygzU=;
	b=N7tk2yuWSoDc5LQ9EXI/anrS4zWEp5DsGuSlInvpBYxJxEMusvqpp+SKvbP7v8HcLKCi
	 jmB2lhMP1DMBkPBsdsUfmh5vxZxLHHtc9Nco0e7tyfwkCHN7G/tRGgdtfcdCPx4CSXa7O
	 4ZkFx5bcnWRaDDVJA2Lt3HnV2L7g9dkd5VgJqTLg5A9FNCqkMUsvw0mA8T6EwT2q0x8nf
	 p8ttwGxd+kOcTPAs7nLrI7R5wfecDqpDV4PRaF6XfIyP9LUZwgWH3/XC02c7yGmG2LrQN
	 sn/qulEzRl4qfagi7b5hs9wc4Uea92VjkclEeU/Kau8my2LTsKb5QIJCG3EBttGqvEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA12606A32E
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 01:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFA12606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: ab5ca72aec5f11f19a56ed5b684f684d-20261130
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
X-CID-O-INFO: VERSION:1.3.19,REQID:bf464e66-e220-4238-bbf1-63fd2456d777,IP:10,
	URL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:35
X-CID-INFO: VERSION:1.3.19,REQID:bf464e66-e220-4238-bbf1-63fd2456d777,IP:10,UR
	L:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:35
X-CID-META: VersionHash:7db8b62,CLOUDID:6d28d9ed42874a8c9d4ecc91ba798f5b,BulkI
	D:261127101334F2U5WGDY,BulkQuantity:1,SF:17|19|38|66|78|81|82|102|127|136|
	153|865|898,TC:nil,Content:0|15|50|99,EDM:5|-100,IP:-2,URL:0,File:nil,RT:n
	il,Bulk:41,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,
	BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FSD,TF_CID_SPAM_SNR,TF_CID_SPAM_FAS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: ab5ca72aec5f11f19a56ed5b684f684d-20261130
X-User: tianyaxiong@kylinos.cn
Received: from tian-x86.. [(223.153.199.27)] by mailgw.kylinos.cn
	(envelope-from <tianyaxiong@kylinos.cn>)
	(Generic MTA)
	with ESMTP id 1407407713; Mon, 30 Nov 2026 09:45:06 +0800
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
Subject: [PATCH v2 1/4] PCI/ASPM: Only update ASPM and CLKREQ bits in the saved LNKCTL
Date: Mon, 30 Nov 2026 09:45:03 +0800
Message-ID: <20261130014503.165696-1-tianyaxiong@kylinos.cn>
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

The comment above this code says it updates the ASPM and CLKREQ bits of
LNKCTL in the snapshot, and explains that CCC cannot change after
enumeration.  The code did not do that: it rebuilt the whole word from
the value read back from hardware, so every bit of cap[1] was replaced,
and the result of pcie_capability_read_word() was ignored.

An unusable read then destroys the snapshot in either of two ways.  A
failed read sets the value to zero, and pci_restore_pcie_state() writes
those zeroes back: ASPMC is cleared, so ASPM is disabled, and CCC is
cleared with nothing in the kernel programming it again after
enumeration (pcie_aspm_configure_common_clock() is only called from
pcie_aspm_cap_init()), so the link stays misconfigured until the next
enumeration.  A read that succeeds but returns PCI_ERROR_RESPONSE is
just as unusable, and worse: on an unreachable device the bridge
synthesizes all ones, so ASPMC would be recorded as L0s+L1 and CLKREQ_EN
as set, and the restore would force ASPM on.  In both cases
link->aspm_enabled still records the old state, so
pcie_config_aspm_link() does not correct the hardware either.

Such reads are reachable: pcie_config_aspm_link() runs for every link in
the system when the ASPM policy changes, including links whose devices
are already inaccessible, for example runtime suspended in D3cold.

Keep the snapshot untouched when the read is unusable, and merge only
the ASPM and CLKREQ bits into it when the read returns a usable value.

No functional change when the read returns a usable value.

Fixes: 6d4266675279 ("PCI/ASPM: Update save_state when configuration changes")
Signed-off-by: Yaxiong Tian <tianyaxiong@kylinos.cn>
---
 drivers/pci/pcie/aspm.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index b039b57f8466..f1ef3d41f089 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -331,7 +331,16 @@ static void pci_update_aspm_saved_state(struct pci_dev *dev)
 	if (!save_state)
 		return;
 
-	pcie_capability_read_word(dev, PCI_EXP_LNKCTL, &lnkctl);
+	/*
+	 * Both a failed read and a read that returns PCI_ERROR_RESPONSE
+	 * leave the snapshot unusable: the first sets *val to zero, the
+	 * second reports all ones from an unreachable device.  Writing
+	 * either back would clear ASPMC and CCC, or set ASPMC to L0s+L1
+	 * and CLKREQ_EN, when pci_restore_pcie_state() runs.
+	 */
+	if (pcie_capability_read_word(dev, PCI_EXP_LNKCTL, &lnkctl) ||
+	    PCI_POSSIBLE_ERROR(lnkctl))
+		return;
 
 	/*
 	 * Update ASPM and CLKREQ bits of LNKCTL in save_state. We only
@@ -339,11 +348,11 @@ static void pci_update_aspm_saved_state(struct pci_dev *dev)
 	 * change after being captured in save_state.
 	 */
 	aspm_ctl = lnkctl & (PCI_EXP_LNKCTL_ASPMC | PCI_EXP_LNKCTL_CLKREQ_EN);
-	lnkctl &= ~(PCI_EXP_LNKCTL_ASPMC | PCI_EXP_LNKCTL_CLKREQ_EN);
 
 	/* Depends on pci_save_pcie_state(): cap[1] is LNKCTL */
 	cap = (u16 *)&save_state->cap.data[0];
-	cap[1] = lnkctl | aspm_ctl;
+	cap[1] = (cap[1] & ~(PCI_EXP_LNKCTL_ASPMC |
+			     PCI_EXP_LNKCTL_CLKREQ_EN)) | aspm_ctl;
 }
 
 static void pcie_set_clkpm_nocheck(struct pcie_link_state *link, int enable)
-- 
2.43.0

