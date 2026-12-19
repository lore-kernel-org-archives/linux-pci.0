Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644166;
	b=VrAYKE1j79XC7rUzXaB94knL5moHPf5s7ytCxwmt2tmnt8E5srYoUsX9bY7jhI9V9P7/
	 prDuLrMMY9jsOubtywofZ3sGfma46aeN2HnN+CIo2wcmU6qGisnADkhOI1mSiY96TAxSH
	 EYCrFSqEvFqVq5kKjJZOaOJzu8/M5KSIMASV4K45dOaRUsJFcuaRiO/9QU9MslwzocZ8k
	 hy9AySm4Cb3/tlFH9gM2695STJ7LiOyNvbKFO6gb9VocGWDk1v86HMF4iQGxZI4C4wOU1
	 oxbcP94V1bQT5YBZa4+XhzGSzuhjwVrgtnP/306bqw2NkEyGZ32W0EeSyHMuBIf/9zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644166;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qcdRy3ORBABT9R1OO65t3hrdRAgRbU52/WHuvE9s0MI=;
	b=2HwEFElAyUWmTj6WXum6dgBMiufdKP1o3b649290Ug/vsA8rbyTxIExBqZ58zgwj3yy7
	 hWMzAZjVjUjPSev35jUVCZ3gVOGbV6p235qa64Ohpn+Lv+xqEDN+KO4VEL+iQrrqpzMOA
	 W6lWQoyHimfrFJI0oJTCdxLPXFLwSneHE1KhxANQnV2tg23DISBt6AUkmUELURDmDbIFr
	 oluWjZFNNNrc3KJMex6hTNwOt1f2l4hDX6FeKMyrbn8T8DGrHJ7fsilBQhOhfi4TdUd6N
	 07a1M+u1Qo45mQKUxzNRbvgDWnoCUDJ8HZchFPkY+oNafA77Vxv1F8gauZGNJowS8iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEZQGBvf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Weje2jfC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDA5606A332
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBDA5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEZQGBvf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Weje2jfC
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINS7Tm2674498
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:36:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qcdRy3ORBABT9R1OO65t3hrdRAgRbU52/WHuvE9s0MI=; b=LEZQGBvfhYnvWder
	sjFcZm1Jtrz3bXMog9mJgY6FXi8xHQfIzb/XXy72RpGjzRK+AcdPO9VpvwxChis9
	eh3OZzLNU0N8REoS0riyhffvvuuiHQLvjzXY0e1Ixr/D1CsTAi5XcTI8CGapPmrJ
	dNL2hVpQgxP7t6UPpFR7NPoEif4TOYHPNhta7DqX2ee0fU9TSZXIxuFtirdsW9vP
	jSHwhDEiuJ2pqUCg5lJTMyCwU6IC+74pXx+iIxT+rjPR43dEpZKPbOO40LmsnfU4
	0Y3S1Lnq6SM3eylZ4DH9FzM6PVxqqvihf2nYTF1fhL7gB3qwUwRPXHifnKtT5XLC
	3p/6nw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1tbk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:36:04 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce3e6d577ffso921887a12.1
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:36:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644164; x=1798248964; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qcdRy3ORBABT9R1OO65t3hrdRAgRbU52/WHuvE9s0MI=;
        b=Weje2jfC9RBR9TPeU/di/FsNJ2G2EaolhIVJfDoV7d6WJZR83VodItLyQvLdVfzYUj
         M4lRnWzTboP8SB5WQjYAF3vaPni55HGb1x68Mpxn1lYuE22ovkosDJdYHWrZE/Bmv2QS
         n7AoMpkgYjdKqRIN59rqdEbya+m997ZyM6QQ6X2WmjBE5/FrrfgRJ1VedvSd0ERzCJul
         NgycA3ows2pqseC/7BuTtn5MYLsasSSys9MRfmwVmsKKoRJDeIZCMB1HZuOOiRxUGROn
         yTGqZ+WMUsmH0510PxDug4ONRBuoxpCpbT/Le4Gd6vRGYJO7tcLGMICejP07TCG0WbUZ
         iZVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644164; x=1798248964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qcdRy3ORBABT9R1OO65t3hrdRAgRbU52/WHuvE9s0MI=;
        b=fJ8RVJ2zCfea56Q8a7e0Ilk1KJW/7D2HDXl3lbXE9W7d+vMCw+J/7SRHhq9w95qPsR
         8EnAuzSzqZ21jj6YIkN2ICjYl7N13jgFG1rJ4tkRtUN/fQpmURaxkAb8m3NL8bqfjYyb
         491UhJSvs+tU6mB3KlFb0VXpgjYmw4QMBeNZluoo4XOWB6pKVTMmnnxx6r19K9RVTnFf
         hogvHlk/2Qn+K3hzUUwfam4vzDm6xvA4obzrRcvBP/pmqnatBvPipth23qhsXwaPXpNS
         duFwBiwiywhfbSc/oxs7bZZCm9HEF5tolmaukStMOcP1i23PizT/RbeWcysWWTx78EiX
         xJnA==
