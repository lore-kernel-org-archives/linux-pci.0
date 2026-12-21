Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879658;
	b=asrrWeQBV9xKY5Bvemg6Gkk084wxkuLpxaF7mVIRbQqqKcDfwBt8wLbXB5GlYTkd61zF
	 gFl7AvXyrE7UcHUkINjyLbOgOMjUHLCxH63GbEZWh7dDhNjE913m/VwaQ9ebTurM4nGq5
	 t0jYrtVIU/8fXRb6aVruu0FWhF+AANMQcD2pjFadmjjEKL9jB6tgCtDldBRYVzUDV+9OB
	 /67T8W1pz3l5LBdKO+8W/AjVTzQsD68eSDIKYxkJ7KB0vgjA336BPs6gvkT7LBgc9P6gQ
	 3i4QtURK1E6paHCczQCAs7vvM4BiJOdAukKOGjXMpxMnEOAK2sWqhbmoiL2WIzhHSJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RRqWQrJ5XyTJwHnMcQQMnRFP/mZCuUA/NzS7Vdir/48=;
	b=EjUC9b6oAo4Qj5a++wGgJ7WIL1qsFQ9bIWKWW6UBo3S5t6GF4q3Q/S2mQjqan3S+O2TS
	 9TdWCLVRVZFgpn26PZiEa21p+lKefU6/V5qum8+Sk/l/3v9WZUCYmrIGKMwhmAtnIi7q7
	 LrXKWZp8Ms+HeEXZPnQexegmwAR0DnudUM3QubQYQBH49IUFssXPTmilcJWU0h3Cc8kmw
	 rldoJbu9R6b9RaHQ53cjdlAhSwIMPv73LlI41y3bYS/6V2ClllXrS5e/EpIUWhv76tKi0
	 AS7JUOi4pT2jbW/4VDQ9MlCiphCi1NbG0BlQ8qE4Aq84qwHHT1P5y0cQQHhBm/69l/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DBH0lOEY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LXmzdkbn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFE16074FA9
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 19:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFFE16074FA9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DBH0lOEY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LXmzdkbn
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQetd2418505
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 19:00:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RRqWQrJ5XyTJwHnMcQQMnRFP/mZCuUA/NzS7Vdir/48=; b=DBH0lOEYUoDBVOb5
	ww1O/33/ueOGPJLehEdnNgCD/hrcytsdsWofRN+1DYsWcKWoH9UiIcpYaaiCXFSP
	RE7nvFAsQNUBBfH10f6t4Xn0O3FJMUKN35ZlQwrSUWkIv0Mve8+ChjO40K+iXDM0
	xSi3EWsRAzC9iS1vpXbarOKy1Yb6XX/gHY1zjC7RUEyFs4S5uEsN13ysCQXnejBR
	xQ7c9AlQVedkJUZ3krcHv6d0JKWPUaGwu+OUHssc/IrXcYalqjN7HanyIQSgbo/b
	Ki5TPr9tH3JBqdqWluvqTuh1ajt7bpgIC8Ech7EmoXlMK8hv4Gz3jkrZ5qGHyNiC
	BlsEWA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xj4de-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 19:00:56 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1a5506329so3205655ad.0
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 11:00:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797879656; x=1798484456; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RRqWQrJ5XyTJwHnMcQQMnRFP/mZCuUA/NzS7Vdir/48=;
        b=LXmzdkbnhOgAeQLL1L0Kea+Jv2xae9EVpQo0UQ+Ynz4fzp9IkXkLIY2GxofcZpWIyf
         NwyNWyQc0uHLOlFZRQEaegjiomtRH2l5Ga3thYM1HlMO86G68P4ZNZFxvXjNEn9NZ/oM
         TX0k1JipZc8ZI1It5tOdRZnAQaYi2AhxAvz+ZTZNA2GNs4Q6Mz3PlDVV7moEQE8d5xaR
         S0b9+zBIyvukdLfGtFZqDx60voqnL/BpLGzqEVumtk6Vb67ASwWBrhOal4wraU28OTuL
         9l1/AZbqM18DoQwPnZuwQ7UXo9JFsTsiqbXSPYrRzAyDQL46pWbaoadDcD6DvCcta82M
         K2VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797879656; x=1798484456;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RRqWQrJ5XyTJwHnMcQQMnRFP/mZCuUA/NzS7Vdir/48=;
        b=ofo8m3tG5yWBpbUvJnOdcOSbvt0gc5KSszKNkXiZgA1xsuZsoFyY1VdELuRVICKd+1
         9wenhZPwVwZf8gdo1QnMAtWyX69XAjRlKCDo/1J95Ls0P0Q9voiuDcrhxJWAVw5MelYM
         n6vbY2PkZqMQJQSwSgZTWvRFLF1arNjkVQsQ8MA0bHfnqAhIwBLpGRtAcIWEMrbU6hVn
         XhvWRbLJuF4SPKw7ajBMZZjSaVRvTY/Mbq3CajBFXen5yvyvmOaX50mn6l4cf2Fuwm04
         iocCocskumOtqZnlR7Dmeoe91kyTXGCvNBfEjULmoXcCAZLQBUf8Lb1kEVbyaUMCxpfR
         gvjA==
