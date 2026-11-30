Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003133;
	b=MjS4pIIlTJNIPaf/ungygCAY3orzoOdsAkWXif3Qf7m1CjgK0fXvcINFIQ3cenXNc335
	 9UDJyYIngwCNCizl/vnr31sB1AoHt2d75D6aNI5s27TC5xMCaRpg7UnT3IAoS+aeADy1o
	 KG2+I5ochGK7b4SKX47+2nKLZgZ8eeJtPB9i7cAXj5S7nUN5hXLyrIxoqYGsbscYxtIbq
	 7yDt7ozKKwl0Cps6nbIVlvW1uBiEEUCKBBKPMDPCBH+T2gofpVqUtklcOwUjB4bX9Djk4
	 dLIvEHCh3A787r7zn9JGseuCz1FCfJ7wV7MORRyH/gpiXir/aGB5CgeGrdt0eeD7lmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003133;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=yheSIUrOFEwutNgtzJ2Y4zSaB2Sfqj7/maz/6QCIUIQ=;
	b=j5foOusA3T2Ycll0CV4XlG8uQ+8Pi9XGz5APbsl6mMAAS58FpaLXKUJAO48bDo2jVF7C
	 um2NrfPG18BXsc2s9R59GhZWyoamhDROw3QCeO8lRPtRdPCXBSt0vUIppCTxAriZ9I19v
	 NCzN2z2XxeXazfZdM9aB2AmUrqjUxQzplvFOE9UeBgKaVzeuVVueMOAFVrmigI6GERaS7
	 0q07ZZY3wCNfkkqIdbkzYw1MZ0oG9OVtvdDEzM0t95zX/btjgr0Vxsew91QG13RMlAh/L
	 ErYuwjSClY9QfB8vAiDc+KKPmCT8/pO2ee/VI4YzOyFJ3xXoR03N7zNVvJtN7UP9f+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3732606A31C;
	Mon, 30 Nov 2026 01:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3732606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: b62b1902ec5f11f19a56ed5b684f684d-20261130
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
X-CID-O-INFO: VERSION:1.3.19,REQID:d554763b-330d-4a11-8e59-d289287291db,IP:10,
	URL:0,TC:0,Content:-25,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:d554763b-330d-4a11-8e59-d289287291db,IP:10,UR
	L:0,TC:0,Content:-25,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:e5ac18793346717fc5e744504aa77499,BulkI
	D:261130094527HEKE6XGP,BulkQuantity:0,SF:17|19|38|66|78|81|82|102|127|153|
	865|898,TC:nil,Content:0|15|50|99,EDM:5,IP:-2,URL:0,File:nil,RT:nil,Bulk:n
	il,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BR
	E:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: b62b1902ec5f11f19a56ed5b684f684d-20261130
X-User: tianyaxiong@kylinos.cn
Received: from tian-x86.. [(223.153.199.27)] by mailgw.kylinos.cn
	(envelope-from <tianyaxiong@kylinos.cn>)
	(Generic MTA)
	with ESMTP id 538691385; Mon, 30 Nov 2026 09:45:24 +0800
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
	Yaxiong Tian <tianyaxiong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/4] PCI/ASPM: Disable ASPM left on by firmware after a HEADER quirk
Date: Mon, 30 Nov 2026 09:45:20 +0800
Message-ID: <20261130014520.165938-1-tianyaxiong@kylinos.cn>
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

"PCI/ASPM: Convert quirks to override advertised link states" turned
the ASPM quirks into HEADER quirks that clear the cached L0s/L1 support
instead of calling pci_disable_link_state(), so that ASPM is never
enabled on the affected devices in the first place.

pcie_aspm_cap_init() returns before reading LNKCTL when the cached L0s
and L1 support of the two ends has no overlap.  A HEADER quirk can empty
that cache on hardware that does implement ASPM, and firmware may well
have enabled ASPM on it already, so the link is left running with ASPM
on while the kernel believes it is off: link->aspm_enabled stays zero,
so pcie_config_aspm_link() sees the link as already being in the
requested (disabled) state and returns without touching the hardware.
No later request can correct it either, for the same reason.  This
affects [1b21:1080], whose quirk was converted, and [1957:0451], whose
Root Port quirk was added by "Avoid L0s and L1 on Freescale [1957:0451]
Root Ports", under every policy including the default one.

