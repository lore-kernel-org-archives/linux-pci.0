Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890988;
	b=Mdil7RwnW3wjhqIznB7vhLMG9J2c8h62TbGIKBODaFF4rrAm0rSLmukrtbv8dgMroTVM
	 6xptoiZhs8kFuU7vFOo7BL4io7xVAKkuPp3VulmURipMFeglFnixgsEltRR/s0g/XhEuM
	 uucXk5n73FFvW7Ma/ih6KIK3aYIJrqntiIb40W6hEUd/fKAPnn3V67E2tICrxEYArVM4V
	 Bgmkzs1F3jgkKvgupTRY2b7QPEmfBfsCRtm9myq5dG22eNMpIzyjAPy8nM8JBB7LOw+jx
	 /TdbzONALmLhOwW5wZq4gAvBrIQVnDH80eVTlegSJ9xgyzv/DUvcvLxzwLecBLYmVlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890988;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c7s29thL9ZjtlLRlK/M97hWiFsjqk+694bSGYYDxNn0=;
	b=DHJzeSiSdEVnuYtPBugsjIO55cpDfMQc3yF1FxXzu7mMfNUn3nV92LfAwCOc9bm8QIkM
	 ZtSQL8Sscw4sOmmPJo4M/3BG3WhIV9y3B3wyvcrP49gLm5XEIhRt9UB6JGspd3I2Dr52D
	 1Q2cwxOE1Sz1rQ2y8b1EQlx6oleEPWrS9YOr72LaHxe4H6uQYYyZjJE8MHbLn/u/M6mMz
	 ZaWMA0xnf+sjKnsm7D+YxZLFjhxcQxzUCRERn4mXX7mqnHedwmeBw2ml5jC4Q3+WscfEU
	 MvC45nF7Lm/iGTdb+/5lowFqWY3rHirJCFJOESoxhcDTLRCSjo/05CyqCnPmkrT+dww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PiuRe4RU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQWnilRl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE6F9606A334
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 08:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE6F9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PiuRe4RU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQWnilRl
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J1iW3177846
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 08:23:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=c7s29thL9ZjtlLRlK/M97hWiFsjqk+694bS
	GYYDxNn0=; b=PiuRe4RU7Io3IOr71tkqf4ZdEBWxyah0wiQoSFQVprgMMJNH1cB
	Gm2kVaOexvbu+K9Zb8OjR5LTFdJPHvnkP7wW3c6PyqxFrdwIC5BRk9b/kPVWJghX
	eauZgd13RGWHX1lsXq/X5bRzOPsj9wkyWWQU6XHRDZClP3MSiCMlXiL1j8FMpNcu
	ZUMIUxbjP5RDtSM7S4oGxB+wLBj5J31K0znzPkBRu1qHRmlGWwO8u33xQDuX0Wh/
	VvDb5M2yR+Uybm2C5zEDXMvUsSXCpxGo6VGBDHeMVOqdj/u/h0OGeVbR4+pfy98Z
	zNnNb+rEa9aEP6U1BLN5+V+/0SSL/ZW7MtQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8g7bw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 08:23:02 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f022026e60so7919585ad.0
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 00:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796890981; x=1797495781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c7s29thL9ZjtlLRlK/M97hWiFsjqk+694bSGYYDxNn0=;
        b=bQWnilRlfMl4/K/Iemp8z40lvfZpe9W6cb2WCloWeXmsDczhEuu6jrT8s0TiAJj9zJ
         UXRTScYEss/gvo9IFNdL+cYVofxC1dasOgDCzQBWeFiWwddMoh9TQwmRtjnh2gH/uxAT
         K03FD0bczTVAffCH7ynB+meFKqQ1sMBwYiqcLE+xDkzX0fzzotpyzdGh+eN61l21eTuk
         NLHlgEeKcjCJfnv22BkK3571OJ5UvHTTl//exSjQNeRoMbD7+HTbCquqc+sxsuzfeevh
         3KNnLix3Dx6BzFQTSMqPnRr0B8cTMWZi7Ik+lFgQlIdfOy44EujRLe5GeZ7NnzJuoCjZ
         LtNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890981; x=1797495781;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c7s29thL9ZjtlLRlK/M97hWiFsjqk+694bSGYYDxNn0=;
        b=yGBWobDPrOanpOTugPPYbIobB2T56FzqxZAoS+wyBrmHR/Axoe19gkRww79NXokgfr
         xXM6YEOz5qAIGdyXcHb9ZWgNOxwzzpJzeEwURZl6hZsKSzZUG30nxwU0TGnZ3Nevc10C
         xxQqrGfeVPp8lJA2YcHpyEYw3+k5/xXpegXlCjAA+PBAwERTZVoc9cXaKPEd/FFHXsSF
         0UNNYiKophNf9nYEl/onb+i63c+IvuC6v56vIrK+jdXO1cXIh45IQVWTBptByw9x0hVm
         4ap7F8Cl8+vZLMhIpYuxfuMWN/vAhgN8xkKSd0skkjYGiwSqg2Oic1vIbl/wlf2ZpTVt
         kzqg==
