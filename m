Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701596;
	b=jHB0D5F3Vy7Jukfv9uWdpHa4qQ8JFebC4AhGPKHyAxOXshNb9fnC7JvEQ5e+mXLSdYiw
	 +38c0vSAXU4hKcFxBE8rtETIG3VMTEhMqKuNs+a6xHzQyovQSZv4ZZJYb7jKB/4fdunFM
	 /2ArBobbmHu1JvCvO3KkPL9gQoYVkE6KtXFe3jRrBRF+Gxgs7mq5jX9GboVhJDAHmcczD
	 2M7LUZQ76TR9ywKW5prTbsYfgt20tYD5GEIwSuEHFSHBk69/uLYyhPFqT7aQo4Bn+mgCR
	 FseldaM6SAb5eqtryZMUPtcGufDQ21DZ2SDEM7TjeEhw5yInqYn4EV+8L4G+5iquReA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=;
	b=L38m9j9OiLV8OVDmh+trxNGD/rP4aIXasySoyoxkJ7IYCDH+Gr1ywAcynnMgqTnI50rI
	 AKuPXIATCIcId1nKgHSw6Z78IIMYKwh+kCcv1lp/DGVWH1yc5KebmdpZEl3+cX9qTEs/V
	 p4tL8lk9QxKzn0qutXEjxfwCB1dKe7wMOE81wp7lFnLO1KbqW7k6qtqqqjOrCObNAjYNd
	 ON+6xRvLDgCT/iaBxipEKkq+iIzeTcYq7Oojlx1tG8IjikmZD2pmcTj0ATypXRbhIUPC9
	 Pz/su9rkpI1oq8u22Y9l/2SpXr+9s5DJw+WlxipAGeFQU4zwvKcj0SNzSSkB+SNbj+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC9VPHHl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HaFMv4EQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF301606A32D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 03:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF301606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC9VPHHl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HaFMv4EQ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDRis3223181
	for <linux-pci@vger.kernel.org>; Tue, 8 Dec 2026 03:46:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=; b=WC9VPHHlXfrCBT/4
	if3vyQVoHKFA3Tcun4J+VPIKr5KLUNtwenHvLMsQIvrh5ex4kuU5S4KIouCxL87e
	dzVVbzF+dSTsOgdVWelsYVaMjIXlDAk4Cjsz272+q9+T+99rdz7lHNNvNBBL1oOv
	eJGZ50NwQsnMXy97vkFWBjQ5okaQ4x4FUBQUc8S55a0OwGTPnP+8g9g15fkKTFK4
	ekBl6JT85NcqQYM8g4LzXfgaPuqc4wOhIr9f+UjXTkIYMa0eif0ucRFNQVkI3jLd
	ySWuGK8NuwdY3Os/tgKehjGmBSw47YitMagZqgpI7kVKHz+mr0ottaStKtvfE0HP
	j1RmTg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqskym7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 03:46:35 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f02c63901aso37931605ad.3
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 19:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701594; x=1797306394; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=;
        b=HaFMv4EQbLJ1dICD9SPFXoNMqYsBtq4J2zxvOIbpX343WFqm7TNNes852Is4RTMF7H
         L6huBE/pW5eojsMKhuvBfHkx8S05FDuMl226SgmJUQMI4y78h2Lni4GyMs9IGcqff4ol
         NaSZQvU8Sbpiy4yHfyqZxF7N8GahSkbma+dhGAs3n9wY21XmXtW3FYqvzT9z7SaKwNz2
         94jArp/27Oa3NPkfTqF+MNO4sUb7fhlhixhln0HFBrnQQch0/ExmAOOHPoempwBiXvKo
         zInmcNH5EAlXQ69lJIg4LmIAEokavPkTKF9Dz8aIa6uAzybl+tBDWjhwTopbRrUrAa+0
         uMLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701594; x=1797306394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=;
        b=0SKw8k5cXlAdew2F2/Bk9703Fv70iCUYnJ/Yc3xbyvFR0enNm7WjWWBvQ/pkPuvxC7
         pIDxIX+tdImXh5ILOiWgDv2yCo9SiOfsagnS6uORzSv+IrDLoCWoslhUdb0gqBjX72pJ
         ZsTfqWgyQlkmIJmZDkMh4I1zremADqNUlH89GMJHX4kGYxhsZ50uSbbDciETiVEWtO3G
         z9t3Nl5FaiPnAgHsseMiek9KYyRCoMZs2+ijlT05RKWwsI2tjYmDFrox1oVeW+YGgfg2
         mxeRhG69Ge4TmUJDewRcFBxCKu7pFktKQ95U3+TA4BTk9BIxkpgDZ65mXqh1zuoK04s3
         +a5Q==
