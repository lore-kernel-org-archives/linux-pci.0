Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646634;
	b=fRVVlA1MJOxEeAOHEzBmthOc2iuW0Y0V5knlnm+FvE/1+CyQcI7+5gsn0Fn6lrFWPMkI
	 6oCrdPyh1m6oOannxycLhYDlj15qaTkq7wFbrD/4GXlkhvoDlbCni7/906RQj55aGXXix
	 yh08hqY/hPDj+m1K55j8ab8QfDQBajkmnD+eVtCnsZsvO4UuYs620vhj0U5RI85DQB5KI
	 hM2WdF07uCknRslw8pi4+n/QDRd8rWYge/kQ91RNKjDd8s4YxvZVXc9iCzLU/XchV1iwW
	 q4ISJ/Wit6S8gRDbJX8tTNgY1jtdbuYI2nnvHT3asZhNN/1h1zmvaNfD/CgiwKDl5Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646634;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
	b=e8/G5J1rC9Po26v5z03vvwiqTZIlVTOJxzL1yq5YC0uElnW0bfiqaCs75ffuMebj4emP
	 RRaAR3c+w8RZUkoZEo/4QZk8bNxMa4AvWtYGOdVy/1ET9V42TfDoF+EXn68/uz5EwveAY
	 JUYZGagT8ZiPLC9odj1IURrWgi8Fs6dXK1paJJHajII+4JeuINGAyjIcGR9+iVOmUY6i3
	 qMoHuvUxPtE/r09Gvg4AM3scZiU7iQnWoabdzm59vLBKFjhrR8/w2+6Ct8R/ZPWSqOFon
	 S7BE5PcwjRx+kLWJdE4HOWMbwC433rhmsaO9oTSvTyr9x8PopTKEB37EN+gKkDwIc2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bqu1+D5K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zi+CNPd+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A4C606A32F
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 02:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A4C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bqu1+D5K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zi+CNPd+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRkx4864617
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 02:17:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=; b=Bqu1+D5KJTAw5cnd
	HI6wp8JAL1CXjNROX0l8IHSTSApwTyKooCzh3PJGXpaaqYkpLxFWNo35Nwmj27uT
	oIhp/AAwY8hm80f4k6qDPl962KPz4MMKs4n32zGVTGaP3yk5Ga7yE/HL/aDMwR8C
	dhbOVFckbe4njyX+q7AmEBKBnBM1qOO/m63w+eELwKkE4zYXq7EzBV/yP1JyGDs/
	Ydi6DB+jgAgWenQFk9GEQEme/40LsW0MWkgtlbAX6R/qgtANocSoIzqipMii3Xb/
	cM9a3IrcpB/IwDu89bGozrqZG62IaJdpqwo4ZX+J39++KX45QksJzPdtF0Q7n4pV
	ivJaZg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbc711-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 02:17:13 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso2132449b3a.3
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 18:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646633; x=1798251433; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
        b=Zi+CNPd+F1TpbbdxrOk1YjfLbcaovYoKzqbxCKBfo5xl11QGu9wagwMBzOFoOUGm4m
         hsHyCeBHiRwuZR7vyAODS2qpTjlSj6nnbB48aDIG1PIYpcTu1qKxv2b+WouUTPBM7vfi
         yD6OBswloHZYJr/lK1yg8WHfotITnC26SlF43xf7re4XUbjXVjAxEdlhk5mtiSjXg6P0
         y46wJGlqVL0rh6gPwPHLb8tJRNPtDF6F61VRbaz+BpHWWFONOR9gQqXEugkEmwjAh1cZ
         +HyI9zjgXrsvImxqthFoF5T9uYrk4TqupBXQPETVz7qvTMW0ljyDZOJe2votQDTdUF1d
         Tixg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646633; x=1798251433;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
        b=nZc43XuakQpiTH7WnAeNZz2GCVobaLTZY1UAnAtCDXxDF3Jod8uyuFMp2RvxOiBF8Z
         GDXoDaBdq8NQhvLF+X3fJzYg35dYGInj4TWBGz5fdL+OjSushI2N5hcGFgLn27cLsZQL
         fNhNOSbaKQMJyhHl6HCt/Dg7pOC0GkaeTxoz0/eAXOtY4cokWWiIqVjb57EHkiu5bwV9
         8y6Xac7R+dSNmUYPrxEyFzEJoQrP4MmXvCF4yO24IRl/KLa7ZPx9pm+D9WrfGXpTcBhc
         hPEZ6VTgGynTjbwcUNzWn0hUfc5pB7Vj8txTj1xHfJVOrjRWDlvCTXA354Zz4NEVTjsB
         idWw==
X-Gm-Message-State: AB4q+uFMzZrL4Cvg9/9MIj1b45fshnKxfq2WdxgQEqfoYqkaCKsowObm
	pjGnjxQ7VSJ35FDk5l0Dn8HlDi+qNL+o65YDgKB6yAgicVs2ldOHOpTy+x/dyDpEyo0JYaPOhTi
	/t/9kT2xsDit8jkdPYgu8pil1TqFDNhpes5Ujx061z+I1FuX5l2t5fepM9IfdPiQ=
