Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847195;
	b=oc1VDKxOMmPy8p2V42VXcxY/aIsSE68w4aIAXjtKbpiMPDF4h3ktEr4vtC/zaeIPeYRL
	 WCQxxraFW9TigYL130flKmKI3Zc0piafvkKXmp4z29Ws55SUqnDW7JW2Bmntabq1auTkH
	 ZKjfFAzJLIyGepSkY0nd3mL5LuoXtA0GdMQQPTgSVeqhGXPfPy604tTAJkB1mH2ftezHK
	 561ev9drgTzej+zThV9IW3WDJdCNKMP9a51HhdtNdhffx1yLTjI4xtANwrSaZItZIV1+4
	 7yoen6c1B1s7PpGL/mVbDBV7FYSFqtQtKUV346D814eNfvSEjNQZO3XwBc0vfiIy2ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847195;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MkLV4oCiA3QuX2kMexd4ccWilW067PaC/1hWl7SKCiE=;
	b=1oYhq2HR+xwEZVYQBXgRbsmd5srrlH8M0icsSisZb5l6TjodMznlbpwLE24VW1c+cAuJ
	 WCdvscn4S0dx/a3yHHCrHXe+4eyQBPklQfxesvBekv00lPj9G339UHq/gZ7rWQheh/0iq
	 xmUW4tZAh4N8AZn6n9P9LVGK9P+JTkfJlpAyou+kg+l0Vf7dCyLL/VqprNQVXfsod8jps
	 2n+0I4pTgBWQcziQynm1HKCmCcgjHGOgL2GqXpktqGuzB9p1d5dAdPphsYlxTU9SqrAvC
	 QH+gHi0SNnv0D6t6QwR8LNMrayafibu3PqAxNtF+KB+R6pH17uF2CPwMy+aEJ7smmjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hl20sBMQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3Z3lixV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A21606A332
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 09:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89A21606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hl20sBMQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3Z3lixV
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nXsU4059486
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 09:59:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MkLV4oCiA3QuX2kMexd4cc
	WilW067PaC/1hWl7SKCiE=; b=Hl20sBMQ5AJGUoQjEMqQUqbZUlFXNLr8jRhjHF
	69qpf3apmCu6p8t78YtN2Kce/QhV61Ya6Ej4OLCUqv0XMA+ZxKiDKKQOqsRAgvhS
	3zOmXCMbSLNxIIr6TyU0TmxNwPMQRMAG7no9Q5m29ilF3esgbGFzliNK98XL/CFU
	Ef3sY6tT9QSnWct0ZYyq2l8JHOqbdibhJ5sZ3nS4CY7hRbQnnD60ggAHOk9G+esr
	NK84AzUwwWID11anbgA1w2iCYWFDOpMxvju/L6kVewEaM3YXQ4WJh7mSYhUzv301
	lCMCqSIB/yzYMxIilNfmTH8JW1mqaVlUybCHIS/c1deqcayQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2agq8n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 09:59:53 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so3367581a91.0
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 01:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797847192; x=1798451992; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MkLV4oCiA3QuX2kMexd4ccWilW067PaC/1hWl7SKCiE=;
        b=S3Z3lixVkRp5rlYP1iOOWVoPHniGKqMphJ5SYCZ+Vo2SbOoJKaoNLI+ijbmv3UMKTq
         ONGjLAKdN/UsDrXG9KUAmXq8qHAvfVbSuTwUKjAkumk1tpGW/o1K/YbHtGDcYHWtC0ej
         bLrSBmKbOzMyR4XUAymxrip7Vn5FSeBDjHUQEnxYqAmDdOHRN3A7QW3WDdCIB3Z/8aQ5
         qIDrYa2WyDADK28z2nc2WdZEqwl4z7nneyFl8FjGab7T3N2xg9JsjKI9zCQbyNCmbtY4
         5c/6pNlZ4OA2qzdn06nVZG9yxpY7CQdLr8bF9KAhILWX2iF4KYhakoty4IdztEo6X1Ta
         LYbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847192; x=1798451992;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MkLV4oCiA3QuX2kMexd4ccWilW067PaC/1hWl7SKCiE=;
        b=AVyDVpIxCHiEbi0fhcFKdI6TN0HxBM+01wGLcWi/Ktv1TXWVY9nTMS5qopK5wwyH3C
         VIldPcMblhaFcdgI3QKy0yWOI6/Ou6QbGxniOGde9Tno3a0tO/qLi2uWDt0fIq8U4sLC
         EvknUnjI8ylzeHkPjtIdhfx3aX/xGCEbthzpupIjAFKXRRAP0pWUxrcG3CUpunO43EvZ
         X2Xm+9s3Pse+XPahHxHGxXkRzxrOMkFg0rbUDSE36Z5hQMsXNR40b72eA4/AtivFuqOH
         j+vJJar6P2ABuebjxg26sz4X4YdCabhRxFkfOQPAPZkTlK8kPRL9/WyXdlLxI+iqySYW
         qCIQ==
