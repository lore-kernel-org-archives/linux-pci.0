Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129710;
	b=GaaQoy1sKr1v1zTEc3Vk8udyEC8LyHfhqhiH8kqAYhwrOANZKyNTRUHDqBfm0Zik39+h
	 qFovA4y5peQyv5q6W4xoXRw+1OTzKU6+C+iiS/Y34a/YD6vYlprkqn5frKniSpmYcajTN
	 I9FCqO8FS5PrayTakITjZLwf1uVSbOgLW1t9xKMpUYGmMoDw26NdKfE6/vVL5t2UpsKrk
	 mSaawCx98B5JZK+Ic8mbZw9WAioCB4OS6f/wcL+IYn3lUUMrbOukGvYl13gW30csLm/cc
	 Z0q3MqgKNLCXMQYv6ZoKQ6Uyj+s5GeQ6fND1K7g5VXLAum4vbLqizIdPimi2o7w0oPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129710;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lyZmYzidcYOQG62ruA+VqQrB/lAQgmrCy79lrQnnzYc=;
	b=FQExk3B0DDcjSiXYmOwby3glGBaABD2Jo2xu7cRN+HOPny4Jl2Qvd5HwkJkrKtBSjqCc
	 UGpDOFL4hnFWVrgZ5xH4FSv/nDAi7bnnuXHyJXv7DuKTiwFm1z8paUTgakSYN+SAD5WIy
	 faqaLH1QPMOxOveMEUSQf8EJePxj/XxnSLx9/4GeK21T7PhcBmdjskMwWxn3eCuP0InPO
	 88rihhQMzCP5+vqhOQIHoldQiULN+SgQVwmc+Nqj+Tc6M+3mgPq4NEOhrADAslW6RynlA
	 UdK9rOYIvFWUQqX3q+0jJLSXocOLnI3aU8O/ZkjnKa7jhsAkjf/9ZMUuhKrQXfJeGVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+g9naA3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ibAxeP82;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E49606A325
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 12:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90E49606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+g9naA3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ibAxeP82
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1ARW5f3032823
	for <linux-pci@vger.kernel.org>; Tue, 1 Dec 2026 12:55:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lyZmYzidcYOQG62ruA+VqQrB/lAQgmrCy79lrQnnzYc=; b=D+g9naA3thUJ4js5
	1QopfeTBY4YkrK+b0rDbbvOJLj4cb9mOl8VKHSd0ztNn5Nahcd48wRlxp0Mh8A74
	2rTF9jUCN+qQSodMibBHSSIYmR4Jag9a2YZkqTS5QQXVqLfc3k7i7CzBTYe5c58R
	fWh1zKavKakGYswdeC9wcCouARLPEUiTI9qroc4EK2ZB5Z2Ff9hCzgZfNe1dCzFr
	xD4QVWY7L6ZTLp5MwyrLzv25PIIo82HAJeDgAZ2OYeFUMD72QykBO3P9yd58i/eO
	RfJ6kEw6+2ObIKTnuGSqyCVj++TW+Ik02uNEoGPNLVUOEBY4kzoBzEQGduYXFjGy
	M86J5w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1h78t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 12:55:08 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3ae19907a31so11616631a91.0
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 04:55:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129707; x=1796734507; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lyZmYzidcYOQG62ruA+VqQrB/lAQgmrCy79lrQnnzYc=;
        b=ibAxeP82R9S6xLhLgJ2zTOA1D+DpcYiwXOFV+C/SElBmkcHkAHqC/1rGNap+B7NWsN
         cIa2uxHuxbf+HCBTXJ8Ntj/KFiZs9E5Jb8lvgbfmdv4yThYXu377wgGVojeV/gcBLAkk
         YW7HBbK89KHo0U07FqIlryQOvmoZRiLlKYqgk1hEO9xR40AZlpS4kZ6n5vdjOURiYsVd
         K6fi2y/DKn4UJ6h/NW2DFsYSGzjIewfQI2drEOlvKmtTA8lOvY1xtYySG7Wec78xwXB2
         M5d4aFFnbdeIcdjYETp3dJ77DAG/Zxxq/B8pVdeeVg3qb/JXKZT7+pju8YzT0J9q7O5V
         m1SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129707; x=1796734507;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lyZmYzidcYOQG62ruA+VqQrB/lAQgmrCy79lrQnnzYc=;
        b=glEyB1AX/TTqHunCCCP+yLNlfpMFMGkYVoxUAyvErsv86BaS3Gqn+nctkweq+K6pVF
         pxgh0LGW2ydiUBviKLMAzH25If9CJoa3mmzTEiHgv5EMWrXeTt0D1/tupBkOUWm2wBCn
         7nc+nJ9q4xG9L11F6h9ZvSuTVp4+Hkwgh1kglkR/ComdU98SvUtMN1dGHyCL25uN3K/A
         Rhhc2m0XrJlmrlmE3ohC7fUphg4iWVnUTCPWIaVwSL1jBgt7U2pfu3odhQpoXw5VDzI6
         6OpstBV9paZM2JZiVz/uRWf9hstQCBmuQqvBHYN9+fF7fPmXuXAZ+bXzI6pVcGlXWl0g
         jVlg==
