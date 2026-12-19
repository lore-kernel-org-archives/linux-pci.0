Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644158;
	b=JhvTdghGN53eOP9NNkFy39ZoZY6ZC6DTTH4p4pDbMl6m8M2iImzgsloBBgO+w7QZobir
	 8j0jDcsU1AQ5eYZED9dkZLnCDbXOvbROGzNli8Kb3KLeB3LBqY92vlNa0E0KsdYmr85Qk
	 KxAxS8Ft952lUK68Nu36vlG+2zg/Zaa+jCYu9mm2NuCOk3jhw7gxd0aKLsapfubAhaovc
	 j++qvFIBRZqtsSxA/BAU7RCiY+mq06ypXQc89jNgWbk6vEDwUimOpXTaF9zl92uA5TM9p
	 T9aPGLwNi4vKsGQHaZiTXJ9Hs7XEA+R8+1obVvbl8QJty09PnRYr3T7oXSqctDKirtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=;
	b=P5hAZNZ5TOeYCnUJ1+pK1ple7bGsoGVi8FTSJEq7+33nU+7nAFqmQ61PegyYfISKqMYu
	 ZAZKw/f+jfRf5+XOFPWXS/alXhecnzj9znE6+Lp3q2QO68uoqraa2yvr+aFCE5cgaghDV
	 AGsYt85o5MKlNZ1rpRUre428mVdLEwunt6TtvQBHYjXnsn3odfPC4iCADsHACkx6DNKYa
	 xIVaDR9GvR6zVN/NsVPUaufVsrNfyTZKn60XhzWER3ksMl3/jAGaWq7RckAWPag7FBtH/
	 UNiu2FGzx6ueNDKUuT0rLwVD+CKT5eFNsjKFsuxic/R/jgU0D8ffB8yFmweaZehmsVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZbjoDmq8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zpqyw3Lv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A2D606A32D
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67A2D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZbjoDmq8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zpqyw3Lv
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRdpb1130577
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=; b=ZbjoDmq85C/Tofzd
	04++1h4fT5mNkiksA49e9+/2exrpJB3EBDGdmNT2kxLKRwTIufsi8REbqWpumWnJ
	JGMeaeGBv8LOse0bJToPmDpIYBAXtdIVTufguzLIxgPzGPghJKzvJEKY+JZ11h6m
	GFiNnw/r8K6cqqS1F/nqYAHipYUC9UkYbkPVIzDSLUgCLOkXOKUU/qbnSZe0qsN9
	fEwJzLXpBVsloHSgytj2IaC+WxI9kLTVw05B9e+HgJqwO1Md3M9J56e7eedau6X+
	fqN4JhXdU3no2ZvvF5ltqtiNThpu/DZrjGQsWOFTFpJK6Bkq/Y3k8xjYDoYbmCSX
	4g678g==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnc8m0r31-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:57 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so2276635a12.0
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644157; x=1798248957; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=;
        b=Zpqyw3Lv23DY7QlvQKEmUYFu5UdOClvXdYBwXbCuxNKTg03t6AWeX4ihZ0+cPDpmlF
         v0kEN8ovGoq7e15iUFAZ/S9/kbTkAL8mpxd/PE3LgjYcIxdYajOCsqiLKa5r4lr/ftiQ
         0BsA8rJj2GHHM4UZ63gQrsfqhQGY2j6yVOqrQ5VljFCvXMWQUs4OdFdAijwtVN5qtohD
         mq+/7DCq8OJPi0Ck2KByYpQzg+dAH61vfdUqAGTuzJg9UTEM9O6JTeJUWi3LDjMVCXWO
         5wvXYMXqb8fM5Nm0D39293KA5od3jNagriTNxf80CxS6kOvw4Q9nMoBhAqIEdFz2x7pH
         K2Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644157; x=1798248957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=;
        b=qjpTJIctA53BV3AkPjRtFSqkYLMZYGF48N7STmbX2FUT2jIvv2yVwXl9f6vH93uIAb
         wPaW7795Hh+ikEytB3hhFDmu0ZGxqqUOvcVXBG+JHoS7A6xaUt/ISmXZlXPs6EuUL5zy
         gRHALssq40bufZhVhJT44OGwi5qz1V4nIt4PhR2xMps7n8KvxU1pUmfGFc8hEoe1Pbkc
         mL4PmQdnlho0+ajW3A2AwsXS5aqwsMu1Ku/MLHhpiCvU3qCQzBbkWRiKj8X/GkEbUMHc
         2BEReJN7dDQbut+JAqj6CtJs88Y4GLcMdBjqKwYDMuyKkGmuRNSHCDnb7Vhus8tdvsVM
         ClqA==
