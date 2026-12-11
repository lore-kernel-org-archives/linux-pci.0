Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985837;
	b=pEiv3GljQOqdSaDBFnnIB897lo5bAXxXhocwicZHcbctm5vnZcp3twr/YRmTiAePBdml
	 PGvQejQHAlOx5E407hSvUbsUO8ZuxZS/IXbxQZpLvWS9nVdcHVXUHNAQ42z0o95Ley6z3
	 +2pYzrWxpc4SejPylRSaC3G28khopD9rslhNU7QMEGalqWIM4vrbznL8ONdsvDJCQKzPj
	 O2VQnIziftXL1om4aRvc9m8Ua6fel6+8CpFmf4XMfkL9Hbf01N+86zhZuZxHGUIa7unm3
	 0htOH+2mEajjCPk2MAZUCshFG/rq8T7wcneZdXaDKalDntUfu7nBvP3ddNyekuRzceQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=g3snk/XzQZzDsNIwjpQv5pA+x3XTIWMJEHIjCKK1/hg=;
	b=qp2C41Wjpknr4JACLhuns4dRam20wEVkXtYnS48G3k3X7N28DgNwsDrjv83j4ikfx/1j
	 pVgbeC9PBtjuBl7jQUw9xG8ftCtIcINR4rrR3n1y8cypQNaLKD2kFWiNpLLPGbW+3G0Xf
	 7rYbnia+wHwAN4BgNuU1mlcSJqMY4fi3eAYkSr3bEvM6G9aLfE8fDKB2jt/yeWPA/piBy
	 CMpUVVC1/s4jYkbhi+qyRVW9QydSzPmtGiAbdNqLM23IJG0u0patOYdh/4uumB8To4KaL
	 jIzQmIZcU/d3b6p1HLPq18Q1fjTajxGrpu76TpYliaqyiqtky5pn5JZzZxXjAaIko8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eT1PZQx3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xa7clHgC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE70606A31D
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 10:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE70606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eT1PZQx3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xa7clHgC
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8poZr904627
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 10:43:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g3snk/XzQZzDsNIwjpQv5pA+x3XTIWMJEHIjCKK1/hg=; b=eT1PZQx3mJUoeJvM
	8BSWBcQmy1qSwxA3gWG2708lcbcbf27IKKsQB1Esrd9dEOfQfcLrwMa6bZmdRbyc
	ofit+djsUhsHLDDKmVWHc598dyDd5qNAiyQTzD16pnHc6RppHyx+fvyVo6AmRQG6
	lwQEkJN2VnfeWILlrBCEXIPk6RWF5Z1P7RbqptaJtyQpWjhbC+zLm5p8cCmHYBlt
	Ufb6pHf9CVRcGEoZ3WmZSRH8aQc/4056gK6AV+x9mbRteZgmAJwx96iuAG+dU6SJ
	AXmUplpCaIaudYHPxqMWPl2ssQ2TyXQJKqL77iH1drXAS2NwBdw+Hdc7UXllvc9r
	5GCbbg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa2he-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 10:43:55 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f398eed127so10973015ad.1
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 02:43:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985835; x=1797590635; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g3snk/XzQZzDsNIwjpQv5pA+x3XTIWMJEHIjCKK1/hg=;
        b=Xa7clHgCcdTrGFAG8BHNGd25oRXIGdw4L49Cf8RwSeWhs9CULAmuZ6PVj9RCNkoFK2
         JvyDCRcIR/1+MQvZ9MdU3f+C4WxjTo4jIueRPFo70i4J1Vw6X8A0TdCiQQE1VToNRoo3
         EYC5RisP9mpX4CXDnCaMd8lrJohGQq+teBF+Vy/9KK7h/RiLgSjJ8AajDvFmbGvmtP3S
         IxsFM+qb5H+aOQrbt7Xb+Fgov0JY2yZmqgsy5HiELuJMSqRiforxtf45Eaqh5Sh86Zon
         T4O3F1/uNCniqD+AtalZc+6Rg1JCVtby+mu2EBhdg40VLTxg77zYquNoA0MU4duEf6xp
         y87A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985835; x=1797590635;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g3snk/XzQZzDsNIwjpQv5pA+x3XTIWMJEHIjCKK1/hg=;
        b=Ei+OvFaAZ/PeZN8wR+us60Wxk/BEIZripNyHK6tBJMyu1ylLTmKVXbfSZJm4GbjpXt
         yt1Miqt7YgtEbJL4Ul94d0cP7TIbwj65IkspzBHstnulwD6HbjTpL/qds3UbAcQc9i3F
         o0HoD9JRILo0C/IoBNBUVFT4AczdgkPojHBHfXBismnWdMMHTIJ5+OU80+Av41AgJEX1
         72kRzbVPwrCP98lsCMJJA0mvtkAjOuY1osHGIQsEGj/6j8p6wNraROrtmI5h35wvU8Ho
         pZDCmUuHMPwCvy0DTyHgTnRNBai77lU7fZ+nctEde9+xH50xCAGnNcynEZPVegCkPYha
         9Iow==
