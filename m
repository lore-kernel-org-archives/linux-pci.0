Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015342;
	b=XtqndxScfGFeJxeZbkvENJzVZkDG6TymNc0qNN/kaNDaE0kD3z5Q2fnFPtPMvBaN5pGC
	 XSh4TIu50V6K5O6Ac+AxW9Q+wenER+MsXatJRw/WW+WeBVW073DkLFadXJeM4mOs2RZHz
	 clB2oMIwRRKI+Jo6j4lqGu0Gf6yHSO5DEg4GPDyTsXgle0LeqL9qDAM45ksXbygr7/SKe
	 Q+v+9dCXObHhLOIMR2TKYTzOKwputqLDghlDyOQMeLb5oA0UkVwxjefzKK9hYSP0mvt0g
	 MxT1Hlw2HE7SdkPYOirNX+b211Fpajfyiga2vP+mcfq4vowUm5wXypcgA98ltmPUT1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015342;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=;
	b=o9j8dXByraxlQVlveLBBrr8lb6ak2WvnyegDNKHmNdu2uMsdA1N5hsg89Xn7NK7ZAGKu
	 WhruiBGeVwXj2NPsscQGQazRj3l7DlTiBSDevVCiECdjWPuwQ+O51p+PF6+kuLaD/0BY0
	 iFdvY4kz//24miTy8iSIHSKfawBjLMe1uNNXEh/zs0dNuU0nDWguNWEN4+OIWzVgcn8DR
	 rOmbOu9TbwzD6FmAiWLQ5fFDBKH3CVue5EXg1XWzEeS/hfZlefxLon804czhW9le9Zh/g
	 T4YDXRkCfFoNKbAncybrDESvJDlhWvVbtRfjKug7eTMeDaUATBM/gb4Ebp8hTkJMNgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TSnMtq8O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITp7J0pQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442B6606A31A
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 08:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 442B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TSnMtq8O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITp7J0pQ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pPGg2805074
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 08:42:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=; b=TSnMtq8O/FJKe0Ge
	U289AMiGSIBH7SW52tm6AJDgik4mRYwt5TWGYw8R5tq1vaT/fhyXOyu124To5Df0
	7FNIIuPJtaJnNvsXnn5/Q81nd8P/i/hJ5Rm4ynn+ZWhKZxljHvmT6D0I3OxZKN7Z
	jCvurpgwklxpDVNUNZLb/Vs2vCwXlwE0UHO/EJXNR4yXTZpUHX2N6+gSGa8GcEKo
	66VQeKCtPEweo7sRDDfPyK/yG8/E5d2eS27lBztaCMbnCM2fMrx+e1ex2kF0c3Hu
	Pb6whSVKVo6LH0tBcbQa7VsdB7mBlCfSM5fAcd06E6cxNU1wV3kd4NWMQs19QTeK
	rtO1jA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5s0qg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 08:42:21 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33bf1d17dfeso190862eec.2
        for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 00:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015341; x=1798620141; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=;
        b=ITp7J0pQSweSyIo3CDnOkI1lCYutndqHwr0MpZG/ziK4PCE5nKgDJS5UjM5LMjGaPw
         Madj+odRrGgoMRXo00HVqVk+/pY6yitVpjRPhgVuwITk6sV0dfyQaMFe58OyXVWLP+Bh
         1+72jL/ISMQx1uY3osRvd077UQn1tC3D7xd4a4JL2n6pKRJOq/zi1d3M4mv44W0h+knV
         7hAx1sXT9mPrRLDsD2tRMKnLIKaLatdDhlhJpSSNAEM5r3IsOtcVXHLYuISrJU68XuVX
         uzrkLZuKx1Qs4TXkau9pZv6ck7IKRreC1uBjgXlCe3klKlG9iT2BkpUGJUMWmRYnO/bm
         JHbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015341; x=1798620141;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=;
        b=vZG1+0AfSt8z8qG5+QrstMoLNX6qtvB/5LEN5ePpyVRTu6E0L3n/aFJ+KfW2BSwszJ
         tfZIyikrEyyN1XQHNRJAby/JkSqhVzhk59BRE9PcxvbBMEj2RYfeoy8OrI9stTJC6c8O
         ugVOieTgcUbg2Z2aaK7a8V/dQOt6hHZZReMgd6CWXErobwL99kemRtYKwv6UMT6obvSU
         WdllWsPPUd/SsqicVN7ZkS5bd9jZfI4UI696MU2hnvfY95WCGNcfxIf2ut1F7Qt8UGEV
         8u0zUaWGx/3kgpsIcy11mr3RDjZkBTic/JdB33QzhIUTnvd0vXvVKR8c+jksvg6PyzT5
         eGUw==
