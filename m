Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871739;
	b=gBzYJNZebHt+W4xTtihFV2DIannUB8lIqYy4bdjV3Ra36zQRUcngMB2rayvu0phimAvu
	 dB3r40yl8tN+Xw86nn0n6W7eXAqAC492j6BWyJ86Lj/dg+V8xgMa08Zjl7Rwnt2waRNpq
	 fqvUfSHTZt5vmFNROuQCVz1vQ+Rsv0J6V38RCrvC3QsBtE+IQA88aZKYjA1LV468CSK+z
	 C+1JW6Nm+cZvke2seyhYR2/GO4EUWG8YodoYuEXhPxGnyjfEi29BUGQEES+FGrGt3VXDJ
	 SlqoY6tjQC5JmMuAspVrdl6CDS2AI7OrsqB1OukueX14WsPmhRnV+rOIbZvFv45A0Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O+y97euxm5MHK6wNa9vulnIGyMty18ASJYa7k3RNnME=;
	b=WTTEI2ccAHmdMutjVtX9mvI19404N+XYoMomH5iR5Y34oDui5a/Z8KqMKXGQ8rKy6H+x
	 oMMAUn20XElW9frcNdQMKAwgr4HsNtFW4w6UfufH40S2afXpKwj5j00t5z1pZD4s2iyRY
	 EaqkEHZZWSgrBs4TU1RxXDf2iyDBGq/T9uev7Hsi87D6FfpAzObBI7rdR0lJtGuvVuPB8
	 fy+mm1hJAX1HlgLfzOObrxyqRyqWI3NaY2Z6ge5NESnJNNW5WM+hjyy3dYzEvqHEDkcMs
	 DJPJz8VeUMSJb3gXLNsg5qe2bDIKFPubFYPCfHvCEVILUTsbFdnWFQVvseXonKAnhXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cwVVZoSR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPjy7eEA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DBE606A31A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 16:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0DBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cwVVZoSR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPjy7eEA
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQdHn937430
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 16:48:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O+y97euxm5MHK6wNa9vulnIGyMty18ASJYa7k3RNnME=; b=cwVVZoSRhR0y05s2
	mFecTBpMdqckZDV9FHPCwD2UXngTpUSsko5f1Rw1N9a4c3OP7/FGievqhA4eTO5J
	bM6e8lWOEOimZ2fgWWc/hhcoFh/n1/wtMlX+MIGzYl2xibxDzIZxmghISg/4/Mo7
	ShdK9a7LciiELoN7HPfVpcQiZ1ZbaDcb/wCq5SJnqTr/6AGXxjWL3eUytbV5BcdM
	DKNAkvYI16Tx1sfd3CjK+uKVXAO/4dx1FVF22ck4JscCHzsSWvd7g16Z4qr3A0QV
	vKInBFkosPfjMFhAIib+AeZJMHeTVKARvUQMcJ1+hcHnAUYdRvUSYUZTateetjvd
	9D5K+g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3ge919r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 16:48:57 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f59742e5d1so18503205ad.0
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 08:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797871737; x=1798476537; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+y97euxm5MHK6wNa9vulnIGyMty18ASJYa7k3RNnME=;
        b=TPjy7eEAV3tezJ78JAyuqCq40j9Sh4LRB1WQvsGvhRCaw8wKP33Ftcb5sRNh0HZTz2
         I0ON6aR8qh4acVHf5nT6ZSI+lWq37fuAiJKojMngbNToHL2F72WCvZAC3UjudTQMBFHB
         TF7xLwXCQ1K3TI7mNQfjTeOuwc6xu1q2UguNyq+MqgfcdEZLqPWhTNTkNJK2ib1dUO7I
         Fu/xvwTh+0ox1yjH845uBAln8fgwsk4tGrD7Wj2k7et9PXHRsMiHM1gY+Vhy4GmeAjhQ
         bV8KdNbhCXxGnPXdeye89chfeUPw0VHRWb2GqscqscVzUbvJ1aHD3cc4qSWzAXTr3HEd
         t2wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871737; x=1798476537;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+y97euxm5MHK6wNa9vulnIGyMty18ASJYa7k3RNnME=;
        b=DeBsvuUWylOkrdEElf/+ihVYAwz16MlcYTb8CEYa8Un97Qs6Kjk9gTgBi6qmzmUUkT
         nRu8zZ1HWoMJJBAonuRVX79Oj8tfOk/Te0jykyutsEQPu6HImRSxhl0ploi7SEyPe9xX
         5F/1VfOMcEfNytlY0I3ImAckA4CRkKfFRCxgM6WQLFC+b0IAwyNGh77RFpjPQ90v3Ot3
         +4/OD4o374XACCNhtTrjvQip0LjGmxGAcgaGDFxH5PHm7wwE3Bt6znsBaMlkyUoOtGho
         SbzYgLAeIoJIWH2TvTl+kNg7tIzqktcsgPlyWOMleelSPa63f+QC2b6MuDY2Bgq8ACTx
         VX3w==
X-Gm-Message-State: AB4q+uEJwNHGfUZGaWl9vDPlOayG0c+dkj+fPpVb71X5figXAYAOgXfa
	0R7hYKzt99UT/gYvQZARQ8yifEHOgqGdbszt6NunfXeywlMZEDS7DakEhNUW9jycUVV5ScLZgI3
	bk/tWZrZPxB5RCyA7yZNXuVnCoWDsL3MvAI1CoS8JTsItgc0qA05b8/ShTW0Fjrxdjjf4lCSeIQ
	==
