Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644111;
	b=jxnNfElL9vLDii0ug7RkDwnG31r2vuTsGqOwtiAB5Ua9ULDgdLL8rHpxauJGxRPyKWj4
	 BmVvjmuyzpII9nY1r7pbdO/Gz6qiTAwtn3ZzyRLJmRJVxRC4nQgYYx4qLA3ADXb43Wb1F
	 DAsaqfP50ttvPnXGpe745Juf6C2e0PFA2JyNUI+tYcjg0TuSSthYT2Xfpo5EVnLjgzSHA
	 tzADvjuzgVARhe4n+/AN20kAfBjpMrHwo3AUgTWci5DY8l4XNrhvVgOgVzaYODkxMFI8L
	 6GXAxmtAvkpXOScCXgErwetwaxJe7kqiqf3EYpnqiiJi8ls7ZItWDw/tu9JuX7ewf0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644111;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=;
	b=mtKp+QjkibtU5DXE/IDC/qeZ/KW5vfYetXG1pJxGD50E1u6fWeK6Rg5O0YPXMOuRu4yk
	 vdfdjOHj47S7hvKt6P+qOrbmrbcdcb/XpEDzhT595t6KDjI7Q8uvVwFiXu3TCmjJsBad7
	 pKAtxkArCXiSlRixIU6KB+olO6JkDMEx9GHXo/HLkISYt5KPCJXoM1S387HABzbn3ZNQL
	 PCFlAKyNfEIaXagAV+n8ktbIwNpyCeb/dMnnIVAKFvGVPbOGNmaTbZ4bfOf7CJcE+lA6q
	 dfEge9nCB85bwrt1TirjGC718jao035Ef3kSn2sRrQj1C9yarXvJH4eHpirdt6Y1bDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgM54eVp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="f9n13PP/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12F1606A32D
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E12F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgM54eVp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f9n13PP/
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINR8qb1129688
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=; b=kgM54eVptU+/TcOS
	P7lKmlH6kV68mZNPNoupnDLGbwKj3Dcb8RBLKcv32GxVJoLUdP1OFZdkFkydNUX6
	OzmLAA0Vgl65HNY7xcD4y8IxtrKzn6lvIWMrx/UPevaL1QQy+9vnlxUipZzLEpsh
	fAPnlB3E3vQTfGkmh3pZs41Bbtc2BVcnaFlI4fDVUIBJV3A2I3bwtxAFpaV0vC2u
	DzaADMYuYF7TLl+yDMsIoYgI74sk/2J2MTPz8rpntwUX/C32nkv7rIbzN2YUXcg/
	XH8VmUc9Ok0F4fimT2FgXqjh7rah+Q3jOL0lsNDSpW1zdgQ1+R0DYyJvEWc7Ev9d
	zMbvKw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnc8m0qxs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:35:10 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04580de55so20326075ad.0
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644109; x=1798248909; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=;
        b=f9n13PP/BVohsDgQ1ibEIOMMKwdpfxoWXiNj1os75HWJpqlpQrHcIBHSneU7CjCfL2
         YyXWwMBZnBO+xH/I39K+9/OY4yge92xfxoLEq3aqS48PIEjzSz9pDgkAaGbvzTJXiiH5
         CVqcScXUTNFD2BuoYiEleC4u3kwrDpaPMXjLr/syWlG3BS9RCSOoDvFkNqWZbJS0/TYa
         IArPQqHvpRZrv53z2M8OQ6pUP3ciHZgSfY48fxj9MP/bUxoFwoA9LXU0e9bV2kjT2FfT
         fy+X8dJMRrnXafkwUKZ+Zfj20Pus/EIhmZt0w/B1rC/R/hyO3t0B5K+EKu1AcX5IcmCX
         jgFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644109; x=1798248909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=;
        b=lVbYjayGWTXu/vbBBkk5ECp91oIGIKTvQpY+qZRK2m4n+Ik6Lk/ffzQPDVNwPIXH/q
         rw3+TcuLCfaCmIzLJ5MULJKMqrqTE/VguKxyw1qahL/ZJ1PPWkQu9R09zGOKevzDJZJf
         LWU81PLwThD17RrI3vEphnZwPIr1AEWGTfH0+4f450AypEmUlI9opfeFgBE55dB4ad9n
         DRVqcLrvIn+9GntwzAPxwaM5VqHNt6pUVcFKU7fTRTM1qhXbQ3fli6cUjDkVWJ04bAbq
         8Zp6fpHQstPeAh7vJ8Y0qjZkX6WcR2dBHiPMAi/ugC31wgOs4oTz00G3JCWokf6Ibhpy
         SAVw==
X-Forwarded-Encrypted: i=1; AL+hErG12J15DhoeSpufCekBqzVBwKi3l4TPaXmMyBxADp4OVYM3FBZFONt+BFTjunkuE53Q49cP7EbJZ4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcKKbX+4EsdNBm92sPcL4DPmDC0cegNvbXK3WGOZBx6ygoPjpp
	H6P5fWuyaqk0e4VRCH2uwjYsutFNbE8qeSgUVMmz7WhKlSHPOoj48oSHMX6TfaHdwauq1/LGXk6
	nbLrpR4jIMjQs8ll4sfsBNbTe6uJV9AK0GTNHIlHAC/TvvHIhQHUf625IDrGiuBU=
