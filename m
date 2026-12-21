Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871750;
	b=t3O2bXDWnLG1Ci/1VvUHjgZYvMA3j7pc7n968Yzj7w9inTf/XPj3c+VMhqbGCiO0GZFY
	 gEB8qATPK76kU49XnIT+PFK6Ji7fnq3wYpiv58NWX+6GGOfKlZvVDho7UOmF68lvRF0OO
	 zDcXyK1MKJiucSpFnUhE/BKRN7+RTVdQNeCVishAyZxOEiTqM9lp14piBbT5q5VeuXhPJ
	 k6RHwAOl7fHkK1CUEPRRCVHwiqkK0nJfPrGm4qSZyG869ZFi4K4Gv1fNs6oJD3LoaNBMn
	 +KH/qmN2EX52PodLdR3KKscK6wMi9sPww6iOEOLxJzDSTkFH5PIda3CL9AdRhSC+cKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=;
	b=bK1UU5t0F5fcLb+5t1UJhOOVY+/3tGEJ46oqDouqFtycjU7nGImAgrAgOg6JKEwNPEv4
	 4FANHLTM5pdvFoFp15uVVSvh56nG6VgOHO1kfaUuMa9O4q+kAgF0sxhcEQmBRdWVjwKk2
	 +mBg5m9XgYsRwfWBMeYZz1n/yzfdiaLK8ZB/ka3DQISlrkxo6oGOQtwLW3NZYkLv2PLdc
	 sBsX/36xQoMHM0WrP6DmV6IaETHKGmNKMmf6Efy2Q0dxForBtfVdj5UIYAegnjAW+5OnC
	 HlCJehMJTroUINtusNLT9r/hxzYrlbNjAzujSh9Dox3kZC9MZUBblk/cr0y+OHePCVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BxUqxCYK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PvmYsv8f;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFDD606A338
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 16:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFDD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BxUqxCYK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PvmYsv8f
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQkH4626071
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 16:49:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=; b=BxUqxCYKAa1edmgh
	dFJsPoB10kRypJzUBn382URmMcyvu/2GBtB2Gm+dwuYpyy1orak2N8kPpJI0wWTV
	hAOAZNU5QawxD/pQEQREJLIhXzQ7uP7fhVU7rYngJPF2aDCr1hewWbmsvMiinYZx
	O7m10CDbIpbd9x/66jaBtQGV7XfX70dz52fddFKBXoX0Aa5uoUKwl2WLXS/Q3/8j
	77JJ4LfNQK2EjgvCvYGE4fyoa/0zRz5sY/KrZRW0kXbdBLRMlP1NdcpSpfvp8e5z
	6KlAXlB9as1S1LmZyP4S1CfsK7OdDWiSdbOHyMoPh1pmNtENS58SfPnX+0xmRycg
	d/1RFA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2aj3up-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 16:49:09 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f583ef6a8cso20855945ad.1
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 08:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797871748; x=1798476548; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=;
        b=PvmYsv8fiWu9QV/AmbiY/i3PLZHtIhj7DW8WMIttHpkkyPNGPQgxc9WbWnTA/kcYDj
         9tfqdO3TLTP/gHX8h6yhpuvDI3lDqexo4gvu+pVUyj8au4Hj/h57U6pX+tyFSc6mn4i0
         TiItuAlbcNu3O1juJ+hgcfvlBrHHbNFnMXKuVnQpihQa6vRP7IVQNUJHxpft9+Qvi1Lo
         wNIGwp7qdGK4+JjAHTUWDiN/dnp+4lXZOruH76NcjCWt7VRnchLJU604RLw//4rdKdvK
         FSJN5XTP4xpQ+zkIkS1e4lUbL6wvaX7CpqCoGT8ggpCSfs5VjpzpPKxtvgiNyNLuQSA9
         xEMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871748; x=1798476548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=;
        b=bV9RXvEN9zwpklBA68uMrUe6r7Ta2hQt20WqiY+Z+YC50lo74+G0GHQM1gQ2YUKx/H
         ZyE2YF05q2J8AmdE7XWmKMPyLhfX1vm1Haubsk5+ih9Easp4G5frYsrzwJahDq7cyjUo
         kA6JQPL6BNCKDckXIWH0i/zE7h0oM3RbsAOYqVqDr1K/kIxYFrVzdkXUJ5Qrth5eIHp3
         Fn4YrFaoVoRzUAnoQiJ4uJEqsvVPk1doqTmfoq1FZcp10YG3FrLIFWnWK1IWFEHdyu1Z
         a4s25yO1J6HrtMuHwe7reZcsnMjH0jcKRKLVBj7CqZgCiTTmK1LVpldlQQxgzgAJMOhF
         Hdag==
