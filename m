Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644105;
	b=YziPs7LP9vPdPRtMjPobwjjI784LOIzm/NDLAI+7ZT+U73I8SDrBgMcpAzpKEzPD3jlf
	 f3XCNCYD+Dm1ek7jv46ITCKR9QaR5IsucnJf9mGqfC821sKbUZg5B9G14WsiU1nNyrrpP
	 9JknvHjEwrBiMzgnHHrtz8IUwMklCDQT/7xNyNvKz2syjcWfjfyBXQVSS349LVDFV/qeb
	 ng4xeLhKNCu2Wx4PdOIQjzKGTw4MnFUvG7vVXkuNl/YuEXM6jwmQuNw3TZsFO67w1ufZS
	 Tch1gQgTS1zHi7l7T5lZLyT852qrXqV3EGKGGNJ1RyxbYexE0RdHMVmnEKG8G62gyng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fnTG86friahI6SBkUZYQabmLoSu0YR0+oqCYyOMzLtA=;
	b=2i7ZJP9yAoBeqIBdBDhR22/heH0xLft9C4n6vCHVyBqOJ3oM0YJM/ac2Ou9W0cGSHg9z
	 7tNU/pEViAEqu01O6Ystab6LdB7GgojHjyWnnP79OyUmcEKw7ynZRq3eq7BJHPMSo0qfl
	 hZ02ZG63Zn6eZuQbuzYCoiJJz51R4x2fx5P+u212QQlbE3R1fRFlXpEz90+QUzDOnb1N8
	 rLZbg2pjhvpt5mANCHuDu3d841jDzs1idckYFG4l51CwIdW7UVeikhs9iyRP+4KD7b+Do
	 N+M/YXfjWiEufL4kLXZY1sEoXeSOqRhdpCzyoFOLjSDR7KwpRkqCWsnXe6UHEnk6Fyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eFonx6F3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SI3vHf4M;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998EF606A32F
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998EF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eFonx6F3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SI3vHf4M
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0gtQb4194142
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fnTG86friahI6SBkUZYQabmLoSu0YR0+oqCYyOMzLtA=; b=eFonx6F3RTKcvhrg
	5ehKgA/kdrUcMl1BySMjWziaggNi2n2bgTIG6q+JN0s+6MslnIam0BJC8q0KL0Kw
	Lw0sElWZH5eAjL+DtwPywXdmlKl0sICPtA1LLrBz77fznBN0J8QHPQRWXJnL22ps
	wtzr612cpGD4rDKqsQPRSYE13QEEhE4AhwopH1hK2fbylrVnYPrE/AnnYZMMLzQN
	B/LqzrcIjM3EAR56kcBOsJg2tfEXvaruSteSRerQ29vXwIUdD1AnGhSv8g1QjwCf
	vKxJS+wFD/skIWYlIl5VT+Nq9H5C6Q9nW3yoNN1VaBHTCg/Up7+eG78PEPe7Nhdr
	ccCmEQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmer3ur-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:03 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so1830929a12.3
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644103; x=1798248903; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fnTG86friahI6SBkUZYQabmLoSu0YR0+oqCYyOMzLtA=;
        b=SI3vHf4MpHYFf4zYSHuJ0clJppNx1OEv6Kcsh1Uz97KcWfy9TjoF+lm/w6Emm8xv2q
         MoIKJksbvPAcU3YrJ9DSjS9PQ/ibfQa5EKx+SzSHGnjlrYx6X1FEnUe57trq4g4XFOjE
         eyfVdU2yVqxGy5/+wgNBLjSb4gXWSKPXyaLiM7z3u6071nUWUuv8SdYxo/pBNZ+xUA2r
         XHZ7FPUoOsgpt0Q7ezhu/SKbFXvXBv9HNxqn3SYoUo1vkiGiFXCFSWMkjqABefuRf9Ii
         2oUnEq60drW0hZKMlPEY7JWcL7loEj2xCjGwzPHI4v5b4YKaCENuXDQS8szh0HHaHsxN
         W9Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644103; x=1798248903;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fnTG86friahI6SBkUZYQabmLoSu0YR0+oqCYyOMzLtA=;
        b=k9agoYpa5cHP8V8cbFKsdhslL1rb65cQZunTCYSzyA8RVMVzg5uHrWW0Cj63Qpj+8H
         zOBQBYUk7r2XAE2npbMEddyAXe524QonvGSrFLjM8gBUvy11cfxJ8IiF/hPgajzpxQzB
         yQreBgI9sMRiQKnSrnoudQ6YAB/kpl2lIqJ8aYwWGa/MKTcEXA9fZ2Axw2koffyy81Gc
         kY/RxJc/Q+BiCKRUO+aI4UsuCmRLK/jMhuTRP7xN/Sb5pGIQD7PpXzIdtj2NbUGUI4SI
         J0YdooWUVoBS3JqJkTLX4RyOCNWu3L+ceoSVlTAWcnLiVXpQjgpuVdPbENBOHL+0o3bU
         z1wg==
