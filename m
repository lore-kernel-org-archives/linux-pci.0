Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192065;
	b=3pbFtRdvrptwFz2yPDNMnh3TnY4NUJzGyIdsDbW5NztWXTAsFcl82aS0yPo39Wn+be5C
	 mqzesgHFw2UwzkGGYoD5/7yKKFLwEDkgcjkE2HI4skjT/XiTXogI94Ot6oMIFzd9AbC4G
	 oeP9XRfBBDdmslODFTzZZFX3nRCE5Dhue6KF4FNXfbFSKhyXFja5xDFKEPQPDhSm9+By5
	 +b8cwsYZu3jOL1+V9tBCEgI6t840ncVvqSZGHlaKLh2/u7fq6VohXXT6i1wLOPeBrXk9s
	 eEJHQYH9Zyc2afcQMnE+nToXx24rpWv4O6gz2t06OxPtrl6zXU4Y1sxGl9ySVpnPPUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192065;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=;
	b=01Zxu1+FEsSOZWdpvsVPf5JnuyKfRd4xxczv+Nci6jsH6xCrY33A7iDyTO7DGyr4cU4i
	 81qVI0uW6v/znpjOWgtd5QZDmdWNNH0jJ1XXf16Xl+AQwW+a9dytEOAE1K2WECyzOW/7/
	 gpxC0TDkoMYnLmgMIUPAPusvIE3LjVhrSnpbj+Q+RilFr7TbcY2F3AWFY8JYWnMHzKX97
	 TOxPYyTU0oFxFGNcv1BTxQm7OstiOuaZ9RlToVRO57/A6RQ6uLEyaGkEP/fbDgN5czhkk
	 YTi7zsNlgP4qk1yu6F4pqSEupuy4DmERkvv1XrqR9bDFVFh/0et19QaNtnhEbDeaDIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pGg6wu+l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xdo8Q3FQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CA4606A32C
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 06:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43CA4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pGg6wu+l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xdo8Q3FQ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uHO73686942
	for <linux-pci@vger.kernel.org>; Wed, 2 Dec 2026 06:14:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=; b=pGg6wu+l0Uy1xej+
	UlQOySGEAbe6PSI2a38E4hENVM9I3PAsjCGkDiqBn9pU4mn5xPMhqtTD+y5S3n82
	Maboy6ScbH15dKXzpZ/ATEyzsC6iie7e07HEYrlRibxKe+3rLvASwtypcUEOPl7D
	Ui/rAoXXpspyvg/vzkVVKDtN/M6wEPi4ZPBZJUO/N8GwE2Y73/pzX5EACeCNr66+
	OJmOpRh+xI8vz3mc2SZHLBJByjBF9mqN+Xg2dPGiQ5WfmIetg10LlgEs3CfWOyvN
	CI+ul5gXOIigxUYToc+EXDV3lYwtvH3NEckcymy/A0jhNKOXeo7fbdUxnRsVCXPR
	2/bWRQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0a0mj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Wed, 02 Dec 2026 06:14:23 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3847a8f4e77so1707029eec.1
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 22:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796192062; x=1796796862; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=;
        b=Xdo8Q3FQ7UG8VShEXRjSumxVowJsKI1vzrQJxE0IKEqYl2PxVxForeCPY/gJDDqGp5
         a750m15PjTzFF9iB8nIyMez0q4kud8a3AT/dcftN+LxDNopIxXOsKuKS3Wa12zR0xWMN
         9/Mdtg/jrqFcJoZATZBhbZR4W9EcrzFihX/EP2NXV0rPM/pBPiSDg29MTvLEjviua3pT
         BS73XfEt2bHP9EwsjSu/P1FN+I0h6vg8ZZIE8+7kBLf3Ev+I0eZjL645JbF+qR1viZ5x
         srNqz4p9aXaoXRCeibda5tZUt5sbWbqXJUtePmgUQ8xWjbSEtkbR2RT9vFw9Mw1JGZfg
         lbfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192062; x=1796796862;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=;
        b=MfUTnYUUPs0hs8mQ+JFedlg263GeCAmBllQr8cKaABA4aBPCLtJpqqojiANZ605Fy3
         OwBT0eWa1KJ2dgymeX6dAkcfTFT7zGG+p6sH6rM+iPIqJNYpzprxJ5dywF96dn19hKF+
         Ofi3pd12dST1YRDVSvPAV6/Le8IuRnKANyho0XrM42xZSQ8gxDjkwW1oKkPFhYlWrlis
         86GwPiqGnmFle14xFfeWZBKrkXtpm+B3FZVr8ajblsUe9UGUU+8mY5DnEnrLfcjqQX1K
         A8BpjQ2j4pR4gvNs6cac2NPN8u2MS6hHrChuAL174TvuYo+flDrO2WRpZjKka+MMgWFg
         5u/g==
X-Forwarded-Encrypted: i=1; AL+hErGVmE1HWWfgnljXnhuSWaAVEt41mMmEUyRkewe//9enJ61D+FGF7ZduRZHDXOmnc2JOe/064f1fR3I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iIA648cxyWCcJNfw+b2wMCXCbqfaebr8OrD05FdHYCOGq2pNQ
	8Lilta/41Ly/TkjcDaWx9UdIWJ+HA5gDYqGWFiwf07vHXLxJ0YlnKd76FYT/Vo5ptdAsutoA7jT
	ExyTHDcRu2CJYnPQXYMqSpxHGIpeZ6mPt9bPZSJN2OxwkayMP3u3vKBsaTFTukfU=
