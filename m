Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879653;
	b=sE2aRcS7RXK8GIlPXn3su35LEKA4qF6JdrzRJMK4sIft3ZCMTZYUekTIe8CCM9B+ZUmm
	 nK0HjqY33PtyihbTNaS5yXPZfHwPP1e7eoipNa23Mdz4R28oaFAY0iIdmTTpHcAmLloKT
	 FvMW8z3Ky0QArP70POejxcGsetE0LANqe/fe0JPAMWe0Gn1KE9/SxudjvqXD+qJ1jvGVQ
	 zi07vj7WHYoxLkUu82rsZC+0F/jt6xMGsb+4osXcw9x73Y8szo6tx08TWeTTaYlMkhSpc
	 CwXUaSkTnjtLCL45HJImCWBm/STqmhLUhhSkUq2+dQV4dqG9m33Jbri1cWQj1HIvV3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879653;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9WK05X7bK3QdaDOy8z0jBXoHjNEXLVyARnBjCoq+zQE=;
	b=ZWHa1pUvqS6CqfV4JTU1aU2G4Avj/3TxCX1/kq5Lpz6XFVU9KRSvnGHqJrSdqOKRsFG7
	 XlH82hRASByz+S9FouAU0/7My9i3cwU18+gCD7T7eBQ/bhcZ6P9W211y5FARlqwGHt+zT
	 rL7mKH7ek6o2fsHh+DVWZKeiS81VHK3E4/VZqkAg4XI8sG/VQ28oq5GhMgtKdGlUvDV8m
	 myWhe8kYXovMcspYvlhVVzmnL+1iRE5n0Pa2MowEtfvMngL0m7/u26lX8Fz5EN1xZ0lvd
	 GsrCcn/694oDoMlAOGYxIfLh06ovfsSm2LQot/39RjYj0TqHsQx/oK2sr/Ju4PCztRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yqy65yrQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZlZ8TgD2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1258608A22C
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 19:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1258608A22C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yqy65yrQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZlZ8TgD2
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQWbm876735
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 19:00:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9WK05X7bK3QdaDOy8z0jBXoHjNEXLVyARnBjCoq+zQE=; b=Yqy65yrQpJZLI5t3
	6jsb1g5a+p58gzqNjv83b3RA+teDYZVZR5+uUGDtfZTNSDU84ZUkn00KtonLZncV
	lBK03ogqht95NHZJmVrgQndoADmlPVdjPMdpXDYTcekjrU97veMnMP1wr/gKQa77
	bzyH+0yJ5ZKMMHmybGLM2UC37j/4hi0KgPvjlRyS6P5Bs7d1hZrxOaFh6hBNDTCW
	zqcm09FqSitKKdeAOvEdLl63TIa0oJBrmNwmiHy6F9yPb0aBxBpxld2FeuZWVKcG
	J0pM5jBhG20yitLZQiBKJdAbkYzh4SgojUPORKMJ/KMVYHtkTcmJu4tbH0QaN+4e
	actPuA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu1rrr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 19:00:52 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f76b869f9aso981745ad.1
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 11:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797879651; x=1798484451; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9WK05X7bK3QdaDOy8z0jBXoHjNEXLVyARnBjCoq+zQE=;
        b=ZlZ8TgD2JvyS5gPSMFFGCfl0LuEW0tXy9LpTdUGRAj8Lv2Mpg9SBvW0paQTCUtZ/8b
         z4xDfLIGFomMceDPX1i/7WP0igIlx2JGZZrbePjHJF1ZQaSMZWqFn555ARi6JMu0IzVE
         HHNTya2wDxyejv5ZwTjrrPzjDYRl6kU0X8KoJ3vbd14FIOHKs0EWIuGQReODnQwvjSM/
         4vFC6iguq91/mPIN/PZplGslNN9/BzZPPlkHlqqKDj6UAEAbyfcB3Jra34FMCbncLy7q
         frahBUgmSrTOdRuD5vE14ZGWGaVFhbOhY628cD1lGyVGcpBCupUyMVN9amieHShfSfaQ
         lyMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797879651; x=1798484451;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9WK05X7bK3QdaDOy8z0jBXoHjNEXLVyARnBjCoq+zQE=;
        b=lOD39fE/2H+oPoQaBoZhWjeToWlbgJkVHGqwuRoK3aVl0i+uN5lNpYytKbIvaD94MA
         DvHgk78gORsbANkiKdJ5xAISXl+HoxOw/YVRYoe8L4cafOF5n0Fyswac1gKALhSPj3P3
         jcY9ug1o18QmkOB1Rt4dsFstcGGE2ACXBRMj2G4SitDfRMldd2jZl8elaVwFpjYFhij9
         guXO9iN5niMt44KAhIQnx6KbPrPDSv+o0Cr6TFxQgi5g8rTFHJUwzwxj7l7pLPop6YNy
         JSNlNR4glDl3XowiSWpBz2NHG5yL3//SFfrYe9RNjeVDxUWwOcnWyN6/dqLful4lPXny
         nSNw==
