Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644132;
	b=WC6GtUAcGl5JY3f5VlRnAAC2A56gfO2q98MHpWgBbqeKBs0kPyAQfoAVyIZo2kkCKjuM
	 EsblcD7qbhYIQpnFKMLk4bFM8lpwPORyjTMvNKMdZBZAtWkg0iD8L+VMzEQcOgTgvYq5I
	 bhb4clcdEfN+tkCfHSrebqBnNHUbYvF6Jlm26Sdq4ty6b4vAMeHBSf9dkEz+0/pM4EUDp
	 7MZo4oTTke/FTaq6pThN76Gb9D1bqhYbv06hMQrTpmZksLzx1P869ESNyEgeAgEUOtllP
	 rvipLs6k3OkCnZVTENBXCz/Y6rNpa35g1szzmg8bHKdPQwb5cNXbXbReiLRZ46rYOdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=;
	b=FirwTBeNXS3tyNYSbXITuGpWmSEBur+jfLS+h4sgLYTsl63iFmDRpbf4egSe+6fwewY+
	 sNrS+Dx7/TWAGtBKrTppb/zyM4VvdO6NrpJShUDgV9f2ZZ2VFT6jDbaCubf9xAINeWHos
	 BvScjv/tSEzUQi2JjVhPEW3CWZmW1AgKXGtGypcBRdQiRWa6sga6ncWc7MhhC0ZyIFWMO
	 +x/cxgQexSVwoSilj8XVGpzDV8G3JdS3Yv5uAZ1TTwNTW6qcKyUJYPL3FmCE2/hJffBi0
	 vQ7qvQ5PTixOcQ8OUUgXzFOyJA6Ow0w+c2WOmDCh9Wq0+qUfMT49uMmYwkESt/hyq2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lT1Odt1L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=alhPe32Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47399606A32F
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47399606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lT1Odt1L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=alhPe32Y
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINR4Aa1770572
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=; b=lT1Odt1L+kmkNlbX
	YMo0ipBy2ZBF1v+nmySqPhm4O3p3YskJ2me7TPF/+01p6ZPxXSy43t4Os2JpKen1
	YBEWUXShkimkY9jaPYI3FPwiAPBV0EnusbEkEJuq1BJM4dg8o4BUx4YQ4ZO37DOJ
	hALQkZvH5UdaFFl7d8xztI2IdrJXaJI7ohvNDDNVuS0z5GddHtLdKX/w2edKNpeI
	zXllOqekpkTLgYjD3U0FFjgguGgVdBvzg4phN8Ie/ietNO5C1jdwIu8n5Xx9spS4
	xyc4AemFyN+1c3Q8qeWQM516WhcEePoH05xLTt2wIFLWx02rjkHJUttxlH5bR6GR
	O55QlA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e2h71-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:30 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd65070d3feso791928a12.0
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644130; x=1798248930; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=;
        b=alhPe32YotDvJ74MtTixga/nNDqpRjm7c3Dh8FDTT0X6OoUM9QrKvgX2xn5J6Ypq9r
         p4R5Q5ZTJP4Jh5/Wd1HytR9ev79+/wzIjXD/8OoFXALSv2JiUHi3LyAWeM7Zt4fJRe2s
         8IE8GisojgFTZnftDxvXcQuFNviHgew0WcMKOAOTUo6Jo2ZmTaWiYRxprZ+iwER73aHg
         4fgvD+C/UueDiVwn1QVh1rHx8lU7R49EDHfUTtJXJJEQ+fAbZ+NHc2Pc6iUTTSbL2GVV
         jOEDcM27UFjpMFmKo+xPBFMu+mQcefUeAV9/s0AkAKFvP04JcNj30XaVW0koW0EHAfaY
         qpRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644130; x=1798248930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=;
        b=Nxh9ZlGjZPdSmMVGaasWH0gdZ/aEz79oLFeuPaxNPVLmjYfH8vm3tkG3y3och+GXmg
         06ldv3pLgDHUTFF3kcdlNbtWoS7n9NEWQSmSKDmT6qc60hBSeut+Mrex5SoYCJsvLIBj
         CwbWFFxSzp6XHAmf+MfIbR9kOvGQ0C7uHyFv/s+dbT18rdgJSB0+yyaOl901cW9/IiiO
         u4+sOAM2gZw1bKg54a8YUVIMOr6NkIh0SmgK9QCwWhtmIdlkD6d30iR9JodsrAUFpYA2
         ob8f7qut6XX3ZO5WJxtqWpbmIOhmqcBNYKqJmO1uFDPyMPvGNWXXS8rODjQkc9OO+VPG
         KQtg==
X-Forwarded-Encrypted: i=1; AL+hErGJRpzBiXHjWLB9XZzJ40xY1LU/S3cpYhTsMvqOXXQZDl6pJrj7FA/PmtUWQpCMgOZumbUNyOBPvwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjS+YtgZpu0OICBFWBqpYxyxJtXxf1rCisM/uUWjUKZmLapG3L
	O+HcvMSlZVt/04NWx7Dm5yV3FCAQ6t88u2luVu86228LTlJ1ygad2FyuLGbidXV72xXItY6GIcu
	GM1AMSa/emKEaYf28lzZ9FdTVxq3kHNfjyLMb8snd6E/Q6pqeogLq5XJpt3LXMtE=