X-Forwarded-Encrypted: i=1; AL+hErEuzXYIK5R2pAV0GQQkJ+gBF7K6Laq9dgV/h/gQYZG8Sb/gi8DmTOw4N3jxN4yytsMM5xPlut2KxxY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLtiyLoKfqSRszaHg1sdq4HegzHUrXu98Ztay39TMk7nrCys/u
	POfBVVmcf7aT3Pm2nVeaOwAd7IITf72DqY/hASNfifiEComvyEqK5OqrT58raT2y6yyKIbE2tsU
	goPCwjxmWIPArj3n4Cq7xYcZR8K6kBopkZS/UkY9s2fM1bod8H1KVL5xwvggwKwE=
X-Gm-Gg: AZFdTZcMmebmqy59lcQC3+hVBQT9+TLUZyanXhZJhtJFhZTNuxXud/p8p7ElL6NL7B/
	p+t76fCooQB+gltzSL3rF1nV4ZpQp8Z9pV/kBQHAU6DTlMW1KZb4L+n5y6qlyMBEDyFyHqirXJy
	tu93bwz9pDpUn32gJbjTN006moVtavgf4xznijBbO37gcUZx8+N9p1LqNLjoZ90XHXonnlbM6rU
	9BUs2gg/S20L1GpHDw64ck8NNMlz02qn8nLaUEu2He3Mkc4mi3Z/y6GmCuqZsYlwYwfV8e8n6uM
	AJRqPl+FxNpLridgZ8s6xnm4i8qmqBhtPuqCQNzGz1NRz7/LI9NKLCx14cDiCd9mQc1vNuuyzlS
	vw+Hb4B+4nOiDlG697T6alafO4r+OAh1S/SHEJ9fuW1lh0MyhUow5P4sgVvz8JQ40GGAlhbvPJ4
	fhsn4mOIUqzqd3yvQEqps=
X-Received: by 2002:a05:6a20:a10d:b0:40d:5157:fee9 with SMTP id adf61e73a8af0-42cb3a93974mr410510637.3.1797644102855;
        Fri, 18 Dec 2026 17:35:02 -0800 (PST)
X-Received: by 2002:a05:6a20:a10d:b0:40d:5157:fee9 with SMTP id adf61e73a8af0-42cb3a93974mr410479637.3.1797644102288;
        Fri, 18 Dec 2026 17:35:02 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:02 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:38 +0530
