Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701620;
	b=xIMVNesSxYsnVafF3LZhjZHrl6Nk7MOeU/p2EaVWBcE8P/E5MFbmv4TOMVsiFV8DXkbA
	 UQcP1EuiFSSQO5gJrhOOp8KxoUDKmDCUR6NC19tihIy0t657WGRxdcIFEIebaRf4LewNc
	 +S+rGYwq4msjv8lEyk461WWDUz1WM2QfcpLqzd4Toisb+gpdlbT0pkxeD+NFfO/VyC55V
	 bwMo5CyjIWfXCDOVrebE8eDzCZUw+pEuFQSL7tE0113OVe7DJS/qhmXwXCFIL/oVwq7P8
	 3dx2z0OdPdu8po8tOzinil3LgMaNg5Pi64GuhsUxf82IEusWzl2YAb+2C5hURkXv1/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=;
	b=i3VrWvXFHbcRnJG3aA7pPKL9zHnI6XlEXwM7P/R7+Y6EEJ42FQjS1g9NNNT7C+HrnBGf
	 pT/Pi/FSaiIc5Zl+uUwwRVY6U+qRhBXC8NNDUtmrGbFRJ776PSPRSOfs98QBqufc4/mjY
	 dmwlp1Yp4LF+1tYpFXM2Waz7sZZf1m1ut+/UlixqGCWyfsgJuJD+nZQXtt0BEBd/C3Btt
	 Joc8lijyj717Qgf1K7f1+Z6qgBJrmuMxo0KYPjL/PT0HBi+d0dt0QWBoBb0D6bjLQsdxt
	 xDNB8AGjdDbejR+PhiZLyRxrfJWq2ynxx0sDr0Fo5cPdXoAwHFM+PqGgexxu82b8HNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EvBDKRHH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jd5U+rgF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1A3606A330
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 03:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E1A3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EvBDKRHH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jd5U+rgF
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDNPt1299562
	for <linux-pci@vger.kernel.org>; Tue, 8 Dec 2026 03:46:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=; b=EvBDKRHHV3mnXC4w
	VOso4AUUpKlnsn/KixPK+1uiDw2XKhI/Ja+TE2ccC0Oo7jWsU8JMkedBB7fUDApl
	Kc9Vwl/1HIV5DPSV8OFTmEuOMpCb91a9ySx+IfZ9dvcTHyAPqo0i6BTwdHD2ePrU
	3/3l8phBMFq40ku/NZC878SoNTmGxfQXsV7eJVN0lCgBG5es9pIbZthIXavMQ3Z5
	LleWyvDCDBSVbFi/mxXx/ECkERvO4IZKQiVJJVPPYd/HXW1hMc5BWQlHKpNmrdqm
	+HR4O1vamH9cu4NKFVa11hVOUx62dtYWFZFC2oneSQf2Auloifri2usLSXkuAS61
	vUVD+A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewbtqu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 03:46:58 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05b674e3eso4613525ad.0
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 19:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701618; x=1797306418; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=;
        b=Jd5U+rgFx09hj0Zs4TcMSkrCZ2SBhP6MNljB5eTzTqDO8K2HjvFjDlewf/z+/aEZwY
         I171p/VRCRHyQCXE5a6GbIuBXnlZF2NVjvoSuZAjFoHk9SooxxXt2qGCdx38krBHxz2u
         AdeuVShjPIhiScdHUkUOJoDx40z05GlLsc0Bf7w9kC+LJ92L6vl7A3z5jY+e5n42fRby
         jowKwLXCOh0xN9A/g3Mg8cbur6YMZxyprsuXxt00gAA6E3wXLTgy5pKOeTsinoNV5lNM
         mitVgoDLh9rfQUMpNl+didtBbedYdbHYtvMXKGFHzpLIYfCdsRAgaJlT5bAyw9vQca4q
         moUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701618; x=1797306418;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=;
        b=wITWYhcJL38F92Se428rX3JJV7ssBuVENyKRz1RmuWtag6BvexwWNh6ukGi2SX7nLC
         /rEJDe8SWhsibdrqNtHXAVkehetNb6Wtr6sLxhTdKmDMpWBm+F2HCf+0VhCsh/NWxc1R
         1r3+RnzM4/C3IMRv657r8fgBznB4cCKfr4S503CtJqBTS9MwCE9kCIYeKkp9uS92csAx
         AAn3NcRHJTjTPpH6DW5At9YbN+NfHcglMjrrVZuM43fL2mJu4BNBuY7vNsjiyc213ZQH
         2AnvAaGvJ13OEqJJmq/qXp7ZtWphMzylPwQceUdj45+eC17v/9XmRgmVNoV/4zLEzKEi
         xRwQ==
X-Forwarded-Encrypted: i=1; AL+hErEV4XMhvymmtlgf+0Lems/xR9RS+dDlurTtVMiAYPjn7rD6Ow/8XpiV6Owa4WsuQt46Pm89SLNec08=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAKeekiMOdrBPFbtlh1KF5hPuSuViNFbLRA+jHAarmH+JlitL6
	Gtc10urKi669UvSpo7SCRD0JVySXIERDv6jheSEQ8qu8Heklv15MGF3VxyN1sj1xCyd1mDMEJXk
	12UMSXjoXztquJVazNLO5yRZ+7hxQDb8JM/Jtdd5Xi3twzQr7ScRZH+lZb04r/fo=
