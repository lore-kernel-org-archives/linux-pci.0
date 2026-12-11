Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985842;
	b=VZv1j/u64YueAExKb0FHongJ1S2vqr9m6HGy2m6QkM4o11F90DrQtCZVaAIM/MhJLmer
	 lxoHzatHs4/6lS8thTeaAPulpBWxkmIRl9r6A+WD9vJs0qlm1q2+oIW7/04ifwrkUIbbZ
	 IAfUbvnSNf6w+AjF73tHXxMoBz9loT0mgxkKDUplPgr5v4l76H3RFuv6gZLfWctVap4gg
	 ofB9psoXYohnoUm/AKHTBYQQMTVN0DbralThCUYvlQs/Obv9CmFiVQrkqH+cwoyFoHcnf
	 oU8LnuqYJD8LwcHW3I/aTFS0Hl0VufdrCgOH56m5YH39/qfZAmdwSD5gePrb+YWmGoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dm/9WzR5GDr0fvCa8AJyB0uKbZ4BpsJTnCVouRgnzJs=;
	b=39ZmT4UsXIGiuhkDkA8lravfmwOtbNeH67BqPbHdoKolYi1Flwi/gNUFGel7JXiOaQXP
	 tYHlVKWdLk8KcttAhV7UuUhIimrls8BIePqqPHNMaJkmkiXw7yZPilJTcRwuu0E3cxjfn
	 pyLfNIb8Qsgw/zx/EdUmt8SHZ6lj3Wt98dZXTw5ibSlKv/cZ1gx6f8ayeqYYeRyTOW0Ja
	 sXYGN1xmxFsMsWK5jTUXIMoJy71rNCa0wxZ2QkOjkIunmSH1u3NuHYbrVID/uISB/YfUJ
	 irfvSV2BGiAkNSw+5xFEeSLLEKZlEmicwnCGGj3I2dwlsloYDQInjTGyzBR1K3PTtfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMtrJFbV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPvqUfaM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD80E606A31A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 10:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD80E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMtrJFbV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPvqUfaM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qCQT3115219
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 10:44:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dm/9WzR5GDr0fvCa8AJyB0uKbZ4BpsJTnCVouRgnzJs=; b=lMtrJFbVPOhrZX+A
	S0HQNmF9TaA5ra+CevBxMDJ/nvDtcbAuBpOJq3gWEYpcecegTiAPrVnm7bSeaDoj
	ywl677as5PmoQnjt91ZRhY33KGK9CGP1wnbq9DVy2c+hC4RkYs1Oso0KOcHyPTRP
	BjWehSXCnZIjRpEn2GVUdEvohnxSrn+/MIxm2K1wWIfyQVfAQFvBtQYFA/ZbhVmJ
	3h8xpeYu5IO7LqzE4aYJF4WCQoQtrYOi5cf2mqUg3dzGFKRommu+Vb1JRYsmKeXg
	Ftihqxtp5Gyq+eJ08KGDaNTmBmNbmgcL/GEgBvL0ntlFsMraJ+mVlf7oTFvqHS/l
	lyntDg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjn9v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 10:44:00 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f02c63901aso8536515ad.3
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 02:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985840; x=1797590640; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dm/9WzR5GDr0fvCa8AJyB0uKbZ4BpsJTnCVouRgnzJs=;
        b=HPvqUfaM9pR6vH/ms6ewRgsfzFi+mgPJqvnnMC4iRQn7Ad5QfePk+ET1FnAWyPt41n
         QG+hr54RjcnBmUg/p0Gp+p2q3Cz1s8hUzxRqFaUOszqqjyPsbhgZA6Uu/b3jO57QYeFs
         kou3UuqG15wKzJ/uz43Ap0g6TPdPuEj2r/qL52q2/SaZ8HuQPhKHdHoKBPsjDL3jaGVe
         KJbWeQG6+D4zq9/e8muPG86WJwCqaKHWRZ5sX3nBKxfvCf3vRh0MBGspy1AmXNntCZ+g
         rinO8KOPtXgqcDcM09oqKx2T2fvCC7nOMXWg1LuGSI0/axbwtmk6CQnSCSAITbahGVWs
         g7vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985840; x=1797590640;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dm/9WzR5GDr0fvCa8AJyB0uKbZ4BpsJTnCVouRgnzJs=;
        b=hAPZ9MAgjPSodvkEsfKflaZFFaL/uoVMVP6nNwTRohlNffvpS6LtAT57KvWDheP0tx
         C4/onNTYLNB30ZhXbwZiGvmI2rI5Ncct1oNHavtw01xbC6N9/Loyx2jIqGUp7gn32US4
         vJJbCBVrnOZVZYwgnGkEqrFUIS5Ic8up5aORfx4/0ClGn3XY/h4QOgY2CJO8hTXfVP1f
         d4+SiIUTz6Z2lN37xwEdhofQGWjyMl95s0YA5zMBMDHXYRRtPuhq9HqV37AxGDzJmGMM
         RhEMc+/yVGXbS9zmNvdI0OQ7SnBOplg0Am6FLdyqT+NWepde1pGNvhgZp+n29mtW2+km
         iBaw==
