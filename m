Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644173;
	b=NUpB0Afj1xVZHb/9iIg+FJoXYZuysGyo3fS39F2p6B09RVUKg0wf9EHqUkmHiKbgplmw
	 LlqIzpuXuEAGgAfso47peKVfIaWJLoBWuwBLhpdmh4KQtbkURsPy2FEMAJEf6ZUzCVdIk
	 rR3k9hfWqTh6v6fgfoSI2Kzx53ij0w5EaOxg8/l2f4aQ52MgNWqvG0IQSzMyD+v51DSYA
	 1Zni0JszCjZYzvi7xj5Dj2xFBmqdm+njEzgJj3zKFYQ3/XMRJga3lYgY4QXgJU/iSExUA
	 sn7NU7zA/H9iEC7+gC/DwnbleE/4YI70Ssz45qCKVgpjymIOPPtTnBDdwZJ9VwJMxoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644173;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=;
	b=bIB1e3S+Kl/ilCLR9gZXJLysLYUnCyl5GHGiF9159+TDsd6tIkRlaZ3dosiZoklRQlwm
	 s77t7WwSaSgtHQi+dlFd3aMf3dG3PRYuJCYGtghfWoBuZwnPvqCX54K6EjsiSS1yKg7JP
	 mIgWskWYZBVBbVnnmnd7EOFJXDQM35WeMHbZR9SEwCF9hv7gkpNV7I+uGNAn3VAVaWrEo
	 aoUT51uZ7I7l8c79Fyge6vlkX99SAJQdnR+CzHqOBEwcjrECj6ajiqxUwa2psBxO2pX9D
	 FvlVACRcJF/PMhQpQEeGlzgL00VsqumWGCw6jKg/bTF3meRJg6u470FSH3aee5rwuIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gwSK+Gfe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fREiQNKL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D96606A32E
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D96606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gwSK+Gfe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fREiQNKL
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0JbQ21308971
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:36:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=; b=gwSK+GfeW1JGU82I
	tYYZZd9fuSFMJkI3jMaFq0Y0i08Cu4Iuk1VKRC2wqj77noB7DufTkDZtr43iOLPD
	LnjHFns6TAf5F1hCJYxfvHNUpBi274YbyWqgKNh98qfuPs3M37qPvKnwNnmNU0NX
	26jn0YmoeDomHPz4658wyC5jOxDdOWqAqwRfQJBo8a6s0vPPfHi9zjgwZhoGYXwu
	qxxpd5R3uhk6zto0pmtx46759p4GXLAZa5Z6pHkaP/PVduuXPYGQJlKOiVMEK+E0
	Qa3SgTwd6yIb7HdG9CWHCqFFCvm2QvTAR+dosRUhsGLa64KJ/Y6T1Y+PvExrTy3E
	MhzkDA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nr5bv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:36:11 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1b324c797so1456587a12.2
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644170; x=1798248970; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=;
        b=fREiQNKL9Jpl3dtKIs/cAjXEbCz8V69RqvQxgiGQAYqruvrzCHyeNcAr1mWFN9XSZ0
         /075jvI/M+4QdPpndfmm8VjOpv97lB1CuDNPQ39dWjz1OeQqAkZ46FkLvS6yVgS0mi4u
         2sfy09mzTCrIm0QFwwbwGnP4drcAoV/QRYW6tGxFjNVqRairyEgYYpD/wW+E/a5e6Ah+
         bId+oF1MEblbuZNaLQgOXRifwRIrtHznyI2vLZhW5tncK6OlvrBvbaPsGCMzSQD5lUCg
         ThI3PWeDGC5t4fGyVsSGDcePrpACzVQEHHJHEgz57+Pa6p2O95x1L2jrBCKtuhXFw4iY
         pvbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644170; x=1798248970;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=;
        b=qE+OL7Jr1BQnJxTgzKfXxwgpjnmyGSJNduGlgKThqewCR18GUtHrMhpADQgL0mO5lK
         fmxgxFpyzPV5cYBIU/tUZi2EwYhg83VAKHtjysgwgoau7OXWoAmVYTsjxt5Y4hOEKwQ2
         J9tE0zDlyVWmYrlm5GecZgVkttaSr6flLEBMuvooU6zDuNLIlFiKq9EqT6J06Qs49JsP
         xsgFsal/cJv4tuzhUb0pvJCOJDsOotpGMI5v7K04zSqL+C/HWykpFPfOHLu66itLALJv
         cA8aF++i9xpGXk8LQDIYjyLAnmDJxvp4IPTEY3sPowcxSgyryckgOUw2XfQ2mBdzPL4m
         Ke7A==
X-Forwarded-Encrypted: i=1; AL+hErFJXAwS8Y1hDthpqJ5QUjuXoesNxDZVnakHxi/NSqKbo6F0EkFOQSdehopiG+O4S5pVMGcBUtugZw0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFevvhj/M0dyG9vDQdcNo3zMBURCxmcmPs9XcI7AyIKjMcR3hy
	zoCiTyJ2Nnzgr3LZhs44sJo3mRFh8rwAZ0VcU/p3nwTrnrowC7IgIPE/IWIWow21hEJfkAzg3HP
	w3yGm2fyZWBkE3IEoK09SYjbPCBnj3aXlzz4s+4f/U1xLeGd2ULQWT4Isdo+S7Kw=
