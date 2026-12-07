Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654681;
	b=FK3bPQTPRCjx//lUrZ0offA6nXwQEaNmPlSSr5nJUVC92fkZxv1fgikCoFWWrSZbPcqk
	 yVo6hIS/yh6ZnIUrH/YTXm4bZIwPghBDuscyEzBRLw/4avrzKNXK+knJNy1FIxnf1yOkN
	 7ZA2jDzCLwz0uQeuL7K889fps+2QFBZTqUYgTcZa9A9kCoV9in/Xd4FCcI2aptfM3Pg25
	 lC63cy6pJAS83/9Wo5GZqjnSZe6s/UFUcHWaprfUbPbUCtgYI/W8TbvGurOclNzs2lall
	 sY4hsxLGrORByrVNEzGHWVTEQ5I1qf9Iiy0D5Lb++kbxGGtPnUjXs4yefT7AfPhE7Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654681;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mAu6PB5kWHcNVcQEaGqiwNSfKU/xMLCtmddrbOXbcpU=;
	b=NNQvqd5kUgyXL7787sswPAByJ5zWKgWqb2YLfilcfOQq8uHJATNyQeu86qHR7qkMaxGb
	 wlJhcd2aE0s+aw5V1JQWTudB0yCXVWSronyO3+xNmuTcIoDKxRLpoz7SKtyL2AbemRFKh
	 5KJWzp48890ZcKoQswOkziBy8lbDHUIqr/hFZDqsssTCW2wsR32SYuTacqpWO2CrfIuFz
	 dsuQRg80Mwb4hqHx7oFrRhNt7u22hz1N5cEtftrJlixVsZSRtUdusu07lsXqedI+CLKi2
	 tJYzuS4L/4quRbqI3pkg3xv0Kr9NfiAgmb9wTEtNBVmH9cb59l/KtTtHV+EqSVVYaHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VH9DQZjT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="LTKe/qIh";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549C7606A321
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 14:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 549C7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VH9DQZjT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LTKe/qIh
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7Cxpl41751554
	for <linux-pci@vger.kernel.org>; Mon, 7 Dec 2026 14:44:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mAu6PB5kWHcNVcQEaGqiwNSfKU/xMLCtmddrbOXbcpU=; b=VH9DQZjTE3jbK7UF
	iFFh7yDYegBqS177OuCxNtD8grRGCsYgERnZJbqrg9xFiWnG95uuiF5aAimFvCD3
	5P4HpgnVwWbtN6SdBCBcJYJKlwWk6ZvwcNQ1kX+phS94mlK+rHwmz9X8tte1rF6l
	Ma3eYuUzj1OwFWxqUr+GkWEy+yeqahVqwz3cItOgEI0AP0D2YbH0SJIYtMdMfOIg
	OmPkjGCa53ka31J11YN0nyqVlpWwWCl4XIjP7PC1ie+oMo/yIRf6T0aehCWLp/+e
	OvwwrCJGs47jIxmyn1fIQvtK/i7RV76ZGh6p2Z3hWwxH5jPR0X4dbLTlz8PEJwN3
	1vMAtw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vrbwh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 14:44:40 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce138b2a7c7so1048426a12.2
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 06:44:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796654679; x=1797259479; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mAu6PB5kWHcNVcQEaGqiwNSfKU/xMLCtmddrbOXbcpU=;
        b=LTKe/qIhQCfAUR1gDFOZWkcj/YND0cWXT4ivjjqBk/ITLkNGPJrpilYEQCIlVYNPq8
         5Iyri2s536RmwCBZmZqMhyHTE5WnvXIaO+uuqXB2jG+l/8luzbs+JSNjkfX6h8FFgvuA
         AMIDRhkc7fqDuKkhz1ObriASg5/3MA0t2CsxBmMY9vTHiEY6vgX2LI71kNmOfr9RLVwN
         enKmMWYSoxaAw+G2XKtd+0eatL/4iREvg7/0Aai1UsQIcVGIwJZYHbAhV027AeB+Ks5E
         DCw3vfDiYzaPN3mCb0K6MQqm/EANf4icWVCNcFNrjVnfDzmaJRjN42UilPMtU9YUw7vn
         KZzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654679; x=1797259479;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mAu6PB5kWHcNVcQEaGqiwNSfKU/xMLCtmddrbOXbcpU=;
        b=h4iJ9ejg7NcqQPU+8gqKhj4yAYsPyGlrIv/viGcqieGd4O6a/wnukP57KYRjjCSdyO
         vJ5Z8Pzv8G0Svc/c+xcauIhfB6A/3G23bn3bVXc74RvnLWrfs+epQXUTNaUEgC/vMomn
         9QMfTZZxmAQHaHGlolYYEbOReNCcUmk5jXG1jce+Hym+HewWMqi0rxBpTvPr8FoM5iVV
         naaEr6VtvUMOlpWljcb8dpS1Ee2UrazLzAU08YZ5PwOGSL11Z/kEtl+MmovaH6xHoUsH
         Y0zrptRsMSzzZw3G6zkv91UmZmKr5dz+U1f+Kz2IwuqBYhGntMEJu49SlzSopC72qUHZ
         i6fg==
X-Forwarded-Encrypted: i=1; AL+hErGRNRZz2VKqKi2OT9eJ7y1lssKDhgbMBj4Khm39uTxnzxyTd7xkR/Dadn28rmkcPW3sP09w3KGFRqY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyh2r2jF3ZVR9NCYcagmkYYZuBHorwjmulD/SQySQr0MRXEWDi
	p00IEinjpe9b6WJ2FXbj6eb9IBgASUJntv6VXI8/CDt34yqIMJrwybYL5+T/AiEjjr9wJ9cAIBs
	b+LVVrXDwjmyj7+mwUBfpvfOokxjlGWntL5A6Fbua+Cvc1j53ApW5VLmz9WzYX1I=
