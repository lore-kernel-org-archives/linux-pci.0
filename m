Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015329;
	b=X/Ypr4lhXquXMuBkek+4G5dMV877drdq0y/g3cFUjNckHedoW69eeH6EfnpjszwH3hBr
	 wIq5LYuWy8gM6uUHgtdmWFzqw5UU137cBjtiWMd7Su2pEgDrn8TbpI18OddWBazA+/iNN
	 z/XlJpO1qe/pEaJhS3pnEDGlMMKfagFueilx/c7SMgHWdHxGylxWyYsluMP68FEJnSYHc
	 dAjNng9/Lwdml8rkh1xuD3DZvag9bX9IWeYOZ0sdCKYXb4WZcGcy2iGycpmdwn2xNRXHz
	 s1yqxH6yHZXBERzBTSUzsXZvr11kRSNgzeo+ZsnLZ6EDTFvkHdFEAQNRVWeFehjImuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015329;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MBkCxv49WpMkgSwCiMI8N5jpG1/ct1MyWBHwZa6NC/E=;
	b=btFi4ETc0IKbjB+Y7zc/frWYjlqXuT8fLGntEmHm58Uokc4CVwYxPlCAGnBs0JdJoVHM
	 7V4SxozAZCaZahCsXknU2JchkOW+YvTbn5+RrTxABjucT3OGha1X5AXRAhFjR4fPgsOB1
	 57INTAOXaiNxKXk9b0kucH8qS0DfRHz+zDckS2/0/Ka1Dxs6Q1IGMgmHs7s4iefqDllWo
	 zApDYVCdroykKOxIFaeDJQrP7O3ZvfIrD3/ZB0pQT4xLWyh96w+aw0Xxr09PbV1WNhI/N
	 Bdx6H8Xls2CqUecy4t6QM/jOqSmUIefWXSZJGoBrKjg4E97+mQnOLoEUS+gXFpS1zbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RWUZ3c6g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M4BUPQ2M;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9A6606A334
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 08:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E9A6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RWUZ3c6g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M4BUPQ2M
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pN39514271
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 08:42:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MBkCxv49WpMkgSwCiMI8N5
	jpG1/ct1MyWBHwZa6NC/E=; b=RWUZ3c6g2krfcznY1n8y7axxw1mqHYYGIbwUWm
	99mfk7fHxDFl1a0Zdclr/HF4QWRkKhqGbK+6eBqD4lUD72kjlqoMRMx5ua6DMYx7
	Qjjp04QCiebmivubG0ah4RdMVVmAVPqXSvpo9HrCL8RUWD9FvPD74eexP235K4MR
	cgMu/k/68O1b3dGWjYKLSakEOzhMAAK9bYciGX90sRvSjuw16IntecWnHm+pYX8l
	RSeLXzprAWaGH8trLRRkrKvLC7JxpHdum361eJd4Q1zRbtM1cOuprYuzALIivYcf
	/pGxoakirB2PxBLBILJyHHscBmob4pv7uj7yLc11qz88v5tA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqy53jch4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 08:42:07 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38d063f057aso86199eec.3
        for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 00:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015326; x=1798620126; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MBkCxv49WpMkgSwCiMI8N5jpG1/ct1MyWBHwZa6NC/E=;
        b=M4BUPQ2MWJAzzZWFIBMJxyHU3qQBNPossFKMKUfeVtbcaR9/720ojZ4tmRLzP3UKSr
         hcHT0k4n8qIikTg9OQTpxvhTLBA7aHts7gDmrAb3Kqz/Od3UZ8kMF0LOXTMJRVDvDAjR
         5iWwAzmQEdau/5g+fSEa+666C2fJDJ76inB/w54smBmAPcBRJTfxIcGaZnGUjgjdzIGz
         xGpjzROjX02h8iMbf9cxD2txaR81PixpAmN/Caof7XIMzemNQTUWDWKePhKeLO6V+nhu
         zueiLkZ87boEF+fyjMP7dsy/H9aPaPMQ/sNKdvn++HlmyQkcESt9Y+MMxub2Z3pWdIBO
         YB/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015326; x=1798620126;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MBkCxv49WpMkgSwCiMI8N5jpG1/ct1MyWBHwZa6NC/E=;
        b=1WtM8OltFr4LItUfhBTXgPNShmiyfkMOVwUNJcXCP3fCGUGYJQRgm9qol0ymhyFUDP
         M64jJlwPIMdng0cy0+08CtxdcUUcmTAvVSspyHJRyikJU10KJQT6mTriYAghlqzDf/l/
         UmXD2sPfU5+am+h6yE43VP1q0zRdxsaSyTxtJSz+ZQq31fL4OtSDaho/ZcVU12bbJbXN
         yun8X3Y7opWQiVGHOLePyerErUY0UKpbdqUGLyn6cq5aWYwnwKMzqZqdXQYHY2xrqzBc
         CnImijR2dsI8OSNMljq4r65+xGjZ/ler0W4ar+xVs6V9F000wKZBN7Ln4A4EuTYG9EJS
         eWvQ==