X-Forwarded-Encrypted: i=1; AL+hErFctJa96ARzomH8QLBG5EkbqzTuuf/Gc30wuNJyrQ9i1Dei5/WX8x+GcspwN3a3IyBW53ADosnmW7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOwqp5c+BdHqQfJx2bH1odaxUYH1U4NafZApHPrg04JyL2Tzj7
	8APJ/4PeKHiHDWUh5++sl6TLO2Saxy98h9zcxItrhTK1TcQ+lDww8dj9b01kbjimDI45QcGctdW
	xbOAhyjSNRjFKyLu198tdUEmbkITDtesH/91/u+kStQhGJbK5HJNwRdR90/21Sgk=
X-Gm-Gg: AZFdTZc4LP+C0srHf0iJpfuUA/ja1scNKTD02rNPAcYX77Mmp4Hhy6cTYT7evaSNqnW
	3NfRlATirM9UUoMJTeCoGGYeqJ0rkM+rkWQmcAwiisXdH4ed1QDthZsZpG7X73DE4W7rL28mh8J
	zYDw6ABPbYQsv646BhWE20bxycTCWWsqhbBFxqGz4KkaU4xapwxEfrkXgT2I6yLetcr6FxgMZVP
	v4sJCbgDdh6N+UUfLpoSFGAurMA0dLoGcJu5nY9mWxWLJJXQcYtUaOWPf2TwkQtWb6Kx2umpU9x
	2PIQpmEPbE9HgKyMMIc+/L5PnYersSsdjQ3hRpoCPX87j1yDWbbdFCAyRVrm0YW1UaGClShHZ7+
	lV27op/3LzUEfc9OmFPnGrHJ3HV40HB1yaneDpLlYKyURpODz2KPLJiIn23fO2VEyEbU57srE0c
	pCAQNXhhI=
X-Received: by 2002:a05:7301:d196:b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-38b145b57bamr6944734eec.0.1798015340913;
        Wed, 23 Dec 2026 00:42:20 -0800 (PST)
X-Received: by 2002:a05:7301:d196:b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-38b145b57bamr6944689eec.0.1798015340328;
        Wed, 23 Dec 2026 00:42:20 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm15227221eec.15.2026.12.23.00.42.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:42:20 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 14:11:57 +0530
Subject: [PATCH v2 2/3] power: sequencing: pcie-m2: Add QCC2072 BT PCI
 device ID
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
Message-Id: <20261223-b4-qcc2072-aux-v2-2-477c63dbf9fc@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX3m2lfUPCk4IL
 krMm9kw9FsXajjioSoOmE1TPPC67dgO5o1sFzfrdsJwBS7FPNKt78VHEvcj37AAFhq6z0DF0kkz
 W7GhYGuoRtT0RX5dwNDIb86TsyTTx0NcgCQH+QTTfNHzJdqYhYa250Ctb/gsatAOFv/eISDAsk0
 ZuwC9M7xA43CNe2rpUOgqMB1URsrBrfmLZgFu6ObngeNqx/Td/voGo7OyqWZ5s6dDfWjBl/e3W8
 P+R8VCf/Z8+wcNz6WZ/yY7AJykZU1LF+qToSIMpFD/8J3nYuNuht1O+fBINl/0x966CPFFPSey9
 6xTzuQxUUwSvN30UPxOxZwEeHyDGm65xPp6OtAXO3AtwElCReJq07k6mt6tRg2BAqb0dd8d0tUS
 YMHnrBf8J2PpZ2alQWA4GuETRp+rfhP3sF1zgj9DICs3Q31AGyWaABrP29NTtsOla9A0YwhLad9
 APJRkSEbA8h2oo669mg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX0vkKVeihTSY1
 EcnSYQ69ovjJBIZr2iIcK42KUz0oWx++X7e3E6ddyfE9LiGtZomDIgnRy32fJrnX2wFSCwP2bau
 a991vT+x6lLjAEw6eREoU7lrTJKJwAw=
X-Proofpoint-GUID: AplMQOUBHcnRXhudxWHBTS84Dqdb_RmL
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2b896d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NI1D9o_0yyRGku4bACMA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: AplMQOUBHcnRXhudxWHBTS84Dqdb_RmL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230032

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
index 43eab3582d53..8f036eb492d2 100644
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