X-Forwarded-Encrypted: i=1; AL+hErGEmsEz4nS6Du0vi3yw4UHNdf3IRmZGuLdeyJoY98ZZv0cWHDJklrYh4YfskO2GdR6G+SAxPMwabnY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhVDI7TgHN/LZPlUuWSF9v9RZdtGAX8ZXWkzQ2A1g03CLXXwCW
	qEMWQAqh0DwtHBSRc8Ef4XVC0+XgJXr5vXL3B7kt15EmCnwGaHAQ04t+vLX4ONV7EjRQt1sFOio
	9Ny3VpLORS/au9XefYfnavqcWnRfXHzQIYczRn4POSU3QEgYZv7HSHIu4nnox8VJ3c/sN7s8=
X-Gm-Gg: AZFdTZeTjOMhhlsx+rVTS+vj+iGn2u2yv4G3VliAMQT/IVmTgT8goVccnC7ftU0uNw0
	pGOWv1sPzblc+Lupl1XrQAjsIF1ORxhZriEEDdHXqOizsS73kb0KJVwtE9tDqGrg6Tc5oOXsbaQ
	vKDU2cb2x/tlSXZddqT1KwGPDar1Yz7xq20Giqtdo0ckKjtTGQzG2mZlRhqj23ajTtIqQtcZK/V
	7DDpW3uCYyCyHs6Rsnp1/cmprCU28DdR02b7al6D1CI+Vn1O3OqS0ttq09DnqIyAbccqR2JvZP3
	fFToDQ/xO8czIuRGNJNCNT51+6DqGS2O6mpA4t1LzF6vtAoXtNINYKbNBHJp/+EHSLAgFw3BPes
	wptriXpAducncIn+IGm/M8gix0gzuCHqfUOI6dffesfUq3uS1vbrhG+usqHtOf+j7WgUIxALFmZ
	k4NmjTp/s4JHmgFDFotW6TXFwJwRuTXRBx
X-Received: by 2002:a17:902:d541:b0:2f1:3f2a:d2a8 with SMTP id d9443c01a7336-2f457362d06mr14055565ad.29.1796890980134;
        Thu, 10 Dec 2026 00:23:00 -0800 (PST)
X-Received: by 2002:a17:902:d541:b0:2f1:3f2a:d2a8 with SMTP id d9443c01a7336-2f457362d06mr14055305ad.29.1796890979433;
        Thu, 10 Dec 2026 00:22:59 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de24fsm34269105ad.51.2026.12.10.00.22.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:22:59 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2] PCI: qcom: Mask PARF_INT_ALL_3 events on Nord
Date: Thu, 10 Dec 2026 16:22:49 +0800
Message-ID: <20261210082249.828845-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a6166 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=99eW1dKVqNgVGU7KrsQA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: EycFG0EuSRFOAOp67W91rGrVC4n7s9Aq
X-Proofpoint-ORIG-GUID: EycFG0EuSRFOAOp67W91rGrVC4n7s9Aq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX2TyUgwWyABwP
 9c0QhUwy90TzodqZ5cxF7LszOvcSz6/7Rx1fSHMEoAIacJteyOylSnn0YGm/wbSsmN1+i9NIdio
 jRahvXJm8v0m9LpMBEG72II+VJDfVMZth7WgM9ixebpFT6Hpn5HU8DIzbpP9FKm4BbaeyGTvu7Y
 s2kgDA1pkMj8MG2O+zI0N+6eFmj2B+eOPBDRwmNOoYWtM/sprF6M/Z1srP9/xuKhynTTNJGdySk
 JGri/jpRGBItNoDYc1w2f96mJi5Pshc3ZUpG1Lu5UBEv8j3J3zxM2CVAeg8T6tHIL/exHE+XRYN
 fGTagrYXfBRUM0XwzeLUCKOtKRjxeCUbEE7YoRUz3DpPr9XRrcxk/PztBczdgyitlxuxag//dVy
 sVnerpzp4RNHHFcMvYZkljBBUcM2GHO9wUqHD1y3KM5H2TwiCYVVCn7gAqxkfESFMY9sKTvbWUV
 j3WTiZuDI7WKaafxR0Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX/K0E5T7sa9JZ
 +HEEHdR5+AlZn3jFv1qu5jR2HmK6Da4gXnrXNrGkMujaa/Ye1MK+RmhRw4hs15KgA2jB2Bxca29
 EyArPJWjjLU/ky8Yua/p1kOXP01GDi0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100033