X-Gm-Gg: AZFdTZegYTImU72zdehvSsUTCxMdc86R+rTeL7mpCNDYz/8qvIOwuVQiZLtZ1yYGSVp
	N/+0p2AeTPr8zRwhDEa/Gt34ofD2ms51baae3sXtqYI9ts+IJY5Mo7tTbcBj87jMtO5/oYbUGlI
	XTvAd0ab4nWahoJqnbEs5oy6b4/FkEhGI2U5qF+Dr2gN1fbazrahA5JO1XoCkm5q9+fKIKjvRYd
	wjvN0w1VuuJYN++mpFNNK1bRNCLlRWS5ULbhEN/c0wHETl6/LAiQRr0doF/MJwq37mWYm/KxkJs
	2WaHtnX+AWJl7J5sra97snbeFGlu/+qEeW2ILh9XhPR0EBrhw2cwIsPcxJ/5W5wSaiF/4ixfRLY
	tRmxbl/IjFdQ6pFY+53xtd2VuQ+tIQG9JDSyA0DuJ7m3D8MaYxS1KhMIaXsdSifA58DG/TUT64Y
	HzqBu4Tg==
X-Received: by 2002:a17:90b:1c86:b0:3b0:934c:5e41 with SMTP id 98e67ed59e1d1-3b5e06a2337mr6959570a91.29.1796654679259;
        Mon, 07 Dec 2026 06:44:39 -0800 (PST)
X-Received: by 2002:a17:90b:1c86:b0:3b0:934c:5e41 with SMTP id 98e67ed59e1d1-3b5e06a2337mr6959529a91.29.1796654678685;
        Mon, 07 Dec 2026 06:44:38 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22838870a91.1.2026.12.07.06.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:44:38 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 20:14:25 +0530
Subject: [PATCH v3 2/2] PCI: qcom: Reinitialize MSI on resume for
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
Message-Id: <20261207-pcie-controller-reset-v3-2-1c9217745e70@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796654666; l=1381;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=75BFQ3y+IdAkcKvUlf4f+iDdpBej0ehBRJtsWqdMi50=;
 b=0Vz9qo6aGCvG8OocMFWI1TcNV6uUUDYSf7wAhQo3uqkIjMO8CAQsuQHXmtrhEaTo1VeelFE82
 IWoYui164D0D5jgZTGQlyInClfLeqUzFmTMMTqYdEdNboFbHpD+3Tzm
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b16c658 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=VdY5-eERFFFFdNr3g4sA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfXxDHupAiSgGwr
 t0TpF38vtura4l/3FKMmK2dDuE1Tj1KImxc5U07VMsy+ztR3eY8xlw6CO4aDxIfizg0+VuPsZTf
 jqfioHq6m9/xvJoSqRYaM/N0fUPZqAJ8JLtHGMkRTae+rnlsNerpza2rWLf97aklku6pcbE1Mw5
 grQd71dJuzo7KjEf3Fj6NQvj2fN5HeRp1UiEHbMj1avTBFd3Kw79Nn2UURj9lY+CwUFzCRx++84
 dZ+yrWZDd+hpbtY033P+bp2MSvAKTjy+fYh8giO5RpARaQxWT0+RYrVfMJvgNluTOyoz+rWpAfK
 lEMgUe876y475rOZuBouw4ToddmIiJ5utYOTM48U9RhCreaahcJLQkkxTYauwbM0LThc3f7zCQx
 N1A2MRAoUl+ZuPi4jw55YVPCM4Dyq0b55/BaxWDl9CLkKPVZzkI8L20GFWxRuY7usH/5oFpwxBL
 raN4cySkmM8a/tfMZRg==
X-Proofpoint-GUID: YfrSceCYQsdLDC_d9xVE8O3f6iIu_d5C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfX0BVL4gQIoVEP
 lN5fsgQdnEgAAS7hbg4lcegS1paDYupXN1K11LD8g8W4/N7Ue3+lrTNOmXH5ul6ffm9bXSZeB//
 xt8fzNW6g3zf8xfrVa4i1X6AdfJi2cY=
X-Proofpoint-ORIG-GUID: YfrSceCYQsdLDC_d9xVE8O3f6iIu_d5C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070048

On firmware-managed PCIe controllers, hardware context is lost across
system suspend. While firmware reinitializes the controller through
the power domain framework during resume, the DesignWare MSI registers
are not preserved across the power cycle and must be reprogrammed by
the driver.

Reinitialize the DesignWare MSI configuration during resume for
firmware-managed controllers to restore MSI functionality after
the controller is power-cycled.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index c1e0ffa912e3..d2f731530495 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -2600,13 +2600,15 @@ static int qcom_pcie_resume_noirq(struct device *dev)
 	int ret;
 	const struct qcom_pcie_cfg *pcie_cfg = of_device_get_match_data(dev);
 
-	if (pcie_cfg && pcie_cfg->firmware_managed)
-		return 0;
-
 	pcie = dev_get_drvdata(dev);
 	if (!pcie)
 		return 0;
 
+	if (pcie_cfg && pcie_cfg->firmware_managed) {
+		dw_pcie_msi_init(&pcie->pci->pp);
+		return 0;
+	}
+
 	if (pcie->pci->suspended) {
 		if (pcie->use_pm_opp) {
 			ret = qcom_pcie_set_max_opp(dev);

-- 
2.43.0

