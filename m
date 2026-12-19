Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646609;
	b=VjJedgVBnqmlVHJZHNt8F5hWKk+sJaABExOFLWE1f/qa6hBXvZAOp3dcMSJpg/nwQPIp
	 iT2Po5nLH37CTCw5AM1YfpQbdy7iwKq2DcOdKjcB0bhFrR6iDC3Nfh6xd+aQexqBEG+n9
	 /K4IT9u/T1a5socRxbl8+WsGcJnBVZgdnB9q4aNE8pSGZ6pkgVwJP2H9TilWJ399m06f1
	 wbn8Aag4PvwVIsWkKaPRHFaGuRhPy3EBZoHyMsymj/bn0QUz5Ock+SW32igEJAd46yb9u
	 fdyJs4c1deCJlONHzxWEAZX/gRk2U+IPOQhZlTVa5+b3vTzGYKt7KpZzNl+wlCpSimg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646609;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=di7bA9a7wCLZWLgxUajRjQx5/b+JnTs2xU17OU7xrA8=;
	b=blFtDNCGT3Ezy34uqvMjMpBcq1+p3yr3y1zuS/M26pN7+Fdk7+iTsK42ToJ5EzU7ELpz
	 ArhxSkPE/7Da4TEXtsjzS8nHsBLhZ9Jxc+CzJ5TPrcu8wo5RR31cXuWsiauGIdhYxelqH
	 rl8aTTdFwkun+Lu5PapHjRavNCDRfVmbaZfidOFcecMuOnTwSeuupxB4nuFh/0aC8hFyS
	 4PcU4JGyY/bnRQNQGGkbi9+cFW4yl5vKrhZwYGD2P6SaHokLzrOBZJrn+1bJ5CVEREAoe
	 moUq7D0HzdurG1f2Ma2kVMdq0eOZ5Gcbl83tWYvSlhtGuq2hsTJpc0qBLH1/sx2E9Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFw2BKVa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0126XD8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C75606A32F
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 02:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C75606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFw2BKVa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0126XD8
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRSY7638336
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 02:16:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	di7bA9a7wCLZWLgxUajRjQx5/b+JnTs2xU17OU7xrA8=; b=oFw2BKVaA4xkh6ik
	kBc/+n8IcMZyUah2+tRuJyZfN8CCYRXRqJF2yL6syaJuacbuuKnZYFVZBIPN5pDU
	7wYUIdqMKPg8pE09xDT1G5pPkXGjcke68UQ8iK30Tfvm4VCvEkiN2wOxMslSf/ty
	w9ppsUKpofFS6eSBvgbkHi5WV3BMLBLB5sqxFdqQ8p8BnkJ4+Ey1h5ZcxDqLcONW
	diB3rKSTnhqn0ciYKJnFVWRbzm6RYiilunKswA87fIteN5oqiOf8rPLJMVWbfAIU
	zbVHXnMZ3LS5Z+pXaSQKtpaLpR/A0RxCR40VACsonq/oAql9E9bC7gV4s9FpwfbV
	sUGkzw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryk9t7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 02:16:47 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f398eed127so42846195ad.1
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 18:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646607; x=1798251407; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=di7bA9a7wCLZWLgxUajRjQx5/b+JnTs2xU17OU7xrA8=;
        b=j0126XD8rhgzDWlL52Tf8uvMt1zJ40Jm3wStaGm1ZhbJbrXYZgTwtiOE7FcHUjrUB1
         IDaaPpYeOwKF3162M2kYIRejgUBy3qIrU18x/ybzoB9F2Y69cw+Q8Lk9K93uUMNlAfQd
         RThCAmP1mFCy7SRFBERdDH5VzXOP9sB5qO1HnItiAfAxLHPLW5DJSbdyNfGz+xmb/k2T
         Wc/dl4JNvT57HuDp5ZMF0Ihd8JqYNZRCVD4RngglZasmnyGNlfeJ+fs4fPV2yk1tZr73
         rJ3I7ENa4Ehj0uVdQRPU0qReWVOUynxiqsN9FvslXLS9W9ZZuH0PT67Vvr97588hjqcU
         fNYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646607; x=1798251407;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=di7bA9a7wCLZWLgxUajRjQx5/b+JnTs2xU17OU7xrA8=;
        b=GpR+gBg1XODhmhNDLguGfVE13UC+P2c9Ct4LGxv1S0GpUFE3PBqhKn8yo2KRaq7TuL
         Z279PkrN9m8c+eovcu0fgdfTz1BqNYsCPGK3FyKF9NpuRXuvyZ0TBujWyS8eI0Km3Z1I
         QMysjNXrRvw0KtjdqJnOhc7F2ef9dtrYmfQrbcEMc8R+ZgRbx2feo7dE4XTLqp32ggMZ
         L9+DzBUH3PvfT2mpZ9KwsnYzhdxPQphA9LZ6mPFr8hb9cWwnHTy6SzjN7vOVghFJfV8B
         OtQ4AXKu2JTzhhlSnf9AsNGkojDcqSI66+a9NKaiPCp6dKbckadRrCqN6XCdV9JyPa0C
         o0uw==
