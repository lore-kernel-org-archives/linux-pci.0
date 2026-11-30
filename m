Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042180;
	b=NbiCSETmk4QX+JBTE0ek3Q0AvIGUqRbhP5aDQYbMwGbF9oFR7fUtWlnWujPvUNOY0iI0
	 /4uv8sYuLS/y414hYvLB49oWaCO7FeKu4158WupCa36928UMOCzAcisQ6avJYXp2bsU/K
	 +4sFf2Z4ayMPdI5TsvlgHvH2rl3lWDqnpHnGb7C63OQq5VAdTr46gvRdx56iTQfb0Ootq
	 2W+p47Tti+dCTqbjGvi54taBYrT+pwgWdcv8AmINbkg9aeRJ6fWqq38/0Zfk4wSkhm/uD
	 hYfcPHNOJzu+cs+V3S/ZJyBUEI9TcDqdP/CFL9ibPphn2Xl7ssiaRd1Jysgn93bDjZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
	b=R9WC7APz2WyGK7bYQSlu7AV67Z2eyXzwaL1mS3Ry460caEgpGriJsT+8szAKzoPNwrc1
	 tYfQp3Oqao2KZFVMfU4KVBWy4k610/334H+GU8cQkf+QDtJvnqqnklG+Nf6DNchp3qJPT
	 oGhWy4S/uqBtbIDne1gs7GkF6x5nVTgpe5e37x6kkwmU9zrrNY+NnIu0U91lNDmABzbHF
	 JIXhbhKmkiF+h6s9koyEpQcq0w5eNzT6yw2TyTuHrxwVIP9sXbZrGMFl4eVx6QAf4HEIZ
	 LoryoAaaA0j0kTKpxRMHe8K92ttz8HyTEkjFaNL5gjYhA9ifINGL/KDQ62AdOlMFpbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZUxLL4w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="il/kn7VF";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF65606A327
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 12:36:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF65606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZUxLL4w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=il/kn7VF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VCdM2004321
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 12:36:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=; b=AZUxLL4w3ayW/Wlo
	c6LO9/i3yHY9LHM3wj8bzo5pgRKI2B9KznJpJFmkRiO96pm/OXKN04umMUC+J5lr
	q0xOpKLP67UucWcg+x/WzbQM585SPF0Fkqxi5Xz1kwHkWw7d+DulAs5z+bBOhvZ1
	7hj9eHSY37xVgJNMLiFetByVCzyIoAZZIq2wm0OQH4OgCznm9P6QSTQ4fsue/YH1
	OUlTZ/CTK11vL2aoAxvnb9H0vpzt0w44QEtWxWbZIe+RiCb+GwNlXToAsNtQR38A
	chk7oCmxSMLM0lZPhNyswtwWgXweqZzgCgmpVjTQJviLuzNpctciVrhrG8/p/u0K
	CtG3xA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477hb81-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 12:36:18 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd652c0385bso7431166a12.2
        for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 04:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042177; x=1796646977; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
        b=il/kn7VF0+TC5mcJT8COBfc4eZ5ML9yL2klDhpoArpZYbszuUPWqNHcHQpmBpl1nW8
         N9bui7sQJGvD0ipWct44bomg4VF+vjgiBq7GA8bkLNQjtobw4vuVB3Io/FjYPEiyhbcK
         7J+IhXr4hHtg4AmujQDPZeKDk7PQ3PTuxgOv0Gh1X+DSJkkErYRiCZ07Glilpz+vK2Qa
         dPdi3TH0zQ1324wFqQnQPX+CVw7j2hwtCwmVvZJqd0QyBKlRRzDfwJUDjRhQGnNhOZlq
         XesML29ryJHd8vneSMhpOQmGoywUMnHVtm9NRgcxvrrowORfTsHI/LMnzGNhM9Vo/MQU
         FuDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042177; x=1796646977;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
        b=xwPG2ENiKfhYCBzaqX3vLmkdKyeRh5Ex8D2CPNb27ebdNAvcZVT4ypQZWmtOfF7L5G
         2fT9ybttUvQc6cg6784C3lpfAfUiyx0OPULUyYZrCby8x6+sk/HZZ6GBerO8XB2mHrVt
         VNyv9A+WM5StlEmM3tDr65c+Zv+pmSW4RXiEStW/nPSphH5zp7+0l26eyYIA3CQ7IQ07
         ppryQHRmjPuen8oXoAl/+QTGPr51aj3z67C7Y1+rA75v19ZGXMfiqSRFFi00qeKdkFCQ
         gNl2skbtQNe4EmMXYQCvc6rroTYwVnAvEUiohYb/jI+oVJB0jQWOQuxBVg340GPIuH+m
         zhMA==