X-Gm-Message-State: AB4q+uHmi5cdxGJWKFkehCVmKN+2iZP0rzQJajoUpJLh7ogDHwuVlemy
	+fPtKEUJztC+JJbAQRKEgl96gS9aRoo/CDDD61o2Esv23MkhRMw13joC5SPISRMbiz5wJEq8KM/
	lojtvWd7o+7EYtS+9TTtPWTcW/KmiyI6dmvcGO0gFi3s7xrOfDV9epo/jYmsiOfw=
X-Gm-Gg: AZFdTZdaBEDh09AFLYaE0qlDZsH/TOSxxd23H/zVkzSkh2WFMu2hD9qMyfnJmeb67bU
	rm9OQLxb+WsvpFOPi/oWLXSEKxiyvU/buC84zW/vZEX79CunNMIu3z1u31GHJ6bPKduFPBTmzrr
	9zha0NCTwrJOwysWj/fSz0sW/UAIku2YYCWjMb1GbYYjJK+BbBaHhiiJGbVzONGDgEGT6I+nQOU
	ZeywQFK52XzZRG9/CXhK2ReYShR6p4Bj3rx4Onk9Dk7oe97/1V2UO/iMyrFRZD3j6dmuNr53YKH
	p+AyIq3LTitz3ZFyz7q5b3b0iMGmmlXxwYNeJjG2p0+pN1PUG9m3q2de6j+iTOQlcFN62/z7PIm
	RxHOh0OOkZjIe8Hc/9qFOUBHPgj5pwUnTH7OGeYYFHEKnJBsb2mVtEGRE87ULLlaV93vrH+8aKV
	tyPJAHurSXWDODK3WqzQ==
X-Received: by 2002:a17:903:98f:b0:2ef:e864:e0fd with SMTP id d9443c01a7336-2f58cb3020bmr55761145ad.5.1797871748099;
        Mon, 21 Dec 2026 08:49:08 -0800 (PST)
X-Received: by 2002:a17:903:98f:b0:2ef:e864:e0fd with SMTP id d9443c01a7336-2f58cb3020bmr55761015ad.5.1797871747567;
        Mon, 21 Dec 2026 08:49:07 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm48988945ad.37.2026.12.21.08.49.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:49:07 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 22:18:43 +0530
Subject: [PATCH v6 3/3] arm64: dts: qcom: nord: Enable PCIe controllers for
 GearVM variant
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
Message-Id: <20261221-nord-pcie-fw-dt-v6-3-373b2dc73f48@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871724; l=4624;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=1Uv070F6oNCi4l0ZUTmnZacpkOd9yojyCmbLbgLzLUc=;
 b=TWIgX2uIkfbl4AAF+br8wRhsRghafEIKSjhcOK2wldiz/Xkuzs1E+Kr+Ve6Xqw7o1MLApWj8G
 r5d6v5fsy9iB6Yz7a54UOQ/Pxs/OahHAl6zW2EFMSz1U9ycdIBfhynQ
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX+QCcwQjwlDJ1
 zL9P8AeoKXYlLRF9hmQCjoCCJg99EBZElA+bNlH699L/YHsfyUHY11ctBmq1R9S4OsmfkV5TLA4
 r0lvkb/JDAsM4MWGSbnT1GAGArQDIBI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX9tB6GCqLf5Wc
 cSj6Jk+jrpDxllgy+zt820g5THqVoqtlnjGn/aVdSutVvLcYPOWhbv5cLmmQHRsuKC+ClDkaWIy
 724lOBXvVa1HslnTMvLzpvUGIxurTr8v05RnKkR4bTb833yJXpKJh4+admdhPScTKYZf+u/9B9C
 HzuI/M+qmzBwh+vq75JfJ34bUMiE6z89PKxOkddx9Qo1F4a60MzyGFHVSi8Fk+sBsUjV5YXjG0m
 JmNkn67DD0Bls76mmYadjP062SUkoor9LlFFD1F69K+GfDGShrjxZqq4nTFrR5eps01Jdb9opLg
 piXE5vXdCOqWGfmJx7StdPc1nB3Ik1hU375Ikr0fVbblKOmRElob3YKYC4cyY0vR2sx7wGM+07A
 +6gdY5eAgOzEWdiNbKoUFF5D6HIpgCGQj1s6wxsSy7zK3xrWPD6lmN9N3gUSLsYWVq0xvZKkVOL
 E48F4rjExACwNQPgNMg==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b295885 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=d-EAOaGyia6xhvSxxZ0A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: YADko7xA57Ym5XNdpGfwhcq2jv7OO6mk
X-Proofpoint-ORIG-GUID: YADko7xA57Ym5XNdpGfwhcq2jv7OO6mk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210040

Add GearVM-specific overrides for the Nord PCIe controllers and enable
the required SCMI power-domains to support PCIe controller enablement
on GearVM platforms.

Add a 64-bit prefetchable memory window to the PCIe ranges in
nord.dtsi, shared by both the embedded and GearVM variants.