X-Gm-Message-State: AB4q+uFj0lSRTYpWGHqugzOvtTBiRncAugNRHj9PnC8/G/VWcYW6eAV0
	OrK2DcVcPPrt8bmv662PuTPDN3BnB+v4MZ9kflf7mYp4Blfq9tYrX3ASLtrUKJLEgkzw6HB+6m+
	mR6ywU2XiQLGRwxmROo2XT2+x+KeNC49PP1O/LIY2O6NRjBlhYIFcTkBO1ZYbHlM=
X-Gm-Gg: AZFdTZfeAgeFNEolw5CSqmurSqG4r9KQUxyNofhPN8XJXkY3P9n6fSnK4yBjiHLyL32
	DHOpuUAv8pbHcJj502864+Bav5PAyLMRTq/zwHmqvGn3mklL1u2GBYabc9Gj1MDaCUufiNXDROt
	QUTr4EzCoQpKNWQFc04/qscW+U8FsHMSj1OU1w0iNuIp2oLedPw4RQmkpjSx5aFb9GNw4Uw7D/C
	9ztCIvcbZiI9RX6JiIOUHzFvbsraMJb7SbJOZlPv6UcfRM1PnhxEBK4PmD3TjkE4DeK42Uyl7KV
	ESYivzsT9gljRTRHTmdKqnuM/Gr7/6/6c5U5UGUQXHZdDpOhfOQIOoQg6brejvS02DfbdwhZ1nI
	EJN9urMQvxTnagCuNuqRVGqRqWALfeULt1gAf6KvOZA3qHj+YavBQu7KFNzi6BrEFLEJ9gbgQlh
	AqsLNl32OjcJXG73c1OuE=
X-Received: by 2002:a17:902:e949:b0:2f5:5c2d:e77 with SMTP id d9443c01a7336-2f590ee1f76mr1867365ad.50.1797646606791;
        Fri, 18 Dec 2026 18:16:46 -0800 (PST)
X-Received: by 2002:a17:902:e949:b0:2f5:5c2d:e77 with SMTP id d9443c01a7336-2f590ee1f76mr1867115ad.50.1797646606316;
        Fri, 18 Dec 2026 18:16:46 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:45 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:46:00 +0530
