Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654677;
	b=lg9WTki1lCu0H0eU+QZs+4JNvIVotJWzQP/0MajRCV29RyLXi9tWCTO31IUYM0Zr9r4f
	 FyeJq2gvhNSKA7ZjFwHkLsVgOWsdr4Z2u5aTG/JqhbXwB8UZB4P5gKg8d8iFLp0yN9Jcp
	 W8zFmBVqtAO11a9bxfxhTOLtfTdkOtiMsBadRHqXHiHvwWeY8rn795v5oaWSval+5X9gX
	 KfN+qOMiekTwqUErsIc3hgcRcZiD7trdNNDZpQ983KBHm0wYjvqCLjXAtzKGW7lyc0IU9
	 4+5+voiGIgqcYVYHSwnAcj7bVEsdwy43PG0waWUxpHNj4lY1FrAQIsigWT9Oh7fdZUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=60bU5tTitbk7UWKMctJY21ORT88pctynXILduWmWPu4=;
	b=ANBiD5Fhs0shawg5vasxMQHTjAH4zmeQmfHG7jQ11XGB5q/CXPdF8Am3YqZYy95/rO+R
	 RPhD0uXfF89Q7//kTOuahqOSXJSVNnAMhESCtIrIqrSmukQg5NtYUyWMXstzPtNJ2+NSN
	 +1O/uXAJgF1+MLHaEbWMPFBPn2BJ6lrnVyx3Ag+6rW8D44wwo480w3cE0YMA3ZOFZf6vE
	 II/Q+Wx0TXPmQBiUkhVwsox5uLXWkwHi6OJ8UNNHMGSKpMyWPQtmVVNWx1bHaNM9XJVsp
	 My3mcezdr4SwK/tZjIAZhdJvZKwNnlRhp6yswrszcTm7c/W3jBQaKYe2g/kAmjNbMDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VXDtXH7Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UED0TqyF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFBA606A334
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 14:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BFBA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VXDtXH7Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UED0TqyF
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7B7oUI3530078
	for <linux-pci@vger.kernel.org>; Mon, 7 Dec 2026 14:44:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	60bU5tTitbk7UWKMctJY21ORT88pctynXILduWmWPu4=; b=VXDtXH7ZFqGQp299
	8V8LtE/yf+5j/rT7BV4X6TxVK38vWgwA1Z5imTIqh2YI3OhBtS7x31VgrrJEc2hf
	S7H70O+Ined6RWmfrZB4kXsgbO4LmNONfgqOqQwdSfhEjzE4aV6rIl7OHxDnaXD4
	OqMfx+oIr5jEwVxTlsL2bFiLDPZxVyEIrJeQEDaJubTW/jU8CdAzzLPqTD4ZWbkV
	dMY5RPgskThKAk1iSVXb19OZN72z4HZOtjecWKdhhyFLweUTFdlqqXc8zBRYnQjH
	At9/dKOOhJ1eWsRbBqPEbKm/2O1gBzZNdILiH9I6pIjytVD5Mi8KHZiaD6ZUxCPG
	CBA1RQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh0un3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 14:44:36 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so5332731a91.2
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 06:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796654675; x=1797259475; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=60bU5tTitbk7UWKMctJY21ORT88pctynXILduWmWPu4=;
        b=UED0TqyFE+pSm5rifjKQsqIPhEiN86FRtyzN6ttxaD9SoSPk+w9Zo/ZFtWuenqJ81W
         Td4fizsrlFovkQ4to0/NPgDLOAE6ttC77t2my/GtxLnRL1CEGdG66qiSUjmvUFXJ57Rq
         RiiafrUhDAaMdprOQBKatjP2qoHPA3F0+89djgUaIp4f0wKj5npANf9k8UmdgKUDdvyJ
         WdWLJZYuNpNzHsTVk5brHtK4J4NmXxozR6BGrT1P6+heZZTO5pdqkDlmc+wCXgFu9PLT
         PCxYjSD9g1itTX3UXLJu7aRbNr2qtgRc6zY6VNua4ONjI1+zESOpqRlBsOPEb47TInhF
         UMzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654675; x=1797259475;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=60bU5tTitbk7UWKMctJY21ORT88pctynXILduWmWPu4=;
        b=ELwz+lDfgPOVmqX+3yto36NHuBvFwDqGhcmNZtiQn3LX1M46/Mf8OuIlBMu8rOaAc0
         PbrS9aq5IVzkD8v3sBze/mjr8/qegPHCU2OiEQ/WkkQ9Tm7QvHuusYGQ5L+2kaf2wpP4
         rZGFvCqVC7EE1Aa96VivsM6UhmyduLnHM52uXPrWDBzehSdbLp4Q7yIzUGRAaQxKFOoH
         quRXMeZEAnQEDRQ9elm0NRqKVEYcX246s+gVtfla+60J7+VCWhMQ/YRdyzg3wlf3qGYq
         7mwxvNDca5RKoS+ldebWhz1N5bxNmiiWD1zxLl8btqg/qVwdiTVijSW7tajb9YdVcFyu
         hmUQ==