X-Forwarded-Encrypted: i=1; AL+hErEHBMFs9TsIG0HjPKsZk3XAk6E21Qd/r34Q7BJeWhZg0Dh9Yl38rbIGu9bqohz3Wa219QK1DRrTEZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMzJVjjR0J7ocRaxqqDaRMjhtY/9UhiL+dir2jHGB4vsQhZ/+O
	86Jxumg8pZ9GWPQVO4d+JHnUMhXd1PNh7/XRs/d+pv4al71UxNVj4P1a8AJd3aO50oFgH0BQeGB
	hxt5mqiLgg+sbKm9LmLtonKgYtvgshgAvE8jxneap/ZgQSlbRYnx+B/8HWGXPonE=
X-Gm-Gg: AZFdTZejxY3Ui71ip5x1AGQ3q/ZcsJNhv1MhhEls6Y1+jL1IuVwZ6fDtLPJQoSKZkXw
	JE7iZcBF5U4LRdvU/FMttP4HXSZRHFJoNiaS3yoSDuXWetLe+gqTcw1aQfAdTZiXxAYBBeh2vG/
	w51IevZFLKEcOmFXcSTG4+ehHLbEmzJa39q2qrNsNY7DfsWHNiBd1fpdvGgWa4+XC2C0melHQUJ
	KXdp3R/8w8ZcG1KToF/N6wRpf1zoxagWUpQGibh06il6LEN5ypanV4/ATwfhrQpWQPZHnNT76xq
	sy00cQ/GmrhYytcnA+RIiTbT8IV0906WZ1EpZYoGiSFmzr2MTDpAsdX8AO61KX5i6hPcnSaicuz
	1OoTvR3U2oid4kYhXf83RHG9A12iPZZabE7wU4a4qqDYRTEOHTngGG9YRGGM5P3Om7FSa5Wol8B
	uXg3WAiZ59lYsdkaXpsO4=
X-Received: by 2002:a05:6a21:3b8e:b0:424:545d:6ef with SMTP id adf61e73a8af0-42cb08c66c0mr355562637.0.1797644163597;
        Fri, 18 Dec 2026 17:36:03 -0800 (PST)
X-Received: by 2002:a05:6a21:3b8e:b0:424:545d:6ef with SMTP id adf61e73a8af0-42cb08c66c0mr355540637.0.1797644163079;
        Fri, 18 Dec 2026 17:36:03 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:36:02 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:47 +0530