X-Forwarded-Encrypted: i=1; AL+hErFXIxtUuZa2/iSdV4bJk0EHmo9Tv3F/ITrNdAkKf5/rO5Tr7BFBGW2fEnTJjtGtO0cWp8E7MAHzxuQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAkApX+AAar2fMjZ4jwF7amMk1tIqaTWaDbVpmTe9YBEmU1ysj
	xDCTFMNjxFiYw3A0fUjGRRUl0CJBSQqJXb8iy92HSmCARqz1nRhRLpZTsRD45MzbHBIcWGlZQuQ
	soXs9gwg//GZQk7Oh+azULi2+vedYB+GsjjSI6rkZb75dw1aznXWH1oHwroxHLj8=
X-Gm-Gg: AZFdTZfovXL+JH0ZIo52gAgZl0qHipNt4xoZtcL+hX658Jo3AlhQSalKEplSwaB/K4R
	oz4E071CtKIycaacf8AeR7gj8IpKgAKo55M/shYpvbl4PeypdqjCj2sVXf4VpN34FDz0rTguZJh
	nA2/OA8ETqSwMR3fbKFgkWQDh12/vMYaZ6jwBrqMM/PPczIa1yU2Zu0D2xKeBgKAFl6+DgnxzTQ
	s5LwGG5wJEtQjCB/TSYG9bvuJkXzEhA3sIOQt1ygMIEjhW991CYCPw74LKSX2c0AXdUhous83l4
	8C2pc7iJ6nhFIl2DzYBXiwzRKBOSG15Jmo+Ja7UGrdXIYkK1KwR7d8+BC4l6VchCBX4FYET0wi4
	vFR2mTWrIYHa9i4jFe0itt+fJJGisTisgqMvjnZ5uYICid57VJAys2mrSCPynRUJCrWK3KC7CZV
	ZRdsy4iTtcuZXnTm9yhw==
X-Received: by 2002:a17:902:cec7:b0:2f7:2bd5:6de5 with SMTP id d9443c01a7336-2f7655f4961mr4877615ad.22.1797879655529;
        Mon, 21 Dec 2026 11:00:55 -0800 (PST)
X-Received: by 2002:a17:902:cec7:b0:2f7:2bd5:6de5 with SMTP id d9443c01a7336-2f7655f4961mr4877405ad.22.1797879654903;
        Mon, 21 Dec 2026 11:00:54 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm41978945ad.28.2026.12.21.11.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:00:54 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 00:30:42 +0530
Subject: [PATCH v4 2/3] PCI: qcom: Implement .reset_root_port() for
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
Message-Id: <20261222-pcie-controller-reset-v4-2-e95dc45e9ea2@oss.qualcomm.com>
References: <20261222-pcie-controller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com>
In-Reply-To: <20261222-pcie-controller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797879643; l=3299;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=hTogyYdhekgdIhNL1YecFUMttDo6eZQgZeGRr70dcC4=;
 b=AJx7Ocs1NXypvxBC6PXQXyS3oDOljQlcpinuedbzmYry94+hTO6kY1Bq47KDVmavq6HeMm2xg
 15WbiwSeavQD3kaO0wv7W6s1ppR15bUqQQfjVUQks6LhhWobpCvHhnT
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b297768 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=D9RK1Tbca2cjtwMP74QA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: -CEXewStOF-DuqnJohTadHTaUInw18w4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX6fqV4Z19Wom+
 VjCnbwkNbfk5+tzgcX3raNFVX9AL6ZcC2Xf+eXJeF4am5fhZctO3najQdnWW56nzcyFnA6knvRe
 QnAz+fTCthsPh5hPWj+PsRBUbqgBI7SVdHRGOLffjDSz9e6iVOFyXmHaYW+NksbSzIwtxW7CHoX
 jZ9dhvmNmvaR1zOzkTBz6xNgeCIt2OE0MVJoQv3Mgcloo6x7vSR3HoqRseu9J2S7CuU4U/Qp8xe
 SHY/zroV05VOUPGPXJlMVxFG7N2A91qV2j9JmzAnZ8PhHXiMFUCrkeT3oA667tJE98mNG4R+8lZ
 ENDy2xV95QN+pu/dej11xaocHyxC1epx2+Oqmmqu51w2YgJekZ3TsSaOPrikUUeTefCV+JkeNSy
 +J2kuFjDT5vScmXGzlffWAJolHGP8pEc7j2guAoZklPholJwRSOOwfFBLg+37I8obarKSsSnHbr
 wXO9hQFsaoSfTDoxW6Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX5VEii1ogO7p0
 mMVhsfEt28y4qF7HIqd2DvsZdytKbYFU+2xk3FrbZWGavifd1aOXOs7RMnpniC4G1ER+u/cFsll
 2u/Q4Q4VDTrQPycQSY5u9nyZMEX0MfQ=
