Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697607;
	b=uI2RKGEj8odMOQKwze0Tkl68b2z+rBaGKLAEGIK5jIw9QyIaRzpXJGolK2Z25XHZXbyF
	 Z6jvf1sKoTBCS3leVb6pqQO09AL8Z7avCBCrwRanPDybNs31ax3fWd16zfSrC6J7DW12Y
	 fEXsL0VFyBIEwKS00KxBGWYVNBBMlAFnoVnig8hcdKydaOWPRz8qMTaTkUCBJPb3NDltl
	 VfTFt/UfJ0zpqgylEVdf4KpPau58O8yikEMuvxavKQSy+YZe6Cs2fnbIZu+Iub6/uv9cf
	 iwb9rI2fqfEmHBGlIo3xt92l+p52ASj2wOIFLttyOI7EEQk3Eq3ocoJ0Pkc0+jV9BWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697607;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ji+RPdy3edX999LRAj1P03LePBbB8vqnAZcxUFBuetI=;
	b=jAQ6HZBpP2CAcdBDdbuqN/WjZisdqW5rLwzWwyy/pAk9cTvmf/2y1zIywaM1gXqTVm8k
	 Ign6kYUOn9/QvXt+G4oL0L7OilqIl7z1m144JCPkaElcSVauxyderxi00rmXM3zMwofsG
	 OPnkNebn0zw9MBobodWwqcILO5Vn1SaKHM0QqSreTly0jw0G6Z7S60wSjHGezMVEbcAnp
	 oPwhvtTZ3d5vyCtbyu/blEUNZv6qo//hZtGQ0fffUhr+6RfpIrKVDwLMv0yDwFZKMrwjb
	 Ssj385Fg5FuAqqriIhcQ7YtHX4seS4TeJ/83Eh5DLjdp8deyWFsfIufdfE9fe10kGGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="DKD/nRyG";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PelSUfMZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62E4606A31F
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 06:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E62E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DKD/nRyG;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PelSUfMZ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5u88P1117853
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 06:13:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ji+RPdy3edX999LRAj1P03
	LePBbB8vqnAZcxUFBuetI=; b=DKD/nRyG4YUG8OxV0EQ49S6xdcWZuUKr6yJlxo
	e9pprRXkkVaOue46Pgf9GlFvkuNlphJSFnUzi3dAk18qmQaYDBIHJ44BdhQqsyXG
	EYpLd00zDT6B5dFEznK56ch/YN8UJ1Xx+RgpW9o1FxZGiqA/kn+Hr9kc7u9BX22C
	4q49ErBgcXONR81pWkdVQufJgZJIBMqs17BQA53vlOCzo3ZIdOEPPFy1RCvx1CoO
	hoNMOqlLM/5ib/IdfR1zlEa60+py3lFQO9OvfnpY/Vhsoi04sAC6W/DGyR8SXArM
	TLbIhJvInLQLxf56UeTAIHZaeRUdHE0AHSBFY8o0X/lTviIw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m3a0ax-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 06:13:20 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc3799ae1bso4136873a91.2
        for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 22:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798697599; x=1799302399; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ji+RPdy3edX999LRAj1P03LePBbB8vqnAZcxUFBuetI=;
        b=PelSUfMZw46Og783QqNHmEHX55UmGucgeXnTdP1A98pncbysXESU1MU9K+OJhZGQHE
         ue56K8lChrmAYusEyou12cCAUQD+CxMo+p6ZGDxmvJgEgomFIKYg6lQ9fGmrVC4nxF7G
         Mcz3QAoKXoTqzFx3hJW2Meu9Ud96jAH88yjpaTdC8ZltsiGGA3yhJ3UFQMKZZQl00g5r
         Q4OYBA8WXDnSRF3jq0FHOgjZwkMpPCDbsLOLkLCpegYiuUYooHX4vtsFHOtH+/9uiDyk
         B2EnDch/wtWhxRCrIPRuDVP1aefdPasj5XBNUYrskpijaNK7ETcxYNsSEgiYHJaIcyxv
         ZZCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798697599; x=1799302399;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ji+RPdy3edX999LRAj1P03LePBbB8vqnAZcxUFBuetI=;
        b=ubYbyZIjuENhY+jV3EQuZcGLH5uJT1+8FxO4sqvb9IJlTq2RMJ8PYxh1+5KX2hBDql
         1e20v9LA1Mxhv/YEahPQG5Vm8jAYCdhpSNdxu3YFQYWm0HQyWjWdufNMczXdVrK+imSY
         gjZUiQtBQxjBov/SDOydAVpD6fvD/A1aVwMQHEzaJRZL5DRY9Ghvbe6hjnSWhBfuxgfO
         k+6iP+AfjP7ggktJVeO3aIUdcaVasCl9nd79XrVUy4Cf64gWuDsVHDnx2SFEeUPWkxge
         YEhezhRudaXf/aVPq7WdS9ZMfcA9sN8v3XsmEViIjLdvqvwLD0LHAbKlzH3jLxPX/Ppu
         fVBg==