X-Gm-Message-State: AB4q+uG24cMxpiFHHbR3UlBClU5Jge/zcYVLeoxIf6U1og0mLXuZpon4
	msOXwNuW6cxJbUa1zbWqBvTD9Vg1bqGSlJ4lW52WMDfM5WaskWyeraRosPoAZp6TPHnGqc3Y0VH
	laX7X9CUbtCDfLGdi4nI+4qm/Njp/odItkBizIKCMPEkbLm/5qQjLB6/dyLgnREE=
X-Gm-Gg: AZFdTZcAw0xLCQ5o7KhBgXfAdL8oxMJV9IsIHDHo+ZXBi6W9KGwtSun3SUpW6kbUYHy
	TImyzhAQ4gQC8R5QEI9qRlaAn/bv3y+Zoy5uY50L0GyJncEhL1SZmOEaLfmBGjN/vSWY+4XQwrs
	VrWnlyGUHFh7GXxVCv4bifvmshv5eSBOlyg299TrR1m2gDF8Biu3mrQQ7ablzOh7xkeqBe+WKDw
	NlHQFl7bw5Qkc+Id6ltevAxpSAwtEHOVdg6JbsUWXZ29+5G6XZ0/vsGGL/foKncO1pT3C3Evx3e
	Jey73mQfyCPAdZQKvyZvkKT/Yj8I9NcdJzH/IKHDrsrRblZaJUE7w/z56EYScel4zdzVODObDxP
	3JDtlfssu0IKq+WWde7WE4dx1LXuqz+5+NXDcEGJUmd4z2LIYCjM284GIQsSqhTaUQj5/s0Ew1O
	gcWxqdIm4lJXeS/bP1IQ==
X-Received: by 2002:a17:903:3848:b0:2f1:1e93:9f23 with SMTP id d9443c01a7336-2f47ba110bcmr25374025ad.49.1796985834540;
        Fri, 11 Dec 2026 02:43:54 -0800 (PST)
X-Received: by 2002:a17:903:3848:b0:2f1:1e93:9f23 with SMTP id d9443c01a7336-2f47ba110bcmr25373865ad.49.1796985834051;
        Fri, 11 Dec 2026 02:43:54 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ab420sm14648575ad.61.2026.12.11.02.43.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:43:53 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:13:14 +0530
Subject: [PATCH v4 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Add compatible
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
Message-Id: <20261211-nord-pcie-fw-dt-v4-1-f32bd46fb9dd@oss.qualcomm.com>
References: <20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com>
In-Reply-To: <20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796985823; l=1980;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=AIOaMmOJKWn24CAm4okAA2ZNknM5f77z85Fryyv96wo=;
 b=xAtXKvDHwo4Q0czKzyI6kNVdNxew/65yUc8InZvza3WnPfjziqdksqr9jU8hXkGExNg5eXozi
 XHY/+kOVT75DmAJKLPdC2X3zF1j/E9XxjRQDxQTWubLyICOcBXxDc85
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX7Ic267njECI/
 33q2gEvObq+DDdC3K0eGnOPdcDlP41eJhBHQLqYeeN/35TUPa3G8QLXxFZMUdGrDD8Em14ZoIi+
 z9G0Qj8+gvQnkjcfWeskYgj8589oS5o=
X-Proofpoint-GUID: 7OGZE7Q4K8bqsrehayL5D9XhOqSm06go
X-Proofpoint-ORIG-GUID: 7OGZE7Q4K8bqsrehayL5D9XhOqSm06go
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bd3eb cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=pd0W6xRISBH4gPkmY2YA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX95rJVB2vu6Uf
 wwMxaqHZytxZFQQPujDCHyR+NkoQ99ExoIZV2GeMp/IJo/YzZMZ5sWa/AoUKenWXiB5fbtdNFMZ
 RmBYXPjhImRba69UA8E0hCEsIMsFCUvlOv+/97kVYjwFizPZU6mGgC8lhcB6uKKltT9lyX3CTqV
 MGv8EJ/rigx8rtFtpvW2IKfbCisdQw85KR66mNUbaerAEOFr1Rq4hDxbyM1EYu98q7G3elDf8eX
 z1z0og0vqKr83dIgTZT8SzkDNtuA3c+pHALIsO1VK8RZnB44tx6p8e/2I8OvD+htXsukRlOiu2v
 OTI3W0Azd38ZbOpHWCJ4dafsFGRtsl1O0rVKj+BXGLdAoGUfC8fEwGSH+oCKuJ5gyRc/yV+5SbQ
 GuSFflyqvc187AZsml82ziOzu2I3xXSR7rSyPniqRVZli7eYOF+cnnULGZRVNP9pEDwHZbhUs2h
 oxJcIkT+QINic6ZLyPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

SA8797P is the automotive variant of the Nord SoC. Its PCIe root
complex is compatible with the SA8255P PCIe controller, so add
"qcom,pcie-sa8797p" with "qcom,pcie-sa8255p" as a fallback compatible
and reuse the existing binding.

Allow up to three "ranges" entries to accommodate configurations that
expose an I/O window in addition to the non-prefetchable and
prefetchable memory windows.

Allow an optional ninth "global" interrupt in addition to the existing
MSI interrupts.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml        | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index 1f2d098b8638..36209aaedd31 100644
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