X-Forwarded-Encrypted: i=1; AL+hErER7fZAxmxOByezoxt5onV0e+0n2Q1w2Rt+sh1u8cvUDb1zX/VPwfqZ0ELz26RZJwaPXn+yBt4saU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpW5W/zXEjuQMpXrQxe/x4y17/+LnQeQ7QEbxa9wgpCvSEoXj3
	Qa4GsT4eC6auJ0ePivaGOB71sOABEK1zlEnuL3sRXxZ7eAPUiYoKkYpFiI9G/HbqUBMuLb4qUzn
	UaBMR1LmDMrqCWZxCfHBgqt6v3dI7DqOkDQp8MSnOi3mgVWkOi2YeDw0oXitOjiE=
X-Gm-Gg: AZFdTZd2v+kU3Sg2Br8tkkKWBrGoQp3wbaaBZxWEaFwXZC0/eF5o0e8SuHf3yPpe4Lw
	pN/eylMDz5IqbmCyo18hBPmKOOi1AGYQlrA2oryq4BWnYSSGqEHp8Zfm+oWzrj9vkCO50USiiM8
	k5Jy/c9062ieIyzJfXqOtj91o2Kx6gCwiTHWiel78oC+23vyxiEmUm9csHJWEeEzi0zl9u6ABk3
	oe6iPM4BnoQb66WOT0BhyXQlu4cPMMJ3QYsKAFmruzXj9GA/3+ttl0KtShLRdOR6KF2xKLp2oTM
	F3pffZygq2VIhZzVeV/gJsXPyQAYomhQtSLvvjoybwEvM7YPzm62c9mOYjCYCfOQsdr1ptm1Mbr
	KeMieG4kueYDHfsdiNiYUJ/TTGaaJWEJpZEFN/EP6PvSlODRUwlU8GuqPvBXrMJLjR96PSJ8m/z
	8r3NmRNA==
X-Received: by 2002:a17:90b:53c8:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b5e0691245mr9679334a91.40.1796654675034;
        Mon, 07 Dec 2026 06:44:35 -0800 (PST)
X-Received: by 2002:a17:90b:53c8:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b5e0691245mr9679309a91.40.1796654674522;
        Mon, 07 Dec 2026 06:44:34 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22838870a91.1.2026.12.07.06.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:44:34 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 20:14:24 +0530
Subject: [PATCH v3 1/2] PCI: qcom: Implement .reset_root_port() for
 firmware-managed controllers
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
Message-Id: <20261207-pcie-controller-reset-v3-1-1c9217745e70@oss.qualcomm.com>
References: <20261207-pcie-controller-reset-v3-0-1c9217745e70@oss.qualcomm.com>
In-Reply-To: <20261207-pcie-controller-reset-v3-0-1c9217745e70@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796654666; l=3039;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=LUVxk1YFtl4l+LO87gOD/NLSBv5CZdPiEH7Wdfp/lr4=;
 b=dyt4gFtlYlBcExrcPsP711zBMBEcx/gjIIo/R5ybhFT6EHd/VSHl4WLl1C7/s0dSfurU3/8wK
 A5t/9GVTjogDELk5f/K0WuYCMu0ODl52OtXbCdBE796HeUUIDXLlPeb
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-GUID: rLpB6iKuTey4V45olm3fEHygiV9eC6P3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfX7HE75047Wen+
 FvctD8mCNwCkt6duoa7prK2COrPC2H00BLyJBVvtlBwFjym7wRItwNs3fP2oX2Tp6+jKARm10dZ
 DTRlNHFoo5Lor05gke+BYZSG21owFEU=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b16c654 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=_Z1ICBCpGxnOzRxCLNAA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfX7degAcuMhFzR
 dApIm004x2jeuU7nTYj2YDtR/j0DSOuHecdMUHEsc1T/bpc1KAIeLpwkZ1Z3qzMnhVPTGj+e/LR
 SKZSRXmm0exzMczC5PtI1Y1qHL1gDa/YWra2SEspSL4fObH8Q2IxQdPs8Zjkp5r96Hm49a9crj2
 Pu+xcin4JpjHbQbW26MRP63YygFUYAiDApEE7nq/58d/6NnuDAHfVuc2rpPzcPG9Sar0qSBukRs
 a/n+N5tyKyVNBxldSOUvifx3bB1WsChWLyrxaWpDNvzNCgAAa3BE7NkykcsydEb+20yPx3yO52i
 ytyq/7zmip3cEeWAUatEoXo70vt/Frkpy2oaFopQsjLrZRD4c9a6YRQYjM3z+YZMs5wkCHFPUNq
 ynA5DxtTeBcmfHAki9fFSib7Sm25etaqdznn110GtwmK+4/mEzc5CgQ650I3OKIUQgkHhFQvxvw
 CWu99lkM0C1696paNvg==