X-Forwarded-Encrypted: i=1; AL+hErHOjK2X8UjAKfmFwGcpMQpRJCnYhAAHbJQPQMu3YhOtrqWpMKTKXL18RRdnR4unETODlwtgJ6muWsw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/H68Ksqt5YG9UyUYXXvhCxTJ6DWvlhn9P3Gjw2yetflJPptQWJ
	n3G6W/xohBLVHrpGmrTt/WaZOk7fbTceYS1/FiAxMiNKjPmBRKli1+2IqqbuLVM7V0Bp5h/UmVm
	d86ap2th9cVqcK9AANetfwk9aHqZLpET0KCs/qaLMd9GC0D2o8FNA0EYlsx6ucA0=
X-Gm-Gg: AZFdTZe1OXpVXZASyZvsMmmMBnddNuxJG164vnPYwonGtgwnKJ3AvWSJkg1NJmaep1U
	v3+z1QrBQPFbkxuOjZSeY0/iJfkMD3D3sGegcLvEjBrgqNwDEUlzw+Z1puyCZoVgJdaKJ3hJFpB
	qirJxXrikLpC/cdjHXWVQ4BUlXkjG64vLBO6uQuTKFqn995NG0Zq1UH7k06K8PtokJsoaOU7+IQ
	VjM6u7i+2nQuSOgv9QOhhUYub+PF3oqbB50RXHkKGjRwIgT9gSv9BmLg+xndhDJHU82uZxLB/HS
	kuSsO8zlMv4BhZGz3a03UlAxp38CJKQuqoPurTI2xU65yY2VI++ikHxeB9ieN2Dwlc4wM9r7lMk
	iX1Nq/ZQTN8HFCy5Fh5/mCRp6FamSV5AIDh73qs7HDHR9Pxu93vg4/6bLX8onMgDK42n+MR8p5E
	IktwwxSbY=
X-Received: by 2002:a17:90b:5109:b0:3b4:e3e:650 with SMTP id 98e67ed59e1d1-3b41c9c40a1mr33537030a91.67.1796042176857;
        Mon, 30 Nov 2026 04:36:16 -0800 (PST)
X-Received: by 2002:a17:90b:5109:b0:3b4:e3e:650 with SMTP id 98e67ed59e1d1-3b41c9c40a1mr33536996a91.67.1796042176348;
        Mon, 30 Nov 2026 04:36:16 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25665550a91.0.2026.11.30.04.36.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:36:16 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:06:03 +0530
Subject: [PATCH 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord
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
Message-Id: <20261130-nord-pcie-fw-dt-v1-1-117d03dedb1c@oss.qualcomm.com>
References: <20261130-nord-pcie-fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com>
In-Reply-To: <20261130-nord-pcie-fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796042165; l=2086;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=HYZfgnFBQ7sFyZySO4GNSwqcTzN9S72HF9RGut6wuHQ=;
 b=KNotjvhfUPlJkOw8Y1cEnbL5h1J4RdZ4pt9SIN+wUjIN/a4UyAHMAQNF2VtgMHIn5VxCq9M4g
 zGQIwGNJhVrAfkoYBakeE0Ck91pPV5ZHHqrHRhSjfwps8VeDqv26mWq
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-ORIG-GUID: yXXduj10O2mkJjUS5RmhqkqumMTvIMyH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX/rswh2DM6Kvi
 zO5Dx5NeUPzBJBVCm0E6p8gxIDnZH+YpIhcIDbFYeIWq1mw0i8NvDL876zLY3iieGeN21v1ex9N
 otHSethfLC585o8Y7Wi418+MNYar5e8=
X-Proofpoint-GUID: yXXduj10O2mkJjUS5RmhqkqumMTvIMyH
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d6dc2 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=32A4OutYTLkuvZnKZToA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX5hbKTahjI9CU
 RdFZW6oc5Ops26nh28+/PoWjMGQjeyBWEUDHezqIXUSbW919OPDSR/N2/pHaZCqlUJp3CnaSJfi
 zxepTqcBXu8j/QHxdMzT1qsyIYK6lIgCnz62v2rAqUYJcd8x9207cbWjINU/xJTFFcDzcOXqbK5
 iS49mco80oFBM49OEo0HBscFLUbBTBdaYa85GRLSlD9gL7sdIAjLpnBTxQVxxpZpdmncMz5azec
 RjerWLqHunONFL15Sx7kOPXximOFaKMKtEoHvE+rrciCtDNL08QdQ6K3SP78wpIwmSxMLDQcv8P
 6J0OrHuOgfPlwyVC0leghxbi7L7ne9IGVdHWOZ1l+ByRP39sbIgtI0lqNMm0Kh9VOtx0bYc0q2n
 RBG12D2yNOZKRsxm7NQy6Fz/X944Akj+ExFHldRj7/5aXQk0MSapECV7KusIptPW5LqbuUpH61h
 BHd4t17IvTXi4s9K1SQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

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