X-Forwarded-Encrypted: i=1; AL+hErFzdLLhAnadK+QEKNR5a1mbKo+y/3IxSKtF/didKVuEcuU9xAgILZ0e30z/5BbPCk5UBru8qjtc9c4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ5dztCewXZ/FlhAzjOgZj2ONHaWSVRYYsiqc+c7m022VAOPhj
	4U6Qs4dv7Yiky3MvpwmE7Jp8twkHnyJkzqtuzYLwm//32bRvMYjf1CfF+DxRFRtYdeXc0KJt8t7
	EYCycRVYsksjlwJuM5l5SPkFtLQBxT0pn6SNy+WWCJx/bLtYYczAOoecCrOf0E4c=
X-Gm-Gg: AZFdTZf7V/SuwciW+mr3GXnG4RC5pDcJCoFkILBaR8NEYfHVwI6DvPQHk5jz44oBOBY
	texdAvdeeBBNvHtQFTGDjUhmawx8Ejy+Dk7gbz5jMso6+umq/rH4k2hZfDcbxUQqm6Gsz3lmnq7
	VHmuZtI/ibITVZwqcrRX2AcK6DPEAZVAwn7wQIyquxvmKWBz7bEaOWUt5mpZvfkk05pFn7egH2f
	NIWP53tAN8MBBtslD8R3zPNPQzNG+G/9i+b3eBT4C7dA3LXGpIkR88kHTv02eqMcyPOIT2JVQOH
	mC+GBug/sKc6GZw+kZkcfMe9Vg4bRtNVZ0EHzXfjb6UkAXHdVBKtKafF3wFBrxLB19VSxq1lKyg
	j62StaqhGtctRMEdY5YaR6CoCJC8bdO9drHwlRZfHrmlOzXTzpsGE1BkcjkzM/ZcELK8P/5O6hc
	N+7Hxv
X-Received: by 2002:a17:902:ec8b:b0:2ed:2e3a:1fa4 with SMTP id d9443c01a7336-2f1ba2569b3mr131977945ad.62.1796701594284;
        Mon, 07 Dec 2026 19:46:34 -0800 (PST)
X-Received: by 2002:a17:902:ec8b:b0:2ed:2e3a:1fa4 with SMTP id d9443c01a7336-2f1ba2569b3mr131977575ad.62.1796701593803;
        Mon, 07 Dec 2026 19:46:33 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:33 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:54 +0530
Subject: [PATCH v2 3/9] clk: qcom: gcc-qcs615: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX5AZNfxqpb5Bt
 urrxsCqEfIE8qf9IBSHIS/Ri6gWRepCHcfIu0GVTLDvxfEDmwBNDwz1hc0f1NpJpeN/v7j3sJL/
 Av8DFQrSxuItd8vOgA5KYBQLFL+dRQE=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b177d9b cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=zroWNzDgHOBiqxzc7EQA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: E9LIxOZ6py2DjMpVp8GLHZI6CIrDmjzq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfXzBR96efFFRiG
 N3KnSQGqBcqedKnvXqDD78W5hwzP1dK2Y731Jc9jFM9Me/jAuuZi8iICHHzeYQ9vG8kKqaY3WjR
 YgVbt58yT/zbza3ts//nTOnEIkROmRB/HESdLq9MSl4iFbuis5hxwni1dfp63y2BvJiESIObMGc
 7uEGlKJbrYjAhIpahBFYLkqcy3Qa6A71n74wLvVnO20JEBkK7gHEivkp0oqVJUFP3WRFY8d5GV1
 bjaUzG/XaaVRedEqSAb6sH5sVCfVGivXIctCT24sYlfrir0ayF+E09qbtmx93e7mkLhUzoFUUeK
 mQklA84D4PuoQpm/9x8m2NRVUXYyweEgeoybahTktKROS8XEpshTOueXSZMJNYj/1BSeqOCPkSH
 h/2NrZ4HnEY/IbnSl7LzCst1neOt+PBouXFonE3HZoFuExljPPcsKifObGg56voGJKha3yAGBzw
 Ww7LhcYb8OyyNYLUKiA==
X-Proofpoint-GUID: E9LIxOZ6py2DjMpVp8GLHZI6CIrDmjzq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080014

Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
the requirement in USB host mode and PCIe non-D3 cold usecases.

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-qcs615.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/qcom/gcc-qcs615.c b/drivers/clk/qcom/gcc-qcs615.c
index 4c7d44187dae420d8e7358b0caff8b26723286e9..db0d8fa2555e24fa7c16715762254d715ff21239 100644
--- a/drivers/clk/qcom/gcc-qcs615.c
+++ b/drivers/clk/qcom/gcc-qcs615.c
@@ -2654,6 +2654,7 @@ static struct gdsc pcie_0_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "pcie_0_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 };
@@ -2676,6 +2677,7 @@ static struct gdsc usb20_sec_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "usb20_sec_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 };
@@ -2687,6 +2689,7 @@ static struct gdsc usb30_prim_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "usb30_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 };

-- 
2.56.1

