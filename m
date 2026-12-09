Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821678;
	b=OJtJG9mA/+hNzQXZ47CZV2oWYxfAyYRvZbLbVH/Xr/5KoncbCJgju/ggi5JfygqEKfZ0
	 msjX0hG1buMHC6FVdn3Gt8xKQGck/88aUGOgRKTrUEqDoa/zMtT60ACbLAV1EER5W5YrX
	 tPg4rVYpHebRkU0NdvitOWqnG76QLsRVyNoy0/l/Wmzz812Ouc8NGdLwk34L9KQhGpveb
	 7CTccP4LtFin02DOaZwxmMLeyeitpLLhLzJ/G1m3BErmhTajdW2atdL80FFBhqhy2nD8i
	 Dhde5PfJbS+BsmI1d2i26/oro9vLeMttR+M8i1FRIK6Rhx+Bz3X0bC5fDEMt2nE7CpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bKz9luARodubID+s8kyPqFAMVPy3faBP6WQPI/YwKzQ=;
	b=iV/8dHRvFWOcR0mPx4gwhUqnnKJ1lfIVWJMuZVcx6Nfy1bQEmx+vmoUiOw81uSprpTvk
	 1dHFDpRCpUf1lVr68kfHsX7eLofN9RW98J2BUfb8vo8OCikjJyBe7TLW64QI5KOBnvNGz
	 YEqSk+93gdrMBhNnIrt0CKPH4eis37b9uIx9bL3CxYktJVbHs+MqDGsw+48fkmfny+Vts
	 Q4A9TJGqjP3hO7SN3bGHzsv3dj8Ij5rDiRi5T/FMpCMsEBpC5rcrWFR9Ny0tkmcqaQw7R
	 8n7yaGYXfmpowSUfV21fLhWdvd3c6dv7JSIp2IZQN9ZCEIixHIAsgG5nMyvJikNxY9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oshJCfN6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SzsLj2dE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C19606A334
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 13:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C19606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oshJCfN6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SzsLj2dE
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEh4V1062959
	for <linux-pci@vger.kernel.org>; Wed, 9 Dec 2026 13:07:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=bKz9luARodubID+s8kyPqFAMVPy3faBP6WQ
	PI/YwKzQ=; b=oshJCfN6TFqW1IFFuw1ECo3NIFI5aAEFTOfgpaiGJvCt3AigXlT
	zWpBkg1pj125bPIC/VQtME6ofgOTNIvWByrqYlpu/eZXF+wmre3TTiHh5l2Trytg
	kjhmm3wYYB/1QQV8+OF8iz5Tgl08Ihjm51/MsetN24KEGnP3oHIeopTkvFYfmDFS
	ZHp3Tk1E0Vg440gqDxpf1a9KSpOF2vcZalBCEpf0yw24UfsLslHOocXx9h1limtu
	d2nPFzlM6KK5flvZDUYJ+Hr/AEqScRW0xZOqLlAlE/M+pYM91BX2SYOih0ZqtmYy
	lBds24x1ipvwoiFlE7CANjmiA8HOlGiis4w==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqrcy5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 13:07:56 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869accaac2so876045eec.1
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 05:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796821675; x=1797426475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bKz9luARodubID+s8kyPqFAMVPy3faBP6WQPI/YwKzQ=;
        b=SzsLj2dEFJE0Qbu48m66VxI2Pxbh/GNL2ZKVRM8Nwsjbd6doL3Jd7YddSphga9oX5i
         9id+wkrSt5n+/wcKq1vy+3DauDVRcb6/U4chHp5pS6/pCkHtbZ0wqtYZz6Fs3XSwanPc
         3QcqA7UPFu88WqJPEP7BsXCWjCIe6ABkYXD00eguOwu59y+GBEHvf0yti+pqx71e5eYF
         AL7AfMEXc1iFtUVaMutRgpgFE6b8CKCIZcuPJtZEAiVVFl2hFCCOXC58PrmxRbYOFF+B
         7BYT72g6ATDReX/dou9rN+wOufm4kYUImhx1CuBHJBj5PcNmswZ/dL7dsmXPQVu+B4Mb
         izHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821675; x=1797426475;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bKz9luARodubID+s8kyPqFAMVPy3faBP6WQPI/YwKzQ=;
        b=f1Qsk/cJFOx2xvYV7yW1W7l9Zb9DgR79FK9YpXL10+Q0MWw07v+z5MxUfu0nHhonjg
         tP8J9u1Ni3+lK/pR5VPVOlsyBc4dL0JTKAxDQW2z276EKTsdBloM65ad+KFJRWrLBjyS
         oTY2w/1AlXIizjwoFAZRp9g+8dJ3zyurEdRPUwSz42hbmmC2vEojLNtEK8WSpD4Dvn+j
         qQ/LrEn3SpgU547P2GYy+t4nKQ4KtPt0MF+hw5+0DuFLA8GAhPmRVDhe4ODDSSxgX8M+
         BgZYw9GCEZYvwHZ4bMgN23s6AfgkwB5BBPX4BwB88PpUFloQAWn5me1EsEvsS/OCuJ3y
         E0Nw==