X-Proofpoint-GUID: -CEXewStOF-DuqnJohTadHTaUInw18w4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210043

During PCIe recovery events, such as a fatal AER event or other
platform-specific PCIe failures, the controller may enter a state that
requires a full reset before normal link operation can be restored.

On firmware-managed PCIe controllers, Linux does not control the PHY,
clocks, resets, or LTSSM state directly. Instead, these resources are
managed by firmware through the power-domain framework.

Implement the reset_root_port() callback by performing a Runtime PM
power cycle of the controller. This allows firmware to reset and
reinitialize the hardware before bringing the controller back online.

Mask the chained MSI handler(s) before the power cycle to avoid DBI
accesses while the controller is off, then reinitialize the DWC MSI
configuration and restore the handler(s) after resume.

The callback is only registered when CONFIG_PM_SLEEP is enabled, as the
required PM support is unavailable otherwise.

This enables Root Port reset and recovery support for firmware-managed
controllers.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom.c | 41 ++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index a890acd3ddb1..23acb564ae8a 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -1874,6 +1874,43 @@ static int qcom_pcie_set_max_opp(struct device *dev)
 	return ret;
 }
 
+/*
+ * Reset for firmware-managed controllers: mask the MSI parent IRQ(s),
+ * power-cycle via runtime PM, then reprogram DWC MSI registers and unmask
+ * on resume.
+ */
+static int qcom_pcie_fw_reset_root_port(struct pci_host_bridge *bridge,
+					struct pci_dev *pdev)
+{
+	struct pci_config_window *cfg = bridge->sysdata;
+	struct device *dev = bridge->dev.parent;
+	struct dw_pcie_rp *pp = cfg->priv;
+	int ret;
+
+	if (pp->use_imsi_rx)
+		dw_pcie_mask_msi(pp);
+
+	ret = pm_runtime_force_suspend(dev);
+	if (ret) {
+		dev_err(dev, "Failed to force runtime suspend for reset: %d\n", ret);
+		goto unmask_msi;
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
+unmask_msi:
+	if (pp->use_imsi_rx)
+		dw_pcie_unmask_msi(pp);
+
+	return ret;
+}
+
 /*
  * Qcom PCIe controllers only support one Root Port per controller instance. So
  * this function ignores the 'pci_dev' associated with the Root Port and just
@@ -2061,6 +2098,8 @@ static int qcom_pcie_ecam_host_init(struct pci_config_window *cfg)
 	/* Stash pcie so qcom_pcie_shutdown() can mask the MSI IRQ(s) later */
 	platform_set_drvdata(to_platform_device(dev), pcie);
 
+	cfg->priv = pp;
+
 	return devm_add_action_or_reset(dev, qcom_pci_free_msi, pp);
 }
 
@@ -2322,6 +2361,8 @@ static int qcom_pcie_probe(struct platform_device *pdev)
 		bridge->sysdata = cfg;
 		bridge->ops = (struct pci_ops *)&pci_qcom_ecam_ops.pci_ops;
 		bridge->msi_domain = true;
+		if (IS_ENABLED(CONFIG_PM_SLEEP))
+			bridge->reset_root_port = qcom_pcie_fw_reset_root_port;
 
 		ret = pci_host_probe(bridge);
 		if (ret)

-- 
2.43.0