Subject: [PATCH v2 02/13] PCI: endpoint: Add MSI-X table auxiliary resource
 type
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
Message-Id: <20261219-nord_ep-v2-2-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=5670;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=u+/qwCqVMhvMxqUq5lQZ+ZmqmEH64Gg58OD1VjhvR/M=;
 b=neBaQJXtas/bl4B1cJRz7fhT20LMf3ImVpXrkhWgUvu/NMALspchNNI71g9Rzgf3iM45ZMt5r
 e0qJuYWTgKCBZFeR3J1zZ36In5zfFdb5Eh5mwQtpIvtMC0g8sahOZP4
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: jv40-NUWrAnOx9kTbqlXBbeUSytN_54U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX9Q7HGX+/n5zT
 froPUC53eV7bK+l0XZcgrGfauXEGveZbpV8iI05Sh1ZcNRPiiNXomCHRUdFydEQdZUb3XBfTJ1a
 WNMu4NBtv6wLjXfe57FQ9KMyRLA0ogq7BJJQd4eSQOC76v0LuhZ2gqIlIpjMvFpWG3Q5SWE6FPK
 19FpfhRozPHuPfcAFWzkYZepqgBXQ+j9kAEefkbHDvv+GpKEK7+F8EropwnVEJgGCJZp6FzZ4aX
 IJtOP89HT6T6KGz70GJ5DQv52DoDV96UAQpnvG3E9xWi3PcVqo2Puwfxw0W0LUhsF7gLF9/LQbU
 g/4kgcKUFLmrMB6Qd8id5cx172TsMW4zmw0HCCILgqqdb2lc1PFPEcE7LA5cR77Xi6/otswknMj
 p/58Lq4GQiCt5MkpfHmSBtQIZfkpQYTmhIunK4zsPs20aOOLBokKiH8YR6BzWTbpsFY5IWcvlyH
 j7bGhyBoYKSXSve05cA==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b25df47 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=HZ-n1za_h4iqRz3Hb-YA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: jv40-NUWrAnOx9kTbqlXBbeUSytN_54U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXxCsyB20lLGmk
 uz8RNWNorphk+hEMATasfnliu3gG6RsUzupTWQh4KCVKh60z2RLVSRgSGyYhObAk4fm6Sd/PqAT
 u+0ErN+kb8FiIrU4zQ/4yhl2PvT6I6I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

Add a PCI_EPC_AUX_MSIX_TABLE auxiliary resource type so an endpoint
controller can expose the memory region backing the MSI-X table and PBA
and report it to function drivers through pci_epc_get_aux_resources().

The DesignWare endpoint core reports such a region when a glue driver
populates the new dw_pcie_ep::msix_{phys,size} fields, letting a function
driver obtain the region via the EPC auxiliary-resource API instead of
reaching into the controller's platform device.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-designware-ep.c | 76 ++++++++++++++-----------
 drivers/pci/controller/dwc/pcie-designware.h    |  4 ++
 include/linux/pci-epc.h                         |  3 +
 3 files changed, 51 insertions(+), 32 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware-ep.c b/drivers/pci/controller/dwc/pcie-designware-ep.c
index e6060bb0bbbd..cf7082b6a32e 100644
--- a/drivers/pci/controller/dwc/pcie-designware-ep.c
+++ b/drivers/pci/controller/dwc/pcie-designware-ep.c
@@ -864,14 +864,15 @@ dw_pcie_ep_get_aux_resources_count(struct pci_epc *epc, u8 func_no,
 	struct dw_pcie_ep *ep = epc_get_drvdata(epc);
 	struct dw_pcie *pci = to_dw_pcie_from_ep(ep);
 	struct dw_edma_chip *edma = &pci->edma;
+	int count = 0;
 
-	if (!pci->edma_reg_size)
-		return 0;
+	if (pci->edma_reg_size && edma->db_offset != ~0)
+		count++;
 
-	if (edma->db_offset == ~0)
-		return 0;
+	if (ep->msix_size)
+		count++;
 
-	return 1;
+	return count;
 }
 
 static int
