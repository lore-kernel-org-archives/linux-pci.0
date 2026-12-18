Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608607;
	b=4qRVF6KQI4F85OOvW8SzJNUQK4LKUSBg9od739q4itDsqcwAr15ibuRScoL3it6nqCL2
	 dSLCalhHGXROgZXxK57gxroW7WouTxU/hq2FaOW/8Q4ROK5zrxxZQrQgH9h/38Rzcvp3K
	 FzFRRfzz4189fpfsV3cBr/f9MysS1ftA4UN0jryiDaYplniARSMkxIAzJFoi6KYRdabaY
	 QmAJ9exlbS0JPsDg8WJEZZ7Cmj2IvbhSgmJAaUKKPNGGfRIP5VyH2qVgB+BB1kEtDFzf5
	 7Q9BhV5OYpYtHvRdjXSKiw5mZVDqYN6XOtGGO34/yLUPkjCt7ISDDLb90zRSwCVcuNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608607;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=;
	b=douUjM5n0CJxjoFUVYqMXWiQErTz+QD1d+0Aa31XHXsmQjNJPM8ZYxx3TcPqmOwXBXF7
	 cZgTwhBbQH1yAYniMZTR4lQeHK9IOO+bUtXEfb1GKiTLFNlwO3N4Toe/yr9TmOmjERVV3
	 jUmi3CqlPcW6N799vEdXYFCMEWOk2y2ZurR26gao481W3nSDTjbRzDkU4UnpfvP3vVtZ/
	 5j2IzPtv74sjOvNHUE+13GxW0hrJJotys2eO5yHitueq7FMIp60S71iUwlFxOYpmhF7ZT
	 YGBCcYO9KZEIFu+ogQr2QYuB8AFafmqn2jeYe2YphUxCVfWTID/ocG13FgvSVHzjhAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zu9B7qL4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ra/LskqP";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C725606A32E
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 15:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C725606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zu9B7qL4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ra/LskqP
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEblgj4129482
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 15:43:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=; b=Zu9B7qL44tIN4zMf
	G4enuMhaW5i/sXdzVNKBVHoaMQlFn4o9w1RfqCgma9MiR6jxKqb050H/ROqESSvH
	SWBvGO7PUJrMMZXHDOS6eCYkMcbyr6yls2l2MPx3c+/kAWqUdmo6PpoMrtZQiVVf
	bhn72zypDtabQwcefgIcDltMDQ0SZL4dzbg3YubvMBHC0Gzgs/yUwefQrRxn0vXH
	UPJ3sqwEhIFARTqAaKJkWQkDIMEqMUc1W/ChRvXMT5dajRJXelzNEi/YQTkEVN6d
	jEei0swZVxzugOV9gDGLC/TGjM4HKQHh8jPEK7lN11ONUByVDeHlOHXGOflDAIV5
	6DtY1g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyeaa5kd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 15:43:26 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2283d705fso542261b3a.3
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 07:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797608606; x=1798213406; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=;
        b=Ra/LskqP77K9RO2su/72lizxSDsAYAKL2H/fJG0PFgivT2ic3ffx1VjMeJpUyL71Hc
         nDi9ieP5/Z5udF2ydcEPQYISikkMX6eFkom6q/YXxzS/hUiwmAnFv+b4mu31ELt6kPCN
         y5s23xX4WVIioC97gFUAoYFsXyy33g0ufJOddF1a+/eR14GcFmWgFHzG888SxlL6VseK
         cqJwBOma84adHGKpQ7Leqhej4TCxroIe/hv3jvVzEoVSPdKPtgA7XnED0nEhQtlre4Iw
         TuVyRb3LBKVpMVmGPhyNJLug3WFmzZ8NC1EolYLqCZ9OARvsqxqsq/9MvwmKpyNnJzp5
         OqfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608606; x=1798213406;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=;
        b=2nv+8FiXK/QNr7e3AtBVrBUY5tku71gGbxTNMSQtwCj/dBQynbfWkGIP3XB/Tvq/a9
         7PY3uUMI6zziKFRoOzbK66kLXg5V8BL4LCw0TJVbkpuPF4zuDjr/cirUA89AoO0if43j
         r1XXM1yBCxunBP7xeEWMEN5xmCEB7C0adRjR+lmhI8sfrIOpuafEji/FGns4FPTCDOt2
         A11x+meuHPKyGt5c3IQO8rpeTXJb7mCSy/of9chUZbcUJ28ID5/Yqd++FCnKi/3BZ5xM
         heGyH75jhWX2zxdSmWrj7cJUJ+RH8RdIP480lwvmUkJ1XMjsJQKz+IrkwPcFdkcQze8t
         SyFQ==
