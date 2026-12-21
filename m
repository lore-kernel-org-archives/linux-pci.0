Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879661;
	b=a06Ovdb9SY+tRP45BvHEmvvpGkv/YEqYV+KCCtomNhZbJFpGaikSTiIsskSPhl/3c/n0
	 N4cyhArFZJ8j0fBK/2sLmCscSojWdUt6XKlzj4HRt2oQ2TzpfwTvxZkxuW2gnqlioKBJh
	 hQNVXq/vKypKDHaQeGuLy3hyzY422ey74Vk1ca/aPcAmUe1gENq03YIyrC6V6Eh3cCvgq
	 TxLObyvh8OCZGpvEuLx/9IGBB019Aq4eG7oH6qeNi4bWcJBNHKQiNmCISXSQfu8JoNQ0E
	 uDjYxptW4NoJ3mV+RjExRbd2OqOufbsaHA6hqgwbvqaRnIna2NS+DoKqqMApdUFGbMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879661;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YYjnTLf9IL4YaKxPfMBevk6NIG0N/33aSlrYzE44yBI=;
	b=0La3FhEaVpTyLjG3BcyH7BNlbEyNXQa4DZ5uQ/d2BYav0B8NvyFuYr/XczhiZe01JCnj
	 ifKkhdTv8wfXoEWzBtBu4qCkXvnS36mZ3jrKr313ynD/cT1BmKT9qdrvLAzZq7fCObPtd
	 s22OC0vPdwAhn0XR+Ns7UeQGzD8NxL21MNHxrVgBBlTD3wnnmRnD314bqBT0rJj+SHeCJ
	 O+U2sv1rXGUJ3wu66WqOLe4d6xrbCRK/ZndPo29YZDWyvGblokuifBPBquxO1vFyojx9Z
	 Yzcyl+MXJWJYP/cLCJPoe+CKtuhQfIZD29jA2Ujx3Rv0aWB+7O26Qc8jnY2vwt2Se0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LAqhdWFc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K12ZDdQ2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0786A606BA5E
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 19:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0786A606BA5E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LAqhdWFc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K12ZDdQ2
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQOvi874962
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 19:01:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YYjnTLf9IL4YaKxPfMBevk6NIG0N/33aSlrYzE44yBI=; b=LAqhdWFchqC2J4C3
	hZf3IsYwCYRuIiZ114PKpMrwfpehOA2V9INKFNK2gbLUn9dmVsjCAoU1yNAqawCL
	OhJn+PSdCNEeRg9ecfstWnF/IOHAtRtCH9pJ3aYFXdBIlOk5N+SS3Y4LY8kPxAyr
	6iq1jSi92LQyyxRxeEJhN3rTL8desT15ToYltlx6iw8sPrSvuOg8v45WbZLZNxvL
	bsv8vDWqlQbbRO2H/Ld8l8g5f9QiWPbC6BVgkeypPHmHc3NCKZrNVn8VE6qZAXIB
	BCi75dxPLK6rnABpjzgp3WZnQZCBfkhUElFMiuQGBlE/OucKjl73JVvTs9R2BRu5
	YehAcQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu1rsm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 19:01:00 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f08491d837so720455ad.0
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 11:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797879660; x=1798484460; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YYjnTLf9IL4YaKxPfMBevk6NIG0N/33aSlrYzE44yBI=;
        b=K12ZDdQ2iRva1M6WcKlCVg4sddeJzQQQ5qDAHL+D7r8Bo0Mt0PsAcSYxrbtrYQPqSN
         ddn6Yh99Tfr3Y8wacKtf5grskIARAR0zo6Rn+gz0DYinPvqy+VA3/x2rbpQ19NA+K28H
         fv0S0xXarwVgVlQBGSNLw1hMA7wpunu+ooUKoSIVKLjHC7Z8mg94Ewm6NrBqac/v/Xfw
         ATYk8op/YzapDQFaYno97FjQz7/nBZABP4lpotDTH+NepeGPYKqtVE2ejnlmtIui5DnF
         ZirnoIoc3lKAwKJXy0zx3w6EGvzfzQCo8bBSryIMdi07Kq/8C1YrGtNDfvoMejdsdh8f
         U/LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797879660; x=1798484460;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYjnTLf9IL4YaKxPfMBevk6NIG0N/33aSlrYzE44yBI=;
        b=0oUIaozthvSv6nvPKv1ik3KLPIkke0VTcEp+KvYMwpB6BcJNRs/1hkc4MFLxCPfI8+
         UgvrN/CiQqeP/CEf86JXjB8G6AaUsTyFmXMqfQDX29vU+LRx6yGH59J78H2sVaZ4EhgP
         GO8Hg67gRBIxbdCEcWhhjA1w9eh5eMEtv+Y7wcjXppuvTJ9lMpUOEnIRTdYXobJHBKb5
         TCvxgOmhuY478ODG4rXVpdmgmLpzOYloucunlToxjmlCjJ530WNCmIMapFkYIKjZNTOW
         fZcXIkN4edoY3LbOhHRiN+zmRPCsSeg7ezlnpVXfypQoaJHx1X+SVo6vSZoP9FDl/8I2
         uWCA==