X-Forwarded-Encrypted: i=1; AL+hErFHIbxpQiXsAPwhZd7gqm5ioBpaRXe7MkVxKYduWC/ctodO6MkrcrFGCYsZIcbD1VBO9jyys+U+fkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsJ3+ZVaQPlCCFIPZLh+NfWg2Cp2KEI88+yjILvh08M4xpeyrl
	RHTdK90Ru/WV2iD0lcXkApkwwxBILTIDsiev0rWGGDbv57EjRlsR8uSrfkx+u667Yigfct2pdnX
	EnLEHsiSiJ2AjwKzC+erMJ5J0qWindUSHG3vrrBDzMmGO2u/vwBLn2KBzQgQktjk=
X-Gm-Gg: AZFdTZcug7jD2xyNTM1XMMlpamHLbduvE63Dokj/fG1VBdFrCqgqKG1OD+JJG/ZS4Zj
	MKEjkCHJcpEP7tO5bL6jWNDgx9bEc36QYxuKsUGFCi9FyEsTmD/Blqv2SA9++yhh1XVHSEx4FOV
	TFN4CgdvJy9+1VaDsaqK9tDxm0eUHPvTZXg7oKBaFMN+EswCxml0W/jDaJPa2Gc6klbVy4h6+Mm
	wQpOxAI4orTj0ihVvndJAGzcdpUdv10s1+QacSvX+TP9hM1Vrr7rzDLfUPr7ce7XGmqEEtlTup/
	+5VYP1T2AuE5xVqzBYAh+7L/Mn2KKSvsh54uCmQpLaFpYp+/AuARa/HebWPm8cs3n6AlYz96y7j
	1CbsZL5nh2cMmJ1+d5Xfk3INMOmxFj2i6QKQwnezWSOPnnpzAIuS0uGnWsJJnYLxg5Mbx37M0cG
	f/YFZpz8U=
X-Received: by 2002:a05:7300:434b:b0:38a:7b8c:f0ca with SMTP id 5a478bee46e88-38b277ec1d9mr8321586eec.1.1798015326258;
        Wed, 23 Dec 2026 00:42:06 -0800 (PST)
X-Received: by 2002:a05:7300:434b:b0:38a:7b8c:f0ca with SMTP id 5a478bee46e88-38b277ec1d9mr8321547eec.1.1798015325714;
        Wed, 23 Dec 2026 00:42:05 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm15227221eec.15.2026.12.23.00.41.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:42:05 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Subject: [PATCH v2 0/3] Bluetooth: qca: Add QCC2072 support over the M.2
 auxiliary driver