X-Forwarded-Encrypted: i=1; AL+hErGAgHvuHHclQhh8U+wJOYyyu27FoGX+anYH81QohMELm6B6H1QMQiGr1WkXGfTGHVzDKr27pcGGg/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3dk2Stq47AzeDvjPm550ku4M/vVe4xL3+B9fse86MgChNVy2O
	V1c8dDhZD3dXlvCuWNdY9QRpME+Ikkww6AVED41IyTLcnQW6rgZXr+0amuncq6nHoLM1aluH2bZ
	ly4J3z7KVgfXbEfFgI/XPKQgeP4ynlVf6itvkQwARakwIyks6n9OCXwZOocjj+dY=
X-Gm-Gg: AZFdTZeAxYmRS1yGvJKqnwb+lAI+4kjYlO+AfmLQaOLvUBBfjZu145s9VrMheEesC7u
	CQBYKuQxPMi+xvByvTE9Gb4z6aL/6VMJZQ5HWOGP482mSCVMIevHA9P2brScgVckE+XezXhIrAt
	IdCijzzSp8n9pLZqEAYGYKlzuATEQiMHwbyTPh/3rsl73LatEtwhalqIrc15FNMF++5R72mt28e
	+7qbzTgvcaPoW9IUx9ALCvBiMyiHcJZ66ity4/eLAjH9wgGTowZr7EScb5S52alp0wwuf5ODzQF
	h0n2tNtNAOvNx2S9djnBnV7hItmYEyjmBexmyfx0EhUKJLqxxJ2oo4j+ix8qGMTqCeFLi6UBTtF
	n3r327EXmy3+uqDwIExaT2skB6mjHlsrfE/R4euZOlP2ET5kMcjb8i/+QQMHN22FKJQoYT5rieN
	zgfC4qsOJetRDABbLksQ==
X-Received: by 2002:a17:902:da85:b0:2f7:51e0:7c78 with SMTP id d9443c01a7336-2f751e08145mr22720835ad.33.1797879651363;
        Mon, 21 Dec 2026 11:00:51 -0800 (PST)
X-Received: by 2002:a17:902:da85:b0:2f7:51e0:7c78 with SMTP id d9443c01a7336-2f751e08145mr22720565ad.33.1797879650870;
        Mon, 21 Dec 2026 11:00:50 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm41978945ad.28.2026.12.21.11.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:00:50 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 00:30:41 +0530
Subject: [PATCH v4 1/3] PCI: dwc: Add dw_pcie_unmask_msi() to restore
 chained MSI handlers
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
Message-Id: <20261222-pcie-controller-reset-v4-1-e95dc45e9ea2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797879643; l=2827;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=J910wPsqVuI25ncHBX2wPTr186E0AiSeTjpjVNq6ORQ=;
 b=kMvVmNnY0sNd902iWLGl4HKRXHLlluWbMJmXJsdkX/6HwTu7tc+UQgBDZ8LSfYDMbv8HebdXp
 FBNCURw2fgLCRbCa36fwHILCj1q3f+R5i2uqH0cpNwP80AJtIbh+HIV
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX5QXGcNMIlFcR
 mTofMPhAi0hxd1LvtK7so4ixL6jvM64Ei76YTS39Yo7v8wv3UQckHkeLUo+CpcUGYwihKZAEBq4
 HUZuYpnxCGm5G7FaOzyHN5mMaw7AyJgU/6WJqS4Gdv4XbbX4gpEpZjiX0HBOao5M+fajvAUsSab
 VocKWcnhOFswzck0ZK2U7zACCoL38KAsRLw+sPnvGgCKvv7twpMuu8+b5jIeis7c2mtEGoopGlx
 XQGRNkvXX29lByq5+xuCNut3dCQ7z0BwmNBcwuh2aK1oCRk0HjzTe8AU4tAgcRERVYWrGcf9hix
 u9Et90i5hX4AJ1sJLFVSQZWH3VxCKdg1WUVt7OViRDAs913K6YlMqhv6cL8o1sr6sJ3N7jjSM7C
 M6AxApP8+58PKd0RMpAoTF5CvXQLXKXreHOIxWnvwbB1o/QRJJ5sU+0a7gFCKrno9oD4jlstHP5
 UHQDKHC9HYAQUtDZlkw==