X-Proofpoint-ORIG-GUID: rLpB6iKuTey4V45olm3fEHygiV9eC6P3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070048

During PCIe recovery events, such as a fatal AER event or other
platform-specific PCIe failures, the controller may enter a state that
requires a full reset before normal link operation can be restored.

On firmware-managed PCIe controllers, Linux does not control the PHY,
clocks, resets, or LTSSM state directly. Instead, these resources are
managed by firmware through the power-domain framework.

Implement the reset_root_port() callback by performing a Runtime PM
power cycle of the controller. This allows firmware to reset and
reinitialize the hardware before bringing the controller back online.

Since controller state is lost across the power cycle, reinitialize the
DWC MSI configuration after resume.

The callback is only registered when CONFIG_PM_SLEEP is enabled, as the
required PM support is unavailable otherwise.

This enables Root Port reset and recovery support for firmware-managed
controllers.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index a890acd3ddb1..c1e0ffa912e3 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -1874,6 +1874,35 @@ static int qcom_pcie_set_max_opp(struct device *dev)
 	return ret;
 }
 
+/*
+ * Reset for firmware-managed controllers: power-cycle via runtime PM and
+ * reprogram DWC MSI registers on resume.
+ */
+static int qcom_pcie_fw_reset_root_port(struct pci_host_bridge *bridge,
+					struct pci_dev *pdev)
+{
+	struct pci_config_window *cfg = bridge->sysdata;
+	struct device *dev = bridge->dev.parent;
+	struct dw_pcie_rp *pp = cfg->priv;
+	int ret;
+
+	ret = pm_runtime_force_suspend(dev);
+	if (ret) {
+		dev_err(dev, "Failed to force runtime suspend for reset: %d\n", ret);
+		return ret;
+	}
+
+	ret = pm_runtime_force_resume(dev);
+	if (ret) {
+		dev_err(dev, "Failed to force runtime resume after reset: %d\n", ret);
+		return ret;
+	}
+
+	dw_pcie_msi_init(pp);
+
+	return 0;
+}
+
 /*
  * Qcom PCIe controllers only support one Root Port per controller instance. So
  * this function ignores the 'pci_dev' associated with the Root Port and just
@@ -2061,6 +2090,8 @@ static int qcom_pcie_ecam_host_init(struct pci_config_window *cfg)
 	/* Stash pcie so qcom_pcie_shutdown() can mask the MSI IRQ(s) later */
 	platform_set_drvdata(to_platform_device(dev), pcie);
 
+	cfg->priv = pp;
+
 	return devm_add_action_or_reset(dev, qcom_pci_free_msi, pp);
 }
 
@@ -2322,6 +2353,8 @@ static int qcom_pcie_probe(struct platform_device *pdev)
 		bridge->sysdata = cfg;
 		bridge->ops = (struct pci_ops *)&pci_qcom_ecam_ops.pci_ops;
 		bridge->msi_domain = true;
+		if (IS_ENABLED(CONFIG_PM_SLEEP))
+			bridge->reset_root_port = qcom_pcie_fw_reset_root_port;
 
 		ret = pci_host_probe(bridge);
 		if (ret)

-- 
2.43.0