X-Gm-Gg: AZFdTZegFpSCfaiigEnd2ooy0gbvy3rlu2Eb4McjTo5/DBVYgX9ix/i7ITzSO6PSR9h
	fbaMydh6ngCTQDbRfM/i1jvf6beufAE/lc+X7MboA+y6kvOomf7jCzbe6iIrboIWisv1wxrIx/X
	OdnFWUu27DsN36eZEG5fxZru96Gby/+XC1cz3CcfUK6q7Cy33eZmM2vJ3/QVA26FD3U7szo+c6S
	LY1Sv8knwD/fkW5/3oWnLDy4uSGwivnsa961FM1jjFTkmlAde92ZJVFz1PN5GxPjV4ZI8OscJCm
	MCrPgwCutMACANtr7nQJssY/FCDQ0TU5suFge/YM2UVssWzBVJ1e+8iAiA9Jogr2T+pwehyjtkP
	DBEFmx2QHp7aQUSBaRrdENm/aVhA1UulhcO562rPm9Yus4MhyZHK+db8hxbUwIdnbvyCIG8jXTV
	e1+k9T
X-Received: by 2002:a17:902:ce07:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f1ba225c8cmr113468755ad.55.1796701617559;
        Mon, 07 Dec 2026 19:46:57 -0800 (PST)
X-Received: by 2002:a17:902:ce07:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f1ba225c8cmr113468645ad.55.1796701617122;
        Mon, 07 Dec 2026 19:46:57 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:56 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:57 +0530
Subject: [PATCH v2 6/9] usb: dwc3: qcom: Add support to keep GDSC On during
 host mode bus suspend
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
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
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX/TZaC/X33tOw
 wqV+7MMm/hiMRU1CZp1UP4M9WGtatGpVvHV1YxCIG6IrsD5gg1aYwz6Jz3XwcQ0iAkyevRxQ3GO
 bVGtOCh0MTOmY0p0yukddk6VM1L32wSha0Cii2dbQr40Q+24JBy9YdkMlnz9jUBWR6fqXQzRx67
 FRFjoHhdICq4w9GT/gW1SLEc7I7Sfm8jljHs9lhK1V+WZzRwmmSX5LWklY85qGJtiU1IKrmhTiy
 golv9Yav5ZCKnjQ+r6p3ImxOCHfckaLZ5fcB6iIElILayjzy4DDB3sStiRC0e3c9q/zj2r0tdpF
 hVJGdgqbUYoUMZU8au/tG71bmuLC0uLTL+uBnCTiiF053fB++6rp9Ocd32nVyQtPLE+94DyK+Zk
 QCKxIa9ZyFxTlGqT+BwhPCoIJZFXqXENs9aUlsacmK9LWaL6k0TySRdC4QJw+cQcD9THg+AjgEL
 YOrwSRpmFwG5wopObeA==
X-Proofpoint-ORIG-GUID: mVYatSOmV6AhEO2mGAcjbE2lMouS4GDb
X-Proofpoint-GUID: mVYatSOmV6AhEO2mGAcjbE2lMouS4GDb
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b177db2 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=g78jQFkTSXp5-VZghQ0A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfXyNFxX90XYm4Q
 /7kXJ+mevD8HpVk4oLKoBJHpqiR4qxATWV8whTuUP2F7S2Y8kdjeOW4usEDhjZQwy3DBsGXEP50
 ueApACu93Cua2q6oIl3Ez0W8mgXLSiA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014

From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

When we perform suspend in host mode, there is a xHCI crash seen on
resume. During bus suspend use case if the device is wakeup capable,
the GDSC needs to be kept ON to retain memory and avoid SMMU faults.
Set GDSCs hwmode to true to keep the GDSC ON during suspend. And set
it to false to ensure GDSC is turned OFF during cable disconnect or
non-wakeup scenarios.

Co-developed-by: Prashanth K <prashanth.k@oss.qualcomm.com>
Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index 850e377aaab6bca8f411f0bbb6f8dda5de8baffc..0b514a6b2869150807ffad28ef4c04da42bb4067 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -13,6 +13,7 @@
 #include <linux/kernel.h>
 #include <linux/interconnect.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
 #include <linux/phy/phy.h>
 #include <linux/usb/of.h>
 #include <linux/reset.h>
@@ -410,6 +411,7 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
 		for (i = 0; i < qcom->num_ports; i++)
 			qcom->ports[i].usb2_speed = dwc3_qcom_read_usb2_speed(qcom, i);
 		dwc3_qcom_enable_interrupts(qcom);
+		dev_pm_genpd_set_hwmode(qcom->dev, true);
 	}
 
 	qcom->is_suspended = true;
@@ -426,6 +428,8 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 	if (!qcom->is_suspended)
 		return 0;
 
+	dev_pm_genpd_set_hwmode(qcom->dev, false);
+
 	if (dwc3_qcom_is_host(qcom) && wakeup)
 		dwc3_qcom_disable_interrupts(qcom);
 

-- 
2.56.1