X-Forwarded-Encrypted: i=1; AL+hErGu6CbegrzfAvWV4+4C/d0OeTTVUqUx/233eEC1Y0gytWE6BUHkP33muwFmn32BkXewRcpo3bJmxVE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VpOXKj6hscwORk+vIR7k1CfCvnWihjYsZ9GD7h1yZSE3o00Q6
	hnZQ5mJDmwWItCvGpdCgdW9vrbxND9VoEwwJbJrRrmGXI3DDLO8L1OPrPIm+IpHYLbqFgp0UhHI
	3WLZtAoJ8C7NTpr2H2jXw2EHH20OMRnJLex/HhDnR14tJpeUDLZl+RXylp1SyCsg=
X-Gm-Gg: AZFdTZeC8sbJXloa0IvtrEs9lO2RJtuiuHLp2gaBtu6zsM1fHNZoGpMSnReYuC/0rAa
	Dk8D1zohKzGCexYiWsgKK+r8cUcdYYax1mKWHsyQCW7PMQcuR5SYLtH0if2FgqXVZvZDKU+Nav8
	sXx/KVHEKnZdHSqwrN5u3/RhzYF2AMU6qm9MkBOOjojK2ZtH6yZNftkZMRu8uSxLEpU4jqbMqTP
	L3oZqUi8NHdtZu4KS1vBoGM07PuY3bldd2BymEpfM+iATp3dqyrWUfzsx/SL8dp+PVpiLZsjmkZ
	Z94+DO1k5Uh6Xke0U4yda9Y5Qj2Y9K4uQS1iH06l+YcXDz6CZmac5i3S+b2JXUVqAwE8VXiL3qc
	JQkXaFSQUb3P0Z05prGZgihulnDj9y/azZPo2x1tRJIDe2duYuXNQhK6Ken64XGIGs8H1MZKrwQ
	mpHOU6zEQ=
X-Received: by 2002:a17:90a:d2cf:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b41c8e0507mr24296588a91.8.1796129707240;
        Tue, 01 Dec 2026 04:55:07 -0800 (PST)
X-Received: by 2002:a17:90a:d2cf:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b41c8e0507mr24296565a91.8.1796129706594;
        Tue, 01 Dec 2026 04:55:06 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb1b66sm59601135a91.1.2026.12.01.04.55.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:55:06 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 18:24:48 +0530
Subject: [PATCH v2 2/2] arm64: dts: qcom: nord: Enable PCIe controllers for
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
Message-Id: <20261201-nord-pcie-fw-dt-v2-2-fde9a08b1385@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796129690; l=4221;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=dHQZNza4RVuaxpAo4zZ8VGTt4xcGRlsHtdtTBjlZ3ac=;
 b=12MZZamPtGjfsTgCtZRtMUfiHmw4+xaRiGn3WWcuyGm+hiz1YP+TxkpaYYydCStERDzuWyvy5
 GECtfzAZKMLASg53DOr1xQwnV0/oL7srb0aL4zXyl2Qq3x9YTyE33ng
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-ORIG-GUID: jYKcVkrb6nSK4OrSE7ceZHza3bgsqyyT
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0ec3ac cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Dv8W6xrcSC06CWUxo5MA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX8o6XAZddtUnn
 LKyMT3X3uw6PRnPFy+JC+xaVeg4tozVboAiuPGtkmDYTz+CP9hjNGeUsO8/W/46nnh6lcQgHVB7
 CbaFnztsAiJX/sf1QxRkrbG9AMmbuUk=
X-Proofpoint-GUID: jYKcVkrb6nSK4OrSE7ceZHza3bgsqyyT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX/jVjya9lzUDz
 h6F6+BKaFwX/l2Cilog3QP9SgM6EZ3gnTZzkknfKoUG4dXnVhMCCdnFByiM1r1HYlsNFogur393
 w8DMoKxoE4LAaEurFWvr7KKkOrrhBPv2gq/xVRqM0bHtC7IOB/LHKXjCTBq4PFSs8R38epzOv7i
 D+grc5RQ7ljP/N3gR/voMInzbQxZ/4Xnc6W0SEe4eACRq6J6JqMavA6abIfhLD1kx54doA/uAqL
 urpd0+7nSZfZibmOVAE3ydbedv7LkKG26xkaybFXtSEmbaxdMwVojc5z68pq8I1f8MqHmFMetX1
 TIwCoJ/i2DmYaSD3pKHwRZpzmvfsainaqhUfEEDhNS4+BQTNUIN8EBsClhI2kLlAq5E56K7qPBK
 NyrZL7QdiIRlr/CX2M/8GBEjHWYFTNXchzLVRHShhHKLnvfqCiPHldji25ar6Yla4zNJ6vscLCk
 ZoUbBAF4RoRQywnpFCA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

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
index 5514f9a6f49f..77b1d98b23f3 100644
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
+	ranges = <0x01000000 0x0 0x00000000 0x0 0x40000000 0x0 0x100000>,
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
+	ranges = <0x01000000 0x0 0x00000000 0x0 0x50000000 0x0 0x100000>,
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
+	ranges = <0x01000000 0x0 0x00000000 0x0 0x60000000 0x0 0x100000>,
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
+	ranges = <0x01000000 0x0 0x00000000 0x0 0x70000000 0x0 0x100000>,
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