Date: Wed, 23 Dec 2026 14:11:55 +0530
Message-Id: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFOJK2sC/3WP3W6DMAxGXwXleq6SkL+iaep7VL0IiVmjlaYkw
 DpVvPsCXE67sfxZ8vHxi2RMATNpqhdJOIcc4r0E/lYRd7X3T4TgSyaccsVKgVbA4BynmoOdnqC
 lV/JojTNKkbL0SNiF5wY8X/accJgKd9yHpLUZwcW+D2NTUaedkUwyajm1ujRIfaeEUQx9bWjHN
 FLt3YruMWe7CTXV++7DJDxcgL5ojZDwO6YvmGug0IlWKEE7Y5Q7xZwPw2Rv69FDKR9kNbuGPMb
 0s30+s03tvydnVpBHFHVtFErB9B8kuSzL8gt3VTc8TQEAAA==
X-Change-ID: 20261202-b4-qcc2072-aux-75d659a8c866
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX6yJ5GuzwsIJN
 ldcN0Fz5D2hEg/YLT81MfIrhTdrnrsJZOG8SafKvwNYTEZrzksEDDuCkLm9pN5ka5DJ37ywPyCQ
 9SOLjzp0V8c1ZEmNdLmnCORuSh0XaUvFk74N5jZA5KvPhl7JPT+IfYiymkPJruE7+Jd3tg3b2UE
 DbarfQxmG5Bp9BIs0eoorGtJry4XV7AMPF5+RCjgkDWdj3jhPX0ByLiHBg6eAy97ovf0RkiQPgP
 JBgybf+75JYZVF6yQ252vQtfDlKyhHXPGyN/2LcKeBM8HqA0sU7Ck5M27U26qyZlFEjmaxn+Hfn
 SiSKPM/ws0nvSgRXNh+VJoUg4ChhvhFQF7t0s3rgyGpFTo2yCS/caFhA1oBjaBIkGk5JISpLV31
 2Ss/xmclhcOEHZ2snBa1den2Bf9XE4uqDgXlKebpzMs1SGI1zx+Tug6leiKh6vxNKmAz5/2KdvG
 MgYwZOiQud4jFvkwRyA==
X-Proofpoint-GUID: eyMnvUTYc26sP75v2jSAVkhEc77czD6m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX08McwWE21/8x
 D4QN5o1L/oSHvowx2H0MIfJQc11QDk1QEPueZTcjPCZ7zP6sYvbgsnMWdd8OgLSp/WbdxDiQWlt
 weVZev2YL5r7IpUr6ups85HTRet51s0=
X-Proofpoint-ORIG-GUID: eyMnvUTYc26sP75v2jSAVkhEc77czD6m
X-Authority-Analysis: v=2.4 cv=Bt8IUoX5 c=1 sm=1 tr=0 ts=6b2b895f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Q4ADRHCt9l04Z3JgEkEA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230032

The QCC2072 combo module is attached over PCIe and exposes Bluetooth over
UART. Like the other M.2 modules handled by the power sequencing driver, it
is not described in firmware and is discovered at runtime over PCIe.

This series adds QCC2072 on top of Manivannan's rework that instantiates
the M.2 Bluetooth interface as an auxiliary device, instead of creating a
devicetree node at runtime [1]. Since no devicetree node is involved any
more, there is no qcom,qcc2072-bt binding or compatible. Patch 2 uses a
plain auxiliary device name as the PCI ID driver data, and patch 3 matches
it in the hci_qca auxiliary driver.

Patch 1 adds the QCC2072 firmware naming (ORN) and the NVM + BCS
calibration handling in btqca, and routes QCC2072 through the same setup
paths in hci_qca as the other recent Qualcomm controllers.
Patch 2 adds the QCC2072 PCI ID to the M.2 power sequencer.
Patch 3 adds the QCC2072 auxiliary device ID to the hci_qca auxiliary driver.

History
=======

This series continues the QCC2072 enablement work previously posted by
Vivek Sahu and Yepuri Siddu.

Vivek posted the initial QCC2072 binding and driver support up to v5 [2].
Siddu later posted the RB3 Gen 2 Industrial BT-over-UART use case with
QCC2072 driver additions and NVM + BCS calibration handling (the first
of four patches is [3]). Rahul Samana carried that work forward in two
versions [5][4], based on creating the Bluetooth devicetree node at runtime
from the power sequencing driver.