X-Gm-Gg: AZFdTZeoM9NCUlYjQfEAI1l697zgPt4cwk8iMNOBFvFaOY8kAFpld83y5b7wyy3F7j2
	bEP+IqiXvvRJnFCo8VbhSUjjg7YcC9d0aOkyLSQbYcP8vMjNI/blMsDZVOgGnoIxoO5krA9pTZz
	vlpBttWN4Ycx/NOHFki16CMoSPH/8EMWZSeOfZaj8fvkX0foPeVbUK1Xg0axVeuKSDEWT3/2tm8
	JNDfWdVn10MebMbk5CCuMK8urszyVezcfCvqiCAGYgt+f5+Z9CBb2STR2JU9E6KThSilTSDFdJG
	qQqHZyAqo0/Git2D3dfji8+Awg9Xn+Kk3FrJT+YEhaOyR8gNSF/4hYV34xQBj9EVBP0WxnnAcCs
	KzSwHiTf/4gjuLe6UN5RNGXo5Y6gKpq8DaO8An2UjQLkQK3yFfarLFisnNM4/cLdERjyEhZpp
X-Received: by 2002:a05:7300:6025:b0:384:cea9:a109 with SMTP id 5a478bee46e88-3856925debfmr60679111eec.0.1796192062043;
        Tue, 01 Dec 2026 22:14:22 -0800 (PST)
X-Received: by 2002:a05:7300:6025:b0:384:cea9:a109 with SMTP id 5a478bee46e88-3856925debfmr60679052eec.0.1796192061383;
        Tue, 01 Dec 2026 22:14:21 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm127308756eec.26.2026.12.01.22.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:14:21 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 11:44:04 +0530
Subject: [PATCH 2/3] power: sequencing: pcie-m2: Add QCC2072 BT PCI device
 ID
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
Message-Id: <20261202-b4-qcc2072-aux-v1-2-9e43386e5417@oss.qualcomm.com>
References: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
In-Reply-To: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXwkJACtBFQ1pp
 tvyG8/sFdhB5LlWCaBlhG6cbqfpzEIRIRv8eYfuhhOJx+FO2gmVJ8uWBeThldVoxQPpdJcB1f6x
 r+ApRMrDIpsqaBfsUb5en5hobWqbDffKH1ssSSmliCYeS4blt6K68Psnswh4+Eso2e5RjEJzYIz
 OP/PxkdQ06PVn3PN3Cvz4I7UnGzSkiaUzNfyMkDCowCUCJ4V5F1AUHbv3SZ6GNoNfe/c+3H1UCS
 DFTPGwyMEmJ74jxaz39a/MyiqH/NyrY5RicjjAZAvci+C6nN2IT606uZxSSiSuHhBqNnVOlAeUP
 3Oof8P0mJcKUVDk5+YEuVBDrRmHr1O/SZdaaY6OMIDtnPIobX/LnTOBZS6x10xAWCm3MsLFeW7s
 fE5wxQbAJBRAAIQ0ZAGnQocEmnlYsZYckWUHECT8ErgFN8Og9wkHL7nafW635ILrqkVvOOqNc5i
 mQhZzrO+BuS4f5SmKDQ==
X-Proofpoint-GUID: d1k6Tq2b9eaDbLCFh95bICIUoormhLOH
X-Proofpoint-ORIG-GUID: d1k6Tq2b9eaDbLCFh95bICIUoormhLOH
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fb73f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NI1D9o_0yyRGku4bACMA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX+4+213D54SxZ
 X0Duuo6VRR1YJdUCZdtItk5cyRlPF+dWn7AX9c6Bcbv2dELRTf7V4GVqr3/BxPG6p7Esgc8WTPq
 e616wNQyHJrnxq0b9NcrUDA94aR9SW4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

Add the Qualcomm QCC2072 Bluetooth device (PCI ID 0x1112) to the
pwrseq_m2_pci_ids table so that the M.2 power sequencer creates the
auxiliary device for its BT interface on enumeration. The driver data is
the auxiliary device name that the Bluetooth driver matches.

No devicetree binding or compatible is needed since the Bluetooth
function is instantiated as an auxiliary device and not as a devicetree
node.

This is why an earlier version of this change, which stored a
"qcom,qcc2072-bt" compatible as the driver data, was reverted: the
compatible was an undocumented devicetree ABI. The name used here lives
only in the kernel and is not a devicetree compatible.

Link: https://lore.kernel.org/all/9cc5af16-d95e-4f10-8b4a-5e29c136079c@kernel.org/
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
[wei: rework for the auxiliary device based instantiation]
Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/power/sequencing/pwrseq-pcie-m2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/sequencing/pwrseq-pcie-m2.c
index 3ff21fa33e3e..e11bf5a28b0d 100644
--- a/drivers/power/sequencing/pwrseq-pcie-m2.c
+++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
@@ -242,6 +242,8 @@ static const struct pci_device_id pwrseq_m2_pci_ids[] = {
 	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1107, PCI_VENDOR_ID_FOXCONN, 0xe0ee),
 	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
+	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1112),
+	  .driver_data = (kernel_ulong_t)"qcc2072-bt" },
 	{ } /* Sentinel */
 };
 

-- 
2.34.1

