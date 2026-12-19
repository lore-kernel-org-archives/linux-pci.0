Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646602;
	b=BKvOm0wzg98ycsiNaOSHwbWMLSWMc+DoTeh9p2FHtnNawXQDyBQb5naRFa4ehvX+xUnJ
	 ssG+r3T1zmZAtXLrQldXjNdFmT3QI8KOIfsr5SeIi/bYaFS1WBZ0e+fnx2NlIDcq6mqDj
	 +mxff1tC6lR4ibWeKF0Gqn7k6zqZiHnJdJ9myr5BR2B8asuUj3H+A+GGUtwc8gdfDIU+y
	 h3fSZkEzI3kgpN+6Ki4NncryiWEq+1qrm3MOwme6lfSMwF+Z1Uv8gPv+Iu80oGujt/o62
	 TMjGJZE7cGBQ96P/uM2dV9N3l2SPx4r8/HziLtBsJ3F9IkWgOkc0chwqbhYmoTwXLVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
	b=PdcdG9R7lGUGQcDrWlCUL/NM0E5aaMBOhuEB5GBN3YaoDTEKPLhyXWwHzgVNgK+g4PEw
	 nYGUKcdWPCKBBJ8FSkBRuJcNzv5Il8OhGE0WovNIoWAIesqQaK1PUyB8IOCvp7DPrEA41
	 zT+pTaOqHc3U9IYftK5nXNCMQ8s+4hXfxWYNYqyfXj1ol2xvqjW7fBhDD0rqXoR8dNmOd
	 7+5OYELWhxwxKHaf7Aejm7dvvBRcGuQjEJ9z13CECH9vfZlEESXo0B3CCwTFbsOIELnv+
	 UcoSkbch0h5dCC4FruBt8wkGPfxrMSFW0MaLky86caJU+P6wICIErDRoGp1je5oBV1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3O3fRBi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jG4SXjlL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C67606A331
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 02:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C67606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3O3fRBi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jG4SXjlL
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0JdAO1308996
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 02:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=; b=L3O3fRBia46uTPDm
	OVkuGCJW2xC+nJxCk/swsTacERw2m4vCrIm8Jf/pK/xyC2AJ2Qr+fUzTIiuRtrin
	ht8w0zQyU5kr7Ijn+DX8Xh+zugopCJhjx0rBc/dYkNtXwpqaeVupJ9gOKBK7Xuq/
	C7zpjArf+ZEEO8w32dpoClmKcRwlclTpmJmsg7qNu+WD0s6D82HOmYkRCDo7hnm7
	w6i4ZoUtJXS/6FF1TABq79nXktN6SfpKlleQgMMBALLtgwS9w1mnb9LJVxyRsT3t
	3HP9OQzCjfoXanr4D23ollbKf/UdQqa4axFv4rY5B2JX7Ta+LFIgtGyBeGTSFdGg
	KWUUXg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nr7vg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 02:16:41 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f55507df43so14423415ad.1
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 18:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646600; x=1798251400; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
        b=jG4SXjlLGTV8U9c2Kqxr4bzmPNaXDL2s6U08+QEswt0UiQgPMS79EPQ+YX+SDsBIoF
         jc16SfJy7BqnpI7rq0dXbRiny0KtM5pXqtHFOv++1CwYSddVZtMTNbik/+E9Yum+6Xnn
         vEjpiIE9sZa8ow6GhqmuLEr9bNlaLgplts2CAEYq8lfiQgEK/Kc8mF4iShdepI6+BmKu
         Q5zK1ncCgORLU+OvZF/AqPQOV5svqJof/wJa2CqLWHiGcwHY6b8Jbo1cc2t+euzJOuP7
         kba5jDyKa0Q6SPsN/PFJ4L+1wLU04GEIjVZ8pNeYZwZmqbLe3Hw2j8c9fVlaXbMy72Mj
         rPFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646600; x=1798251400;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
        b=pSEdRKpIrA/9EG4IK+WqIsjjZF1W9lDeo0AMe/SEZSN3YeZLe3ehvBD1+1gJ6DhSST
         R9Xa2eonYwv3AJa1p9m8/2fwDOyusBMIy6rP5/ja1WH2AEWF0/nm8LIPcmI2EIzmowFm
         qcA9vN/c9v+51BmQ+TTwH0XnS/ibujgBz6lZY6Yg5ImxM+j4LuCGon4+Jdz9Duy1ewph
         CHW8sQtcdji+MtGV2RQ+ykUtVZdgp6acRQ9ajKq858qqXBPqobohaadx/NF3IttxO2vu
         hMyyh7G1khIrgSVhXbx9YVHOLc+ikUfDfw7pYzr7DOrhKSVrjV5mUnELScAjgKRr25o6
         KANg==
X-Gm-Message-State: AB4q+uHyBRwINeO6oA1N87fT/l+uchX9aRbj5vf/rqrL90c+Nq3JCTWU
	ZVjDaFP4ccuf/wwj5r4PcA2D4Ns0fGshOWMBaUm9nYZMqnqDTVQRXzz1dENrTddTM+5l/LoaJkB
	7ZdSZiXstWU2IkHzBVRggAD9QY+DcbbyayAOl6P+w5mg5nygUejUEViAu9VvNxiI=