X-Forwarded-Encrypted: i=1; AL+hErGkr1bWAYnuhm2iMNboW7bmRezWNMp8VoV9+3XBr0XaJmo9WFQ3HCrD+bhYJodS9d+MC3RRKSmVOrg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpLJvaMKlTubPQxkIojhfs7lc/ppfQiYaU8mBTPUUwrX/mMJNW
	N+MUXtp5YdJt/PlQphSzewdERDslugd82+ce9/0VFnZL6vfA8la42Q2zjLyipvmetOkRd5tns2D
	OAoT1eQq5r4rAB9z5VNzCARYGGrMETaEP+haepjX4bXgKLj/FY89LU8wN22gtU9M=
X-Gm-Gg: AZFdTZd/l91la/eKiKH2Tr948qVO1rm3t963X6fXWddU55GFMcjJkDMMZu2yyqlfNlm
	bFNaPfXQFjNQCloMzCm2Nrv4qAGQkvnJeOfQMsZaeSE2/JmO5QVAIHrxCOflr+WgBGSKk8Z3NLs
	UiumxCRSpPqD4Vu18XA/T5Rlad08BNfaFuMobpxAlpk2IYe9mMrhWmPpbflrUVOnKub1oImdDzO
	QP/Dn6t87eUyBUxFWE7XXRhSNiC957VgIlW8X8UFZ9byK2yodp9xFretJM01ARHirJJC3N2YMy2
	M6hzzM3LePZOtFk/dFs5W8wZdDH+Tee9hpW65VINfsvyDBlq6Im3q1H66veDYL2TMGRKKPD3uEp
	sofX/gXK81BpVuiWaNbTWG2iG87a7ilXsbPF62MHV6klP2rOwDV6TT88SZ234WsveG8u9hPd45L
	Pf3aVyty8wGHStlqy+J3A=
X-Received: by 2002:a05:6a21:e083:b0:414:a197:5709 with SMTP id adf61e73a8af0-42cd208839dmr159220637.45.1797644156873;
        Fri, 18 Dec 2026 17:35:56 -0800 (PST)
X-Received: by 2002:a05:6a21:e083:b0:414:a197:5709 with SMTP id adf61e73a8af0-42cd208839dmr159190637.45.1797644156374;
        Fri, 18 Dec 2026 17:35:56 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:56 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:46 +0530
Subject: [PATCH v2 10/13] PCI: qcom-ep: Add Nord PCIe Endpoint controller
 support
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
Message-Id: <20261219-nord_ep-v2-10-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=2482;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=FC1bd0RED6sswov+4YoWFYELCH3BOFrqCZueWQiENzY=;
 b=1qBousGr9OuaJaGl8f8Bv5QUsMVJekeFXJ67Q0hFc+n79j5psZWQiEQs3zUfqTbzF8nhGPoM2
 8wJQ331mmJEDGenl96OMoknwq7gsnAhzwi3Japa16377EcBOcJ05m+F
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=Pp8G/AM3 c=1 sm=1 tr=0 ts=6b25df7d cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=8AirrxEcAAAA:8 a=v3XsYOnbjY9NYLbxQCcA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-GUID: -RdFnv-SDQ5VQOSR2WWOfAv2rHW2TzBB
X-Proofpoint-ORIG-GUID: -RdFnv-SDQ5VQOSR2WWOfAv2rHW2TzBB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX3iVrMTewp/Tl
 n9b4L0hbvYN/OJqDik8kTkBsQXM30sSVFxcjWI46rDqzs+DCRY9/b6GFsWliF5ljmfTHb00yNYL
 bEMTa2d57s5sWypIMx347z9LD3V0i8DIRJk2ayR+W/5DSZjamluxrzqvuvLSWw+O/4G9m666Pn4
 NMUVCbGkf6e+o7xfapE3JUqJk1hdC/7dxIdCOyHNh6IfN+mYweC+puOb2UUt+SXMUM66vROrePw
 s1o7yyfVRzDL5Es9R+IcNzidgxRJLbudI3R9UuAkYKp/sGasqgtaPUCNZY0nis54IauAWgoxRX9
 wTDyxp6BiyVmgGNxGaKAz6OFy2AOgteKuUs8U87vPDtAfTvmfr8aM8NKx0mhFb4Z8qjlChhqnKs
 YXIFGyanfKv87sMQgfouGmNytFyQlpA8R9t+YhVwt/qEoq60bLBriXhHp1OKAvWYdI1Y+SSAFcw
 I4VqwavT8LByaqHZBpw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX3oEmb8M1QfrX
 MLCEXbnUfI+wwupXGq8jFi1X3Vk3e9AwGTTCWKfduUU05ZMv2OGx0LGjTy8s0ETSaxur1R01cOz
 u/6jXwbLfPhBPUqVauO8KOvEW7kWFac=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 suspectscore=0 clxscore=1015 impostorscore=0
 spamscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006

