Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701644;
	b=qQ7vIzE71MAZ9dmc8//uOGNcEHossKDthAp2ctf2FiLjeRIqh8eXHu4KsAsWIIVNSPxK
	 +JAh/q2h5dSPgEAt74vW/Bm2AN0s5oh9gLWd8f26zYayZdxa92/KzjPpBTTeZM2fMCzES
	 f2xmendYT4KfYISOdbP2TMIqaWSJiU09Vyo91G/Zjfz/L8n6JZ2ZlDIefhkI5BpGGH5sG
	 Sww7PSdJQmW/P8eohoRpPddbCW/scawToWsJQuIWaqss7ZwypqxZMvosyFGa6PeYOKdOV
	 fCkt2iUFGNptHfx21B2PM/KWlfLWTiS0tjnJiM0j7glD/ftAJgWp4yfmU26nDwJynLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701644;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K0CTVAF0eNs3XJu5aF0IjWPsl5YY81hTmKAwEZ0hXDU=;
	b=4UQLKi3yn8gyQn8SSu7wikfXft9HpMbZs4lXTBIsJzcrMfV3F0/DVm3/5YJCD0BIL2JP
	 zRtdHYDH8cYf09q4OFcZXeX8VMEGL0+7Z97c4UUresz8e9r0NN25nU52cBDQKtbe/Y7KC
	 aI2VfEmXrSF/6wJ6hY4cvDOpr5l2udPzo2TqbyKEHoqGq520wTFu0kVfmYJTUrdwvEW5R
	 Wskuk+7bHSYAtnUUcwzZUZgzY5tHdK/4PjUjnzGTQH5kpq48Yp+T/yYBgUwpRXOws3M7p
	 6LmCG/c35hnQ0j0YWdeukqy1AY9Fia5Ouvw+2Gw5/jWmABY7q8M1+akXRg+FokNM+gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OmbbOFrE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SnnU2FxS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 929D3606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 03:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 929D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OmbbOFrE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SnnU2FxS
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDNqh956213
	for <linux-pci@vger.kernel.org>; Tue, 8 Dec 2026 03:47:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K0CTVAF0eNs3XJu5aF0IjWPsl5YY81hTmKAwEZ0hXDU=; b=OmbbOFrEGQcB19N7
	mQzcJt25/NUYDrRrwUROMn8O82yerD6z1bessthvGJrnykuhxA5bSfJjEdDldm1c
	Cb9zpTvlUvQA+3+qNNiJVd1dPocHUk8Y9Zz62FVKjEiG7M93eAULsm12FOf1bkXx
	gHJSWbL9ud6pkDbVSKgfh5FlxJYWfV3FZ3k+V6oUa5t0fuJFjpQMJdVqLd3zIfyt
	vRlJLkKCcq75SY7W3znYFFnD/KDEB0rMNS9HHOvzmxBT2dDNE4YPgvP4zA1TCgub
	qGGmW9ZcOWZguTTK0W/eVcholJJIxO5y8h3USVht+4DUnTvUOB1mPJtkY2CxEWkr
	zE78bQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcs6h8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 03:47:22 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0651873abso37303495ad.2
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 19:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701641; x=1797306441; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0CTVAF0eNs3XJu5aF0IjWPsl5YY81hTmKAwEZ0hXDU=;
        b=SnnU2FxSpqz6Ej+m+NFQ2Fa4A6m4NQhEdRKgPXeXkQKSR3TEFt/zR4l+7pSny4pIK+
         O3paVblbuY5zkHZvrs7cvfBPhRV4k6bjBk4lwG9ld/mbUdrKRS58O6Icoke97bmZTl6a
         K0GGgXOTiyFJG5qamOestDzarFQ1C/9G30SmRbRmyyDVipw0aMEE30/pjAP88eGVfly/
         OyLvKzlfAHX5dxNhVws/GG3Sc8EUgPtC1KjgXTEL39vD/EA0Mzw029iyNk2E7hxQ5XqX
         yNUk26SUAD8dOpgdP0jp495rS14hknZWwPjFoIJAF8KdJTxWp+uKugl15VH2MlAjO2c5
         iIjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701641; x=1797306441;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K0CTVAF0eNs3XJu5aF0IjWPsl5YY81hTmKAwEZ0hXDU=;
        b=eFMI8EJh+TUXQSdcUyGG0Q+UVY7KStEQ2LNbRRWKq0n66vLvUoufG/yOk0RWwV6wl3
         6A7teco12NTQ16LBQ5iPKq6YEAqldgtRL1ZYxBOOORGb0nXJ/G3B/JeZLORmLTRlAIVS
         pyKrn6wQFfIviPnHUjE2Y1glEsK0bIpurF3PomfERNG+NcUaGLhcRw+jkoxwlYpjbw6R
         BA5akkoLHnSyTR5CBZk97gVsMDz9ijmCMtSvWss/vwIHYVqlbGSDjCF54mVKRagSV7w6
         ryw6Toqud154AA3oJb47Kpa3xCW0k5xI0hwfToPrx3X5D/95PFWwP4ZKQaxhRgMQzAn9
         p4Sw==