X-Forwarded-Encrypted: i=1; AL+hErG+wk+P/4n6sk5FXFvWRkgawTh5jMuU0xbwzZtSTHVbjf2DiSConxLQhp0ZNs5cyQeFyyGLc6BWMBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkB8FL5xjHHQWh+FXhYJWn0pMLjpfgIsgHFppDfZUtcs1jWkCx
	a+GqCwMQ0y2YKZSKy9P3lWq4AA2Dt2v8gi2b4NQYmsSrtfV2py11MACGSuldnHDMhrrNAei97rS
	arKL3SHqJlPuj1pRYbDFDzWZQxRp2O3iH2GsANJP2v923/dDNMrDkERoaF6sBJrE=
X-Gm-Gg: AZFdTZf5Q/bXZ8kzxjkneJUvgbTDpnnktgKWK28CnOVzGF4iGtxij3B8e1N5XCVgB+J
	uf3HzjICftfALDPweOK7I2Q29wgmvrvs1XdGanAJaIno6itgg6QhyodtGsokxGUa57d/ladiWbU
	ad0Wh+nhBp7/s5JX2tvl0DP0Lpjyqw9WCwNSHWsAhWPDRn20v0liZH6PtwAA/k7Wubuxra6rwqj
	elJZU8PHa8KmklTSL3Du7wEl+jMpE5x48aiNab5jIzjm0NPAxK1w1Ja+T47RVIHuUiTV/C3ych4
	7JUOje2UXmW8xSjehOZBgRq0C7M+5LDADkEiRpoGW1mclGbfTz+G5QcGZ/+JdJ2CT3DI7or+fb8
	7XxNipXnPsJ+pfdSOCqS5aBQ2hdXAURJau1i3bSgi2C0g4Mq0U7c1clFW0qJRANW9EhZ5QdeMFY
	WpVo6700KzyHS3/mhmnXaD
X-Received: by 2002:a17:90b:3a43:b0:3b3:c675:d923 with SMTP id 98e67ed59e1d1-3bbbb455566mr22587503a91.28.1798697599327;
        Wed, 30 Dec 2026 22:13:19 -0800 (PST)
X-Received: by 2002:a17:90b:3a43:b0:3b3:c675:d923 with SMTP id 98e67ed59e1d1-3bbbb455566mr22587484a91.28.1798697598768;
        Wed, 30 Dec 2026 22:13:18 -0800 (PST)
Received: from hu-kumarab-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm62195450a91.12.2026.12.30.22.13.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:13:18 -0800 (PST)
From: Abhishek Kumar <abhishek.kumar15@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 11:43:03 +0530
Subject: [PATCH] PCI/pwrctrl: tc9563: Don't power off the switch in the
 probe error path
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
Message-Id: <20261231-tc9563-pwrctrl-fixes-v1-1-2f0e572443a1@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAG7yNWsC/yXMQQrCQAyF4auUrA10Yi2OV5EubCbaiNSSTKtQe
 ndHXX48/reCi6k4nKoVTBZ1fY4FYVcBD5fxJqipGKimNhBFzBwP7R6nl3G2B171LY6JmsBHSlE
 CQ0knk99QynP3t8/9XTh/v2DbPo/IGMh4AAAA
X-Change-ID: 20261229-tc9563-pwrctrl-fixes-d241c82d9e1c
To: Bartosz Golaszewski <brgl@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        linux-pci@vger.kernel.org, stable@vger.kernel.org,
        Abhishek Kumar <abhishek.kumar15@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798697595; l=1754;
 i=abhishek.kumar15@oss.qualcomm.com; s=20261119; h=from:subject:message-id;
 bh=GdVTup1nFtD84mwR5XDRqs00nocz7bCELUSIpLj1yYA=;
 b=2h4EXYa1/UX5PqggWgMtwePXa6RXCkU8tZ3nTJs4AmEki3+KzBBjhiK9IP8Sw9AyZtdX+diOf
 rE8TAhZeUu1Dy2eIGtOPHId9g4rSd56dSvwSrfnLbwnH42XqVdIUT4c
