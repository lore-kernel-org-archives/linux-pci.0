Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042185;
	b=dGj9EnrH3lTcDujGsd5lgOVse8s4p5FG2XQ3VCgETBaIAf1vQNPhSF72ez/kVyZ3Bwl8
	 PNRon9hVFLsLPMklhubWVlfBaTpI9zE3lNQ7V78jUJu/ueoo/BwSc9akgmi5efW3PBkNu
	 k7MAhtt1TS1TX5y4cHXlyZ7v/jX4Q2iqLbxhIJfbDe3jLnYH6lMWtS5EozT1NwQHdAc/9
	 Xys2nfuwMABLyGtVM5FROqBr7+4Vd1y8N55LqjPRRk+Fr8JCy7ZUlJecbP2qS/yL9Apjj
	 Kt4n9A9+X6hEaGnuKUGFesNwxfwdJ1NdsWgJAoH+Qml6F0RSRyqnPREszVzoNfn4BkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042185;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M/fZ0ePKdNC8OvcCpDuvsmeRjw2dAL87pAvQCh9eSig=;
	b=iH4xiYbgUAJgvnB2Cz3y510uzSBhZx0Qp+2ys98vsRQYlIbrLLmkO8Nq8WYDFWaxnMa/
	 yQxNsxiQ3ap8i893WVoFBpz56ROIYS/Ajb/e3KsnFosPq2LvBg8ZpK3ElzSvW/uZwNcKw
	 JYyUOlX9YMOfbym+JixlMI6PoXSNSq3r9zalv+o248fL8Rw2qbzrMD6yolUPzoSAuetaD
	 /73H7Ilp/cyjdnUR9vwpz7RRoImMpTXYzY6aeOKoAN93nvWZAuEl5gAkn7dfRNET/YqX2
	 BrzF5r4Y72LmNpUonY42MVgi4L+tR6pWB9ZbToUzB0XCM+fTmzGcpvkooe+M86zl7Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aPNkuj2O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=faRzUG7X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD09606A31C
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 12:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD09606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aPNkuj2O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=faRzUG7X
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VC2k3018291
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 12:36:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M/fZ0ePKdNC8OvcCpDuvsmeRjw2dAL87pAvQCh9eSig=; b=aPNkuj2OPbGgKnSP
	tLEk0zKqh0KQF1rHtoTeXeoh3K7hWf190Z8HJg3NFWGiKjpS5SsfxdAaThf4zc66
	+HCUL49EBSxezwPrdaLWU+JJ3W25UTWgXXd2thGuir3zD2pA9+pERGWBfgij0oSh
	KmtbnqtLnNjCjFGr4wMXonmZjg0YKmlnmsLiAuMU4iSJgwYjIfSuOhbId2htCfOS
	JdgrjFQb+0QFoTtxPy2SXhYia5MaIdv7iB125RsF/tuAysygoZ561SqPoCn0rqh7
	UsxC/VwVa0Xstqn7cHU20/d4d4/wAzi77BpsdiiaKERUrnaN5pi7rtmQ1UVup8pQ
	nLhCvA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qphp4u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 12:36:23 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso7727875a91.2
        for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 04:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042182; x=1796646982; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M/fZ0ePKdNC8OvcCpDuvsmeRjw2dAL87pAvQCh9eSig=;
        b=faRzUG7Xp0IcKFG5p0fMVuJzc90OHiwdBOS3fLreTFScy8NY3Z8dG0y1AtJuCHVzVP
         AX2k99zrhVDWtatOLwgyT3rnkhUsmID9VfiJaUnc5cwSHgNxdrXYWSavgM7DhzoTJTrG
         n8kaqyLXNXXawlPrP/mwsVo3C/yRWBGdKtsOYMoxK/E/3BP0yBY8jnJZsQ1SS4wht7iN
         w3gPUMA27tK1lu+ADLPRX6KNGt7LCjNWUZk/pNiZaeWQsX9DpZrXuhU1oCX5tMJNi+i6
         jI0fSG18FM6zXze03Vb0OWXshiRNSOlCIBelp4t6EVGzQ6AsLNby9gkTvQneYvPUaU+T
         gIpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042182; x=1796646982;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/fZ0ePKdNC8OvcCpDuvsmeRjw2dAL87pAvQCh9eSig=;
        b=u47wT4ly3SJ6J8JeGivhw9R9jPR5Ig7bUaZk+WO8bNr7F9iqWg0vTqSwBlci9WCFGi
         65EMORBYbFT+Ju1pqNK6yj3CxqEdNcTIZHN7QMHJEzxWT/kSGh+hOTN5u4M9Hnzhib9L
         QQJ1QjuGNwevKSwqgh1dN0yEix12H3vVorpaoJe+ejuwV6+bttUagzdw+fGIagDf6hDW
         kGtHOmbLcI6d2uM5YUTr/2Ks2Numr1EvD1y2ESYBj2I+/dZc9PByBaWiVpQxwy9NIvwU
         Xoe0oKpS3BpYxAe0D+rUJQrzN8pkmmC1A06LOQuQRTB91SR/JSXRl0CZ6diUbBWkNiPq
         LM7Q==
