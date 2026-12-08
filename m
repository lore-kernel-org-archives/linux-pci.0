Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737571;
	b=YBzZxh1jEM/thJWqGrB40TI4P1hfp3eYLnZ9V7G2KTNru5YXbFmx24oOb+ThBD3cgJZ9
	 ysENwixW0m++Mw9lFMeFx3lB1Pp+hfAbL8Ns4SdPLHpqF7B9ZQJIjXe/0uHGo84uCR22h
	 hKzaixFmUnl5IbbQqCjUJKqMRL4c24ublCfevN6gR/i64JE8tbu5T4Dt+gUlTJlV0v2Ye
	 5oGXQHO2oimDWoREtMdznH58VNklWg1fJh4nu+CUKRUhOLoBNeBdImYyfOPO3Agx2AcUK
	 aODvuRWOqAQL0uhilokd9X5Z0EeFG6ZuMsVIY/5jVA9DzrNCSh+L84myPtpVv/ASp2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
	b=ebte+A0NJrdIv2ijwSRLyfHvJXUgU1uYkFGiyLQr/04m7WXzbToxiQGEeqWpyrP8GAqW
	 HeP4/Q5MpeTqkBHehZB0KndKkwk5LbrWmtrBA7ZjfeCh9qpiZeV8z+pBRVcVQjH1Kjna7
	 2NQc/p48mxQ+eNEbP7l1kf2BmB3SwrgG5/W/0l8HovAgG2iyLSCfKqejQzwsoowacozvN
	 ncXyOJUKtgMn7Ppn9ABLRe3H4g8WUQ8Q1SCW4VRt3RRtoXNeaU8+j2P6wycZC4xF6+zeg
	 GdbggWrbvzwlprsd107sov0ZKLhuVM49wM0BuTZ6zJPXYHSXrvn3oEihIbK0YU0wN1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGGtCg3o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gQ1xtzHP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21A7606A333
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 13:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F21A7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGGtCg3o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gQ1xtzHP
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBmGi228908
	for <linux-pci@vger.kernel.org>; Tue, 8 Dec 2026 13:46:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=; b=ZGGtCg3o1vkoMGYG
	MLFiODUNXfe/I43stsjoTpijRLPiDqzBdKNOaHV9TOQAQeaNOYKehyMQXkTOSnHR
	3LxML8TauCZOEz/Ksk5jbBXSQKf78vn2cpKD5P8Pgdk0c7XDEM8+KTniOEBRunDq
	v4VELQUREOigcUmRPIUROOf3QVKufHkaNV1IqvBvNw8i/eLFsubG+wmfp1vpHYYm
	f4MrFtpOKAkf/ngehF93NrZbYuGfKN93fEyflaXkyZ5wjQDGj6iLGfwW5GtYp38z
	dBSUykCi/7jSa84U53NGi6nL5xlrjObMYvFPbGK0xwXC3HmAm5Q3s1Uz2ZNsSUaf
	ST2ptg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3btvm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 13:46:09 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so655534b3a.1
        for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 05:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796737569; x=1797342369; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
        b=gQ1xtzHPdRAuN7KGQ8BecQ6+0zOCXWGWZn/IYg+k5bLiz38vJRYTah/NdAAEex3Wqn
         jr1sowRVvVJCJSMNRP7TADKcaxewf0BHD+18DSjr9wNsHnlEd9YI8SNhUk3Bi57+0x7O
         tedFlQeo7/IB6/+2Ty42NFA7mu3kHV6hNFXpkkMMVus2wQFJnLzPDDoUKSI+MJ3sWhBw
         pIHH8Oo9UIWqa4vpneKj3ON5mlzzbQHx313+7iLiaF2P8OEPamu7NgiJVYE6YxNrxHrI
         mAuLRJeA6+6k0Ap9cgWif0nLo+Yp9ianJoN0pwVeJ8E08/6hCWVC0C+PM2MjI0K3hj9T
         9y8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737569; x=1797342369;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
        b=RjIeNKfXwaj5eOq9xYxc5xzhy5JGXITl3BKCrMzvtP2mw+LyOZwtbRjlA1bKgoq2de
         6NIGpDHMGk8BcpTxVuOr4MKDQ8mjMQ28JZMgYtQGJU4vxitaVZuVgKD1vlr5W5jyPFQm
         P/iwBp8woqeCNPkKjDSnpMMQRjOWPHml02ABySyYUO52Thv948JIqKjRBvqp/xy9NZxb
         zNTELs9TkkHP6JoGBBgCkDPyLU8AH/Ym4q2mSryfPMGQ/qeGdy4iAZLxKJcqWQJ2wiR6
         Dvn3k3NPyQca4QTwFetp/FGdFcpWZdP2ZVwTbyxNhOzZBQpjgtOvJ+aS6+VL8Yo//tLO
         fpPQ==