X-Proofpoint-ORIG-GUID: r2tbZ2UGzQNJBW7pQS3cXlWs5JxArx6B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX/yz3ebrZcOBc
 L4CBGSGM+zWtvkSVZFtHfLR2EzCKSommi4pUZnSjqxSpT40BtM9HKXU8jnV2qBg+JLKK429jvzZ
 Ry+SSKb8IB/Xhv96p+rSmJvMYJAAGHk=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b297764 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=h6GEKqN0g4UVZIIjWj8A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: r2tbZ2UGzQNJBW7pQS3cXlWs5JxArx6B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210043

dw_pcie_mask_msi() detaches the chained MSI handler(s) from the parent
interrupt line(s), leaving the MSI IRQ domain and downstream mappings
intact. However, there is no counterpart to restore the handlers after
a temporary controller shutdown.

During a controller power cycle, the chained MSI handlers must be
detached to prevent accesses to DBI registers while the controller is
powered off. Once the controller is powered back on, the handlers need
to be restored to resume MSI delivery.

Add dw_pcie_unmask_msi() to restore the chained MSI handlers using
irq_set_chained_handler_and_data().

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-designware-host.c | 19 +++++++++++++++++++
 drivers/pci/controller/dwc/pcie-designware.h      |  4 ++++
 2 files changed, 23 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index 4983cb458520..da13fb3da02e 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -247,6 +247,25 @@ void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
 }
 EXPORT_SYMBOL_GPL(dw_pcie_mask_msi);
 
+/**
+ * dw_pcie_unmask_msi - Restore the chained MSI parent interrupt handler(s)
+ * @pp: DWC PCIe RP private data
+ *
+ * Counterpart of dw_pcie_mask_msi(). Re-attach the chained MSI handler(s)
+ * to the parent IRQ line(s).
+ */
+void dw_pcie_unmask_msi(struct dw_pcie_rp *pp)
+{
+	u32 ctrl;
+
+	for (ctrl = 0; ctrl < MAX_MSI_CTRLS; ctrl++) {
+		if (pp->msi_irq[ctrl] > 0)
+			irq_set_chained_handler_and_data(pp->msi_irq[ctrl],
+							 dw_chained_msi_isr, pp);
+	}
+}
+EXPORT_SYMBOL_GPL(dw_pcie_unmask_msi);
+
 void dw_pcie_free_msi(struct dw_pcie_rp *pp)
 {
 	dw_pcie_mask_msi(pp);
diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
index 677e5423c5e4..da5083ac18f5 100644
--- a/drivers/pci/controller/dwc/pcie-designware.h
+++ b/drivers/pci/controller/dwc/pcie-designware.h
@@ -909,6 +909,7 @@ void dw_pcie_msi_init(struct dw_pcie_rp *pp);
 int dw_pcie_msi_host_init(struct dw_pcie_rp *pp);
 void dw_pcie_free_msi(struct dw_pcie_rp *pp);
 void dw_pcie_mask_msi(struct dw_pcie_rp *pp);
+void dw_pcie_unmask_msi(struct dw_pcie_rp *pp);
 int dw_pcie_setup_rc(struct dw_pcie_rp *pp);
 int dw_pcie_host_init(struct dw_pcie_rp *pp);
 void dw_pcie_host_deinit(struct dw_pcie_rp *pp);
@@ -942,6 +943,9 @@ static inline void dw_pcie_free_msi(struct dw_pcie_rp *pp)
 static inline void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
 { }
 
+static inline void dw_pcie_unmask_msi(struct dw_pcie_rp *pp)
+{ }
+
 static inline int dw_pcie_setup_rc(struct dw_pcie_rp *pp)
 {
 	return 0;

-- 
2.43.0

