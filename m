Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871745;
	b=Rq0/9MUDhRrgV2s6aTABnwzJBgGhaka//epO6ByNExPrW1RCKShIaElR5fWSG53DARUJ
	 wXib29OWGN35kOv96My3W91gzFZ+9Z+OgfDOC7RonwGZx0wGE2optS8mdCMoLCf5qNcPw
	 VZDqxTefzfCPImTtEDcGR5ifh4OvxbZXTpiWxfVzOtTGzdBuy3ccnTo+LRdlRmFcRr+aL
	 k66/P8x3FAYghhMkhtHEDM12jUuqLX8rWlHBpplkPopvNspA1KEfF5s1PCYRwKo6Z16YD
	 2z6I3nM7pTj5jUSMDj01kcexgdr6G8VK+j4wHukqvMEi9K5I9X1IdRXZrl3fgMat8tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871745;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oqyI1oBP/6+XOOEw92ETacwxaf45uipbUi7lhCpDVHg=;
	b=bpp5LHYt41ag/zSZo6ZCqfCS40sihy0Ilm3a3OGKFV5p2V+Akeuo4V68lZlh+sow8aCU
	 X7EsvgJPY3y0nVkZGXyFWUrIWnEiZV9M7weGOOlxQnn/ydOvgGD2mClNco1/1wNjC6ZNS
	 OMTLkDLQ3aE++RboQAJ+hCGakFRrsaJ4Iq09KgW2kh0ImlP6ZKKcfWGQlxZNipKPWt6SI
	 QmGoL6Z9u0q/Dt7HnV0/aifqhbjbTGU0HEAylyZNZ+XU3JigeiFO1Z0VLCVN9YAG2FLti
	 47lISkI4NlSnrfhrKSNSBfSt8XUGfDJyse6AqfOAbeKx9FIjSsbJPgSzdvEhwCfiayg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pf1zPDgA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JXYncVTE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB1F606A334
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 16:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB1F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pf1zPDgA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JXYncVTE
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFREgs3828475
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 16:49:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oqyI1oBP/6+XOOEw92ETacwxaf45uipbUi7lhCpDVHg=; b=pf1zPDgAlIq4y+L4
	2MmeYimC5UcLWaXCGekiPZaTeK2reTTApPWaG3I29fk122cFXu8N+E4ZEZHxdSA2
	6QE10YdH5T4p2S7fERkxG4eFqruWAUAmNYR9t8Vd7/5IgCano2PjXusJszjw47IL
	TWWGCZwFnWYv6IJsJjnuHDPmQKhtxRdjfMRaV9FtoqtrT5ICk6ufbxD8oX3idIZo
	Ox3xf0e6kb4aQAM31nEjV+CuaawBrcIww0DzBj2ZEzFSZpwfEo2f1u0NtXtsDMMA
	b/beogPqBDqjtbKTBJihdPaggWaw5HB/4W0KXKiVYPHkXEhylLzDFsOoyCqgQ3b8
	X/GJCQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq62prfmu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 16:49:03 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f596583959so17756355ad.2
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 08:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797871742; x=1798476542; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqyI1oBP/6+XOOEw92ETacwxaf45uipbUi7lhCpDVHg=;
        b=JXYncVTEN0N/fG/MxVXtMeNdjr08gyQYrmN7vtmctRBnzz42kmw8sGfgngNamcQsvt
         N1JUUb8QwjN+5K6YUTD5MaJUoeiK0FMRJaZFr9rBNA94rOCG32YNuHcxEfZF+ikrqarn
         gnc+vRX57WAGC8PjYoEGdovP0trpjIlqdhm8Rfm0lwJHbfPYMjiVzLv/XQ6WLHe+6pRr
         f4di5sCblxlVLbSMSDDKE+nxVNz5scoV4Efjy6z1DmaUDpMmVquxQIxGSwaTTt8stkBN
         lyT+oMcnawz7zOgdSeIsR6D4D5rexWkYDjiJN5tt1Z2P/1Ro+vQ6l4aJcHkHwBp8tIeo
         tshg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871742; x=1798476542;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqyI1oBP/6+XOOEw92ETacwxaf45uipbUi7lhCpDVHg=;
        b=MkqiLZeUUufe764TBv8GVjMDrfarKgmByrLtUoplhomqmSxnxrr1cqe5ZOTyHxDkeb
         3PFCSV3h+74M4IbNuBHROsPY6TQAwLN4rFAntlZKdZ2pRcER2O7E9J66SIgxYjy2nwLM
         n45tLAQiHRyE2h282sDvBDujNnfBDHeIOH71uG8DjlABMoSLQhDkaSvbLKLixFo9Je2b
         m8v1fFO2ALSg+cx1PvqkcIAx1cBP+O2RmryXOwGb6aJQZ02fbtEqztqVVMLr7WXWEJbL
         lKnKyqspkFTCb7Exf5cTbgy8oLTE6xY9O0ug3Mi3MveQ5T9NJR2yYFFX9QnoqH6lE2hG
         jxvA==
X-Gm-Message-State: AB4q+uH4cl6wCUebvdzxY0dfQ2XXpO0GRAvo17jiuOsbmlyU6DNS2Qg2
	UwqTTqBhw7wRILnWrk9ZyeKJIF/wfLOaX/Hi2ONZog0sDKSA0c7f1QJq2EnhLIK6W5jKZjVx/c9
	X0TE50gZjp9N3BBLY2epoCrfhvNxGPiOvRtZw0Ed5BnYxYQCM7CM8OP2Z31h3Wfg=
