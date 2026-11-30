Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003123;
	b=HQSK8JtGyF4EATWdFL5Ak+fdIXr/dwpn9TEW5LA74tb1Hw2lhxAI7aPmOUSMrH6efJcw
	 ElgD0p/TNRmB/wLr1lWDJwGcf9Q8bHjLzZ6zfZhLrtbiT82EAdYOpKpJa7iSkcQA+45U0
	 S1JuKZgT0ojyN1ZZHerE1Mt4k3M/2oqAV1ZaUPnkrjb0lJ3okJQxjJczEEcNmFOwRTpzG
	 sjfEwyLbrS4ppfE2cMCeklHhl9eEPVYvX6xhxve99lWy1czQz9NAK3Ah5QSN4EFkxn8af
	 Hy5yQdeoRPLHuyH6+A80LrbMjUaOhL71ZEVAANksMPEu2PfFtYxMRK6L7EM1OPMVrSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003123;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=JxyUm6WpNQFdUGMtmw9aM+Ovqmr1DCh+DAythFecf9Y=;
	b=s0DetUomftj7kZ4DfKKfmkO7AQ4hXuXIl0kXsCGCzNozHo4vAiZK2LNqrWrsME4OXYHV
	 ZsQjE+4+VC4ibiMK5EiSyqszprkcGnOjUvJH6LgLdewGiani+lO1XErGggScV26nCLzPk
	 VNDeUfVBWAtn1nUIdLHCK8AbKwqR5Vge/hJV9pXp1Glwku0I68LsvTHZGRfeRq4yzB3jb
	 zy4jI2v6qDfZI+/T3w9T9GFw30N20r3dSUQYFVTJkfhVI8GiNLsGNuWYzrE/m1rFd89k0
	 DIiKD1YXmDJeInptR5uYXiznqWn020zKKo4i3x1PXS4U6EA6lneRZ11WObtBnZLs23Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C79606A325
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 01:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C79606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: b0d35834ec5f11f19a56ed5b684f684d-20261130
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
X-CID-O-INFO: VERSION:1.3.19,REQID:e105bd5b-fd47-4365-8855-56a7688bdd65,IP:10,
	URL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:35
X-CID-INFO: VERSION:1.3.19,REQID:e105bd5b-fd47-4365-8855-56a7688bdd65,IP:10,UR
	L:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:35
X-CID-META: VersionHash:7db8b62,CLOUDID:89cba9d38a5046a54e77ec028586bae0,BulkI
	D:261127101343U9IGXY54,BulkQuantity:1,SF:17|19|38|66|78|81|82|102|127|136|
	153|865|898,TC:nil,Content:0|15|50|99,EDM:5|-100,IP:-2,URL:0,File:nil,RT:n
	il,Bulk:41,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,
	BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: b0d35834ec5f11f19a56ed5b684f684d-20261130
X-User: tianyaxiong@kylinos.cn
Received: from tian-x86.. [(223.153.199.27)] by mailgw.kylinos.cn
	(envelope-from <tianyaxiong@kylinos.cn>)
	(Generic MTA)
	with ESMTP id 1507011778; Mon, 30 Nov 2026 09:45:15 +0800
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
Subject: [PATCH v2 2/4] PCI/ASPM: Update saved LNKCTL for every function of the link
Date: Mon, 30 Nov 2026 09:45:12 +0800
Message-ID: <20261130014512.165795-1-tianyaxiong@kylinos.cn>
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

pcie_config_aspm_link() programs PCI_EXP_LNKCTL on every function of the
downstream component, as recommended by PCIe r7.0, sec 7.5.3.7:

	list_for_each_entry(child, &linkbus->devices, bus_list)
		pcie_config_aspm_dev(child, dwstream);

Only the saved state of function 0 (link->downstream) is refreshed,
though.  The other functions keep whatever ASPMC value
pci_save_state() captured, so a driver that calls pci_restore_state()
from its slot_reset() hook restores the stale value on them.  After
that the functions of the link disagree on ASPM Control, which is the
state sec 7.5.3.7 asks software to avoid.

Refresh the saved state of each function right after its LNKCTL has
been programmed.  pci_save_aspm_l1ss_state() stays on function 0, since
the L1 PM Substates capability is only implemented there.

Found by inspection; not yet reproduced on hardware.

Fixes: 6d4266675279 ("PCI/ASPM: Update save_state when configuration changes")
Signed-off-by: Yaxiong Tian <tianyaxiong@kylinos.cn>
---
 drivers/pci/pcie/aspm.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index f1ef3d41f089..6dbae7985bdc 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -1114,11 +1114,19 @@ static void pcie_config_aspm_link(struct pcie_link_state *link, u32 state)
 
 	link->aspm_enabled = state;
 
-	/* Update latest ASPM configuration in saved context */
+	/*
+	 * Update the saved LNKCTL of every function that was programmed
+	 * above; otherwise pci_restore_state() from a driver's slot_reset()
+	 * would put the other functions back to the stale ASPMC value and
+	 * leave the functions of the link disagreeing.
+	 */
+	pci_update_aspm_saved_state(parent);
+	list_for_each_entry(child, &linkbus->devices, bus_list)
+		pci_update_aspm_saved_state(child);
+
+	/* L1 PM Substates are only implemented in function 0 */
 	pci_save_aspm_l1ss_state(link->downstream);
-	pci_update_aspm_saved_state(link->downstream);
 	pci_save_aspm_l1ss_state(parent);
-	pci_update_aspm_saved_state(parent);
 }
 
 static void pcie_config_aspm_path(struct pcie_link_state *link)
-- 
2.43.0