Subject: [PATCH v7 4/8] PCI: Add pci_lnkctl2_bus_speed() to convert
 lnkctl2speed to pci_bus_speed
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
Message-Id: <20261219-bwscale-v7-4-060f9fa00d66@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=1839;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=25GbCplTz9tc2HAlbt/7mgNTKr8qY3rqT5e2xyJ33Bc=;
 b=+c0KgqDbYPLs1Dy8PjyQn0hmeJgYvxFIbwzu0tXUGZxJR1Na7qgAGHoC5gD35B2RtJTkykemk
 pVwPQijxGeeDusCucvhrYV8FpvTRtpcQHrYj/rF1pHubS8pjvR2Abq2
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: HD5wEN6H4ScvRNhJqkYtiOZ0ab3ohlDL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX6Ktus9Np8jAY
 bzhJrmvrE4osL2yubjpu3fo6k8LFWcrGLWrGdaM0/BvGSIUgrpaVvvz1tvvfq19cx7Iu/n0gFDG
 5oz3t6zF8Z6SOXHwao1RlHODrPPPdv5Kn6TrAlVAeA3dyL6etDAiNezUMs4+m+l2YgT59qH2lMd
 qHNM57b0aXmcaplg4auUW9yHiXTYlD+4+68Wjmi0Hb35ZkJ9sQFNfIKKDtF1WFYIEF//TX0NNbW
 iCxvXy170IGAWpl+k/tJtikM4aZ79TRm1g4LCavuLIMgjNcF+moru7Z2Azm4U1basnV3x9iJ9B+
 YxZNJP4trYmkd9S1ryy0oqBwrKSNh4m5E4Tf39R1WQmV7blGEjKn8QdXLLj4lXYgeEEWmeg1oCq
 qtI3Fu3h/va+Q1SAbX2aX334O2brFjZE4F+Q8Vk2SucJnYjbOIfatBO4RwL+h6pbBE5z+zZBtgE
 XD02VXjdHtA5XEYSktg==
X-Proofpoint-ORIG-GUID: HD5wEN6H4ScvRNhJqkYtiOZ0ab3ohlDL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX0IRqQuLLn+Tx
 EYpOsozwxqtvUlwI8eydx/bYQGn+N4jnckpRwCaA+asRdEU3y72x7TFfV1U4mvC8Okpr6Noi4Ty
 fdp+XsuJchKikXcMsyBBC4X6qbsLfTg=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25e90f cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=SiO9x_8Vkc_sJv-tJvMA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008

Add a exported function to convert lnkctl2speed to enum pci_bus_speed,
so that other kernel drivers can use it.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Acked-by: Bjorn Helgaas <bhelgaas@google.com>
---
 drivers/pci/pci.c   | 16 ++++++++++++++++
 include/linux/pci.h |  1 +
 2 files changed, 17 insertions(+)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba8144..06eb350b150c 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -6056,6 +6056,22 @@ int pcie_link_bandwidth_mbps(struct pci_dev *pdev)
 }
 EXPORT_SYMBOL(pcie_link_bandwidth_mbps);
 
+/**
+ * pci_lnkctl2_bus_speed - convert Link Control 2 TLS to pci_bus_speed
+ * @speed: Target Link Speed (TLS) value from the Link Control 2 register
+ *         (1 for 2.5 GT/s up to 6 for 64 GT/s)
+ *
+ * Convert the Target Link Speed (TLS) field value from the Link Control 2
+ * register to the corresponding enum pci_bus_speed.
+ *
+ * Return: pci_bus_speed corresponding to the TLS value
+ */
+enum pci_bus_speed pci_lnkctl2_bus_speed(u32 speed)
+{
+	return pcie_link_speed[speed];
+}
+EXPORT_SYMBOL(pci_lnkctl2_bus_speed);
+
 /**
  * pcie_bandwidth_available - determine minimum link settings of a PCIe
  *			      device and its bandwidth limitation
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 491f869ae581..07ea2ae07951 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1741,6 +1741,7 @@ int pci_cfg_space_size(struct pci_dev *dev);
 unsigned char pci_bus_max_busnr(struct pci_bus *bus);
 resource_size_t pcibios_window_alignment(struct pci_bus *bus,
 					 unsigned long type);
+enum pci_bus_speed pci_lnkctl2_bus_speed(u32 speed);
 
 #define PCI_VGA_STATE_CHANGE_BRIDGE (1 << 0)
 #define PCI_VGA_STATE_CHANGE_DECODES (1 << 1)

-- 
2.34.1

