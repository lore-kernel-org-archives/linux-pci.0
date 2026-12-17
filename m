Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492905;
	b=y2qP6QICmKAwN6BoRpNdmaQ3ukHnZ7PdPOM9Ov2Yczu+SNqujR5pgUvCFxboNYjVTWAj
	 f4NigJxBZ8/ib6VDwdxJBxeS6cpLVPG7kS9yr0RNqq9GHtLhpSNj6OdevQ+IcVybPwAjT
	 hIjkvz2Sd/Lq2O6V+SA/czoO+dv4Lyc+SfEgTs8QS9yEHQvy7m6kDlchAIdWkLR+4SOmv
	 HoxMyPF5+6PyFdgteMiR5bOu/fBM3BpwqiNcV137gsAsbgp7qBHCPY0/cWb12qlpekTJa
	 u1K8DMby/qY3pZH5TNXEtGXtOuRPFIW6JEsEjuteQvO0BUizpnFqQfYKvnpfIWIM6PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vGKHWfaj4x/BtPfE/Qc5O26FC+UcvoqoL40r2H9NRvU=;
	b=fhKCdiuyVTm2hzyh7I+eqHMKfAj29SVvSM6IOqwz0UnfC+eJesyHUQfv1bZfUk7uY2F5
	 QG0eS9Br+Bak9GUhVdVqW8bWZ8/oqH0Fylt97U+C1iVGsJN69kS6Ck/hNqT2JTvg0pqO8
	 bwt0eKgJnm+pHSbYLYD/fQ+qOT3jMCB6dDRQKjRHV06kXUAYsXIbkZPJtJfZRKLt47Gi3
	 ZGyigg5wxyZHQulTYFbfRuA93/qvjKRplss8Mfm3cZ/cWcX3hCAo52QpzGhTv9FO0iD/L
	 ajuXfKoXaOaq82lKVtkbaTZKK2mdU84sQzqQo3I62MHTojbHQbwllSzi/tPfXBWFp2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GjqraHZn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eoWGm5ym;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEBC606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 07:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DEBC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GjqraHZn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eoWGm5ym
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bOA04158384
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 07:35:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=vGKHWfaj4x/BtPfE/Qc5O2
	6FC+UcvoqoL40r2H9NRvU=; b=GjqraHZnicbboHtw5d714Ail7AaC0dR8os4bDK
	+tXhPNyKjXe/esrh0viU4XyvuJimary0vXfzI6/nMn3/bAKB2pJwtzUk+rHd3+j5
	PHuRqOwg/1iVOSTyEYi0EQ2VsjXMohaRWlQ2mTRvXop/0DtA3/fOMqqDWs191cxR
	01nXdatUyg83x7Um1dWDJ/XbGRaOndQedDaYp7BBkAkLpvDOTFM9hi0XybOY9k+L
	NXm2Xo8LCk8LTSYV0yoVq1REbsCq7QMube2siv1WH0YShgN8jdGoRGvvrH3T7dGu
	6m9xx6XTT2G5BKFzS8x12QLZiwck+Ixe3lskgSPVwDKf8b+w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn2gnx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 07:35:04 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f3fd180b58so8169975ad.0
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 23:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797492903; x=1798097703; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vGKHWfaj4x/BtPfE/Qc5O26FC+UcvoqoL40r2H9NRvU=;
        b=eoWGm5ymizFBL86niQ8f2dSuugk5MCrwmX8SwKlSBSpQKeYte3NvmWeHqahZEW1YZP
         yRfP1ugZcy/Nw5g0qgIOFMWdX51ZlOqUGdiTXrio+U5lY0X4ATCppnxsIwDPwdaFMx/s
         EYN2mtNCmsGXVDp1Cr4SuKS7g0ZqWmY411jbJvvqaxoyIOVEdf9thdkJmvlKSz3ZCJiF
         3zHZKCA+dO+NuSQpj6CItIyq5XU8zfYNVyDJEW1LSZxaoDCekHD1J3/w7GHwamnveqUr
         al7toPFMpJq+/am86lgnvXB3NuwxDeNDOUh+JFRPx64wDTnmBSsM9JUCWMCfo0HsbUZ8
         bJGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492903; x=1798097703;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vGKHWfaj4x/BtPfE/Qc5O26FC+UcvoqoL40r2H9NRvU=;
        b=qjZ9zGh2piQYa/y3KaeVZmUvmsV0waYpB9/ILg4S6Z/1YX06eHPe8v+IQrIr6iU+1K
         df834ttGcBnXf652o1o0wJGFuR0GlVNIGnea6ajdPxV/yHTzrubz9KDiqfGgcM0OVgCB
         ovN173UohIcvAFmrODlkpKgK/Sz4obba8NfQ2SsKfMlrdLe/FdsiqmY6NftguFyquf1J
         HodfEDT1/Z3AhNHAIfnHHrEACCOq1t4AMA58V2GhOgQbAuXiU/gEww3SAUo580m6Gryz
         ZGWEdLziCc/9zKZWhKDs4p2JZfuC8Y9nRAwkqAxRmwxwsXN7g1oPmf311j7xsP48SJwB
         PsXg==
