Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701604;
	b=x9g7SuylYFZkIvbkULHNqN4aM9m/x78h/+7qDnhQTURmJlROs1OEa18S039ab1JvAI7Q
	 jV252Ig6D2aGvYI2c+1RB5REwnoq2/u78pDQxGJK9s594CSo+qRscx1fDrd5NoOz8pPVc
	 Cuvb3bwJx/qlIaC7sCRF2a1A6VO+agU3TojAOIsI6gXNZShr2dxSmPTMAyJLsqwQimC/D
	 AMUK4AT4i347sCCYW2qxLtrjXlnmjTvHmVPYrbkry/ci2zLtjzzMJwEgfbyqagwWA1JVp
	 bWtOcSbub2GUZUvUq55ZB9tZEE8j4C+fhsHJvdWt0iDgekYYZP6iaP1aM9WI4jeN/0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=;
	b=WFi4/CMhhbhLxXaDKMm4B6uP/2KOIy5TqUy7kGzA+nW2zOg1or7x41YU1c7iemXPezOq
	 3xQ4fgv/WiZzUNU+vYY/FRg78CqZjKFxSYNwTuNffCAP/z2NTGacxRtFGNhKbRcWf8v4o
	 tQ2Lf1WoHaA20ueVs9eGro7UJMZI3kYNlxrKIZSM9TZFbzEwZTzvYExp6sVzpvNcH9QrK
	 HuH8l834ENXtbjoI/Zvj8K9To50aGlf6ObCv1W9VMvhAv/mMuDlmKKIsmjjI7hTrSu5JF
	 R/SiewG9+FOqL6h3foW2iT8rwX7EN/FJ3V3Sj454mx4VoJo35gywIpxvK5Ly0z26vMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iE+9InSB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZD+jn12i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 434AB606A32D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 03:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 434AB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iE+9InSB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZD+jn12i
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDJOf1775830
	for <linux-pci@vger.kernel.org>; Tue, 8 Dec 2026 03:46:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=; b=iE+9InSBgnYGBxkk
	1C03tFfu/cxICVbz+0Rud0GotHH5IZHWIhgiNLZ18hk4iqBKhFRZH9iYFMvKhkAX
	3txFa6Pqs/zYLriBIpmd+FMvC+0+2T3tblJQvXbMTzhbjb/x1z89yo+p9t4Ss7kJ
	XHEQ80Nky3J3345liY1/KxVQc+R5aoWq66pjIXXaQFySyXzJMCrfyCmxLJEb8kCb
	X+lsobkWJ+EzpJFycdQexoUQg0A7oUKlT9ybo87/gy20YeBlJGp//r4zlRIf6gQk
	mXKxksl6Sr44PYqcoq4mM7m09X1G6a74XyLBFgLS4YmOeYFzm/FBvHNcCO9hW6AA
	I77CEA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hm96d1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 03:46:42 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f040c6e0ceso38698265ad.1
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 19:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701602; x=1797306402; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=;
        b=ZD+jn12iUpTDVsfNvdR9zlWPtGcym0avuUksYMgrE46Hyq7yH7+YwaEAyC1fMd7nxd
         I4NWdBafV2i3xdjItLTOwFPSRHcQYGgZljbRhqWE9J9/CZV7P5Tfie432N2Z7e8ywAoh
         wApznVBg/5VYOazG718uWdr17kzJYvqfkTGE/ofypB5dVAzxwcXMUhqEjseGcKmPvalR
         p9HwYMuc0VWldujVKCR65M3SioOlUlZ+FkQMNOWwMRJOJjP68H1PFxArmWjJg7AwxsTc
         ZYTscIr7psn8UgKV5hPQg6U40nxyC3SWgyF1g1par2iS38SPu6s3ffmLyQeJIA+2sKU/
         i5BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701602; x=1797306402;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=;
        b=XFkY3HbU6ZCq/EWXbBzkx6fCKLF246TbbGzndLP0SE9ntR18p0o4YKE1XI996i0qcV
         nQXCHrwZ0N76IG6glhwYUzD7+GPLUBoTL/kLDyX7iy/PcdAy+tK8jZuhojY8kb/jB4il
         DquRiEZEOqqsCZifWyf279/WF/L4dM3n0Y97soaadkaNSxlzgIcuU0EXWo1wf1l4dpLI
         LJONIAejuizLLwKzvEWSAQDzDpdbzVME32BUv1/+W26pK7vVLoNuENqCyqqTbeqc28dU
         kH8zDs9sb0y+1L6Vt8yzjL2RhDWrfwb2H6bTcepDxUTVpUYcxkrdNmBnnYZ2icMIroCR
         sCpA==
