Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129703;
	b=25IE/GOErXolrRcduuQqo01W7EagEvjaLXzinCeFVh9UWvDhVShmJ9QBRSZiG8APVMkp
	 EmAcfsDx1wyUAMIdjTXp3t0eP+UuMni4DMwBEVgLX9Mj+EHXctVPHXRNkT7sFDvbWIgWD
	 7GGvSUGG05lbyXM4yPZzQCtK2HysT9hv2X1rJALBEJstifORsdJ8Qu7qz2lFc8sMSP5gA
	 G5bl6WURgKRN0wFkCZwgfQ/vOPuZODYNiX0Iam/a0OMJhy/IlxLhAmZvRQFs1toZ79TWO
	 kWYen5PO6UqX1u05ceRG0J5JQU+tMQ2zQymWiDyeWI6+l+mc95Dm+ipGWrjV19WXHxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129703;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
	b=tjFIEHEKimTNfpYsZQ6JhniJhFvTh6X8qNHz1pfPgbcF8V2hPuhSYdcPtYh5xVLJ9d6n
	 KkDj7LDKf4Wbm/AQYZzmV6q0M5mtT1+lfxIq408bt/KAf3h5JbP22ryqvvc5TMAr0583k
	 KND90UjmMQJgl51rxYWpJTu38kEi/ykfSXRw+Cvgp8pPljsMQLCHT84f2bJC+ouP5n3aH
	 5bqzjKXKL6gz/Alv1cxGC9OOnlPwi9UEGMdHSRy45QpFh9w2Ws/iIXLNNTmqwFIu75dD4
	 DhZyYcsDOluLsB0JJr3gCs8o7PraGs7Gp/yjThc91HGpE9xNMMUuz8l9ZATy3hot8Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iHmuJw+S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1Ghvma1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC07606A329
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 12:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC07606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iHmuJw+S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1Ghvma1
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQPwI2313338
	for <linux-pci@vger.kernel.org>; Tue, 1 Dec 2026 12:55:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=; b=iHmuJw+SZZpEvsgj
	404RLOOLNbLdpcw4Lj8l9XFXB84veCgxd+eNwKkCwDHlqso2nv8WF/666z5N4ro9
	wYMqx7d3IcLNmGd4/Ls4CfZSoPBiYtvqSQcMUAx7dsWjq/fdO43I1ozLnYNuAhiZ
	j0xQOG/aqT9lW+nwV0QU/8mzG3tBs2WnqbywLkNa8s1gzkOBC62T8x+rW3/+7q8Y
	VlMpOgykw/l0mTTBaX4OsmfptuQAemPZzRiqUDidy2shP1vwYX7fGnjul9Qcpv4u
	riqNkwNerBT0iAAHBOSWqScu7W/NDzYvk3DIauL+IaFoTPtuhvFVV/U9Z7uiFD2p
	sjk6ow==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62d7q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 12:55:02 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdea3a64d1bso5998863a12.1
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 04:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129701; x=1796734501; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
        b=j1Ghvma1co6ok9BKJXOknEDx1KtVfiIvSJhM1RhOpkMsFysPYM4aYf0ud2Z1l0OLjX
         7OKbWVlU+SzT+JDQY//aIfrf3iua0HKlB24D6tbdA7ryo3hvO1yLW2EH2N5hPg89lRy8
         EEbVbCnWe3fSrVQdKdPZ+pv2CnEr2KSQ30M1u/8sV6QoV6TvtGrA/EWEQ3rou6qdcQso
         lqzyRAUmpfutScIlGNh6JQP5eDUcQGrHjU2pxHt5U+B3bM+3QUaP2pqH5vmiz7vivffl
         QdUG9zpziakP9AodvlsOJv6+dd5D2OwIhAIFVUIPDb/k4BdfSEiDOHTVmfJT3JNmvLBa
         AiGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129701; x=1796734501;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
        b=HxhZjIIUR2Frq7+pbzEb7zi4yz3INah4AA9qO6VVAb9KRdxO2HcMR1vCBbKC1bt25N
         xMWe2Co2MG9TiAkUB1Ax5C3XKvdQG2WL8SfViSLue7zU4vSaWxJqLyoXJRufbM8qbHbw
         CZDVL7uK2NYAsKWFOL7BlUxlm1tvxPZOVQFlgHa1EkVs5BdW9z8HG+pwJjbb5A5V8ocw
         j9sCg7a3nmR3nHS9PuHPWJEGpK5qC6MakV3B1kVNuJ6kxwTxm4gx6oLXFRmfxw3B6G6d
         /xkcVytcwQZOuVenmRLZcS/d2pdPf0N2mwdZv+27OmzZsAB23UrYpZ1mb+uaE6LUFFT+
         gW8g==
X-Forwarded-Encrypted: i=1; AL+hErGFzObHFlZGrewLMW2Vi8ROR6JQlCGzTy9GOhiba5LNvGShTTh9zIaFoxO8hTyfH1z5kvGDRAb3tOA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vV+2Po3aHRcrfNbHBTmg5pLs7y4cP3TtOog24Lg1XmGgUCpb5
	7E4hkD4fpE8t2TtMh1ELHE4iAPeZxooF7UL/vIABM5TRFHWIJM8JJLsbCSXvwLrbIxHwmMJ/ZWD
	LFU1m2icHmEfwhFubElmtAJ5mlcVF17+m4s/wPpXbj2aqCrc9aG2Td43qqd5Lq24=