X-Forwarded-Encrypted: i=1; AL+hErFeobxzZsNbIW1dp3Cj1UOMaxMgtRiHSJiYBqSxQxDYlUoe0xw8IBVVirrYs2sSeZSGJ0hxcDeAURw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrQ6wQRPw6nirgYSIjUBtwvsbC2YNPSoylDVsv04plZHTWM/b8
	2FICyaB+G397yXZhjnoi16uexRgXV57+l2ad8v1GEv6GNcdl9JQR5S3cPorL+sdhb7qIOK3oLLF
	g5+oU4FRNK/PEwjn5HmqxPflKlPNJGw69ZY78V79ALyiJYPvJNlwZqOxNcBg3T2g=
X-Gm-Gg: AZFdTZchExxc0hBHm5qdfv3SFj2Vj0haFHkPjwObwQXWdSl4oP4yIHXKe5MI1dBXT2O
	WqPmdNf0BQqdTEeDWqlpFQFEf9LOCNjmr3Pj7eHKV5evc3YoqHKmM7ssFck/tJVOkK2tCyqBvFS
	2iWqxfj0QMhK4LywtOXilr1g9x+CCIHBFTDQk8Yjrr7GLKQXfJ9NE+RbzFwOGxnh5fvNCVJ0kTk
	bSGS/0HIYPoIq43GLmdEllYH96HqpFlUAYCCc8kNR0LINBfUpe4P9KtdQztwbba1UzCVVTzjwxI
	w3MIR7t23C3pYs4gpVwqHxQ0uKTN5hkWffpsX0jyzQa9kNb+4tudaCxzCAXamk0ouu0O09BZBPM
	AZW1sU20jQbVjlT87VPrYZeYN/RKp9T16ZsBs3eZObAqkUl0cVHJMb2QimZF+ArnIbgKl9JocLk
	0xdGR3
X-Received: by 2002:a17:902:ec8f:b0:2f0:313b:3f99 with SMTP id d9443c01a7336-2f1ba1583dcmr117151325ad.46.1796701641461;
        Mon, 07 Dec 2026 19:47:21 -0800 (PST)
X-Received: by 2002:a17:902:ec8f:b0:2f0:313b:3f99 with SMTP id d9443c01a7336-2f1ba1583dcmr117150935ad.46.1796701640962;
        Mon, 07 Dec 2026 19:47:20 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:47:20 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:16:00 +0530
Subject: [PATCH v2 9/9] PCI: qcom: Keep GDSC enabled during non-D3cold
 suspend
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-9-9d9ef2e48434@oss.qualcomm.com>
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
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b177dca cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=qWrkvF7FP1bAQ4F7tlgA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: Q-bJNEitulDGUHg6UuyoR1B7gVXecIap
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX2ICPjlliZKB5
 GgI+CMLcbxctKh6UxCWp8Dqdw3mGcYjzC3oO01/EfyT1IL3tlRpDKNbeDtDXWO6/vNf0S3WfHgJ
 9Ddas4Bcsd3C+YAfYgxEYNWBYUun5Pjj+jPUQdhtABVOc+hcZldvtaEwLFi4LktR97xZCSpO9Qh
 gkvWkKiXAdeckjWmOIsQnoi0fIsWHocErlt0dKAEf10y6QolBg7aSBD2eYy901srftuEMvawZfI
 8tEi3C+47B3sE+aoCgi4YGvcZvPTpNfVnHzTUaYPELEYeOdduxLdKojY2Us4zVTpTw7P/ibDE9Q
 XrltuLPYqGlTwlODUKIlKobBlDP9IGE35JuR0MguooAfpdgoSJFJ4u5QCl76tXJUy07mq9IUf/g
 BK/qgY5jQU3of+tvpbFWuKhtv/lBNlq+QPaS1sPu9Arpp9Nv6q0UdSW6OfDacyKuyajJXlHooGx
 wlrAWfblwHXhvkJh+GA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfXz+VI+6/5Y8eV
 XAWrj22b+k/E7U6tc1CxQoAE9KHad1OoYgOterUPhWZeW4xPNsvJpU7nYn79Nsexb75sIqWPG+/
 sOpr+dN+XALpAGsYdLMPHi3FsVM0L7Y=
X-Proofpoint-GUID: Q-bJNEitulDGUHg6UuyoR1B7gVXecIap
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014

From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

The PCIe controller powers down the link during D3cold suspend but the
GDSC is required to be kept ON for non-D3 cold usecases.

Set the GDSC hwmode to true for non-D3cold suspend paths to keep the
GDSC ON during suspend since the link remains operational and the
controller resources are still required and set it to false for the D3cold
link shutdown sequence to disable the GDSC.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index a890acd3ddb19cca47d2233d5be24db7adf69572..8fba93c91ba6559a9a6c80a8adada749c23730d4 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -26,6 +26,7 @@
 #include <linux/pci.h>
 #include <linux/pci-ecam.h>
 #include <linux/pci-pwrctrl.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
 #include <linux/pm_runtime.h>
 #include <linux/platform_device.h>
@@ -2527,7 +2528,12 @@ static int qcom_pcie_suspend_noirq(struct device *dev)
 
 		if (pcie->use_pm_opp)
 			dev_pm_opp_set_opp(pcie->pci->dev, NULL);
+
+		dev_pm_genpd_set_hwmode(dev, false);
 	} else {
+		/* Keep the GDSC ON in non-D3 cold usecase. */
+		dev_pm_genpd_set_hwmode(dev, true);
+
 		/*
 		 * Set minimum bandwidth required to keep data path
 		 * functional during suspend.

-- 
2.56.1