X-Forwarded-Encrypted: i=1; AL+hErHHyxGe+BxLfjkDL64EBS4+Oubu9Xx7//5LQJLV7JSc0wgtoxJvNRDtrFEJcxLG/aRSTj45hGhOcSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVSE42fb0PKNsqQbj44CZ28+/qr77hzSxXF8qHGBD0lH9uvnGr
	wfqALe30f0w6H4WStApzvPoIBK6piw5C+BFO/fIf43j7YEYqnubWfrNPh51nUQdd1OQXlOcmBoy
	GxSfijDu9L6/UiGY4FErInqfjqA9h1odO/hJgAdFalWNCoN9NfSq9rRfMp66XPq0=
X-Gm-Gg: AZFdTZcBmQJe/EuhJNAQtfhFV5xQeC7keNOPG0dAAsWw2qhco04sgWf5si1p/vTKfdd
	0AwtTU1CBZpFVaF39qvq5egbDO3vk+yrYx4nChbxcSzxbOjRGC48Bj365coNIN4isK3zq6Xgi97
	09rQSUsol4Gm0S1z0G4AENDchf9L7CvFLgHadBjgrgDMruawbTJDokCRPh/YdoRq8p2EFqt5DvB
	Yq3KZVfbgoyruJsNwsGI9Vh2quIezrbCv3M48x+edcqZz20kdtztj0jIsNrnewAcmqiI/xulyLy
	ZjXLkW5FPMKAHo3JY+oBtD9CfXVMDOG8RLZsGziTBkQJPP4daLVTBb5AVMGYtx7JYq5LE85jBuE
	7MYxAVZJLwHYzm37Hv9Zln4mOVzbfd88nwxCPryWksQBqCdx8dtdUS/VzD6Lwek0YQtK5wE1kfw
	eJxxJGSBAzGQ/ozYrqlFBxUfNftpyg3PXy6q43UvQlIa6jetw8NViV4kPmOp57tL3siCXg7N8=
X-Received: by 2002:a17:903:3c2c:b0:2e8:4066:d247 with SMTP id d9443c01a7336-2f548ed581bmr10390925ad.33.1797492903358;
        Wed, 16 Dec 2026 23:35:03 -0800 (PST)
X-Received: by 2002:a17:903:3c2c:b0:2e8:4066:d247 with SMTP id d9443c01a7336-2f548ed581bmr10390735ad.33.1797492902822;
        Wed, 16 Dec 2026 23:35:02 -0800 (PST)
Received: from hu-lmr-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e488csm66671065ad.4.2026.12.16.23.34.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:35:01 -0800 (PST)
From: Lokanadha M R <lokanadha.r@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:04:56 +0530
Subject: [PATCH] PCI/portdrv: Don't clear bus mastering enabled before
 probe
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
Message-Id: <20261217-portdrv-keep-bus-master-v1-1-e0976e2cd391@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAJ+QI2sC/yXMQQqDMBBA0avIrB1IolToVYoLYybttFTDTBRBv
 LupXb7F/zsoCZPCvdpBaGXleSqwdQXja5iehByKwRl3s852mGbJQVb8ECX0i+J30EyCvgnGxM6
 1TWyh1Eko8nadH/3fuvg3jfm3g+M4ASKXQjp7AAAA