On Nord, the PARF_INT_ALL_3 interrupt group is unmasked out of reset
(PARF_INT_ALL_3_MASK reads 0x43fff), and its events are routed to the
same 'global' IRQ as PARF_INT_ALL. The driver neither handles nor clears
any of them, and the global IRQ handler only looks at
PARF_INT_ALL_STATUS.

Some endpoints send a Device Readiness Status (DRS) message after link
up, e.g. the SK hynix HFS001TFM9X186N NVMe drive (1c5c:1069). This
latches DRS_MSG_RECEIVED (bit 12) in PARF_INT_ALL_3_STATUS and keeps
the level triggered global IRQ asserted. The threaded handler then runs
in a tight loop with PARF_INT_ALL_STATUS reading 0, starving other work
and stalling the boot (RCU/SRCU stall warnings).

Mask all PARF_INT_ALL_3 events and clear any latched status on Nord in
qcom_pcie_host_init(), after ops->post_init() and before PERST# is
deasserted, so the mask is in place before the endpoint can send DRS.
PARF_INT_ALL_3_MASK is reset along with the controller core, so doing
it in qcom_pcie_host_init() covers every path that resets the core:
probe (before the global IRQ is requested), qcom_pcie_reset_root_port(),
and system resume through dw_pcie_resume_noirq().

Fixes: f75d2d64fff1 ("PCI: qcom: Add Nord PCIe controller support")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
Changes in v2:
- Mask and clear PARF_INT_ALL_3 in qcom_pcie_host_init() rather than in
  probe and qcom_pcie_reset_root_port(), so that system resume is covered
  too (PARF_INT_ALL_3_MASK reads back 0x43fff after s2idle on Nord RRD)
- Drop the qcom_pcie_enable_global_irq_events() helper and keep both
  PARF_INT_ALL_MASK writes where they were, so the global IRQ events are
  not unmasked before the handler is registered (Mani)
- Drop the code comment and reword the @mask_int_all_3 kernel-doc (Mani)
- Add Fixes tag (Mani)
- Link to v1: https://lore.kernel.org/all/20261114084700.907031-1-shengchao.guo@oss.qualcomm.com/

 drivers/pci/controller/dwc/pcie-qcom.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index a890acd3ddb1..37a279c9f12d 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -73,6 +73,8 @@
 #define PARF_DEVICE_TYPE			0x1000
 #define PARF_BDF_TO_SID_TABLE_N			0x2000
 #define PARF_BDF_TO_SID_CFG			0x2c00
+#define PARF_INT_ALL_3_MASK			0x2d8c
+#define PARF_INT_ALL_3_CLEAR			0x2d90
 
 /*
  * Outbound blocker range registers. The blocked range has a write pair
@@ -294,6 +296,8 @@ struct qcom_pcie_ops {
   * @override_no_snoop: Override NO_SNOOP attribute in TLP to enable cache
   * snooping
   * @firmware_managed: Set if the Root Complex is firmware managed
+  * @mask_int_all_3: Mask PARF_INT_ALL_3 events, which are unmasked by default
+  * and are not handled by the driver
   */
 struct qcom_pcie_cfg {
 	const struct qcom_pcie_ops *ops;
@@ -301,6 +305,7 @@ struct qcom_pcie_cfg {
 	bool firmware_managed;
 	bool no_l0s;
 	bool disable_cgc;
+	bool mask_int_all_3;
 };
 
 struct qcom_pcie_perst {
@@ -1522,6 +1527,11 @@ static int qcom_pcie_host_init(struct dw_pcie_rp *pp)
 			goto err_pwrctrl_power_off;
 	}
 
+	if (pcie->cfg->mask_int_all_3) {
+		writel_relaxed(0, pcie->parf + PARF_INT_ALL_3_MASK);
+		writel_relaxed(~0U, pcie->parf + PARF_INT_ALL_3_CLEAR);
+	}
+
 	qcom_pcie_clear_aspm_l0s(pcie->pci);
 	dw_pcie_remove_capability(pcie->pci, PCI_CAP_ID_MSIX);
 	dw_pcie_remove_ext_capability(pcie->pci, PCI_EXT_CAP_ID_DPC);
@@ -1741,6 +1751,7 @@ static const struct qcom_pcie_cfg cfg_nord = {
 	.override_no_snoop = true,
 	.no_l0s = true,
 	.disable_cgc = true,
+	.mask_int_all_3 = true,
 };
 
 static const struct qcom_pcie_cfg cfg_sc8280xp = {
-- 
2.43.0