X-Forwarded-Encrypted: i=1; AL+hErHuZmSPrHIn7n7YXpjoGVi6myHzB0iNgfAopiCWzvTlBmw34WBv2/n4sxDyo+jKAyQtUe+X7AK6bC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhYxDV/t/jNtbAozuLIVTcna73D4FjX1rhERKXGj/z9ylhjFOv
	H0dkskSKpKKt97Wwo3y7r1XYL0MKNseZ1O4pi7Qu+WIunCbCGJ5Ep+CX0pFjVvPmz1fwnBBqxn4
	cmKNdBwrqiYdNbT5jYX7HN7IrPSUGcyMMmQn0hDwAREYRuerWXzaQu2tsWCZlXzc=
X-Gm-Gg: AZFdTZfnrLy/msAMBBff4Vn71sBo5cbrNTnJs2Evk8O4P44N63zqBqfgul8UwTBKC2L
	X/AtasFyuSc0YlVFDYPLW+NVZF/Im47nZAAkGbYEs2ludN+09JvHqMeVJkQxFAxFNqf6yxt7ikM
	fclNvZZopRRSvRZ2o41p03zSpIBLceh9FQXWisvrHwHM57n9SjqZB/3/d0kR6NZiYxgZQ1U2QJB
	+S2b/SjsBMft13FCrlKxLKCuOl0k3NtCEAmquSAouQbzaWnHyHnI4dhYPhSEqKBUoanAspvSg8T
	6vhbo8G/9QOetbMvDHTIVPvct5JCnH6IcufuUPvM8Sz4lscEyV7hXmCWP6pHUq5IAly89KhbUKU
	58VFJvb77BpcG86FZe63QirTVS5rYn6kwahcW67WCJigTBV9/eEK58WjtacgDCs6dv0xbMJbm0K
	nj4tdZjbrdBet2EnwzAqlQc6s4q332t8Ueb7eAUwHwlEre+Gkdsv6KqWJ5dw0zojuon6cw2ZSQ
X-Received: by 2002:a17:90a:dfc8:b0:3b9:c50c:d7bf with SMTP id 98e67ed59e1d1-3b9c50cd8c9mr3737353a91.14.1797847191892;
        Mon, 21 Dec 2026 01:59:51 -0800 (PST)
X-Received: by 2002:a17:90a:dfc8:b0:3b9:c50c:d7bf with SMTP id 98e67ed59e1d1-3b9c50cd8c9mr3737328a91.14.1797847191340;
        Mon, 21 Dec 2026 01:59:51 -0800 (PST)
Received: from hu-lmr-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm6300625a91.13.2026.12.21.01.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:59:51 -0800 (PST)
From: Lokanadha M R <lokanadha.r@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:29:40 +0530
Subject: [PATCH v2] PCI/portdrv: Don't clear bus mastering on ports without
 services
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
Message-Id: <20261221-portdrv-keep-bus-master-v2-1-455105fdf40b@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAIv4KGsC/4WNQQ6CMBREr0K69pO2EAiuvIdhAe1HqkJrf2k0h
 Ltb8ABuJnnJzLyVEXqDxM7ZyjxGQ8bOCeQpY2rs5huC0YmZ5LISUtTgrA/aR3ggOugXgqmjgB7
 6QnM+1LIshpKltfM4mPfxfG1/TEt/RxX2u70xGgrWfw51FHvvvyUKEIC8qSuUSheNuFii/LV0T
 2WnKU/B2m3bvilOkCHXAAAA
X-Change-ID: 20261217-portdrv-keep-bus-master-b3d00f7243f4
To: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>,
        Brian Norris <briannorris@chromium.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org,
        venkata.kakani@oss.qualcomm.com, ganapatrao.kulkarni@oss.qualcomm.com,
        trilok.soni@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com,
        ashok.raj@oss.qualcomm.com, rathodpriyank@google.com,
        Lokanadha M R <lokanadha.r@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797847187; l=3685;
 i=lokanadha.r@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=Vw6JTeuJ49LF0Rg1YDLzvLUzSoCUrNHZIi3SedfUgo8=;
 b=qLwaO+e88/Ub1VgaABE3d2Wejb4W3of3dlm6ML7ldULz2717dxofuGzU/UWygDQGnXPN3zvBX
 iFrVaqhpcuJAJx9qUWAyKA4HLm+XTKiuT1p6KPIDymyDMvvN+6ktlVS