X-Gm-Gg: AZFdTZf59T0vuWobz0QhkvMLLTKdU9PWuRHGudy+dcA5CS8X39jVkOqCosy4SWQYgeG
	jWA1VCfixmA6r7myxXeLMa04GF7ci96u5FzJKcdyHma1mz9BSVOdbzej0wfJGmt/sKQewfLobz2
	oWr2jBt02m8bK3ckvK5DNgq7WPf40arBalk2PoXqgyv6qy2vqXAW6ueR9131gMvZF3hfDT2t02Z
	6GSEd0UXlLIg5dcbcjLgI65AaaIYmwvacrEFatIzm+029QvpwEdYfFLojcKByEFyIQZkDSdnjFb
	6oX88381MOaePPOqS9XM1kU6HwQKBx7yv8OKyz5jEDMJ87QN2d33PZh4ze6ZODp4Imdop33ALNR
	Go6Uz5X4A0H5ZgRUS3E3MDA9y+tNQrwanLe+uUX0ZqdjuMzlSzxuNV9YQB3i3odDZp0fJ7kpDpA
	ifFg1jmQ4=
X-Received: by 2002:a17:90b:4d10:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b41c852d1dmr38322587a91.5.1796129701553;
        Tue, 01 Dec 2026 04:55:01 -0800 (PST)
X-Received: by 2002:a17:90b:4d10:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b41c852d1dmr38322551a91.5.1796129701075;
        Tue, 01 Dec 2026 04:55:01 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb1b66sm59601135a91.1.2026.12.01.04.54.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:55:00 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 18:24:47 +0530
Subject: [PATCH v2 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord
 firmware-managed PCIe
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
Message-Id: <20261201-nord-pcie-fw-dt-v2-1-fde9a08b1385@oss.qualcomm.com>
References: <20261201-nord-pcie-fw-dt-v2-0-fde9a08b1385@oss.qualcomm.com>
In-Reply-To: <20261201-nord-pcie-fw-dt-v2-0-fde9a08b1385@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796129690; l=2086;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=HYZfgnFBQ7sFyZySO4GNSwqcTzN9S72HF9RGut6wuHQ=;
 b=lqEYQtry4rAODNzTWqAm/F/1yDYLHKF9lDnDXVsuf9kuOZ8WaDcnTGk8oArlfY0MoU+SRKU7Q
 DgiHp/kWiL+DLcEitnHLWmx1G5vVx16jBiGX0s/SawDdlW8U/5CKJEF
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX9adiRWkicipS
 /K81IbtoyxbCwU8xp0qkLRPB+vhnvzgBrKbx+kWeQMbaVD4bgub72BodmQU2vb4b2cwJeKBsDRZ
 x9ryw7vavnHIIfh5q4XJo+EcS1tOcEU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX8SMxxebpD+NF
 KarWvdK0OBPo3JxXngwGVli88MWyzTMbvKF1hIfck8ieqAErn5KGgNsGAHQ0Lrx6bMGMDWRUcre
 IYIuPNWOQaFlEOqshMzw5P41zW7DfU7XIrLUhINI0pUax1UTtyqQAyxHh4skPYDhFqGWSXfKieZ
 Uu4S5l7PSFWWhnYJGB57W2gcIvaeZAnyrYY9qaQwbjlC9TPbntXduCveiYq/RzsO5s5bILKSto0
 A+R/SqUDSfU+sMLwgr9Q5/gwwz58r4lo01bg2hrUJYpgxuTa14QMl7K91pMVx8Y5ZCgkcPIXcXO
 lryd2iKuErB/uO5QM9Tez7BIlocnJmVlrpafU1ouFk2fjpK3U4dINMgf9P08nkAuZuo3iEKjLoA
 bIy03TzCl4KiryqZIRKmdGDVcQq76AafNDvadhTNHk8aZ/qpV+o/yisf9vXoZSOynVRFBsd9pKw
 mFxLAoBFb1wOrBggIzg==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec3a6 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=32A4OutYTLkuvZnKZToA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: LyxqbEZ1hLNqXPBOfPb4VI8TYqQK0WqA
X-Proofpoint-GUID: LyxqbEZ1hLNqXPBOfPb4VI8TYqQK0WqA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

Document the PCIe root complex on the Qualcomm Nord SoC when the
controller is managed by firmware and accessed through an ECAM region.

Nord's firmware-managed PCIe controller is compatible with the SA8255P
controller, so add "qcom,nord-pcie-fw" with "qcom,pcie-sa8255p" as a
fallback compatible and reuse the existing binding.

Nord exposes an I/O window in addition to the non-prefetchable and
prefetchable memory windows, so allow up to three "ranges" entries.
The controller also provides a "global" interrupt, so allow it as an
optional ninth interrupt after the MSI interrupts.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml        | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index 1f2d098b8638..349099e300da 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
@@ -16,7 +16,12 @@ description:
 
 properties:
   compatible:
-    const: qcom,pcie-sa8255p
+    oneOf:
+      - const: qcom,pcie-sa8255p
+      - items:
+          - enum:
+              - qcom,nord-pcie-fw
+          - const: qcom,pcie-sa8255p
 
   reg:
     description:
@@ -30,15 +35,16 @@ properties:
     description:
       As described in IEEE Std 1275-1994, but must provide at least a
       definition of non-prefetchable memory. One or both of prefetchable Memory
-      may also be provided.
+      and IO Space may also be provided.
     minItems: 1
-    maxItems: 2
+    maxItems: 3
 
   interrupts:
     minItems: 8
-    maxItems: 8
+    maxItems: 9
 
   interrupt-names:
+    minItems: 8
     items:
       - const: msi0
       - const: msi1
@@ -48,6 +54,7 @@ properties:
       - const: msi5
       - const: msi6
       - const: msi7
+      - const: global
 
   power-domains:
     maxItems: 1

-- 
2.43.0