X-Gm-Gg: AZFdTZfv0L1zEDIqZ1iTBFdND04vK594gL15bDyoa+96VSjlpepk5DQYJqxxdn5Pf3i
	yp8En/B9CaI2zLUzUD+71y0fRmRYh7Wg19QF9RPhv/dbpszNMuryUv6iM8buW9KOvlscBMeyVD/
	JjuK6mNeW1bnSf/EmdZYZhLq+8YrRdji95MH/6YL210YjpbuQNh1LjGn5pNcc/PI8xYcTs36B0u
	89RUFXdUy7ClXWEpnrtHOkO0eE6LiCjbZI0EVXwiz7H4qhoKky9hZScju3oVMXXy55t1vLq8Yyg
	wSKy0DEAsCmmTPgdOYfD47pCJkbOaEYKRfzW0RbkxoFXEOMGYhsMFSBV24nCM/s5MlgpiBoeq+5
	psVt7vERtlZ8ekZoRsv3bMTgbtFpVyiXQ74nBVpSySMktqBYiQI+d4nPX6RCrloKTmeq8NIpUuS
	gcuEBdoGYTIddj8t+gQ/M=
X-Received: by 2002:a17:90b:2643:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b9b654a842mr161246a91.3.1797644109327;
        Fri, 18 Dec 2026 17:35:09 -0800 (PST)
X-Received: by 2002:a17:90b:2643:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b9b654a842mr161229a91.3.1797644108884;
        Fri, 18 Dec 2026 17:35:08 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:08 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:39 +0530
Subject: [PATCH v2 03/13] PCI: dwc: Export
 dw_pcie_ep_raise_msix_irq_doorbell()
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
Message-Id: <20261219-nord_ep-v2-3-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=940;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=t0V/J1Gi50dkKHuPcfjC3HnGBRXFsxAOUWmHoFp+cn8=;
 b=CQO94Q5ulbNwsHYra63efVIT4DIJ+LkSnSUVLv6h9AEaTETiNBy6H4tnPBcyVqo070K0h4MJz
 w+BsozOoIsFC6rtEGnBuMgmP8nDib0RcDf8x4CKpt03BX0hMp0MAMSP
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=Pp8G/AM3 c=1 sm=1 tr=0 ts=6b25df4e cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=sWPuQUKRFby7b3gGRUgA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: WRbrwXFW0KcNvykorpvfonIZTuG5tDtS
X-Proofpoint-ORIG-GUID: WRbrwXFW0KcNvykorpvfonIZTuG5tDtS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX8uPxTqRHelpb
 tqwXdc0uvyHYQ2tDXm74roBqePNjoJlzwDf9s+tPnjxj46iNhZ33nZRJbkeBjGoKUMm9j1yGE4/
 wK+TmFxQJgUgWb7lCWDsU5ucA+iUlBIye/ok0JktPus32KboeGN+2YGefgPFRxUtakAjzqy9yQs
 WtYAUFrow2s0lJeV4iyDrJnxOhD4Aabt7iFMPOMwVMaj4Sfl74H9+Yu3rmiQjLLO0pHOLq1PtIL
 Eyf9oDtCUqMyTCEfmybqS4jeJ7ZMilYTHy8t12KMsiNOK64Lx6H0CPF4OIn+u4G+wP5Hi3XAgON
 rQ2lEE5er20GEpTDiEJgS2GA7aQBZ5HWMFy58JKdXso8U6G2EwREeZ4//wHveaWaSZlRXlDIqph
 DOxMM7G779M573SOjEjpjd/bs1XEFtODVBzYQjoGBwDLcY8+/NHyD7hrQqE25VVEv+67DmsMB+S
 4wRMxRyKn0LILrGcqng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX3ZJkdObkjSQN
 czKXhVFZFrwKk/+Qw2Iah8UsgdXLYQYzskeb+M2Csa1VXcUvmmkYU1YCz/J8wh0bV/MEzivS3vB
 ddByPmVy2R9R9qZCYR7tV+TixWUYO5Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 suspectscore=0 clxscore=1015 impostorscore=0
 spamscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

dw_pcie_ep_raise_msix_irq_doorbell() lets glue drivers raise MSI-X
interrupts via the doorbell. Export it so controller drivers built as
modules (such as pcie-qcom-ep) can call it, matching the other exported
dw_pcie_ep_raise_*_irq() helpers.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-designware-ep.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-ep.c b/drivers/pci/controller/dwc/pcie-designware-ep.c
index cf7082b6a32e..7b5789a02ec7 100644
--- a/drivers/pci/controller/dwc/pcie-designware-ep.c
+++ b/drivers/pci/controller/dwc/pcie-designware-ep.c
@@ -1095,6 +1095,7 @@ int dw_pcie_ep_raise_msix_irq_doorbell(struct dw_pcie_ep *ep, u8 func_no,
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(dw_pcie_ep_raise_msix_irq_doorbell);
 
 /**
  * dw_pcie_ep_raise_msix_irq - Raise MSI-X to the host

-- 
2.34.1