@@ -887,7 +888,7 @@ dw_pcie_ep_get_aux_resources(struct pci_epc *epc, u8 func_no, u8 vfunc_no,
 	resource_size_t db_offset = edma->db_offset;
 	resource_size_t dma_ctrl_bar_offset = 0;
 	resource_size_t dma_reg_size;
-	int count;
+	int count, n = 0;
 
 	count = dw_pcie_ep_get_aux_resources_count(epc, func_no, vfunc_no);
 	if (count < 0)
@@ -899,35 +900,46 @@ dw_pcie_ep_get_aux_resources(struct pci_epc *epc, u8 func_no, u8 vfunc_no,
 	if (!count)
 		return 0;
 
-	dma_reg_size = pci->edma_reg_size;
+	if (pci->edma_reg_size && edma->db_offset != ~0) {
+		dma_reg_size = pci->edma_reg_size;
 
-	rsvd = dw_pcie_ep_find_bar_rsvd_region(ep,
-					       PCI_EPC_BAR_RSVD_DMA_CTRL_MMIO,
-					       &dma_ctrl_bar,
-					       &dma_ctrl_bar_offset);
-	if (rsvd && rsvd->size < dma_reg_size)
-		dma_reg_size = rsvd->size;
+		rsvd = dw_pcie_ep_find_bar_rsvd_region(ep,
+						       PCI_EPC_BAR_RSVD_DMA_CTRL_MMIO,
+						       &dma_ctrl_bar,
+						       &dma_ctrl_bar_offset);
+		if (rsvd && rsvd->size < dma_reg_size)
+			dma_reg_size = rsvd->size;
 
-	/*
-	 * For interrupt-emulation doorbells, report a standalone resource
-	 * instead of bundling it into the DMA controller MMIO resource.
-	 */
-	if (range_end_overflows_t(resource_size_t, db_offset,
-				  sizeof(u32), dma_reg_size))
-		return -EINVAL;
+		/*
+		 * For interrupt-emulation doorbells, report a standalone resource
+		 * instead of bundling it into the DMA controller MMIO resource.
+		 */
+		if (range_end_overflows_t(resource_size_t, db_offset,
+					  sizeof(u32), dma_reg_size))
+			return -EINVAL;
 
-	resources[0] = (struct pci_epc_aux_resource) {
-		.type = PCI_EPC_AUX_DOORBELL_MMIO,
-		.phys_addr = pci->edma_reg_phys + db_offset,
-		.size = sizeof(u32),
-		.bar = dma_ctrl_bar,
-		.bar_offset = dma_ctrl_bar != NO_BAR ?
-				dma_ctrl_bar_offset + db_offset : 0,
-		.u.db_mmio = {
-			.irq = edma->db_irq,
-			.data = 0, /* write 0 to assert */
-		},
-	};
+		resources[n++] = (struct pci_epc_aux_resource) {
+			.type = PCI_EPC_AUX_DOORBELL_MMIO,
+			.phys_addr = pci->edma_reg_phys + db_offset,
+			.size = sizeof(u32),
+			.bar = dma_ctrl_bar,
+			.bar_offset = dma_ctrl_bar != NO_BAR ?
+					dma_ctrl_bar_offset + db_offset : 0,
+			.u.db_mmio = {
+				.irq = edma->db_irq,
+				.data = 0, /* write 0 to assert */
+			},
+		};
+	}
+
+	if (ep->msix_size) {
+		resources[n++] = (struct pci_epc_aux_resource) {
+			.type = PCI_EPC_AUX_MSIX_TABLE,
+			.phys_addr = ep->msix_phys,
+			.size = ep->msix_size,
+			.bar = NO_BAR,
+		};
+	}
 
 	return 0;
 }
diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
index 6d788aa00011..1d31e522f7d0 100644
--- a/drivers/pci/controller/dwc/pcie-designware.h
+++ b/drivers/pci/controller/dwc/pcie-designware.h
@@ -518,6 +518,10 @@ struct dw_pcie_ep {
 	void __iomem		*msi_mem;
 	phys_addr_t		msi_mem_phys;
 
+	/* Optional MSI-X table region a glue driver wants exposed in a BAR */
+	phys_addr_t		msix_phys;
+	resource_size_t		msix_size;
+
 	/* MSI outbound iATU state */
 	bool			msi_iatu_mapped;
 	size_t			msi_iatu_mapped_offset;
diff --git a/include/linux/pci-epc.h b/include/linux/pci-epc.h
index f247cf9bcf1a..afe18d677a19 100644
--- a/include/linux/pci-epc.h
+++ b/include/linux/pci-epc.h
@@ -65,6 +65,8 @@ struct pci_epc_map {
  * enum pci_epc_aux_resource_type - auxiliary resource type identifiers
  * @PCI_EPC_AUX_DOORBELL_MMIO: Doorbell MMIO, that might be outside the DMA
  *                             controller register window
+ * @PCI_EPC_AUX_MSIX_TABLE: Memory region backing the MSI-X table and PBA,
+ *                          which a function driver can expose in a BAR
  *
  * EPC backends may expose auxiliary blocks (e.g. DMA engines) by mapping their
  * register windows and descriptor memories into BAR space. This enum
@@ -72,6 +74,7 @@ struct pci_epc_map {
  */
 enum pci_epc_aux_resource_type {
 	PCI_EPC_AUX_DOORBELL_MMIO,
+	PCI_EPC_AUX_MSIX_TABLE,
 };
 
 /**

-- 
2.34.1