X-Forwarded-Encrypted: i=1; AL+hErFqF5lRR4eF2KSNrowRjcveUZw8LboR6eQiVK4y6LnfaHdfqqT3sOYev516VUuALQWMFlcEq0NXxh8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZqNalkpx4IfcIvXDZrk0HHHql8P2h07P7FFXoHdlvUJqI2v4y
	OtVqrcoSGnGPHOxiVl/cfZ/wn8fFgHWgEnPD+QtYSAH8jNw7JqoEVmV+Ezx6DrhUkZQSbIeWKtw
	v9DBeizSmLciIBCuf84JAcaUzKAwiYc8/cV2VE7OwwEt1BbkMLVCTbS1oih6EvDw=
X-Gm-Gg: AZFdTZcOqzCfek/ATC6YFYw1fKe6Hibavczpgu+ZfLN+OOtfb8cRq07QIUAFrG1fqIk
	EbyFjlZQqF6TalnNhpg+bZ3emd8ASEY6//dfwzaNEZ16WV193+quN244LlxHNWN4RxaNIJYT5Oe
	EnjzN5PG1mm3436Quvved0LZzpkw/Z9894492cfbXJzQ+uwOrwfns3LWmPtBGrI2BorYLIZ+FN9
	/PxcI1f/uKs1WpvSEoVqbN/Lcas0ghDbu+zq68znG30X4phThf62FAXXuMr02VwzXdu7UBsRfw0
	n4l26KWUAkFVF0fftWUYN4kmHMpsCJH14SfRUYIHeLlO6OUfjSsKUOXeQnxeRMOgJ8jCBS0qB3S
	4QxDz3+Vrwy4w7w56oaZi6hIDwYM7J79965pXPs9GlBd4cSr/Ea0lmSrXjZUm6EjzMISO
X-Received: by 2002:a05:7301:da18:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-389bc3312bemr2541061eec.3.1796821675217;
        Wed, 09 Dec 2026 05:07:55 -0800 (PST)
X-Received: by 2002:a05:7301:da18:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-389bc3312bemr2541048eec.3.1796821674766;
        Wed, 09 Dec 2026 05:07:54 -0800 (PST)
Received: from debian ([59.92.237.189])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm10864365eec.27.2026.12.09.05.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:07:54 -0800 (PST)
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: mani@kernel.org, Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
        linux-kernel@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Igor Velkov <iav@iav.lv>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        stable@vger.kernel.org
Subject: [PATCH] PCI: dwc: Skip suspend if the 'pci->suspended' flag is set
Date: Wed,  9 Dec 2026 18:37:43 +0530
Message-ID: <20261209130743.619645-1-manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b1952ac cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=i/+l64CVdkz6ZpvmSO7jcQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=CuNw874JguB9DiGqoSsA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX72ZdoxAvNh6L
 ki8Md/nFhHQowDXCaR0hNTCyWeV472thVIV0Sf5i/P4LinM8jjQRK/hE3t9ViX8sfrxTPLP4dUo
 ZBqauwyoXzj7ZP1mgBX5YPizKmIFrKM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX8TqqjRkiNf95
 q4C/+PVHy/A2AsO6J4fUxRoulCexfLRF3emoKoeMK5x8Qy5PT15nrIkAdA+sQ8NMVqTts0fjk7J
 Mi2OrP/mqkyKVh4CuNBaAsly5CNolIkgeovIi5cuf638xrdwobJka+FKaRfX8p7ANcQI1l/n7ae
 ee6KoVAlL+YX/CTEbx4Pa/YdO8CShHbsqXbqDHdV2Sbm9tV5GVb8wwse/pjfmLD4N2lz1ORhNGl
 wjJ4BYBvfyFLqXh0mPCr8OCGhXNmOXJo2CeXshd8pfrsKQojE3QlnEU6vs74NK9wollsTlfgB1j
 CxEW6wYXoP2WCibFtnh4qDei3zkCGNVnYJ4ya8UzCF3YC5g5f3WsPenllkCzbnZHAOgsMB0CWB+
 efLY1M1un8JRxRXcxJzlsTV/SOqwB/D2FA0aIkhU/WlSHIcviecVQNSq23FVCo8YDKfakxuC07V
 bUL1U3r5bF9hXAF5Ejw==
X-Proofpoint-ORIG-GUID: FRQjx8GazrNxRTfIufzbmE1GQucK_Tfl
X-Proofpoint-GUID: FRQjx8GazrNxRTfIufzbmE1GQucK_Tfl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090049

'pci->suspended' flag can still be set when the dw_pcie_suspend_noirq() API
gets called. This can happen when dw_pcie_resume_noirq() fails to resume
the controller and the host gets suspended again. PM framework will trigger
the driver's suspend_noirq() callback even when there is a failure with
resume_noirq(). So when dw_pcie_suspend_noirq() gets invoked when the
controller resources are not active, then a DBI access can lead to SError.

So to avoid it, check for the 'suspended' flag and skip the suspend if it
is set.

Fixes: edb5ca3262e2 ("PCI: dwc: Perform cleanup in the error path of dw_pcie_resume_noirq()")
Cc: stable@vger.kernel.org # v7.2+
Reported-by: Igor Velkov <iav@iav.lv>
Closes: https://lore.kernel.org/all/20261114-b4-pci-meson-suspend-v1-0-be3d04a13304@iav.lv/
Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-designware-host.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index 869a39107a81..f7d249de8d26 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -1241,6 +1241,9 @@ int dw_pcie_suspend_noirq(struct dw_pcie *pci)
 	int ret = 0;
 	u32 val;
 
+	if (pci->suspended)
+		return 0;
+
 	if (!dw_pcie_link_up(pci))
 		goto stop_link;
 
-- 
2.53.0

