Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003043;
	b=y4HIXiXhP5figp8AbCcK7rrKJVsgiCRTg0f/ScgNBW3jEEvcRQjrE9kcU7wn8/TshlUg
	 egR/juyCZMGhH/H0X4dn1aOxsfmVxKmjFS1xBx0bql+RI5zDkPW/TovIzHovivrA1IDRY
	 oY7VyihWzVP5fF2WE7OFhqtOMbPcYuKHunKck38oh6CjO+4n+TXPlox2c0rHud1XOAT1i
	 xleEyVvvBqKzX+77JU5xhoyPlWu5GABbOb4NrG3miKUu0twEUsNRUhwLsKJ7lrfY1Zygi
	 YlfdLefGZ2MjstyO8plxZygCrMDh69G3bYLK4jlgAcchUD42W/vQBEGF7wX02sXmyMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003043;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZXLb70nxBoQAnZ0rVsLLXOxQnPLkL895sGwic5mPCEc=;
	b=Jdi/4GNdq/XLDEk4SDkjdkE8KXbqG+DyGfCx5MCY+bnpxuN64UTn57gcp+pTUxzqayMX
	 uabjS8dTWL53pam712Ya0Kp5GzDrQKyRgSMUCPkhz+UogMt1E8DHWuvCcRfGqWS8xrYPS
	 YgmnFzA4XqHQqviVe+zzRR3CeLBimxxxlIbid7apFS23OsfOP4BuDfZFH8cWdlKwLUi22
	 0pTS8Gfz7IoMkgj6wIQQn5sZjeaTCIWzSa+/wUyWmMsDytb+WklKaQbpKxHZyqFq+xvRF
	 xmucUKPTJnT8Jykjj3yekV6ckJjiH7ABRnTM/TsCWpU8eWiomROG7rxpc1htwajRLQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A32606A325
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 01:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A32606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 7f8877c8ec5f11f19a56ed5b684f684d-20261130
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
X-CID-O-INFO: VERSION:1.3.19,REQID:5481ae8d-1d3f-4458-9895-d8a768e8e9d9,IP:10,
	URL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:35
X-CID-INFO: VERSION:1.3.19,REQID:5481ae8d-1d3f-4458-9895-d8a768e8e9d9,IP:10,UR
	L:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:35
X-CID-META: VersionHash:7db8b62,CLOUDID:ea2590b5ae819ee84a09a22108e16759,BulkI
	D:261130094357YW82087U,BulkQuantity:0,SF:17|19|38|66|78|102|127|153|865|89
	8,TC:nil,Content:0|15|50|99,EDM:5,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil,QS:
	nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,AR
	C:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 7f8877c8ec5f11f19a56ed5b684f684d-20261130
X-User: tianyaxiong@kylinos.cn
Received: from tian-x86.. [(223.153.199.27)] by mailgw.kylinos.cn
	(envelope-from <tianyaxiong@kylinos.cn>)
	(Generic MTA)
	with ESMTP id 1117584249; Mon, 30 Nov 2026 09:43:53 +0800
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
Subject: [PATCH v2 0/4] PCI/ASPM: keep software state and hardware in sync
Date: Mon, 30 Nov 2026 09:43:47 +0800
Message-ID: <20261130014347.164678-1-tianyaxiong@kylinos.cn>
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

Four places where the ASPM core ends up recording one state while the
hardware is in another.  The first three are about the same invariant:
link->aspm_enabled and the saved LNKCTL must match what is programmed in
the device.  The fourth is a NULL dereference on a link that cannot be
managed at all.

1/4 Only update ASPM and CLKREQ bits in the saved LNKCTL

    pci_update_aspm_saved_state() rebuilt the whole saved LNKCTL from a
    value read back from hardware.  When that read failed, or returned
    PCI_ERROR_RESPONSE, the snapshot became zeroes or all ones, and
    pci_restore_pcie_state() wrote that back: ASPMC and CCC were lost in
    the first case, ASPMC was forced to L0s+L1 in the second.

2/4 Update saved LNKCTL for every function of the link

    pcie_config_aspm_link() programs LNKCTL on every function of the
    downstream component, but refreshed only function 0's snapshot.  A
    driver calling pci_restore_state() from slot_reset() put the other
    functions back to a stale ASPMC value, leaving the functions of one
    link disagreeing.

3/4 Disable ASPM left on by firmware after a HEADER quirk

    A HEADER quirk that clears the cached L0s/L1 support makes
    pcie_aspm_cap_init() return before reading LNKCTL.  Firmware may have
    enabled ASPM on that link, and because link->aspm_enabled stays zero,
    every later request finds the link "already disabled" and leaves the
    hardware alone.  Mark the states disabled and configure the link
    right away, as the blacklist path does.  Doing it here also
    closes the same window on the blacklist path, which only cleared
    LNKCTL.ASPMC from a later pcie_config_aspm_path() that is skipped
    under POLICY_POWERSAVE and POLICY_POWER_SUPERSAVE.

4/4 Skip links whose downstream bus has no function 0

    alloc_pcie_link_state() stores pci_function_0() without checking the
    result, and pcie_aspm_cap_init() dereferences it.  Reachable only
    when function 0 is missing, which needs a hypervisor that passes
    through individual functions (s390, loongarch, Jailhouse).
    Pre-existing; split out so the fix can be reviewed on its own.

The first two were found by inspection while porting the L0s/L1 caching
series; the third is a regression from 30579eebba6a, which is in v6.18;
the fourth predates all of them.  The third and the fourth were exercised
in a QEMU guest, as described in their commit messages; none of them has
been reproduced on hardware.

Yaxiong Tian (4):
  PCI/ASPM: Only update ASPM and CLKREQ bits in the saved LNKCTL
  PCI/ASPM: Update saved LNKCTL for every function of the link
  PCI/ASPM: Disable ASPM left on by firmware after a HEADER quirk
  PCI/ASPM: Skip links whose downstream bus has no function 0

 drivers/pci/pcie/aspm.c | 71 +++++++++++++++++++++++++++++++----------
 1 file changed, 54 insertions(+), 17 deletions(-)


---
Changes in v2:
- 1/4, 2/4: unchanged.
- 3/4: configure the link right away instead of waiting for a later
  pcie_config_aspm_path(), which is skipped under POLICY_POWERSAVE and
  POLICY_POWER_SUPERSAVE, and handle the blacklist path the same way;
  mark only L0s and L1 as enabled so that the L1 PM Substate bits do not
  end up in link->aspm_enabled when either end is not in D0; add
  Cc: stable.
- 4/4: new: skip links whose downstream bus has no function 0.
- 3/4, 4/4: note how they were exercised in a QEMU guest.
-- 
2.43.0

