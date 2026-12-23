Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015350;
	b=qPEUVCLTCQzQDWMeghVx/2GRY1wN62x9uwyaXkJ2qk/oSj+n+RXln9xAst4KBj+llFgE
	 +wIYBo68pVE1TmPo1S1oIOsmoKo3ef8Gedl8avIeO8YJxBYneMbYxjJxpthICnzj+2At0
	 lrzCVnaW6iI2c/ybns2i80edWpvFPs258YcGu/hA7QlpBd0/DYs7yTEARSnueWCvTEgIW
	 rGlsNdh/eqq2lhI/pZYcnnAoPnKqXE1KUZG58nk/FXPhp470F4XfaMnWYKWO/ojeCO4wv
	 3+S2tkNcX/gvx2y/eUxfcgUnF+HcaJZLCZaQ6iCP3k5Q3TyGi27TXAhlDdET9GsZAlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015350;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=;
	b=Wl+kscuAMFmC3hsuEw3MeXn13dqUirBG0dYMRdQHC8ZQ0aWVBH9jFFitnFbKPk9RC0mP
	 bg1PtLwBCghq2uA1+31c+YXmu3r6InHOrjNgoNIQzf2d+UpQ9UJlQS5d/FI+GQt0Le6ag
	 wYI9jEncdHsofxL7bo4/l4Hm7TaNfgDDX+TsjIhpw7XmVW6Cx92VJIBfqPsl7NIuzKYT+
	 ECn1U6JgJaDjDmmviW3THbVUufCr1Fg8f5yjfA5f1ZnNx88yHy64wkYSnWvyzF0+iZCG1
	 pcthttOht8b83VJ/7IhyDTDbOS34YdZ4bHhGRPjIhu1of30oVzy8WFhje/MncLSmprg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KTxnaga9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDeG9zqk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3912A606A680
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 08:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3912A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KTxnaga9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDeG9zqk
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pEg81019991
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 08:42:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=; b=KTxnaga9Dhb3Lmt+
	/ChGg5s7i4PL4X/LsDoH1kM0M6MPxuAhmhyZau+cP512mRIlPj+Ovt2XKNGvgv81
	NX/h7aeJFBITynkfm3UGWQ6UKjRpTbbDKUjnJgEOSVxqaI2P8n+/5FXysXc7uHES
	ZegNtMmV/kClVs7wHWHKNkeJ8trU09EnHFfB9j/s4GNAyGCnxjTxNCvZoXwdlbaP
	tDW5gQtvPA6B09pi6YmTSbz1F98QuVjFmCrZjYgfNKe2d4kD1xQLkv6HzjlvJcWV
	xnanOnxziG+ZKpw402IJPjN/vjhsIlDUfmQZfL3pjjCtgqlNgd5pBAxWapmpksYm
	U59jNg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1rh22-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 08:42:29 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38ac81c0a84so148446eec.1
        for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 00:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015348; x=1798620148; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=;
        b=eDeG9zqk/jvgnBe8zbWBL0rv/0alhGVmN3DpBvtx6yA3bnyU7XWSf3xz1zqpHAeU/J
         XiEoHThM+O3LUwCMZPCDhaPfgLeme+uJ/+bhkr4D7+S728awYn2nm4x8HHhw49LqmXc1
         XPRptY4G0U3FZXVn/nmRaG5j6fAKVxhKG7OB9OhTA+wJJkS2QT66XDvScVtvbXNDIRyv
         q/JoFdgLb9677IhLkwhyyKY4lXMhg8DPGXDnI6xBiEzW2mVsuOGPOzse7VYRauHoy1UI
         1ditEgJz5NE5jRW2bHm0esnDqsbupCWSq/cFVce6ly2nPYQ7ORh0Nr8IApvkMm16jgKp
         M1tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015348; x=1798620148;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=;
        b=Gy1TXtIE6QH8Mrc6PK2FuQ5T3w0pYiYoTs5bOVy1Dp/HQp7TrfCMiNiAPNZK6She55
         mXnFIj255ts6rIysicMrxVtfjFCzTcviCJ+zZqoF2z+toglzni9x6a+L/nbNyBZkXYSR
         wa+mNKQg/97z4kinmmqYA8PdM341Fha9jsJi4eOjFPF1E/ZzP3letpBtWDym294MyNrI
         PpZNyXq/pMVhAyN2uiVN/hissF5zMuj0HqaYWeEa/ThadEjdkfnbigZOOKFU29FN3vWr
         9nqhfi75htAdt53pW/1yygCAK76KWT01anO0ML4cxmdFYMpI85hJfsJs26bFGILPP9Ko
         h1zA==
X-Forwarded-Encrypted: i=1; AL+hErEiUjb9RSbrQnVNqF9X9lsnkNWv/Wj0b9OEoytMIIv/SxYQ9jkCg7+M3MFWkEob6oOqn0tAbVX8DEc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+Q/RVYz2lCx7lL/yaCO2/c0IbLpL7WdR6zNP2bUOH5ScsUlA9
	TPc90Eb7T6nl8fF/Hgl1F8rSMpeCiqSO8WxaygsbRL2J83gT6lE/zuB8teNGmrk+yzWf7aBYGzQ
	pFGstRIkvkeOAv4jiUbC7D19NfeH+SOAg6B3jEkJtRT5flcppW1aMT370QobONqc=