X-Developer-Key: i=abhishek.kumar15@oss.qualcomm.com; a=ed25519;
 pk=9+XmrSHYMfaqDuFEwfVrJC3Sv5YurOo5aeFZ+59/h2w=
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b35f280 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=t5TeMDiDnjyxLGGSatQA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAyNCBTYWx0ZWRfX3jqL6uBMgNoD
 CnZBhtea8S/SkS/GK+6IjlLGsOyiuXcZ65WQuqBj9/1h3Vl4yEZHvc6jtioZaOLPSmj7OYDeMMa
 7BdhXMckmdNssS9gu0dmdq8g4Ijeuy0=
X-Proofpoint-ORIG-GUID: NwuFRHdLz1RkKSmBzN8_5cZkcWzOZyxS
X-Proofpoint-GUID: NwuFRHdLz1RkKSmBzN8_5cZkcWzOZyxS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAyNCBTYWx0ZWRfX7sw/mTnkAQC3
 JS9OJ+yCJi2IKxSwR6tvG0Fjj6TrgY8OhAiWIGw+YVG315zHrFgUNgBSGkmYjjBZtCXtLMXabf0
 79AjhNqEaG4VrE/Pv1PU72Le8qWis6Ag127/qCBxssVYM3IPDL6HyKGopIXrz3yV7HMl1l0mbJM
 Cc9PnfYwj4bAfjgz/MxLbgvAZCX8UYCeWrFsEUWVSRnYYOvaAZzLVyBmGN8gXXlLRHDMdqFjw0J
 hLhC+4Vbw+eWi/Qk1qCtdlvzi0gXk8Dnj6KVZTZV6Z4Cu5HyF8ND5IKgSYZV+EBvP9YijBRtbvg
 efPvE8WWrK9mXUqDHeDAhBj/+D6LAkJxkG+6Qh1QT1nW0oDFuFqm6mWyV2by3qZzXKhb49LJeJb
 tSUM7MPg48CYPmtrS/btziakIK4biDmYfsLaP0cRJyeqVg4aLCZA3LY58XTZYYNhwWclYwxaXK9
 sH3mZRK1SfFuzag6DsA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310024

Since commit b921aa3f8dec ("PCI/pwrctrl: Switch to pwrctrl create, power
on/off, destroy APIs"), probe no longer powers the switch on. The host
controller driver does it later through the pwrctrl power_on() callback.

The probe error path still jumps to power_off when
devm_pci_pwrctrl_device_set_ready() fails, and tc9563_pwrctrl_power_off()
then disables supplies that were never enabled, which triggers
"unbalanced disables" warnings from the regulator core.

Jump to remove_i2c instead and drop the now unused power_off label.

Fixes: b921aa3f8dec ("PCI/pwrctrl: Switch to pwrctrl create, power on/off, destroy APIs")
Cc: stable@vger.kernel.org # 7.0
Signed-off-by: Abhishek Kumar <abhishek.kumar15@oss.qualcomm.com>
---
Fix an "unbalanced disables" regulator warning in the tc9563 probe error
path, left over from moving power-on out of probe.
---
 drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c b/drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c
index d27b009430f1..7e120d843b02 100644
--- a/drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c
+++ b/drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c
@@ -756,12 +756,10 @@ static int tc9563_pwrctrl_probe(struct platform_device *pdev)
 
 	ret = devm_pci_pwrctrl_device_set_ready(dev, &tc9563->pwrctrl);
 	if (ret)
-		goto power_off;
+		goto remove_i2c;
 
 	return 0;
 
-power_off:
-	tc9563_pwrctrl_power_off(&tc9563->pwrctrl);
 remove_i2c:
 	i2c_put_adapter(tc9563->adapter);
 	return ret;

---
base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
change-id: 20261229-tc9563-pwrctrl-fixes-d241c82d9e1c

Best regards,
--  
Abhishek Kumar <abhishek.kumar15@oss.qualcomm.com>