X-Gm-Gg: AZFdTZeWq6sAyvPbg2av4pb34Jq4Deh0gcd6pB5TjH/Y/jjLbdmp9Im8JLZLxvjmw6r
	RFYJZXiFKEir0S2+oJMKtB6/RMBk25gxPymjcS6kguvie75DHcX/oHg26wIHv3EeHFR5596FlZy
	ZEujDHGEcB88fiRiabvUtUQ4oZKV9Y+R2dM8cccQtuvcpgo/uhdXdXjucqSnB0bTrspw9JPTpGR
	2rjDGJNKdMlECals+s+U+7POInT5rXQ/dw7POsIScuP3SYF5juB5g55ot2rRDqfu/5bt2sXpqsc
	CNYOJ0rqMjMQ8zAosEh/ioeIe2zxccphbHhSU5KDFOs7hJ4EFOsiw6HjLN9wfD25ylKLZp6ucJH
	2lVyKmIi3SIwkZUtHZBS86o6hY42NfEAytwG2WCNMpA05XH8BfQMLsSjthpWDFGUb0/0ObekRPX
	INwTqcW9hlECIzlbDtaiI=
X-Received: by 2002:a05:6a21:e086:b0:41e:ccb4:2c70 with SMTP id adf61e73a8af0-42cb6e9ee07mr395147637.63.1797644170484;
        Fri, 18 Dec 2026 17:36:10 -0800 (PST)
X-Received: by 2002:a05:6a21:e086:b0:41e:ccb4:2c70 with SMTP id adf61e73a8af0-42cb6e9ee07mr395119637.63.1797644170006;
        Fri, 18 Dec 2026 17:36:10 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.36.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:36:09 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:48 +0530
Subject: [PATCH v2 12/13] bus: mhi: host: pci_generic: Add support for
 Qualcomm Nord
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
Message-Id: <20261219-nord_ep-v2-12-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1763;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=eC9/2oEBPtJ9EcM9vEQlFBFtczSle3VZsxtEMKxaKz0=;
 b=8n2KBVtsSMV9oYdzuQc9Aa2RdSlGC+eDV0vBUsTC9NGeebmvb+Ga5yTDeiE5HS0tD6oA2xHs4
 d17dbJyo8emCQBWDJVqxmRdQNpgGIsDhULBDTQZxATDEMxfS/laEqbI
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b25df8b cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=8AirrxEcAAAA:8 a=Lb0v6K7ttqxKYt_8ejUA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-GUID: DxsNkVnwAmpuV_3-EZ1RvTZNB6Fc4q12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX+qrXZrNEdkT0
 BibR4BAIsuRE33z+d1hPCaGPDUCqMm0X6K129Qsk6PlpA/cD92sX9rQwGiD8pNY3QFviLXPPUA7
 +nhGJCmBAuVd16Xm+pJLTx7hOf3N4nGFbGoO6C3kxhjeWSn9EoV56tnDEpw2xT2LSX1uMIF6yNc
 MfNcS5BXj5Um7AWtInVuntj3p5vHiAFO4YcyWkKreAuurPFaR3c87WZ1Mr2T8WPPKsrJZd5i+91
 HMV0ojKB20rm+Lb3dadGi0YJW52yF6YI4b5RcD4iDqjbmgKyQiWAS+g2C3b7tml46FOebE4EMa1
 98TBEDTNmeHeFmOJ22LHbqiE9ysUGixVtf/bfE1CiEOavCZQxdAATxpE0OyX0+laSqWBUXrY87q
 j0zsH7o+34SKm3EjuqoAZOGv1zUui/F6Ae7DuiKUAQ2kCv08bwq5rSUjdumJ0WFfQLLXc1pYPGA
 soyVIgVkEvCSm9TzSkA==
X-Proofpoint-ORIG-GUID: DxsNkVnwAmpuV_3-EZ1RvTZNB6Fc4q12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX8XJOH4xurXec
 p020xmv++i9oZxOFocaJeyOdJxxX6IKq4SoFrI0WkM9CZLVrybsFbQb3RtQEN3p312s5zI9X5IM
 i7uTbkEDEfk695Hkq/dx9YkmfVHs2zE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006

Add an MHI PCI device entry for the Qualcomm Nord endpoint (device ID
0x0142), so a Linux host can enumerate and drive it over MHI. Nord
exposes the same software IP channel configuration as sa8775p, so reuse
its controller config.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/bus/mhi/host/pci_generic.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index ca9ef4aaa014..e911f4b5a98e 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -383,6 +383,17 @@ static const struct mhi_pci_dev_info mhi_qcom_sa8775p_info = {
 	.sideband_wake = false,
 };
 
+static const struct mhi_pci_dev_info mhi_qcom_nord_info = {
+	.name = "qcom-nord",
+	.edl_trigger = false,
+	.config = &mhi_qcom_sa8775p_config,
+	/* The endpoint places the MHI registers in BAR 1 */
+	.bar_num = 1,
+	.dma_data_width = 32,
+	.mru_default = 32768,
+	.sideband_wake = false,
+};
+
 static const struct mhi_pci_dev_info mhi_qcom_sdx75_info = {
 	.name = "qcom-sdx75m",
 	.fw = "qcom/sdx75m/xbl.elf",
@@ -977,6 +988,8 @@ static const struct pci_device_id mhi_pci_id_table[] = {
 		.driver_data = (kernel_ulong_t) &mhi_telit_fe912c04_info },
 	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x011a),
 		.driver_data = (kernel_ulong_t) &mhi_qcom_sdx35_info },
+	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0142),
+		.driver_data = (kernel_ulong_t) &mhi_qcom_nord_info },
 	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0304),
 		.driver_data = (kernel_ulong_t) &mhi_qcom_sdx24_info },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0306, PCI_VENDOR_ID_QCOM, 0x010c),

-- 
2.34.1

