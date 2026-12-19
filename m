Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646590;
	b=Y43NL347YrXE1fkKq1Ju27iH4LvBIeQq6fcQFgu3hJxB2lWe2NOfntaFX5CHsKobut12
	 EKLpwiW9kIRgugq4KHbVzYpNzfBH2xkjKy5SvzQ+joVjHOsoeVdqqA6F/VSZLZsE5PKuP
	 x6fLuvF5oil6Re2d4W9/9BqUFV+UAoZFCfal7JQBSd9iodmNbWDBlWjmNQNLjI24HO4Q9
	 xyp2lv7RjcG60oYt2RDro5E4JhKAv4gUAiPh6qQ/UdL2pCWaZZkeWHHmgmozip6ByMn+9
	 OeEgvxv7q1SejY3jotq4FUJrK6xqC4xgJy9cMFkfIYDWHMG8UXFssATc62304YX2fKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646590;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=;
	b=0w4UHX+wP5qoaUUAhPKg6pLm9ihrEfw3xWfYXpo1K/JIhUtmwxv6tPIKD3UW1XSuM4wX
	 20p510B8P0X+SUr4kaaPkIwlITttujznNlEHlEJcAlauNHtpwHy5WsA1kYUjBDAP0Nj2k
	 R09oRDaLUf660C5iNgZHqmQZuLxWTZuDYDBtAFcvClXIuNg1fA5kiXbCGxc0k1ovvXDX8
	 NfHylY/2t2i+yUYLADPgoO06Ur++d8SwmDgNUoAGkyTK0AnKeEnmn6IE+DOArZE47lxF1
	 W0gvDFFjPrR4uYd6l4sQQZomgq4un8uZMmTuPEJiJcpoMaPgj9AwpuPqbeUuFeE8JOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiJmfIQc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jALOkfdl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 491A4606A332
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 02:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 491A4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiJmfIQc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jALOkfdl
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2BiHV217260
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 02:16:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=; b=oiJmfIQcirN/7/Qv
	PRcf38wQp0EfTEZA2r+Z5AT27aU9Ez46rauBTGJI9eMZ2MkRkfoFRqrtqvIaECD2
	+r5GcFbs1LgKBhaU+Pw1/FPSK4RNwRxwmpKoAuISdwbvkguTm5ANQx0bvfPliPVo
	L7jGdxYq3Qk0lCemOSdUKFEwcZQQB1AWbbQNqrEGx157j2uVK6tHf+YHwzG1hxlE
	hc4wX59v/IyznoeBcvTnntiAxZVUXUkmYxN7FBm+RsIZB5BO9IEyKqGeA5K5XWt3
	nKm1WVanby3PhEcqDMOskPZIFRyHr1kwOBXWnWOUK4TP87p+xaebwsi03LnU7mNK
	+Rkxag==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6g08d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 02:16:27 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f03a137f6aso24841235ad.3
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 18:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646587; x=1798251387; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=;
        b=jALOkfdlPPhQ0e+MUy30yT4GB/9JNYsfBzAp4MUWQr966fSls9Y4jQl1kLYzeWz7SI
         Uy2ygerSqbqDgAtzw4btzqVwW27DpxIsPG4tgxeTJCFFQIm77H6PAuBYT8OHjm/ly+Dq
         s+Cy9gHwP1yGFEHavjxMSBT+hck+eA2KLLbNQ1EjBLV+bvzw2im34GbviTKt4WT+WAZk
         orStl7XKjFFlhuhPA01GrZNS57JfsLviuptZZQoPX901fkc8/StzcoL297QwiZPqKjUI
         C2LpHxmFwj4j9sKne5DlIer9UR+R5E25ukg8rdqQo/FmMOtn+m7+gBH3sBTt/zljQpX7
         J5Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646587; x=1798251387;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=;
        b=Geo/Q8sIiD15hlEGOOSiN20aSIlpMkO4/519hsxDpUZhhhKk0PDoS9dyqePOv09/bK
         H9si/o4QszQfitSVzWHwk0YlEHOD26JxMK40l/6T+yY/9KKCa9jUvLKmz9FxqTjkAGSC
         wG07GqXnOaauTIKvi1SOtPKFjYBcPC/vXpPGvhJT1GPIe+pKHVOfyGeuXPH5dyKI0Nwx
         fu7qz06Xoo6ShGllZGRxQ+SIjtrVJn+cjDLN5UfjPcrxs5yTTyDhJHAu77nCdN/I+Vsh
         InPHU5belrkHc17cZaQxDvrtME0R/x7DL/ehljhwDOJb26hxOZZnPVuNvLeRajf5DAOS
         H6MA==