X-Gm-Message-State: AB4q+uHvHjjhW6L/MvR/mz8oy4Wn3feKO8mpOnyOtD9m3ibF9aJ8sBFS
	jXL4HMC3dmbQY2FX76rrtStHtGvplTIckCmYLUIeUCu4IGVaZF8zahTr6CRp04qzylMsPLNZraZ
	1UyRXGGrFyNWU3staZ9jHcHImLsmk0ijkZ3jX2ug703bSVz0fCHIBy9VHmOahS9M=
X-Gm-Gg: AZFdTZdL+HRMrxgbtFrvKf8N/aoTFg8dFG4nH6OWsprnzU6dtK/oQ47Yg0kznUHZDge
	FDGfksertwngCtT5pvkQQVkcBchT5j3RNLYryyIr+RozEQwayjXRmeRGEy5P02S39Q3F2siTfp0
	0XaSTCzb7c1/6db9KnXK4lYuW4/QTVDlduE53j7JsWyvdKR/bdUZ+vg8agVYUM9AwUCZQ9Sq/hl
	gxDf9UPE3eVBwKusXP5Qcjth/ctuHKuH4vIt9/eucQjHd7UjO6Sp/fUL6ekhUt2TTwhJ/RPht+V
	u/l9cO4fG6yq71Q+fbWU3HZb2xejA2isOO7IFSYa7UPuXQBDGFeli2pcsarMGdIiPX3ukc1hlBW
	WBHV/irchFY+GS5eDBuVLcPBYz7KGbHIP2NN8AoGJMkhlKykEWr51V5Zz3ciSGITc9kbhQAY5K8
	OtMwetyTV2+uQvtwJYjw==
X-Received: by 2002:a05:6a00:460f:b0:8f2:3b32:669f with SMTP id d2e1a72fcca58-8f23b3267c6mr1253325b3a.6.1797608605579;
        Fri, 18 Dec 2026 07:43:25 -0800 (PST)
X-Received: by 2002:a05:6a00:460f:b0:8f2:3b32:669f with SMTP id d2e1a72fcca58-8f23b3267c6mr1253290b3a.6.1797608604892;
        Fri, 18 Dec 2026 07:43:24 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c0b2sm11012414b3a.4.2026.12.18.07.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:43:24 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 21:13:02 +0530
Subject: [PATCH v5 3/3] arm64: dts: qcom: nord: Enable PCIe controllers for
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
Message-Id: <20261218-nord-pcie-fw-dt-v5-3-972d331ef5c5@oss.qualcomm.com>
References: <20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com>
In-Reply-To: <20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797608583; l=4624;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=1Uv070F6oNCi4l0ZUTmnZacpkOd9yojyCmbLbgLzLUc=;
 b=EdxHiqGXMyofnrmT67oZBLe4NgGIbP7q4Hg3TNdDBS6uvURefY7uTL6lyFJ1oJfgZ9GlFMB26
 81MqXEca3zvCppnicSR9zGrME/pgHGNnzUpxzlLuhWred2xdgSBWqmm
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfXwEudFQhFMT3G
 D94nQavPyjndi1T9q82s7lcKTfdEbrOE8bJ/VLZ5j1sMXiMltyIt1ipDBQlrADqQKRVOeovqE9Q
 cHii0naLk7WuI88A+uCDTotsZgcqdDdpe8bFIRI1fB4uWYwLlBP28wicySFGYNeZxNJWxqkoJlX
 SSSJl+o5E4GCHSUUYbL5c+FknJEFpWnm9/gcQf0awe9Nobp8//pa2RWGknPy+SHAiu+zuTVhJLX
 xg5CzYf1+2j2C/5XsGhOW1DhPsEARBttnb4Iq0Cijade4bG+55g8Sk3gSKxa+jQCB6CUBlm0oTR
 Xvn+s9ya/POLjGYGBJlIPnuPAxP4yHGFxziSJuTIf0WVGeK9bSBDlVCfpJ0vyzYl2MUsIurNA4B
 JeGlFUt5rzJgV2Th3xzo4bHWuILq4kbHJMN8CBEyN4m4iIqFCGjREzRIujlFGwBXnMwfffx0EQf
 e6FYG2hG2ZrJ83JioYg==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b25549e cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=d-EAOaGyia6xhvSxxZ0A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: 0eB9REiU9PpMkBBn0aRr7sdl-L1ngP6l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfX0+HqnLjQxVMb
 g4M8tjYcFMJyh1stkGrHDP2sbzXgrp40LyocS/VJavBzZ8e3T0stsdd95iw1s96GuMFw9dt50HS
 BZp0Q0JR4w85Rfnaq4Csmk+XP9EKQAg=
X-Proofpoint-GUID: 0eB9REiU9PpMkBBn0aRr7sdl-L1ngP6l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180062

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