Enable PCIe0 and PCIe1 on the Nord RIDE platform.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
Note: The GearVM PCIe nodes override the nord.dtsi nodes in place. The
node names keep the unit address of the PARF register base from
nord.dtsi, while "reg" is replaced with the firmware-managed ECAM base,
so they no longer match. This triggers W=1 dtc simple_bus_reg warnings,
which are known and acknowledged.
---
 arch/arm64/boot/dts/qcom/nord-gearvm.dtsi | 36 +++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-ride.dts    | 16 ++++++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi        | 12 +++++++----
 3 files changed, 60 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi b/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
index 5514f9a6f49f..c528c7e07d64 100644
--- a/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
@@ -2098,6 +2098,42 @@ &i2c20 {
 			     "perf";
 };
 
+&pcie0 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
+	reg = <0x50 0x00000000 0x0 0x10000000>;
+	power-domains = <&scmi5_pd 0>;
+};
+
+&pcie1 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
+	reg = <0x48 0x00000000 0x0 0x10000000>;
+	power-domains = <&scmi6_pd 0>;
+};
+
+&pcie2 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
+	reg = <0x40 0x00000000 0x0 0x10000000>;
+	power-domains = <&scmi32_pd 0>;
+};
+
+&pcie3 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
+	reg = <0x4 0x00000000 0x0 0x10000000>;
+	power-domains = <&scmi33_pd 0>;
+};
+
 &qupv3_0 {
 	compatible = "qcom,sa8797p-geni-se-qup",
 		     "qcom,sa8255p-geni-se-qup";
diff --git a/arch/arm64/boot/dts/qcom/nord-ride.dts b/arch/arm64/boot/dts/qcom/nord-ride.dts
index 1af4117d24d7..3892830cc58a 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride.dts
@@ -45,6 +45,14 @@ &scmi3 {
 	status = "okay";
 };
 
+&scmi5 {
+	status = "okay";
+};
+
+&scmi6 {
+	status = "okay";
+};
+
 &scmi9 {
 	status = "okay";
 };
@@ -241,6 +249,14 @@ trip1 {
 	};
 };
 
+&pcie0 {
+	status = "okay";
+};
+
+&pcie1 {
+	status = "okay";
+};
+
 &uart4 {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..a877b388faa8 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -1894,7 +1894,8 @@ pcie0: pci@1b80000 {
 				    "mhi";
 
 			ranges = <0x01000000 0x0 0x00000000 0x0 0x40200000 0x0 0x100000>,
-				 <0x02000000 0x0 0x40300000 0x0 0x40300000 0x0 0xfd00000>;
+				 <0x02000000 0x0 0x40300000 0x0 0x40300000 0x0 0xfd00000>,
+				 <0x43000000 0x50 0x10100000 0x50 0x10100000 0x8 0x00000000>;
 
 			bus-range = <0x00 0xff>;
 			device_type = "pci";
@@ -1965,7 +1966,8 @@ pcie1: pci@1b88000 {
 				    "mhi";
 
 			ranges = <0x01000000 0x0 0x00000000 0x0 0x50200000 0x0 0x100000>,
-				 <0x02000000 0x0 0x50300000 0x0 0x50300000 0x0 0xfd00000>;
+				 <0x02000000 0x0 0x50300000 0x0 0x50300000 0x0 0xfd00000>,
+				 <0x43000000 0x48 0x10100000 0x48 0x10100000 0x4 0x00000000>;
 
 			bus-range = <0x00 0xff>;
 			device_type = "pci";
@@ -2036,7 +2038,8 @@ pcie2: pci@1b90000 {
 				    "mhi";
 
 			ranges = <0x01000000 0x0 0x00000000 0x0 0x60200000 0x0 0x100000>,
-				 <0x02000000 0x0 0x60300000 0x0 0x60300000 0x0 0xfd00000>;
+				 <0x02000000 0x0 0x60300000 0x0 0x60300000 0x0 0xfd00000>,
+				 <0x43000000 0x40 0x10100000 0x40 0x10100000 0x4 0x00000000>;
 
 			bus-range = <0x00 0xff>;
 			device_type = "pci";
@@ -2107,7 +2110,8 @@ pcie3: pci@1b98000 {
 				    "mhi";
 
 			ranges = <0x01000000 0x0 0x00000000 0x0 0x70200000 0x0 0x100000>,
-				 <0x02000000 0x0 0x70300000 0x0 0x70300000 0x0 0xfd00000>;
+				 <0x02000000 0x0 0x70300000 0x0 0x70300000 0x0 0xfd00000>,
+				 <0x43000000 0x4 0x10100000 0x4 0x10100000 0x0 0x80000000>;
 
 			bus-range = <0x00 0xff>;
 			device_type = "pci";

-- 
2.43.0