X-Gm-Message-State: AB4q+uGPZw+BAIkAh1FAMuaZ6gD2tbJcK5VQOW/xRX+4R7vVPTKwFeP1
	oV4vq2+EzjoECDKpnqQTjyan7sYHz5AuhOyu0hXGioXTAuvPfd0B3MY8ZejRfFVr4Zx5MegLCIP
	7/6SS3FILdv1aLZCf4v48V+VnZPVukivIRDNKLp+sNce3rgD6QCtlVpj15mx7WoA=
X-Gm-Gg: AZFdTZcWNrgZa9niU38DTuBwsS00391jT0gbWUj0rQYlpSSnIPBfRcm8Lw+iYcSWcZc
	N/c1G7ZBnG5e7Vc4K2EmwWV7mvgC+xibRpnlLj2FxWUw9u2piyRWNuCj2m7XM50HNvuUUCgvSWC
	26mBN7Jl6fjF5MuSgQtAguWFbjLMcFxnhRFSCxWwtEEvLyOBpttY6RbmVLlwb1qBnojbkBMLgBw
	ARekWmdGqFEaYHxX6+oghgQA5JeqmjpBitZIhmxPCVTrsSnnoN9ITpyMDv+/pPkqdB91Zgy2aUm
	ZAspn5sLL1YLQbp6bi+kmOnFSyZ6F6o52LoEYGJWV8Jm6EtZ0+04WCb0vW3sjpf2jlzXgp+IvGY
	3Cu2NjlWvNZruSqLC41CGVpdblTrv4hne4X1TE2FGTC/JqRM3zqpv8YHJBfY4au18MfUsRmJBYY
	6rdSoxqq0c/I6q2zgmk94=
X-Received: by 2002:a17:903:1a08:b0:2f5:47c4:7f84 with SMTP id d9443c01a7336-2f58ccbd1cdmr2746745ad.34.1797646586713;
        Fri, 18 Dec 2026 18:16:26 -0800 (PST)
X-Received: by 2002:a17:903:1a08:b0:2f5:47c4:7f84 with SMTP id d9443c01a7336-2f58ccbd1cdmr2746445ad.34.1797646586177;
        Fri, 18 Dec 2026 18:16:26 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:25 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:45:57 +0530
Subject: [PATCH v7 1/8] PCI/bwctrl: Set host bridge OPP around link
 retraining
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
Message-Id: <20261219-bwscale-v7-1-060f9fa00d66@oss.qualcomm.com>
References: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
In-Reply-To: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Val Packett <val@packett.cool>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=4115;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=n/co0BdSPMyk04HJHcrcEygQbaWj9Bss+uLstRUZ7h0=;
 b=Y4GueaumNvDmKZeEZWUM9d91HHnzH8mvuLUuLxsAJsCta7rDWtpKgm89wVCbVjnEFMxsD0oNP
 GSufIAleOfWCLZpEDe9D8NSll9HHDWIKDZ0majrb6Bblh9MP48sX9k0
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX5JsSv+CztX1b
 3PtS6ykXFZVQVBrpk/rQ1wchN/6/jDOF7McljYDjVwtK6uWZYDdRUFDYkUPtadKLmHskps1aiwd
 v+oT07JJXzwkVrCTo9aWJNQGnt5HwTZbKjnZ6xRak/KNtxRVvDVA0wGlq5PZOUhU3HKc5HbnB42
 yt1T14WN8ZmVwm7cVljM5XyncAXP//cPFcCdLEHJMtjKByCm3/L/Tb6vdlXNDbGo1fYyN9weF+n
 Dwacseb5EVqgnh8SHQfOUUB6ao/Biqzu/oJoBz9o/zXz03P0pIT3H1VUKh5RPjjiDt89E+kfnt4
 +ML7wpqK6cjlqUknrdh06Xqm7tAuA0RJeM9mPUwQOo8arig+icSfVH9B8C8I2fZQFQz2Qqi+L+4
 kRL78PJQJkOk2lggR44I20Yo/Ul0RR7EhGoTTDS++uE+84mNhy0mDF0Tb0DLsm7Pq3qAD4dbuX8
 qifgrnT/GUrMfWUzkQA==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b25e8fb cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=hUa5GYndBBsDDOPyP6wA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: iNdJZ7d81KNQ8n1Xc7OUegI-6i9nh9I6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX9tczjq2OxLtu
 6rE3lZzfBs3ZNyZvbx6pqaPlitV9F8Kh+NLSfACvnb5Kzkr4lTi/Y4ntIhbs/Bc3O7nC4z3aBvm
 Fmy0qMw+O6yi7HJPTx1lVSrNoI+VOX4=
X-Proofpoint-ORIG-GUID: iNdJZ7d81KNQ8n1Xc7OUegI-6i9nh9I6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008