Add support for the PCIe Endpoint controller found on the Nord platform
via the qcom,nord-pcie-ep compatible. It supports HDMA, overrides the
NO_SNOOP attribute and disables the MHI RAM parity check, and is MSI-X
capable.

The Nord HDMA block spaces its per-channel register blocks 4K apart
instead of the dw-edma 256-byte default, so program edma.ch_space_sz
from the SoC config.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/pci/controller/dwc/pcie-qcom-ep.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom-ep.c b/drivers/pci/controller/dwc/pcie-qcom-ep.c
index a95b86d08be7..2072a959fd62 100644
--- a/drivers/pci/controller/dwc/pcie-qcom-ep.c
+++ b/drivers/pci/controller/dwc/pcie-qcom-ep.c
@@ -171,6 +171,8 @@ enum qcom_pcie_ep_link_status {
  * @disable_mhi_ram_parity_check: Disable MHI RAM data parity error check
  * @firmware_managed: Set if the controller is firmware managed
  * @epc_features: EPC features to advertise; NULL selects the default set
+ * @ch_space_sz: HDMA per-channel register space size in bytes. 0 selects the
+ *               dw-edma default (256).
  */
 struct qcom_pcie_ep_cfg {
 	bool hdma_support;
@@ -178,6 +180,7 @@ struct qcom_pcie_ep_cfg {
 	bool disable_mhi_ram_parity_check;
 	bool firmware_managed;
 	const struct pci_epc_features *epc_features;
+	u32 ch_space_sz;
 };
 
 /**
@@ -914,6 +917,7 @@ static int qcom_pcie_ep_probe(struct platform_device *pdev)
 		pcie_ep->pci.edma.ll_wr_cnt = 8;
 		pcie_ep->pci.edma.ll_rd_cnt = 8;
 		pcie_ep->pci.edma.mf = EDMA_MF_HDMA_NATIVE;
+		pcie_ep->pci.edma.ch_space_sz = pcie_ep->cfg->ch_space_sz;
 	}
 
 	platform_set_drvdata(pdev, pcie_ep);
@@ -995,7 +999,16 @@ static const struct qcom_pcie_ep_cfg cfg_1_34_0_fw_managed = {
 	.firmware_managed = true,
 };
 
+static const struct qcom_pcie_ep_cfg cfg_nord = {
+	.hdma_support = true,
+	.override_no_snoop = true,
+	.disable_mhi_ram_parity_check = true,
+	.epc_features = &qcom_pcie_epc_features_msix,
+	.ch_space_sz = SZ_4K,
+};
+
 static const struct of_device_id qcom_pcie_ep_match[] = {
+	{ .compatible = "qcom,nord-pcie-ep", .data = &cfg_nord},
 	{ .compatible = "qcom,sa8255p-pcie-ep", .data = &cfg_1_34_0_fw_managed},
 	{ .compatible = "qcom,sa8775p-pcie-ep", .data = &cfg_1_34_0},
 	{ .compatible = "qcom,sdx55-pcie-ep", },

-- 
2.34.1

