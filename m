Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644119;
	b=3YZdABirXP0bizldGv/ctYMe7oTvva2bMfGQGkXbkgTu3jTZq2Ujzn42f41rQ3YxJnue
	 WPkh9xLdIfnMI8Qr71FOTWOq8T12UtIYXSWCLWLGOSkMdKEBT9lZnn3yrW/RcXe77trSR
	 3UIXCb9TEJIXQtFnrX2F9o4hUEwTNhz0jhThxeHzb3NnbKEqi0Dic+MZ00mNosq2EvJFg
	 C2r44dQ4EjKTjF6dGSdoXLM1f7xL5ys8kRrZ+igtDhmnt61uxYAZEoErh96bP49pbtYjC
	 2Fz9UmOoZ7MAJMQVOjWf92XvmJaSE8YOcpmpwc/xRFhyUEJDXKcu6I4duZ9NfNtVAQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644119;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=;
	b=Kx9PfnsyxNhUBEUwMPp2WBoNS7xukfwtWvoqJfatTX7w9L52yAsg3JK5zmwuWQu2rMHW
	 umDn/BJgaKr81N2JvYMkxnq3PVmPnu0oNFbxVypNKMOyybWThzWhvUr3I0NRU9U56mXyG
	 14AfmB/W2MSN6fcES9eKRVOSV++2qaBnj5gF0/LysSUhodf7Qm/lqn0zfQwL6Pmsij9A8
	 kSoCCHb/qDiSf/UFahR85EbWBnB4SSN+b3eartR986YvVuKW6pkP5sKMPChuFINKrrwga
	 aNeLzsqKwgCFUvBKtLeoN697Br8cj4BhXcVOhUhTQpn2lZv4yKBZJBIpdd2BKktvS+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jsvy3D8p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OnnIFza+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1C6606A32D
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E1C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jsvy3D8p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OnnIFza+
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0Jd7n1308996
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=; b=Jsvy3D8p8EvR+Lts
	UOxSEIfySkM2hYRfiincu39eXjCjgVw5x5HNFfDHb6uYHaBXoNzLnZPcdvmM7sSh
	rhI8STo+RnXyKa92PKcmf8lwxN4FQNjBsP5JYLYG87wz8BvmvqcOC3ZdPb+fAZTE
	2rxDwhfA9bvNcm935fVxjrj2sQBg7nJeAj9C2vAu/9q4uCAIGQCdV4A67MBLuchN
	ZVb+ax7JfE7YqrDAF8e6nJZW1TxNjLcCqxPZ2rclIZGVQg0RZe7oW2hEOXBNLzqy
	G3GPD2azsPR3QN1/N572SqMfzTjG55vSFTr0qo+o/snpJAE2CIfaY2DE9aTI7U37
	ChyKcA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nr58u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:17 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so1783525a12.3
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644116; x=1798248916; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=;
        b=OnnIFza+x1Ss6a3or025Lz8Vijio/fFlpQQkuvWcuoOKuufgJjYNnkSkshppAn/5gu
         tAsdYFqbH8FpkKMDxa24ajznmFytvdLz/g8V2KbMTdyJSDjF5IkiU1WSccsztDxTEdi2
         vdvlFyIMc57JMuGM4zyEFaXz8d6LgFTMm6Yq+T4lXOLH03umoTqhdWl9967GXiWj+hui
         1lM/2MkCmn6dPYEbINiyVbhYyr4nzZVpfWgR0jacmVAvF/DmlraCjLx1INuUkpJ92X9W
         QbfQmf4+rTz4IBq0ekbFsGYjZTNx88bud8TbM+9WydW/2uDV4ikjAFm/4qUjXnewL6L+
         hOEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644116; x=1798248916;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=;
        b=nrnz78AhitASnzwX2sQJiMobm4JtbgczFFd0TyeROalE6qxgtBqKxSokFiUh8t+AWZ
         xx4Q3Fshp8Z8epuFg7nWGTU9FPzTnhjYIBBluTAECWOaAQzj5NQjV0lwdJDS4537ah/7
         Tf1AUu1iU1W4EGtWfgAJolPT/AG02S6Kw+4Z7mRHhThI5Ib3wkHaaQ2k3MFDe/UbmWHK
         bjiNVePq64JbFOdF5FNfW7iFwHIL5hECoV4ixao8fERVRuRqu9KA/IXwyyGrOrIukvs4
         0CI3OaJsMib/6mFJmT2efdtsYSz0gRFZtUne7MTKZkX4KbDyQHnJYTBmWdRmakg0Gls6
         VvMQ==