X-Gm-Gg: AZFdTZcFdVzT3y7I7e435eSszif8OpGDqH6mMPnVGd64gj58pM2zmj0AWUgFR22crxd
	dsopbiuA4mSeFtKkiXMcaT5HnzYuek1spDsWIldGjYg2rmVkAntDtLcFvjhk5mWqL2ZrZHU4I/i
	mAMHp33uqsweTz9HLZisYPwnG+KuEGnxRFuUR6OMjWj6nZD9ok4wrvuJ5WHRe53oye7kaSY5Yxz
	hhJFBzTLIMAC0OoFpFmEp4v2reQB2lZeTwV8zB8NwZ+qsxm8yzSdR9CJVrUIKWPop51g3vqXYel
	Zy1/q8b5uiISAgkhJj6jBk6Y6csc1MDTT1LvxB5lyi21FCMNVf187ZkwCpztdBQ0o9K5IBF9RaA
	we4+8cWldMn59U24nkZ1//dIiGQ0GCoU5FlELDXzCFpS4XOGPzh31BLGPMBs6jMSjMWiDa5KSFX
	VQI+EXf88R8O0Zy9glu+U=
X-Received: by 2002:a17:90b:4d85:b0:3b8:b869:4a2b with SMTP id 98e67ed59e1d1-3b9a65f50a5mr1193033a91.44.1797644129747;
        Fri, 18 Dec 2026 17:35:29 -0800 (PST)
X-Received: by 2002:a17:90b:4d85:b0:3b8:b869:4a2b with SMTP id 98e67ed59e1d1-3b9a65f50a5mr1192997a91.44.1797644129280;
        Fri, 18 Dec 2026 17:35:29 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:29 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:42 +0530
Subject: [PATCH v2 06/13] PCI: dwc: Preserve glue-provided eDMA HDMA
 channel separation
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
Message-Id: <20261219-nord_ep-v2-6-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1352;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=f5KfoZVwc0jh8Pqm82qpezqij36eguXYghN0d5I/VSw=;
 b=eU0NRfih01e6WjYeTiHw0fVn17dp0iPbWY+1WahQzMLGIlmTL9ta07ISuuu5tF2651dzB92Hu
 /ryz+PRU35OBctrp9mbLC4ynPeJ7K7kmL7W6DsAy9mLsYSdbYnCnz5H
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b25df62 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=8AirrxEcAAAA:8 a=Lb0v6K7ttqxKYt_8ejUA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-GUID: X5XKBBUDbKLkctUp8B5osQMedlFvpwaA
X-Proofpoint-ORIG-GUID: X5XKBBUDbKLkctUp8B5osQMedlFvpwaA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX3haoe4DOSMsv
 XLmmoq8W0WG/pVUMVYQNVcJJ4uBxjjBi63KCDQUbGLAA3qCHhpMReHln3q0m8tEMuorYLZEkqyx
 i/sEqbYqoIWDGox8Y/2/RHy6P//LxGa+Q5TH8H40pl3p1aSNG5kP2Q/4yvOLdl7HzqJuYlU90z4
 Qs5DERtMNbGtX/juaoMiMhiCC4wccgsyWurCcgkJQOHfnbPP5FgZbF5MCvwQyM62c9bgc4R0kGh
 U5FDuEbJtoRsLP+GZRQxQeBJ3W57gNQU/2spAib6qArPbWPXtwHP5cGdEk0X6ZLRwBESC+zFds7
 gL01L28aSrQm4dWJv3KtA0f6khJGQn69D0sQRIyUs6nqX/xTfgjgY8Pz+ovrauKte1xRfGe91PD
 woZYAxVtsktmUIT/NgPeRsx14VGdWh2KZoA1x1EdLjw2RDS3aNntTTkYNeLOsgqeKatL//LJHvz
 6D99UMX6WJKMpy0mdXg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX1941kjOIm1wx
 oWahABlW19Yvld/T7sct93WNXsVWo2aYr1SI63ELgRj7guLzjUUdKBXocKr/G/PaXfFYzVbh0o+
 8M4qPqQUb4jxwJ/U5Osr1SPvv0+ZHa0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190005

dw_pcie_edma_init_data() unconditionally programs the HDMA channel
register space size (ch_space_sz) to 256 bytes. Some controllers space
their per-channel HDMA register blocks further apart, and a glue driver
knows the correct separation for its hardware.

Only apply the 256-byte default when the glue driver has not already set
ch_space_sz, so a glue-provided value is preserved. No functional change
for existing drivers, which do not set it.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/pci/controller/dwc/pcie-designware.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
index b38cf25a8435..3c203d93d4bd 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -1042,7 +1042,10 @@ static void dw_pcie_edma_init_data(struct dw_pcie *pci)
 		pci->edma.ops = &dw_pcie_edma_ops;
 
 	pci->edma.flags |= DW_EDMA_CHIP_LOCAL;
-	pci->edma.ch_space_sz = 256;
+
+	/* Default unless a glue driver programmed a different separation */
+	if (!pci->edma.ch_space_sz)
+		pci->edma.ch_space_sz = 256;
 }
 
 static int dw_pcie_edma_find_mf(struct dw_pcie *pci)

-- 
2.34.1