X-Forwarded-Encrypted: i=1; AL+hErHVPXFhc+D+LbdjHZewSFsuUlLHbESyPhxSPDH9mkuyzM5WWRgKTyvbEU3/v7oxr9mC0g2Ehl/2nnI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQd9kYSEarixbdpaRwW/4OrzNLM4ybz8NcCoU2jD4pwU9fPiKg
	nLZVxna4g3lea70yRgrKr0yJt5K+G8LX4oKy2sw9QYVK1M5SkKG0qjzxJVH+LWar7pcXi6YNDjj
	q2mGkiue7j6yxgeVe6ZJEo+jHVzGJ1bRnj8OGwMREzTudFBKRYVkmSiuXeXi5uUg=
X-Gm-Gg: AZFdTZeYEYm9X96e1TAZGgva3jnh8sBEyD7SI7goKT3qzvVIl7dfPuH17uLf4u0B+Kl
	EkFr8QVyP7Tpg2OJi+CH8Qeh0K64xO9AYO7BdZrpYpHCJHh9Wpjg6jyGszuZ2R86tOwsWQdjtxj
	c0MgLTlp84BBO0I4+0Pgv5FTcYIII5J7ofq5m9w3ErEDH899PxoAJeQK56BgXIF7nh6TallVTlc
	XqwbhNWDMyOqr0ix+XwiebF2Bdef7Z+2V3zkcATHiw1ZC/1ZMZi7Ezr3iHeQPEztlcPnVVQ0XJP
	F/HwA3wr2ipEdC7jg02duH/9OGWryXuZjpmKYG6nIUKueFbgWm5zqdNBSSOVD1P7I25wqvXFvBJ
	D3PZ/Xy8oazX2KW7Z6Us6tmokB5yZK2HFcZ/lEWp30hdHV9lJqpe//63CASZtOQBiFVM5ZTyCpV
	cCeroWogscjbuhIDef/A==
X-Received: by 2002:a17:903:1a6f:b0:2ef:fb5c:36d8 with SMTP id d9443c01a7336-2f58ccc575amr63340835ad.29.1797879659504;
        Mon, 21 Dec 2026 11:00:59 -0800 (PST)
X-Received: by 2002:a17:903:1a6f:b0:2ef:fb5c:36d8 with SMTP id d9443c01a7336-2f58ccc575amr63340535ad.29.1797879658946;
        Mon, 21 Dec 2026 11:00:58 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm41978945ad.28.2026.12.21.11.00.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:00:58 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 00:30:43 +0530
Subject: [PATCH v4 3/3] PCI: qcom: Reinitialize MSI on resume for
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
Message-Id: <20261222-pcie-controller-reset-v4-3-e95dc45e9ea2@oss.qualcomm.com>
References: <20261222-pcie-controller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com>
In-Reply-To: <20261222-pcie-controller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797879643; l=1381;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=tkzIb9v5znetD7A60Cv1UGQP7AaderFbPsMjvBRoYq8=;
 b=AMCbux0zq4x5mdqFI8dlm2h531tbRq3QByWRJt1I725+FI3lFk1ox76B87nVn58YAx9cMToVj
 6NwEEqLfVO4DUCB3IgJ+hcfyECQrr49bhM6FlDdP9ua9PIVK5AkJUmW
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX93NEOeoPcelj
 XtTgqS2y7WrghffuVrPlfUqs0LzMAlpKY00HqflsbdPCbqRQWjaaXmYSiLKOaU84yFJqUGirE0W
 nrE1xpK16eIPVoCm6ga+pt4WYj4nUE9Z8nseha+x7tv5M21fehRytA1ZRoBH0fLTT51zKu28iTx
 r4vxH08zPEgGqURDF7bs2a++bknO1EgsRVUMa0uyoJkEmCu76SVXi4FYh/RlYZxbfi65ziRlEyc
 G+HdhAec6NUlmWLvhRVs11WG+TxQ23jvWcJsKHZ1bn4/3D3sS/+uR5FYSyDFNid8OVcOeLxdVw0
 lvwf+htoiXAxprETYudHcQ3NmFivGGgRiFD/Y6jf0b1lqqaD2lgCitrrg7XMlXybqcaVE7BcUn2
 KpGRm9Q8VJuxebYh3jkcgO3z9eaE4MaGwip4/9RwN20+Doy1HbK+1HOUdLdTOFaxJ/l22of7fjW
 09bRIvWQ/x+RdUPm5hg==
X-Proofpoint-ORIG-GUID: uNZy1PbJfCc3KDGFzk56zo8pbuIoOe7h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfXyfVUQVPnedB5
 d8vh5moAsIzzydmr/iGLdULiA+R7CzJ8SK16BqJ+jIbvfdwhU1BjpcEdl9xIX+5dRD7bWH6/r4O
 dZOkheDfmo1l/XcfBrNLlDMz2FxOTtA=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b29776c cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=VdY5-eERFFFFdNr3g4sA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: uNZy1PbJfCc3KDGFzk56zo8pbuIoOe7h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210043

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
index 23acb564ae8a..afe06dea4460 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -2608,13 +2608,15 @@ static int qcom_pcie_resume_noirq(struct device *dev)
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