X-Forwarded-Encrypted: i=1; AL+hErHMMEAvXTzZt/mwO5mAn3b83bvZ+pz73cAQiliMJ01CpvEgmDg/v1VC3wUkiOR6PkPJiXRWZFa3ddk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCk00bf32nzLnx1iPYyi1NXA1ahBH9XaV+4NfBUUJLmpgN3xH4
	HRlEDq9YOwTG/zkPonRqPhwTJU2df8M67TPK8mASa+TBx4BPJVwKOepoh+eIP5L2dQD/NmpNfP+
	q5zO9MYs7VTH/qEyouqDjnVrOM8moNLG2uQCH8y3QqsAJiqsSXJsSYKAhIaRqf8w=
X-Gm-Gg: AZFdTZdpFwf9l28gfTJjde/7smWg1FewXrn+grVv2bUviDMrdZQFZKGozROqYoru0on
	TLAYZhBtBYVRQULLpK8URMsbES3U2E/HbyEhrPLO5hDNt+bovOp1SgrMgTvOqL+wEZIsfEfGnbw
	Gym6KcUV0UFOsZ57/2+GIB6LfRCfxi2EDgPmzCrcWS8IQdlIqaYSLhd8CGQpULIPKtt9CEiZKw5
	NN3jL5eXMBsbxejPQDnFmRACg7jQVjkHORV2Vkt4OCKcGEWeh22KehNywcNuEy1SHH0rFsylCI4
	lU1KjnG8P2sIIhUqkuiHdTB5Bv49/IxkynRho5kTW4UgX5W31a2hHuaANZlurH/mBovQgqAQnj2
	L9AAeWwn/DxijUFYZfgb/bJG8nt6ksrR78r8nKRVtXIDVNhR+3kfbngH+cr+K6CceHjFQWhDHiP
	9+zP7rrBVWEBzm2lMhx3M=
X-Received: by 2002:a05:6a20:7d99:b0:428:53d7:1233 with SMTP id adf61e73a8af0-42cd14ab27amr166387637.74.1797644116186;
        Fri, 18 Dec 2026 17:35:16 -0800 (PST)
X-Received: by 2002:a05:6a20:7d99:b0:428:53d7:1233 with SMTP id adf61e73a8af0-42cd14ab27amr166350637.74.1797644115692;
        Fri, 18 Dec 2026 17:35:15 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:15 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:40 +0530
Subject: [PATCH v2 04/13] PCI: qcom-ep: Add MSI-X support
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
Message-Id: <20261219-nord_ep-v2-4-1e2287dffd23@oss.qualcomm.com>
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
        Anvita T <anvita.t@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=3573;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=95XHMGw8CzqUOL1m6mkjmo49ozisyg+bJjctZF+8KLQ=;
 b=qg65rB1wMg+lveN55T8bntIkbB5UNbgNhnzGMuDS1K0nm07/V5ixYYbd51csU5RpZEeXav6ED
 JhA3IuGNLG/Biv0FCO+CDZvS/JQ/DOEVBNtn3sTyWQLrrkc1ngN+qyE
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b25df55 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=VkfZPzEoNDJlzTjSGh4A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: ooYWMKa8yefFvcpMF5ii_Y5DrJXUYO4C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX12LaWArPmw8/
 v7MsPr5Jq6T+5SD4SdDHQB5M7ZkKx7L759xTLDbzRHoK9u4KHPC7/4z8oD1/6ckHBYLe3IJpmN7
 PpQJCjRfykg+EH4E8+AYuiNk59S3FCXQrf/TfoH+CTcO3rOaZoh2SFXdJZ70Jhyp1PA2nI1LJ3E
 A70OSsgltbv6e8MS7p+jDdVTV3Ea2c9+m6MRSmc8QacZVRYhAsgiwIDAhLI+LDwulBWTWRi3Kua
 Nwa99ojXBUmRn5mIwzcDwzCXwCepsg7gwSTSQ3j+8e/mrqCUQo/Qe3ZQu8Gt0jrOzq4Vf5ike9p
 kYOCoQ8UAsO2mVJ1c3kCuwRdYZCpIstLBLh2CPAczu6XY7IzrkyP6Y5FURGyIINyvCTL2ENQDqh
 d7X6dZJsZOKI0Rem1krrglUydwfnO3i7xCAqEUuc9TDrkvWdKBO5Hx4JSX+Ju9O6B8nB+jmQqAj
 1UViKmHdiTdmf2Ttoow==