X-Developer-Key: i=lokanadha.r@oss.qualcomm.com; a=ed25519;
 pk=hejqui6C44ATGn7yYfvsuGroznJDvX60SUDAMGS7OxQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXz+IMrTBqJLkU
 kZbdNKfz8+jnpPltJVgw/Q9gxWeRnNsIEf0tBizS0CaXHJ2MPzVVUq6UIAYaLbH1f3ORyZNeQgR
 kB9EkmMUh6fS6H/o9iTU5wXK3U3Arj8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXwiHBzo18Z5IL
 nagGC0nDIln2faBwJpnCZpkacdOvtpkQXhqxDIuj1oadaavZYiwZiaVk4at7XOu6XctHIOyYo0o
 MkUAse6M/j7v3OZvnDTvalueA56z7HlW+eKNIqaasVNT4+7eA/ABTk64ykzIekOOmifpIyyptzm
 rfjU6QLsjaPfVqlBiVZYkwsmUQ/vR8FI96bWtBbyNmL6tWQMlkcedJAPWFoe59Z6ARO7dBI4XTo
 8dVvvdmltKzGicBy1fiZLKRIj1Y3F1TT0+QUz9rRzeatzNMtv3zUOVKAQq3u7lQZ8oqPoL8APLd
 +8MP+olhhcOToIpGZTyACLpDyiySWvgMoCXsJji46g7oLbGSrXAwC4d9ITtMf1wl67LStX3+Wra
 qmO9YUeU7dEdtP1iOp/B3rs7NuRsiIPrcoemiv7yIg7r8Eie58/0R+AzwBlLFx2pSgWSvhSLMXa
 oY2M+C1f50543JCCiPw==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b28f899 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Jk6KoNHTi5L-OMTqfDcA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: opRMp5Md88HYbp-oeKsZ-T78T5KQJDw7
X-Proofpoint-ORIG-GUID: opRMp5Md88HYbp-oeKsZ-T78T5KQJDw7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

Since commit 834171efeeff ("PCI/portdrv: Allow probing even without
child services"), pcie_port_device_register() calls pci_clear_master()
when a port ends up with no services.  Before that commit, the same path
called pci_disable_device() and failed the probe.  pci_disable_device()
clears Bus Master only when the enable count drops to zero.

On a Root Port or Switch Downstream Port, Bus Master Enable controls
forwarding of Memory Requests from the secondary side upstream.  When it
is clear, the port handles them as Unsupported Requests.  Clearing it
breaks DMA for every device below the port, not only MSI from the port
itself.

Bus mastering may already be enabled when portdrv probes the port.
pci_enable_device() on a downstream device calls pci_enable_bridge() for
the bridges above it, which enables each bridge and sets Bus Master.
Usually portdrv binds first, and the later pci_enable_bridge() sets Bus
Master again.  But if the port's probe is deferred, e.g. because the
port is behind an IOMMU whose driver has not registered yet, the probe
is retried after drivers for devices below the port have bound.
portdrv then clears Bus Master under a running device, and nothing sets
it again.

Seen on an arm64 ACPI system with Root Ports behind an SMMUv3 and no
port service interrupts.  The AHCI controller below a port can no longer
fetch its commands, and IDENTIFY times out:

  ata2.00: qc timeout after 5000 msecs (cmd 0xec)
  ata2.00: failed to IDENTIFY (I/O error, err_mask=0x4)

Set Bus Master only after pcie_init_service_irqs() has succeeded, just
before the service drivers bind and request their IRQs, and never clear
it in this path.  A port that ends up with no services keeps whatever
Bus Master state it had, whether a downstream driver, firmware or a
previous kernel set it.

Fixes: 834171efeeff ("PCI/portdrv: Allow probing even without child services")
Signed-off-by: Lokanadha M R <lokanadha.r@oss.qualcomm.com>
---
Changes in v2:
- Don't snapshot dev->is_busmaster; instead call pci_set_master() only
  after pcie_init_service_irqs() succeeds and drop pci_clear_master()
  from this path.
- Link to v1: https://lore.kernel.org/all/20261217-portdrv-keep-bus-master-v1-1-e0976e2cd391@oss.qualcomm.com/
---
 drivers/pci/pcie/portdrv.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
index f1beb440a3dc..0bf80f26c145 100644
--- a/drivers/pci/pcie/portdrv.c
+++ b/drivers/pci/pcie/portdrv.c
@@ -338,7 +338,6 @@ static int pcie_port_device_register(struct pci_dev *dev)
 	if (!capabilities)
 		return 0;
 
-	pci_set_master(dev);
 	/*
 	 * Initialize service irqs. Don't use service devices that
 	 * require interrupts if there is no way to generate them.
@@ -353,6 +352,8 @@ static int pcie_port_device_register(struct pci_dev *dev)
 			goto out;
 	}
 
+	pci_set_master(dev);
+
 	/* Allocate child services if any */
 	for (i = 0; i < PCIE_PORT_DEVICE_MAXSERVICES; i++) {
 		int service = 1 << i;
@@ -363,14 +364,9 @@ static int pcie_port_device_register(struct pci_dev *dev)
 	}
 
 out:
-	/*
-	 * With no child services, we shouldn't need bus mastering or any IRQ
-	 * vectors we allocated.
-	 */
-	if (!capabilities) {
+	/* With no child services, we shouldn't need IRQ vectors we allocated */
+	if (!capabilities)
 		pci_free_irq_vectors(dev);
-		pci_clear_master(dev);
-	}
 
 	return 0;
 }

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-portdrv-keep-bus-master-b3d00f7243f4

Best regards,
--  
Lokanadha M R <lokanadha.r@oss.qualcomm.com>