PCIe host bridge devices may need their operating point raised before
retraining to a higher link speed so that hardware resources (e.g., RPMh
votes on Qualcomm platforms) are available at the requested data rate.
After retraining, the operating point must be updated to reflect the
actual negotiated speed.

Add pcie_set_opp() to look up an OPP on the host bridge parent device
using a key of (total link rate in kHz, LNKCTL2 Target Link Speed
level). The total link rate is the per-lane rate multiplied by the
link width, so that OPP tables can carry separate entries per generation
and width, e.g. Gen 3 x1 and Gen 3 x2.

In pcie_set_target_speed(), call pcie_set_opp() before retraining only
when upscaling (speed_req > cur_bus_speed), since only raising the
operating point requires pre-staging hardware.  After retraining, call
pcie_set_opp() unconditionally with the actual cur_bus_speed to settle
the votes.  Both calls are skipped for downstream ports of PCIe switches,
as those are outside the host controller's scope.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Tested-by: Val Packett <val@packett.cool> # x1e80100-dell-latitude-7455
---
 drivers/pci/pcie/bwctrl.c | 45 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/pci/pcie/bwctrl.c b/drivers/pci/pcie/bwctrl.c
index 3b1122461ffd..1c52559244dd 100644
--- a/drivers/pci/pcie/bwctrl.c
+++ b/drivers/pci/pcie/bwctrl.c
@@ -28,9 +28,11 @@
 #include <linux/mutex.h>
 #include <linux/pci.h>
 #include <linux/pci-bwctrl.h>
+#include <linux/pm_opp.h>
 #include <linux/rwsem.h>
 #include <linux/slab.h>
 #include <linux/types.h>
+#include <linux/units.h>
 
 #include "../pci.h"
 #include "portdrv.h"
@@ -98,6 +100,37 @@ static int pcie_bwctrl_change_speed(struct pci_dev *port, u16 target_speed, bool
 	return pcie_retrain_link(port, use_lt);
 }
 
+static int pcie_set_opp(struct pci_dev *pdev, struct pci_host_bridge *host,
+			enum pci_bus_speed speed)
+{
+	struct device *dev = host->dev.parent;
+	struct dev_pm_opp_key key = {};
+	int ret, freq_mbps, width;
+	unsigned long freq_kbps;
+	struct dev_pm_opp *opp;
+	u16 lnksta;
+
+	pcie_capability_read_word(pdev, PCI_EXP_LNKSTA, &lnksta);
+	width = FIELD_GET(PCI_EXP_LNKSTA_NLW, lnksta);
+
+	freq_mbps = pcie_dev_speed_mbps(speed);
+	if (freq_mbps < 0)
+		return -EINVAL;
+
+	freq_kbps = freq_mbps * KILO * width;
+	key.freq = freq_kbps;
+	key.level = pci_bus_speed2lnkctl2(speed);
+	opp = dev_pm_opp_find_key_exact(dev, &key, true);
+	if (!IS_ERR(opp)) {
+		ret = dev_pm_opp_set_opp(dev, opp);
+		if (ret)
+			dev_err(dev, "Failed to set OPP for freq (%lu): %d\n",
+				freq_kbps, ret);
+		dev_pm_opp_put(opp);
+	}
+	return 0;
+}
+
 /**
  * pcie_set_target_speed - Set downstream Link Speed for PCIe Port
  * @port:	PCIe Port
@@ -118,6 +151,8 @@ static int pcie_bwctrl_change_speed(struct pci_dev *port, u16 target_speed, bool
 int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 			  bool use_lt)
 {
+	struct pci_host_bridge *host = pci_find_host_bridge(port->bus);
+	bool is_rootbus = pci_is_root_bus(port->bus);
 	struct pci_bus *bus = port->subordinate;
 	u16 target_speed;
 	int ret;
@@ -130,6 +165,13 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 
 	target_speed = pcie_bwctrl_select_speed(port, speed_req);
 
+	/*
+	 * Host Bridge resources may need to be scaled for targeted speed
+	 * otherwise link might not come up at requested speed.
+	 */
+	if (bus && is_rootbus && host && speed_req > bus->cur_bus_speed)
+		pcie_set_opp(port, host, speed_req);
+
 	scoped_guard(rwsem_read, &pcie_bwctrl_setspeed_rwsem) {
 		struct pcie_bwctrl_data *data = port->link_bwctrl;
 
@@ -154,6 +196,9 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 	    !list_empty(&bus->devices))
 		ret = -EAGAIN;
 
+	if (bus && is_rootbus && host)
+		pcie_set_opp(port, host, bus->cur_bus_speed);
+
 	return ret;
 }
 

-- 
2.34.1