X-Gm-Message-State: AB4q+uGZ4HERrvX4R1T1tUVrG+BTkra8DNSVr9rDhVdUrS3RZgYglG11
	XlzXeX1VFz886u7Smpncg/GMmK51ppGHkdYdicK0eA6xaJdbuB9hHd1wohnqenwm3CzQ6u8WHo+
	mPeGk0t2aAXkkhOJiAlVA54czLI1z/kkBomHkAM11WwL6aTajSPamyQsJAa680MM=
X-Gm-Gg: AZFdTZdFKwXMq5bW4BOE3Sm4/5m3TU0VL4tIBZzGgJDdaven4aLSWRIFtedyJEauSIb
	0oaR46ctadPRrCQU/4oj1YRlG6eRrk3G6wsYZiSGv/WwiG2dazgEFoz5nIfraDDZo5wvvK+j1w+
	c+fA39tkehqJ75fkjn/ACZp3jr8G1mz9lOhVRMi6/AkagqZiAbXz1Z7uBmxJrsaQKPiY8+oLWTd
	256IBsCnX3jj8/3BUH9dK1VD4n2Q+n+OyQlZQXiqsLy9XqkzpV7O6Qp5a6FLFMOHxCKZ4ySfsAG
	tZhZNjdRzDOHjsgrJQIH7ZtiXJmuqvl4jgEZJNVm1f3V5kAaHsKZdPvtN0DB4J4Zgj4qttJhOo9
	V43Lfo+CCzRcdNIUUs6I9WPTA+OcbhpQa72o8lMrV98QtiWO0hum/OO/vf+bX+kwY8kT91cVCo+
	err5uqiXg=
X-Received: by 2002:a17:90b:2b4d:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b5e06ef022mr12285768a91.60.1796737568545;
        Tue, 08 Dec 2026 05:46:08 -0800 (PST)
X-Received: by 2002:a17:90b:2b4d:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b5e06ef022mr12285741a91.60.1796737567910;
        Tue, 08 Dec 2026 05:46:07 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd406afsm4692217a91.12.2026.12.08.05.46.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:46:07 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:15:55 +0530
Subject: [PATCH v3 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord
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
Message-Id: <20261208-nord-pcie-fw-dt-v3-1-b77d42b85550@oss.qualcomm.com>
References: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
In-Reply-To: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737557; l=2086;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=HYZfgnFBQ7sFyZySO4GNSwqcTzN9S72HF9RGut6wuHQ=;
 b=S9OBwKRhpNoxqmfIn0vuVybUZ51Cr7V3ttgYugd2PBCcyC6r2vHjWFiEgPaZoBWZkLOyQ91+E
 PvY9RR/Z2NkDbZ2VuQfz6sgBw+rD6tAKgeuntOLJIxX/YEh9m0KvaNv
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfXxWD6NBK4Ximc
 fNywe5GkcDw7jyhwtdmc7qt+g67XQPgBn/SKs0KuUZbftJ7bsnBZIyZK0xTAw+QcxYcommAG2ef
 r9q8OhxDVuHjLijKAyHOBPXDiiJb2lOFofkKwikL+ON2lneGdDk6fiKiq1PokUn7bljzHPADCdS
 +Izw/MD34k3dfyVO/AtN1kV3FjZwsKaUBXnF0h4aTZAjEJCNL5vp9Y92RQ2muQahiTkr88urllF
 mDJdV48311FLgTEf5Kt9B8bT37nnC8+BDDjPUjm6KGeP3XoDBYsLstyooFhlma8yTeRXS2oYk1f
 IVKBtbMv+s7VRy2lF6N4f+7zUTH+CdW2pfMWWozEimX/QFYrt7snSVqoFZTRrmfVcGRpozuFpN8
 AAYJyReiOZrrOGDZXYrUOkOGoERpyD3xE/hYMVvzxlSf/Keess0BOOFfj8Y7kDmxPuIUgdhrZEj
 yF4X7rM/eTBl9YRI92g==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b180a21 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=32A4OutYTLkuvZnKZToA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: 0W8-oebOxKR4rYj1YPAIVq4Uaq8xeGw9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfXz+ZTGija9tRT
 w0meDVzo4K59EtBjyALyZdLuLjgUb64lelWyxBBY5hcI97Lcb0lrd2wQtuJeaK9PHw55da+6FFp
 pq+mkiY+7WIk2ZkDGIzKuNvJpMjnkWY=
X-Proofpoint-GUID: 0W8-oebOxKR4rYj1YPAIVq4Uaq8xeGw9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080047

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