X-Forwarded-Encrypted: i=1; AL+hErGoK97k+I/ooe1KlMHJW5Y1wTq6PcnjZz28nvuWRIUMhoyG7qaSIDLVACd7flfnbuswyP/gmQ3SU8c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sj5zZxI0zweUkmFvr/grJHagbDitkuHjfbfwXfZs1nbtd0GlZ
	RcvV2EnCyRRmFmwUuikG3l3b7rHw0t2WqIMRLJVO28Gam4OqIN20gl7dI6ra/9/r5XReuJ8naNW
	kO4PtSJ7RpBjTstiYxMU/ngm71ktiNR7EjRGCTeol1LSUwRz8/l+PMH/WwxPCDG0=
X-Gm-Gg: AZFdTZcu9pJibEsc0mMdN9Qwb/us5iHYEvc6ZSk4XAeTUJAU7sQK6/RritXKrKV7YjH
	DrPvN41ig4TOCkMIJUHyZtQpoT2VaINxMBA5AOY1O1XO+WRY3OJjoLIFjR6lxgSHnMpQ/l4fSAI
	DuUEbzVKe9JKiqY7JFROKI4jPQSRSaJ2rx3MWwp9Nkumj+/kVuKlv0i8BfbdsvZNOpsBqglOXxr
	CQNPsIoB7x/7q6DoWdhJN5wHVz5zER+0RRS5brqD1tRHRVWq5cCuIN+pPi7cenP3CYLkmiN/rXm
	pE3+lhMsEPe4ceJLLRsZsL8NoDQahNdjESOaQMBiMSOciNrQLFn4WWKlvXjXE1f64AXvuRWZ1xX
	03JKUyQxO+I615pcf4bkZuogFvqOaPygwuKVTZz4YSbDM1sCHqh0UsVU8Y+zrPiKQ6jsL5t+h+P
	8uRfvFlT4=
X-Received: by 2002:a17:90b:380f:b0:3ad:1da4:2ddf with SMTP id 98e67ed59e1d1-3b41cb0cae0mr29537190a91.51.1796042182269;
        Mon, 30 Nov 2026 04:36:22 -0800 (PST)
X-Received: by 2002:a17:90b:380f:b0:3ad:1da4:2ddf with SMTP id 98e67ed59e1d1-3b41cb0cae0mr29537165a91.51.1796042181821;
        Mon, 30 Nov 2026 04:36:21 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25665550a91.0.2026.11.30.04.36.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:36:21 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:06:04 +0530
Subject: [PATCH 2/2] arm64: dts: qcom: nord: Enable PCIe controllers for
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
Message-Id: <20261130-nord-pcie-fw-dt-v1-2-117d03dedb1c@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796042165; l=4221;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=zpBcya9bqjoSz0sUJhiwfAIRpuf+Xu7HARDRREeZElo=;
 b=8XoCq4PVae6dUVGEu485cJay9eZM1U14/SdXpVIG46ovxYdrmxJAxVIKAn0pUZLJ7ZH/bFv2l
 H+VFY4YAWqzDcogx2RM4rohrIUqK+j7hReh8JlL9zGflw3YDGP6/5sJ
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-ORIG-GUID: fm2-eUNiMN_fPsUdyzC7Ph9Q6-26Qu6b
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d6dc7 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Dv8W6xrcSC06CWUxo5MA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX31bpXEvEh+7w
 kRxvnHYXywyVFmRg0eLRuiK+Wi9VadJBpzdXwYL/ukyuVl+Zx1l2Q6f4+Uoz/Y3giSumUIAOnZn
 9JksrqOzXgzRrsCj1EgxHexPpXxkXaI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX6b7jlLt1iJje
 IZz7FDREiDlwauZxeqNngEqZO5vTEiyZrMhrKqFXkkVe9caVpmPOWQEd8mBB17XSZ2LmXAZn2a3
 KjgolMsy6ayZ4pkuWcjKdAPIrXxYdF8nRiPF0MAf31mVpfQLREHyVlPY4+Kystd47uVfenxSs41
 Oo2Jz6vNKRYLes/2rVaIaGFZ6TWr0FUm/ccsAEFp7+nAtD4o7ffEOvtkVg99mrzGS8lVsJCXZtO
 xe1k23xO5CVXbl4ez/ZYzoWEdr/wT1VyLhw+vvlCI/d4qSLTCQTd94JGmmzJj67OCwcu206uYbo
 2aqqrsGtJgyKVCnPWWQhnbptlkgv1JpXQa1vLtCh97UZ9LD++/xVdExnXbp8rRuuMpik92EFleA
 /cllWag06/UHjEbj1felZ63XlseQGbib4eynvXd+Gdwty3i+THy6hWB9RKtGNTAzcbsEmlW9rjO
 +vigYZhvgYbMc5Ob8xg==