In that thread Krzysztof objected to the qcom,qcc2072-bt compatible, since
a node created from driver code cannot be validated against a binding [6].
The same concern led to the revert of the QCC2072 PCI ID that had been
applied from Krishna Chaitanya Chundru's Eliza EVK series [7].

With the auxiliary device approach the name stored in the PCI ID table is
internal to the kernel and is not a devicetree compatible, so neither the
binding nor a devicetree change is needed. Compared to Rahul's v2, this
series therefore drops the binding and keeps only the driver changes, with
the QCC2072 case labels kept sorted as requested by Dmitry [4]. The
RB3 Gen 2 Industrial DTS patches from that version do not depend on how the
driver is matched and will be posted separately to the Qualcomm DTS tree.

Dependency
==========

This series depends on Manivannan's v3 series [1], which is not merged yet,
and does not apply to bluetooth-next/master without it. The dependency is
recorded in the base-commit and prerequisite-message-id trailers at the end
of this cover letter, so b4 can fetch and apply [1] automatically.

Testing
=======

Tested on lemans-evk with a QCC2072 M.2 module over UART, on top of
Manivannan's v3 series. The controller loads the ORN firmware (rampatch,
NVM and BCS calibration), hci0 is created and Bluetooth powers on and off
repeatedly.

[1] https://lore.kernel.org/r/20261215-pci-m2-bt-rework-v3-0-f4b4640f886c@oss.qualcomm.com
[2] https://lore.kernel.org/all/20260218114955.3970974-1-vivek.sahu@oss.qualcomm.com/
[3] https://lore.kernel.org/all/20260529175342.3363935-1-yepuri.siddu@oss.qualcomm.com/
[4] https://lore.kernel.org/all/20260727-rb3-industrial-bt-uart-v2-0-2d100f30e202@oss.qualcomm.com/
[5] https://lore.kernel.org/all/20260723-rb3-industrial-bt-uart-v1-0-3c8e580c09d1@oss.qualcomm.com/
[6] https://lore.kernel.org/all/9cc5af16-d95e-4f10-8b4a-5e29c136079c@kernel.org/
[7] https://lore.kernel.org/all/20260703-eliza_evk-v1-3-7624440bd76d@oss.qualcomm.com/

Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
Changes in v2:
- Rebased on top of Manivannan's v3 series (was v2), and made the
  dependency explicit in the cover letter and in the b4 prerequisites,
  as asked by Bartosz
- Retested on lemans-evk on top of v3
- Link to v1: https://lore.kernel.org/r/20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com

---
Krishna Chaitanya Chundru (1):
      power: sequencing: pcie-m2: Add QCC2072 BT PCI device ID

Vivek Sahu (1):
      Bluetooth: qca: add QCC2072 support

Wei Deng (1):
      Bluetooth: hci_qca: Add QCC2072 to the PCIe M.2 auxiliary driver

 drivers/bluetooth/btqca.c                 | 72 ++++++++++++++++++++++++++++++-
 drivers/bluetooth/btqca.h                 |  2 +
 drivers/bluetooth/hci_qca.c               | 22 ++++++++++
 drivers/power/sequencing/pwrseq-pcie-m2.c |  2 +
 4 files changed, 97 insertions(+), 1 deletion(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261202-b4-qcc2072-aux-75d659a8c866
prerequisite-message-id: <20261215-pci-m2-bt-rework-v3-0-f4b4640f886c@oss.qualcomm.com>
prerequisite-patch-id: 1e9e68adf383d74da46eca3d724a051c302f81c1
prerequisite-patch-id: 17970fdb050e995b4f7d90e3f481162a06328b3d
prerequisite-patch-id: f2b9f24213de8c5a3346bacb0df2149fffb77973
prerequisite-patch-id: b3eb209167b4803fbf56f120c0604fab82cad817
prerequisite-patch-id: 13448a34222daaaa8a3a66c779b5bd1355d191af

Best regards,
-- 
Wei Deng <wei.deng@oss.qualcomm.com>