The blacklist path has the same shape: it marks L0s and L1 as enabled
and all states as disabled so that a later pcie_config_aspm_path()
clears LNKCTL.ASPMC.  That later call is skipped under
POLICY_POWERSAVE and POLICY_POWER_SUPERSAVE, and
pcie_aspm_powersave_config_link() only runs when a downstream device
is enabled, so a blacklisted link can keep the firmware settings as
well.  Handle both cases in one place: mark the states and configure
the link right away, without waiting for a pcie_config_aspm_path() that
may never come.

L0s and L1 suffice as the "enabled" marker, whose only purpose is to
keep pcie_config_aspm_link() from returning early.  The blacklist path
used to mark PCIE_LINK_STATE_ASPM_ALL, which includes the L1 PM
Substates; when either end is not in D0, pcie_config_aspm_link() copies
those bits from link->aspm_enabled into the state it applies and
records, leaving pcie_aspm_enabled() to report L1.1 and L1.2 as enabled
on a link that has just been switched off.

The link is configured even when aspm_disabled is set: the FINAL quirks
went through pci_disable_link_state(), which disables ASPM regardless,
and this is meant to restore that behaviour.

A link whose hardware really lacks ASPM support is not affected in
practice: it never advertises ASPM, so clearing ASPMC is harmless.

The L1 PM Substate enables are intentionally left alone.  They cannot
take effect while L1 is disabled.

Found by inspection.  In a QEMU guest with the same HEADER quirk applied
to the emulated root port, the kernel issues these LNKCTL writes only
with this patch; not yet reproduced on hardware.

Fixes: 30579eebba6a ("PCI/ASPM: Convert quirks to override advertised link states")
Cc: stable@vger.kernel.org
Signed-off-by: Yaxiong Tian <tianyaxiong@kylinos.cn>
---
 drivers/pci/pcie/aspm.c | 33 ++++++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index 6dbae7985bdc..2ce8e2df1063 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -940,6 +940,8 @@ static void pcie_aspm_override_default_link_state(struct pcie_link_state *link)
 	}
 }
 
+static void pcie_config_aspm_link(struct pcie_link_state *link, u32 state);
+
 static void pcie_aspm_cap_init(struct pcie_link_state *link, int blacklist)
 {
 	struct pci_dev *child = link->downstream, *parent = link->pdev;
@@ -947,20 +949,29 @@ static void pcie_aspm_cap_init(struct pcie_link_state *link, int blacklist)
 	u16 parent_lnkctl, child_lnkctl;
 	struct pci_bus *linkbus = parent->subordinate;
 
-	if (blacklist) {
-		/* Set enabled/disable so that we will disable ASPM later */
-		link->aspm_enabled = PCIE_LINK_STATE_ASPM_ALL;
-		link->aspm_disable = PCIE_LINK_STATE_ASPM_ALL;
-		return;
-	}
-
 	/*
-	 * If ASPM not supported, don't mess with the clocks and link,
-	 * bail out now.
+	 * Nothing to enable if ASPM is blacklisted, or if the two ends do
+	 * not share L0s or L1 support.  Mark the states disabled and
+	 * configure the link right away, so LNKCTL.ASPMC ends up cleared
+	 * instead of waiting for a pcie_config_aspm_path() that may never
+	 * come: the cached support may have been removed by a HEADER quirk
+	 * while firmware left ASPM enabled on hardware that does implement
+	 * it.
+	 *
+	 * L0s and L1 are only marked as enabled so that
+	 * pcie_config_aspm_link() does not find the link in the requested
+	 * state.  Leave the L1 PM Substates out: when either end is not in
+	 * D0, it copies their bits from link->aspm_enabled into the state it
+	 * applies and records.
 	 */
-	if (!(parent->aspm_l0s_support && child->aspm_l0s_support) &&
-	    !(parent->aspm_l1_support && child->aspm_l1_support))
+	if (blacklist ||
+	    (!(parent->aspm_l0s_support && child->aspm_l0s_support) &&
+	     !(parent->aspm_l1_support && child->aspm_l1_support))) {
+		link->aspm_enabled = PCIE_LINK_STATE_L0S | PCIE_LINK_STATE_L1;
+		link->aspm_disable = PCIE_LINK_STATE_ASPM_ALL;
+		pcie_config_aspm_link(link, 0);
 		return;
+	}
 
 	/* Configure common clock before checking latencies */
 	pcie_aspm_configure_common_clock(link);
-- 
2.43.0