X-Gm-Message-State: AB4q+uE9YgWoUiaWvO5pMpptj9Mzv9DvlUyakx+TGEfL1bLxddcXWPRh
	Idq0PAFr4IctkDDkFFHUUU7E2BJFvzHETG0Dkk/vGYkjjoomSmYb3zBGVvV/FrcC675hJ6qRlvL
	5NVzEsTFn12l8sX8fnQlWjrYM6DVi04zrtioCordWgpfHp7QEG+38H0yNcv+wKLE=
X-Gm-Gg: AZFdTZfwbCmPyoH2tym3m/ODtArP9L4dIks4zQQNbVrhoAcKzlffRgKKxlR2UedHtBA
	je8AVHTpSZ0SCyYb8dVz2IETmfld3F+xMLw0L0qnTxsxepwh3Ll//0ojgrWrfTvoHbvFbNTKNVS
	VahzkFReai5FU0tZhj1boGKkj3Wi0KDa6XBegJNnFIbQr9cULMLx1jR6TAOzxbi8EnZrnEhRng9
	wNTbwXVTGGBQIX7gPzcCtqHC6gsImgLyf83MeecInOz7YpWDr6jpm0kkrMr1yir3V0eZdEuLVWh
	80IAjz87sIuUoS24r8m2sFKGL3SLgdI0Pr3/qEV7UYoxuoel7pxqpkZ1EJ5llTadyu/OJIKuD0z
	wXJr/N/69JQNu4WXJSh+j4o3RXfzSSfn0VtmANa6rnuC2+D9I0vy2nYAiEgWuXNIkFBAwtIlqrP
	8w/J6SyWuJ+8vcfU96PA==
X-Received: by 2002:a17:902:e741:b0:2ed:101c:480a with SMTP id d9443c01a7336-2f47bc3fc60mr23380375ad.37.1796985839844;
        Fri, 11 Dec 2026 02:43:59 -0800 (PST)
X-Received: by 2002:a17:902:e741:b0:2ed:101c:480a with SMTP id d9443c01a7336-2f47bc3fc60mr23380215ad.37.1796985839364;
        Fri, 11 Dec 2026 02:43:59 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ab420sm14648575ad.61.2026.12.11.02.43.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:43:59 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:13:15 +0530
Subject: [PATCH v4 2/2] arm64: dts: qcom: nord: Enable PCIe controllers for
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
Message-Id: <20261211-nord-pcie-fw-dt-v4-2-f32bd46fb9dd@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796985823; l=4623;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=wXioOEDCnWqOo7Icu3J1WAKyjfngGlaHwnEkvpl8YUU=;
 b=CUt7UNbXK/+GoEILtKmC9nN6jIYBvG8DPFHhbb8UnH1b+ULmP0tDROSJdnfPUn3Tkubr7via/
 MHCabz/IwUcBnDJ0/6ai4LJw64MG+pUdJ9hvZH+i9LQSEVBwrvh+7Cz
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX7XoOtXVEda/h
 b+DeDvU9lYAaW4XoWcS5maP830YQuNbNRd5diicMZQTzTyE3A65JoGIfxz3oRzYfME2oaJJxVSN
 WMZ9lnKqNqhFTyEMeNHQd76PtMfVHfw3lEjMnkU98dS4AgB16PvIdIcs5XVi8PrpZxAj77mHtso
 cqIYjN9lQqb8BUSiQQW6TG8jv9PNdO30DnxqqfDQEKWOUts/7xSjyVz7Vt9zY6IEVrBA21JG+hY
 fKzmRXaJxtA/t44AbiBP7w04uGxDyYZSuSzmLTHZkLFBGvwRMpP9I0dZgZ/ZFHu3+y1a0Qaycfj
 p929NGzUb2AJkemaR753OMJDGCVvc9EVYdirPUYwqQcHVW86N8Y+CKAwzAjdQ3kWw/NmqUXp9tO
 lwVFliRdJ+Jcp9bQppfrOjpyaSxmdL+4N3rjjq4LJhGO6y+mYAgAY23/x2XoMUv3KpjsJBqYWJ/
 ibkLnAgXDnenRZCO1TA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfXytv4lht8KD9m
 lG+FY3g95vK50OHvDuHVCh8TZF5OIFHytTQQtWOQaZG0RV1BCB/ak00gYBs6LoM1bxbg8ggbU/J
 C/JZq2BMZW/I9beKQJiDG2bbxHp1nQo=
X-Proofpoint-ORIG-GUID: J9GLFey9op0EDJCaRwDrn7QYOZMuguPJ
X-Proofpoint-GUID: J9GLFey9op0EDJCaRwDrn7QYOZMuguPJ
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bd3f0 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=miBUnQUdkwZbh1AYBkAA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

Add GearVM-specific overrides for the Nord PCIe controllers and enable
the required SCMI power-domain to support PCIe controller enablement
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