X-Gm-Gg: AZFdTZfczrEUnNpcFsOS/UJkYUbDUV0uLyUKdjrlSQpZRq7g/6yau/M6UQl9M73RXXK
	aPyCx5UWzuJ/WUQ1MpdZ9Yds373pwJx6I583Cyb+PY5exS2RcsfY7bo+2+vfFyw1TUPcn1yV4rQ
	xA2ldq4mWoa3uXdJyOfC7f617pcva5lrxygTfGSHwhVMMSStw1x43RC5ybtS3IGuyVMrxaqkIdS
	fFwqpVL+2PYd4jNkQGY/9RT3nGE043mnG8mt+/ZAelkjlaCkC3v8MmrAJbpa4TrtTH2Ieq1CaEn
	nVOX2C2FtwNZsoxKTC6Xh0rD7XINzvxntol94M3YB9viDZ3Tkyd+pwHbeiG524vSUm2eLckAPFb
	l+GrTwKZhCZUiJJMN8R+mUdQEc7HFZ1IKzciQ0LnfgRsl15xFH5IPptjy3pJITeZEdk6HBoyNvm
	cJk5jIhb+gr8OkdxSXXw==
X-Received: by 2002:a17:903:1a24:b0:2e2:dfb8:818a with SMTP id d9443c01a7336-2f590f09aa6mr58129135ad.62.1797871736870;
        Mon, 21 Dec 2026 08:48:56 -0800 (PST)
X-Received: by 2002:a17:903:1a24:b0:2e2:dfb8:818a with SMTP id d9443c01a7336-2f590f09aa6mr58128765ad.62.1797871736364;
        Mon, 21 Dec 2026 08:48:56 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm48988945ad.37.2026.12.21.08.48.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:48:56 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 22:18:41 +0530
Subject: [PATCH v6 1/3] dt-bindings: PCI: qcom,pcie-sa8255p: Add optional
 global interrupt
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
Message-Id: <20261221-nord-pcie-fw-dt-v6-1-373b2dc73f48@oss.qualcomm.com>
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
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871724; l=1187;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=Wkw0GjcT9C5EaD4kzwgGfBqTlQ0ilA9dEqxWq2tcohg=;
 b=xQkLa8k77e4M2Ym0ZM0vULRVHrzV6m7NmT8iS1jwIZ2s2exvgYHfTcblROHHlLoOW1vGOMuiQ
 m4ltfAznvcnBimNOkxUOSLbzHtpaHQ/x9NPAVMQgtMxLJKp0Yxk1Upl
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-ORIG-GUID: HbYGDKRnzlWgwiRPtjBrdnOYGwmPz4p_
X-Proofpoint-GUID: HbYGDKRnzlWgwiRPtjBrdnOYGwmPz4p_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX8YMlPNll4TC9
 KwAvNiZvjInfitX3i3gvd9t+idRsC/7zTdbD0knSB2R+lpF72HAUU60AiXBc/ZxtLIBSEBRpi7N
 GPRrliZO5cCLyfY+oFIquNgilMhYdP/3pcfuTngp7cigW+XwMGCrtpWYUf9oZ0TKMpvMYSgEq/0
 uU2ohQ5zEuA0XpwV46K2+BsZEPD8/IAY42wALuERmiOk+rRjIrKUrszl5YWi3+VBwcbpy5B9yei
 VEbxjdr8Ump//sEMrQjlI6t9sp4n34TnFmfmfhyUQk6W7Vzy4Ylb1YDiMDxixfklTarlGqbF6UX
 jBUbD1ZiOD+oSFzIIAyX2rLf9fob7qkjtUcmHPYRwOawjvxQ2i7p28nVmcIJOtL5MPr9NzMwVy4
 SkCXQcLTMUUSccAjizrInMlHDuuhflWrrfC7WIb0iSz1V6bEBQ72AFeeN36iqGIeUAOAm/+ZZB8
 x5Qg73v1uXRFq6aB4rA==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b295879 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=vJPkbW-hM0J7YKTAkuwA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX+cExL4BBIIV8
 JTwbhMhkcYN5nquwnNzv/FnFs9Vz5DYLlFA0Up76e71fIiX9WlFmQVddJVvgjIB5hw5vqdhgZwQ
 xh94AOhVOL+M7f3t9j8omo5mnNIErMM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210040

In addition to the eight MSI interrupts, the SA8255P PCIe controller
provides a Qualcomm-specific global interrupt for reporting controller
events, including link state changes and internal errors.

Allow an optional ninth interrupt named "global" while keeping
existing device trees valid.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index 1f2d098b8638..fb99741a1e88 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
@@ -36,9 +36,10 @@ properties:
 
   interrupts:
     minItems: 8
-    maxItems: 8
+    maxItems: 9
 
   interrupt-names:
+    minItems: 8
     items:
       - const: msi0
       - const: msi1
@@ -48,6 +49,7 @@ properties:
       - const: msi5
       - const: msi6
       - const: msi7
+      - const: global
 
   power-domains:
     maxItems: 1

-- 
2.43.0