X-Gm-Gg: AZFdTZfVyuqrKBa76insN0p82jAP8QdIREb436OKqCTG8ZlnC91FQxQbzfPERQ/TwSG
	8tI1KPY8P2btzJmuKwW0g7V4lUdXR4gCndmszBPvZb0OES4+LQLb+A0YdWAMczZsVbor8zqu5s+
	tS+3lIgrxGxJzGuHQNE3JImoxHcYSBc8DlN4cKgfj8FyO+iU/UuIlcbG2ZSMrhM5X3m2pb6zR7s
	wPIDmA9dA3w2dJuqPUQCdXJW74cC8VQVf5rqWbDGqmtFbn7pow6YDZ80qT2rdg5Jz+JjAQxmyqG
	/tizbF817BKsd8Otn7Cw0UG5LHQmBI0Uz7fpQl4vIR3yPGRa9BWHrIM64LfZp6kZIlLMSGJvXBh
	GFYnsIngnI9gVwd+IHqobSgY6BTi2Z4tMIoE4X95SfDiyY8ePp2ENvx7aGEhP9b3tPZMO2RMWAl
	ia9lc+RnSlA2Dz1gTRmlc=
X-Received: by 2002:a17:902:f787:b0:2f5:4c9e:8f29 with SMTP id d9443c01a7336-2f58ccd6031mr2677215ad.41.1797646632610;
        Fri, 18 Dec 2026 18:17:12 -0800 (PST)
X-Received: by 2002:a17:902:f787:b0:2f5:4c9e:8f29 with SMTP id d9443c01a7336-2f58ccd6031mr2676975ad.41.1797646632151;
        Fri, 18 Dec 2026 18:17:12 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:17:11 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:46:04 +0530
Subject: [PATCH v7 8/8] PCI: qcom: Enable ASPM disabling during link
 retraining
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
Message-Id: <20261219-bwscale-v7-8-060f9fa00d66@oss.qualcomm.com>
References: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
In-Reply-To: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=1054;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=i67JJonpgwfnxwDe7I+MDq9tUPpBUXXs5wrlDi9wsFQ=;
 b=YKAim5Zxr8AbRjqm5P54zO9n4+KcugyhTVS7FyNkinMqNzBDoaiGGAGLCwVNZfW4XMZ6yMLJ0
 475RZ+LzOwdCiq6qBc1eyglcZqZbIzGUDZLByFeg+5mUputFzoogS6c
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: My26lF0jQ9RtyAJ_PxqgqHcRA9Hg9jz0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX5PnoJiCofOJr
 lWvVhHpBxYr8b8lmJLui7VJMmSwFtXu6YRgIr4m6wmfOuQe7XsTjOA/AMl6839nI2kcQrTeI7ZN
 LzsZosaXVNuAmJ3XpUy8OCXa2Tc1iFY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX2tewlGepD4pM
 zRndLgFIC3ktWStJjpS1vyMh0KzqMs2flq91z5FKlJrWQNAQ4JeiiYP+ln+HTnfSy5ueN6zp0ms
 vo3ARUOrgVfakvM4SjK+03cqycDQIZir3vW37YWAa5h0bdm4UjXYE89OS1ZDNmuIFV9eK+mZB4v
 J9B+rDPXxrjdCeDInw3ScGxJSamBUjydc946RufTv9bHbtkb3gv5/Ih+VTjNa4k31I7ww4US7qr
 GWq86Rpf6FVZhv6mxl7EmaC+xOg27PHtBD1Lk7Us/QEWAn4GvnTqyjaXBjuHfdUK0tc9kSUj2ib
 gsyFE9Lta9WClLlikrf8uz7xPYp6OeNbDOlcPUCJkuUZpdtzDC1g8Sjm+IxUuICmlqmhwh/DSAS
 DUEbL5T5NOkpMINn0O/8DaaAe8B666O+0y3W3hxdZBGppVBJfAe4i1sVS9CbTF6fJNnBH8Q+W04
 uxJpkB11TwnnOO5mjcg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25e929 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=HRYS-n0XVFqaSR6kwB0A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: My26lF0jQ9RtyAJ_PxqgqHcRA9Hg9jz0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190008

Some Qualcomm PCIe controllers have an erratum that requires ASPM to be
disabled while the link is being retrained, otherwise the link state
transitions during bandwidth scaling can fail. Future targets fix this in
hardware and will not set the flag.

Set the disable_aspm_for_retrain flag in qcom_pcie_host_init() so that
the PCI core disables ASPM around link retraining.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index 3b30e483874d..43b91c9e0adb 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -1522,6 +1522,8 @@ static int qcom_pcie_host_init(struct dw_pcie_rp *pp)
 
 	qcom_pcie_perst_deassert(pcie);
 
+	pp->bridge->disable_aspm_for_retrain = true;
+
 	if (pcie->cfg->ops->config_sid) {
 		ret = pcie->cfg->ops->config_sid(pcie);
 		if (ret)

-- 
2.34.1