X-Proofpoint-ORIG-GUID: ooYWMKa8yefFvcpMF5ii_Y5DrJXUYO4C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX18h+OdD0CDS9
 x4EY+omFnMGjO8gsBkyPj5CCgqgm4qKGrljSLR+znzC2ziiiSNzyVnerVorh9Tlh1eCGgPvFUsV
 aJLwUOSgqdFx6BPLzjY8cyp4dP0HMu8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

From: Anvita T <anvita.t@oss.qualcomm.com>

The controller can signal interrupts using MSI-X in addition to MSI.
Add an MSI-X-capable pci_epc_features variant and let a SoC config select
it through a new ->epc_features pointer returned from ->get_features().
Route PCI_IRQ_MSIX requests in ->raise_irq() to
dw_pcie_ep_raise_msix_irq_doorbell().

When the controller's device tree provides a "msix" region, record it in
struct dw_pcie_ep so it is advertised to the endpoint function through the
EPC auxiliary-resource API, rather than the function reaching into this
controller's platform device.

No functional change for existing SoCs, which leave ->epc_features unset.

Signed-off-by: Anvita T <anvita.t@oss.qualcomm.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom-ep.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom-ep.c b/drivers/pci/controller/dwc/pcie-qcom-ep.c
index 2d7ddf8d173f..a95b86d08be7 100644
--- a/drivers/pci/controller/dwc/pcie-qcom-ep.c
+++ b/drivers/pci/controller/dwc/pcie-qcom-ep.c
@@ -170,12 +170,14 @@ enum qcom_pcie_ep_link_status {
  * @override_no_snoop: Override NO_SNOOP attribute in TLP to enable cache snooping
  * @disable_mhi_ram_parity_check: Disable MHI RAM data parity error check
  * @firmware_managed: Set if the controller is firmware managed
+ * @epc_features: EPC features to advertise; NULL selects the default set
  */
 struct qcom_pcie_ep_cfg {
 	bool hdma_support;
 	bool override_no_snoop;
 	bool disable_mhi_ram_parity_check;
 	bool firmware_managed;
+	const struct pci_epc_features *epc_features;
 };
 
 /**
@@ -611,6 +613,17 @@ static int qcom_pcie_ep_get_io_resources(struct platform_device *pdev,
 	if (IS_ERR(pcie_ep->mmio))
 		return PTR_ERR(pcie_ep->mmio);
 
+	/*
+	 * Optional MSI-X table region. When present, expose it to the endpoint
+	 * function via the EPC auxiliary-resource API instead of having the
+	 * function reach into this controller's platform device.
+	 */
+	res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "msix");
+	if (res) {
+		pci->ep.msix_phys = res->start;
+		pci->ep.msix_size = resource_size(res);
+	}
+
 	syscon = of_parse_phandle(dev->of_node, "qcom,perst-regs", 0);
 	if (!syscon) {
 		dev_dbg(dev, "PERST separation not available\n");
@@ -806,6 +819,8 @@ static int qcom_pcie_ep_raise_irq(struct dw_pcie_ep *ep, u8 func_no,
 		return dw_pcie_ep_raise_intx_irq(ep, func_no);
 	case PCI_IRQ_MSI:
 		return dw_pcie_ep_raise_msi_irq(ep, func_no, interrupt_num);
+	case PCI_IRQ_MSIX:
+		return dw_pcie_ep_raise_msix_irq_doorbell(ep, func_no, interrupt_num);
 	default:
 		dev_err(pci->dev, "Unknown IRQ type\n");
 		return -EINVAL;
@@ -852,9 +867,25 @@ static const struct pci_epc_features qcom_pcie_epc_features = {
 	.bar[BAR_2] = { .only_64bit = true, },
 };
 
+static const struct pci_epc_features qcom_pcie_epc_features_msix = {
+	DWC_EPC_COMMON_FEATURES,
+	.linkup_notifier = true,
+	.msi_capable = true,
+	.msix_capable = true,
+	.align = SZ_4K,
+	.bar[BAR_0] = { .only_64bit = true, },
+	.bar[BAR_2] = { .only_64bit = true, },
+};
+
 static const struct pci_epc_features *
 qcom_pcie_epc_get_features(struct dw_pcie_ep *pci_ep)
 {
+	struct dw_pcie *pci = to_dw_pcie_from_ep(pci_ep);
+	struct qcom_pcie_ep *pcie_ep = to_pcie_ep(pci);
+
+	if (pcie_ep->cfg && pcie_ep->cfg->epc_features)
+		return pcie_ep->cfg->epc_features;
+
 	return &qcom_pcie_epc_features;
 }
 

-- 
2.34.1