X-Gm-Gg: AZFdTZc2p9jSaj4imSg1+ytUo0+ZQ+XpeaBvsMk1AqeEr4LGM43H9xmNPbwPWvntXFJ
	bNOnCT4dLigsW66qS+f7TMPK7JKtOHs8t8GiA17RwfcQzKFDSTOHViMHnx+HTg4llbbG/+ObQtk
	8/qM4Mr7CXDhOBPEbI0VWB5lyXK/2c9uz75qduTlNoUXP+wZHr+ri6v2yXAYdp6cmJrQiOjSWfD
	dPuXQavvCOfnZ4kpplbKEahDxaUMsAaZZv4h84xuCVf1iOc/fz2c95oLdd3vmhAgByJk/RYxBA5
	NE6HPZz8EukG2IriB74jtAQYk8f+RTeHWL9t6IWM42gDCm/NkNKCsm8hzmncjtE4Whtxm2nGUUw
	aQnjlIG/KqGgvu+Ne2y737iSh/cpJ/GokDdpN+FpNrTgbp5gZq9kLKg2zoWABtwOtPHPC3od4eR
	piyoNW/10=
X-Received: by 2002:a05:7301:428c:b0:38a:b758:a26f with SMTP id 5a478bee46e88-38b27838a6cmr5775518eec.2.1798015348053;
        Wed, 23 Dec 2026 00:42:28 -0800 (PST)
X-Received: by 2002:a05:7301:428c:b0:38a:b758:a26f with SMTP id 5a478bee46e88-38b27838a6cmr5775474eec.2.1798015347450;
        Wed, 23 Dec 2026 00:42:27 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm15227221eec.15.2026.12.23.00.42.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:42:27 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 14:11:58 +0530
Subject: [PATCH v2 3/3] Bluetooth: hci_qca: Add QCC2072 to the PCIe M.2
 auxiliary driver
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
Message-Id: <20261223-b4-qcc2072-aux-v2-3-477c63dbf9fc@oss.qualcomm.com>
References: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
In-Reply-To: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, quic_chezhou@quicinc.com,
        cheng.jiang@oss.qualcomm.com, shuai.zhang@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com,
        mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: aV_BOe0IZoHZMjI51ZrkKo5eYf2d9-Rl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX2U/psVigyXcM
 2Ll3ob9rVlEZdJ+GTTo094J4gCvPM8eAtGfTLUIue/RaemzF5VTDD4lUgIaURMbrqlltDT/dQhC
 AOYrth679TBu7dC7y+gOw5Nqs+bsp28=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX/yys8gmtjS9H
 VKEOV6i6TZo24rQ7Fx/S6J+00nRGQ0vi39JDZduGUIjWOnmm4EcjTHM4vyE8Tu4YlQ4iHh+gc6O
 X0/CqsJJtRkW9CIH3ZnL8Dm+G3W3PVBuaF7l14RXxYwADws0xltTCElejumZ4988VbkseOw1rxs
 Vk1rGmzU9jqNVixmT/OBakbqF+Ksd+5cWEqihQv0y3xG4DUL/VfaOuPFQbpZWL9ymD4EPqdSuAI
 XJx8bFlHg38HOTj+lY6XQANuLTkpRs6IZIhxeDo4YqypjTXmHxUMiGnsFU3tGcquSO+UL1BB2+w
 tt+xXsytdCptNinenfxOMXCSmReenrCjObi0YlWLXxiLrl4F6AGCBwEDUyk/ZZVN/GfUrZE1xvT
 SAcrWPRyhfqzgBRtgbWS9lpm5K6Ro5ERh7uW/T2ayh7z2jSS6hcj2XZqP6r3HPcXg+0rlfn/eHV
 Ow3BTsaogtag3MPH5VA==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2b8975 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=URzXOxsbkQoo8dNX-AYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: aV_BOe0IZoHZMjI51ZrkKo5eYf2d9-Rl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230032

Add the QCC2072 Bluetooth device exposed by the pwrseq-pcie-m2 driver as
"qcc2072-bt" to the auxiliary device ID table, so that the auxiliary
driver binds to it with the existing QCC2072 device data.

Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/bluetooth/hci_qca.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index c0361dc0d960..24d166a4579c 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -2986,6 +2986,10 @@ static const struct auxiliary_device_id qca_bt_aux_id_table[] = {
 		.name = "pwrseq_pcie_m2.qca2066-bt",
 		.driver_data = (kernel_ulong_t)&qca_soc_data_qca2066,
 	},
+	{
+		.name = "pwrseq_pcie_m2.qcc2072-bt",
+		.driver_data = (kernel_ulong_t)&qca_soc_data_qcc2072,
+	},
 	{
 		.name = "pwrseq_pcie_m2.wcn6855-bt",
 		.driver_data = (kernel_ulong_t)&qca_soc_data_wcn6855,

-- 
2.34.1