Subject: [PATCH v2 11/13] PCI: epf-mhi: Add Nord endpoint support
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
Message-Id: <20261219-nord_ep-v2-11-1e2287dffd23@oss.qualcomm.com>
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
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1839;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=Ci7R0f2QMi+3pLashsiEDyLrGds6Vsiq95aYnTndp2A=;
 b=WvmWyFSdADCWQP+A5C0NT1MYOa2s1BKHkO1lhxjZymTYcl2gwlDhv4rjsSQHvDsrfmSys9uwH
 W3MDkqd1QSlDaqaglHMh5o40g+r9z7b0QWYF+KJfxqneeIplBuA44Ur
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25df84 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=-BGyM8POLA_osPWRVsoA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: _MmoHNcPZXviWGa-K2K_Jpim64dhfs26
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX1qcE62AMtqs8
 X8uFDR4VsqbHIh/cHIRrYQ/8UudyKozbpxXYChDcAYm2ZIAtdc6tWJNibiXWOboU5iwIa/TItSa
 R/vC4HI6S4GUhogzvAJKiUWzyT68dH3S8m1Br3d6ObzZh0d5N14SX7pHVfRAcDyA2Tvkbe4dvNJ
 mQYtV7wmSJEJfKoSJ5MyI1mM0MDJ9/dzObuAIAF4CchmhO4a4QnHqBP2BlDolbRV3iSi/3uuov0
 vL93JGSgNkUvUoaMZAzbkVe3bSt41v/6Cn0YlSD17353IiTrUUM1AnW30/u9A0Mg9uEg9lylH4e
 fsW4VaMHXjmg6s6F5VJbqXQrS228COCW77uGIRXd9QMQrn7yydoPqQdPVReAFL2llIkmwSDZTfJ
 jkG9PUvKvwSUqlDMAEKIrBdLKF+IDZLQYsL5SjUJ4v9ZvTnjEWXvjG+Sh1wxNnDqaiQ+J/0VKgo
 M2OAjr4xNatMqt3PGrg==
X-Proofpoint-ORIG-GUID: _MmoHNcPZXviWGa-K2K_Jpim64dhfs26
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX4632GXizPOi6
 foeBJ6jdXKy+3YocyYJ5dOWyejeRMf5zk5l24F+znHP/gFiGgKLcWNorlWdEJ/BotbUam3yNO3+
 oY21Rl81/jUfgJcDpZ/JHj2gAU/by2U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006

Add the pci_epf_mhi_nord endpoint function info for the Nord platform. It
uses the v1 MHI config with the MHI MMIO on BAR_1 and the MSI-X table on
BAR_0, 32 MSI vectors, eDMA, and a Qualcomm vendor/device ID.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/endpoint/functions/pci-epf-mhi.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/pci/endpoint/functions/pci-epf-mhi.c b/drivers/pci/endpoint/functions/pci-epf-mhi.c
index 351b7b5315fe..e8491ddf3823 100644
--- a/drivers/pci/endpoint/functions/pci-epf-mhi.c
+++ b/drivers/pci/endpoint/functions/pci-epf-mhi.c
@@ -141,6 +141,24 @@ static const struct pci_epf_mhi_ep_info sa8775p_info = {
 	.flags = MHI_EPF_USE_DMA,
 };
 
+static struct pci_epf_header nord_header = {
+	.vendorid = PCI_VENDOR_ID_QCOM,
+	.deviceid = 0x0142,
+	.baseclass_code = PCI_CLASS_OTHERS,
+	.interrupt_pin = PCI_INTERRUPT_INTA,
+};
+
+static const struct pci_epf_mhi_ep_info nord_info = {
+	.config = &mhi_v1_config,
+	.epf_header = &nord_header,
+	.bar_num = BAR_1,
+	.msix_bar = BAR_0,
+	.epf_flags = PCI_BASE_ADDRESS_MEM_TYPE_32,
+	.msi_count = 32,
+	.mru = 0x8000,
+	.flags = MHI_EPF_USE_DMA,
+};
+
 struct pci_epf_mhi {
 	const struct pci_epc_features *epc_features;
 	const struct pci_epf_mhi_ep_info *info;
@@ -1009,6 +1027,7 @@ static int pci_epf_mhi_probe(struct pci_epf *epf,
 }
 
 static const struct pci_epf_device_id pci_epf_mhi_ids[] = {
+	{ .name = "pci_epf_mhi_nord", .driver_data = (kernel_ulong_t)&nord_info },
 	{ .name = "pci_epf_mhi_sa8775p", .driver_data = (kernel_ulong_t)&sa8775p_info },
 	{ .name = "pci_epf_mhi_sdx55", .driver_data = (kernel_ulong_t)&sdx55_info },
 	{ .name = "pci_epf_mhi_sm8450", .driver_data = (kernel_ulong_t)&sm8450_info },

-- 
2.34.1