X-Proofpoint-GUID: fm2-eUNiMN_fPsUdyzC7Ph9Q6-26Qu6b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

Add GearVM-specific overrides for the Nord PCIe controllers and enable
the required SCMI power-domain providers to support PCIe controller
enablement on GearVM platforms.

Expand the soc@0 identity translation range to accommodate PCIe host
bridge resources that reside outside the currently covered address
space.

Enable PCIe0 and PCIe1 on the Nord RIDE platform.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
Note: The GearVM PCIe nodes override the nord.dtsi nodes in place. The
node names keep the unit address of the PARF register base from
nord.dtsi, while "reg" is replaced with the firmware-managed ECAM base,
so they no longer match. This triggers W=1 dtc simple_bus_reg warnings,
which are known and acknowledged.
---
 arch/arm64/boot/dts/qcom/nord-gearvm.dtsi | 48 +++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-ride.dts    | 16 +++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi        |  4 +--
 3 files changed, 66 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi b/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
index 5514f9a6f49f..b71f48e09d51 100644
--- a/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
@@ -2098,6 +2098,54 @@ &i2c20 {
 			     "perf";
 };
 
+&pcie0 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,nord-pcie-fw", "qcom,pcie-sa8255p";
+	reg = <0x50 0x00000000 0x0 0x10000000>;
+	ranges = <0x01000000 0x0 0x40000000 0x0 0x40000000 0x0 0x100000>,
+		 <0x02000000 0x0 0x40100000 0x0 0x40100000 0x0 0x7000000>,
+		 <0x43000000 0x50 0x10100000 0x50 0x10100000 0x8 0x00000000>;
+	power-domains = <&scmi5_pd 0>;
+};
+
+&pcie1 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,nord-pcie-fw", "qcom,pcie-sa8255p";
+	reg = <0x48 0x00000000 0x0 0x10000000>;
+	ranges = <0x01000000 0x0 0x50000000 0x0 0x50000000 0x0 0x100000>,
+		 <0x02000000 0x0 0x50100000 0x0 0x50100000 0x0 0x7000000>,
+		 <0x43000000 0x48 0x10100000 0x48 0x10100000 0x4 0x00000000>;
+	power-domains = <&scmi6_pd 0>;
+};
+
+&pcie2 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,nord-pcie-fw", "qcom,pcie-sa8255p";
+	reg = <0x40 0x00000000 0x0 0x10000000>;
+	ranges = <0x01000000 0x0 0x60000000 0x0 0x60000000 0x0 0x100000>,
+		 <0x02000000 0x0 0x60100000 0x0 0x60100000 0x0 0x7000000>,
+		 <0x43000000 0x40 0x10100000 0x40 0x10100000 0x4 0x00000000>;
+	power-domains = <&scmi32_pd 0>;
+};
+
+&pcie3 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,nord-pcie-fw", "qcom,pcie-sa8255p";
+	reg = <0x4 0x00000000 0x0 0x10000000>;
+	ranges = <0x01000000 0x0 0x70000000 0x0 0x70000000 0x0 0x100000>,
+		 <0x02000000 0x0 0x70100000 0x0 0x70100000 0x0 0x7000000>,
+		 <0x43000000 0x4 0x10100000 0x4 0x10100000 0x0 0x80000000>;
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
index 56778dd444e4..1841cc651c63 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -1034,8 +1034,8 @@ soc: soc@0 {
 		compatible = "simple-bus";
 		#address-cells = <2>;
 		#size-cells = <2>;
-		dma-ranges = <0 0 0 0 0x10 0>;
-		ranges = <0 0 0 0 0x10 0>;
+		dma-ranges = <0 0 0 0 0x100 0>;
+		ranges = <0 0 0 0 0x100 0>;
 
 		gpi_dma2: dma-controller@800000 {
 			compatible = "qcom,nord-gpi-dma", "qcom,sm6350-gpi-dma";

-- 
2.43.0