X-Gm-Gg: AZFdTZcshReGfI4raGPp0DwiIENbZ9hHeYwv0EZcrU7FbnCQZxaq1G7wW6zcEWlLspM
	VPPNJjRqC6bHqgCu/n3lHyL4fjLqlW5JQu8HFuvn8xY1o6WckdoZKnuLwP+XxtfTHpFQ0KL3BpC
	Z09bBTMY2nvwfCauS4lqqUY+7+Ek0zjUdleFVYdIltrRmfPtf5UWK+dfKWUCGk+s0zF//aIb146
	1pa8usXpiMo4QLsC0598LgXkp18X3177ZQoI6Bx1u92uMGIHG7r310HGbFj4D3nYCfzictCuUcE
	EjbQ28iMn36iQOsTHYRHdc/jXluVK/4uNxz3xiT34zaYSTs7FFYajD3w6AmA+ZboRJhKiySnb8/
	lftHlFBshvsgpaIgyeE4b5ErCGkqaZLFX+x0Bwk6Ati8gz+Onhsr2NRSxidAGpXviAfCKZVrrgp
	S6HA/GJLWj2LAKH7Aij0M=
X-Received: by 2002:a17:902:ec81:b0:2f5:3278:9cc with SMTP id d9443c01a7336-2f590ebdd1amr1685165ad.27.1797646600350;
        Fri, 18 Dec 2026 18:16:40 -0800 (PST)
X-Received: by 2002:a17:902:ec81:b0:2f5:3278:9cc with SMTP id d9443c01a7336-2f590ebdd1amr1684855ad.27.1797646599848;
        Fri, 18 Dec 2026 18:16:39 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:39 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:45:59 +0530
Subject: [PATCH v7 3/8] PCI: Export pci_set_target_speed()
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-bwscale-v7-3-060f9fa00d66@oss.qualcomm.com>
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
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=855;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=RNGh4QKQMRokvWRWN14LUTJO1uMA5RhMSgp1CUm30h8=;
 b=stBIS5zhWJvZue1U6YyJTZa4yarR6bzad8+xwYGFYWIMEgq9hTD7TCxdnplfksrTMNrK5JdCt
 D8VMkhWkSRaDTZPnEPZWy3z7ydkbe7c16x4MCS89TTI6SuDbLLu4436
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b25e909 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=dU_qYTB3Ykt35GqUzKMA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: GLZB3kLauGvD2n-Rj-dN-hjl9_hZhY1m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX9HDTIIG/Ez5v
 HE0SZpQ/It40RRnETNzwCqBbc2is4s/OUumAnuKDES8V8DEuwz9zli/qfeuztDCDAZntizcPfOz
 BBG7QAgvdOUURTbwYj3DPT1xKD54cOjoY900YBknZFXPnqWX/8QqvWndwrPLLj5I3auq0aUfe6V
 9Kcy90VW877yw7xh3H1IRyepa0FUfHQ/L+oaFhlDdtbQqk+1QVgGkdcR0ivuFjkqOlSDWrQfspB
 VX0qnDae9OfDYLnkLGIgaAM4AHD40Un/DkfBDVsMi1dTbedq7XqN8vZAO9aUvSKIfb4C8Ge0yjh
 Tmu5CB89uJdA+3qdUX1T48YQe5jRxNwWQD4mnzhFoJwIrvPU4+c2q3Z3aa7swNbuoAIFkP16jnp
 vf8P3+k4I39DgV3tFzL9djjC2Qpnxuu08e4HA+scCKoa082JEfpCDr5PZn6/iPwNOjqJ/8px4uy
 tqO8RmiJbIt3NyBresQ==
X-Proofpoint-ORIG-GUID: GLZB3kLauGvD2n-Rj-dN-hjl9_hZhY1m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfXyI1vv7Crv/2F
 9FL/uNEmrK/TFYu8JNrpwIwKEZViGY1JHoS2LSKQ4eFG/dt2sDLbekyl5r1ibQ0PStWzVNfDrDy
 IDq/j4fX95cYZVNsGY/BrDzssN70UJ8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008

Export pci_set_target_speed() so that other kernel drivers can use it
to change the PCIe data rate.

Acked-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Acked-by: Bjorn Helgaas <bhelgaas@google.com>
---
 drivers/pci/pcie/bwctrl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/pcie/bwctrl.c b/drivers/pci/pcie/bwctrl.c
index c1e749df5bbe..0512ec62dd5b 100644
--- a/drivers/pci/pcie/bwctrl.c
+++ b/drivers/pci/pcie/bwctrl.c
@@ -219,6 +219,7 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 
 	return ret;
 }
+EXPORT_SYMBOL_GPL(pcie_set_target_speed);
 
 static void pcie_bwnotif_enable(struct pcie_device *srv)
 {

-- 
2.34.1