X-Gm-Gg: AZFdTZcNXCd3VIgHGuePmG85qdl8tttdq1PRVBd1IyhzrkEG80VCdXyhembTr4vPeOk
	OUWRer7w4u15nhu4sg8/HGf9+ISow+b4E9oxL5XGbL6QncABoxbutrUGhICaGGVeKOuGbrIgCaG
	UkPEq+M+H5LYLpBZkc8incUYF3Y2N5hRJgqfFFtfWbKNzyScvqjIDmyIssWwX+pg/hMlotcQg1A
	7pBHXWo1Kf5u8MusDvGaP6o/lzKkREtW3HTYXvN9Mf7HNArUXw0Pn0+nrgS6HdEYkjdAnsBVx3I
	Z6T3eJ1Jx4X1rTM4+qIFw4/YQxj4kWXMYmhJXhkOQ+KQse/VJzE+w9LeQCgXvVhVxvhTp6BReNH
	yNeGcytzFzPwsm2gLwTySwtdv4zVRMn9fUMH1UE7gVxhqPPUNjLDGnQ3h0L9v6qo+h7z+4ZCuX1
	1T1xDCLbfqPqCchru0Hw==
X-Received: by 2002:a17:902:e801:b0:2f3:ff05:ad67 with SMTP id d9443c01a7336-2f590d768a4mr65252555ad.30.1797871742540;
        Mon, 21 Dec 2026 08:49:02 -0800 (PST)
X-Received: by 2002:a17:902:e801:b0:2f3:ff05:ad67 with SMTP id d9443c01a7336-2f590d768a4mr65252245ad.30.1797871742045;
        Mon, 21 Dec 2026 08:49:02 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm48988945ad.37.2026.12.21.08.48.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:49:01 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 22:18:42 +0530
Subject: [PATCH v6 2/3] dt-bindings: PCI: qcom,pcie-sa8255p: Add compatible
 for SA8797P PCIe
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
Message-Id: <20261221-nord-pcie-fw-dt-v6-2-373b2dc73f48@oss.qualcomm.com>
References: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
In-Reply-To: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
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
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871724; l=1662;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=fVeQroN+SUIPXm5vMLcknVNUIDsZJe9aS+bo9KZ4Zfg=;
 b=4qPTKXvs9Gh8h7q6qZ2zbCbnhLN0/2rj7/tI6LExn2e+2V4aslZcLimiv2hvh3d6bT+1F7+51
 1D7oYyd/lCuC+erXuAYCJC3DIr0ltKKgVjW/gWCEqVFOxPHUll7jqIv
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-GUID: XbUuZn_1yVSGYi_dCG5h-JmcbBIqJcxc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX6Dua5d9tmR3f
 c08mX/Ys8a7pkU19y2zgIJJpo5Ud1cFh8DFGdaHd8rDR56ac+Xwj07i6ufw/Rqbbpq/80T1UwuJ
 q4sl38IgT6bNgUaq6mpcvcH3gPfsvSw=
X-Proofpoint-ORIG-GUID: XbUuZn_1yVSGYi_dCG5h-JmcbBIqJcxc
X-Authority-Analysis: v=2.4 cv=efqo7LEH c=1 sm=1 tr=0 ts=6b29587f cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Zj0FbP3PS4Sgrxg8IU8A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX3+cWIMNTgMF5
 psEUmQaeOwr/251xe4ayKkS24XSJ+ga7UPWIcNnj7h+iytj2L4LvV9PnKAo0qHG0y7Zlv16i6kL
 z1TGZUd7KRs1wOBdt2ommor5uz+YN1RcQeozKTjcR4RC7fCTmH3eg2OVUl77pQt47R4u6i7uVn4
 L7tnyaAKQ52y76PtG1NkM2Zeftv2UubMbVSy2DqzmFtrxmW44KNBzec/WTYqK4BT8iwh+JOHXOS
 p9kmpsgsqyKwteJppQDbOJ6Whto47I2GyuY4AF7FcEd8jWV3QrsVzo4uRBRDKAjwfc7I9cjxpX1
 Ln4shhVG1/I4lyvhWfdScKUpkiznHvxpPGc1c3ngqeKXBvYxgHMAbRJXP/WD3T5IHABVC5j67nj
 6wix9czV7TY1PE9Vd+5e4Zh6DkB1o1gMCYCGJ5A6JFOKd0Rpqcp5BoSouGnRi+7GGA2jDPoWIng
 y7L9Qo9OH39PGvGVNkw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0
 priorityscore=1501 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210040

SA8797P is the automotive variant of the Nord SoC. Its PCIe root
complex is compatible with the SA8255P PCIe controller, so add
"qcom,pcie-sa8797p" with "qcom,pcie-sa8255p" as a fallback compatible
and reuse the existing binding.

Allow up to three "ranges" entries to accommodate configurations that
expose an I/O window in addition to the non-prefetchable and
prefetchable memory windows.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index fb99741a1e88..36209aaedd31 100644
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
+              - qcom,pcie-sa8797p
+          - const: qcom,pcie-sa8255p
 
   reg:
     description:
@@ -30,9 +35,9 @@ properties:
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

-- 
2.43.0