X-Forwarded-Encrypted: i=1; AL+hErFjyUVRf6vq5bq9j9E4xHFTZ/SEGw9fFkjDxsDnTgOfio3aExRa87ZCHs7W8pFkJ3rtVZgoaV79Pzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoVJunlSIp2j+mKOfYSRKgTl7qMT2ZUhfJkfQ/qMZHYkHrcSuU
	gIlZl7oYg9/zIliZAxRuZPakERm4iwpVWveO6CpQbhib4rjTHggt7hoyTSG9o/sIHddIH2CmhtA
	kLxBlQ1Nj08E96QrDzLI80oaasWYEZdFQVj/jS2aSM5c5t2XDDRVi4dSRgrucTFw=
X-Gm-Gg: AZFdTZddk0WOj+Ch/0xYWhPBItGxi2lSBG2Y5fYwM1D1l+kKqEVkADFasl64Gnf4mFI
	O1BvPXghFb67jFx6Nbe/j9S3WzRqRJlWcuvpxDyU9N+LrwHhN+Yz9fqIhXNmYdX/sW/J23q9O4t
	VjjCc+QMU08aGRajMGKI//Hqzh9jpWKmEVzWQc/uQau31Fr7mBtTox8gM/YdnMq+3rcLZbLhn4S
	9CO051BuwhvdCy60xdaMbYjMkW+F87MSRxkV/Rsm+JHBeEOnRYbjUg0zYoHKeYsI0Vfc6ZfMnVQ
	Ja7GCtTxazkEcRCXi/60Q5of/vF2W3WtdY6DJsNEuSw/Pj0SHyDVZx5Aqm8U06lxL9AURGvCSBG
	PDntTuqipKV1DTPdyGYUTPyd9QAbutisiOUGes3fnHLaCaov9DVFkv0/CWnCxpKRcqu2OQp2/GW
	fK5VFz
X-Received: by 2002:a17:902:e84b:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f1ba16c1b4mr143592735ad.20.1796701601927;
        Mon, 07 Dec 2026 19:46:41 -0800 (PST)
X-Received: by 2002:a17:902:e84b:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f1ba16c1b4mr143592535ad.20.1796701601485;
        Mon, 07 Dec 2026 19:46:41 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:41 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:55 +0530
Subject: [PATCH v2 4/9] clk: qcom: gcc-shikra: Register set_hwmode_dev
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b177da2 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=zroWNzDgHOBiqxzc7EQA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX+DMIYIul+A1h
 zM1FtA5jgov2Wi2wkBfkvwfhLtJkFMuKuxQygsbCnmZNBU4StozTLlgliHpfG919UPNLXHT/qaS
 PigcENC79JdYVLj8hHHlnGjQJCB6lLc=
X-Proofpoint-GUID: TD79_SzvmS3kqcjf93kq6qaKHp_8GURk
X-Proofpoint-ORIG-GUID: TD79_SzvmS3kqcjf93kq6qaKHp_8GURk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfXwXbZszlYKMhi
 r9OUePaBtGyn9Qo2p6m0duP8vHcouv8kMIDGxc4It5VKu70UeaLyGy9McyKeuqRxgKFfeO9feKX
 eyC/lfP+EDs8E3x3NHjuv43yZ2zKfRqDE7SLp1gU7+DWyXAHY1WGUayrNgMiKMOyp45mg7f8jHO
 DVyTHLBVa0acujm0Y8jgkWpH8p+clx8mWXNspq2tdL0vJcplMw4mHlAEqGkm5dtxjnpKrr3cQ8Q
 vLRmGl7zqF0T1fFSZv+ljvuK+RbiwOIYjzDUGvi3VDP+vcTPFrm7tnvI2ft0qsXaR8FLNI2wMsA
 r34tWLrljo72k6dDinhBA8PgBEmqtraeyScXqCDoye8P8qF/d0JdXATv8fo7rnH2W9Y3wJ5fqwF
 yNHihKHUfGS3wleQIy5Xz5B/+54CdSgoW7EDwdVZlEA6joUAcB2THarjDhq7Bsd+O7oxPQM+/5m
 FEduOq6aT1F8lAtWL5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014

Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
the requirement in USB host mode and PCIe non-D3 cold usecases.

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-shikra.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/qcom/gcc-shikra.c b/drivers/clk/qcom/gcc-shikra.c
index 5f717b0c9c3957cf6a1f3affdd0291c868fd02ad..4a58dd107b60402bf25e2a6057e13e66c1659d15 100644
--- a/drivers/clk/qcom/gcc-shikra.c
+++ b/drivers/clk/qcom/gcc-shikra.c
@@ -4056,6 +4056,7 @@ static struct gdsc gcc_pcie_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "gcc_pcie_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -4068,6 +4069,7 @@ static struct gdsc gcc_usb20_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "gcc_usb20_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -4080,6 +4082,7 @@ static struct gdsc gcc_usb30_prim_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "gcc_usb30_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,

-- 
2.56.1