X-Change-ID: 20261217-portdrv-keep-bus-master-b3d00f7243f4
To: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>,
        Brian Norris <briannorris@chromium.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org,
        venkata.kakani@oss.qualcomm.com, ganapatrao.kulkarni@oss.qualcomm.com,
        trilok.soni@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com,
        Lokanadha M R <lokanadha.r@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797492898; l=3308;
 i=lokanadha.r@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=7kUUeCCHHRLsQB3Du2RqF+VwYQHhfTR+dA3SmCWzMCk=;
 b=+fR+sNb1fQUaR8fOmoLRKcALG5+6oU0c8z0V8M1ijSDASXd3v5uQ2rOn5SWt7fRi7lVeuFXam
 LY20uIygaQ0BVaEB6ns17cZlxt/O6HkDcSVqKgnDlormEskpx6caLi1
X-Developer-Key: i=lokanadha.r@oss.qualcomm.com; a=ed25519;
 pk=hejqui6C44ATGn7yYfvsuGroznJDvX60SUDAMGS7OxQ=
X-Proofpoint-ORIG-GUID: nF3hds_PMaKH53E5QWnRnLyzhh3xNzAq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX48iMUUhGM8T1
 n5SNpG8nL758YMWq8fKXUq5m6VadOC8JEAgnTkUm+4dhAM0HVe9fxWoXnTVQ6YJ65R8724RMVSa
 LUspBKUO5ZCuVxsG2KSwCEeGiiILARYsZHBeNkzv733Do2iiqB3ZmwYnza9lsw13p39z69RsmjA
 8TCsYRSq8zAaQMe/79hnsE0YNBWt/O8Nhey+xFKiDpOthDqzSbWZGMx/5RVpkLblIcH+aXLm5Mm
 tyfLTKk6Z/cjar99GcG7hr+0JwxviE6ebAAQ2ABjaE35LY9sAOSfBNCO/yQOErmU/hN6FAAqmJQ
 IWVfzoBWMym/KDd9TB73WowkWtExdx/UJEyE8tx4JcvH+We76obyGWrNInr3OM29gk//iBVWx5Q
 lw8oGj9tMGIBzePxANewCOWb3kWMy+o67+lDuAPYjhGvXLAqce3Yy+MZEvl9RdpBtUgChwytkJQ
 3UtgCCTgtMnwSBegwbg==
X-Proofpoint-GUID: nF3hds_PMaKH53E5QWnRnLyzhh3xNzAq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX+zV+bfGjWSjO
 Iau3YWucf3+fRTwZAl4ksGd+T0DvrjkW/U+875rJDOVnuKLqDM1j9BTf1oWdgdPKyIQRU3mJXNK
 JzrR5W96aWV4W0n8zx+yFh2EkTdtGeo=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b2390a8 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=AlnRO5zFgAj2bw3j6SEA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1011 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170029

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

Remember whether Bus Master was already set before portdrv set it, and
clear it only if portdrv set it.  Behavior is unchanged for a port that
is probed before any downstream driver.

Fixes: 834171efeeff ("PCI/portdrv: Allow probing even without child services")
Signed-off-by: Lokanadha M R <lokanadha.r@oss.qualcomm.com>
---
 drivers/pci/pcie/portdrv.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
index f1beb440a3dc..8c46c26968b2 100644
--- a/drivers/pci/pcie/portdrv.c
+++ b/drivers/pci/pcie/portdrv.c
@@ -327,6 +327,7 @@ static int pcie_port_device_register(struct pci_dev *dev)
 {
 	int irqs[PCIE_PORT_DEVICE_MAXSERVICES];
 	int status, capabilities, i;
+	bool bm_enabled;
 
 	/* Enable PCI Express port device */
 	status = pci_enable_device(dev);
@@ -338,6 +339,13 @@ static int pcie_port_device_register(struct pci_dev *dev)
 	if (!capabilities)
 		return 0;
 
+	/*
+	 * A driver below this port may already have enabled bus mastering on
+	 * it via pci_enable_bridge(), e.g. when this probe was deferred until
+	 * the IOMMU was ready. The port must keep forwarding that device's DMA.
+	 */
+	bm_enabled = dev->is_busmaster;
+
 	pci_set_master(dev);
 	/*
 	 * Initialize service irqs. Don't use service devices that
@@ -369,7 +377,8 @@ static int pcie_port_device_register(struct pci_dev *dev)
 	 */
 	if (!capabilities) {
 		pci_free_irq_vectors(dev);
-		pci_clear_master(dev);
+		if (!bm_enabled)
+			pci_clear_master(dev);
 	}
 
 	return 0;

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-portdrv-keep-bus-master-b3d00f7243f4

Best regards,
--  
Lokanadha M R <lokanadha.r@oss.qualcomm.com>

