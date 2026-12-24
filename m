Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094692;
	b=1SSNz5cpvMxkVlElBuuwErN4TpBnI2vV2BfMejV5dD39kS8aLDRZv2oT2K+J8yncst0G
	 eKVdk52Nfk4US4ZTO1EBwshH+T21Brdo3r5TcAn/M1AiGhmBW8n5sLteU1CH05hmnn9hG
	 OncPBl/WN865ToqDf0M+JNyJeI8tpeW9F6xtXDz4pQyWCqXc8Gt2W0Kgsy3x2R8ooF/Ad
	 dUmLe8n6g6C0zlZfsgvTl4/l240R4gC/0wssuaS61MxJs86SaRqobSDm5MyZhj3tYBiVD
	 sV3UErUg+wcNkZ0yow9PDUDLcJP5TWdBJ5L91MiMo5lCbmmQ1hVHSCtxXTI6tyBwGLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rO1xgImxAE8hwlLn6maCXkEMTFhmOAlIq3jNCs2vmzU=;
	b=IGOz1n5bpud6Npvfc6cVHsaA87PjT1ZkJIIhBgDWhsyrDoaO5vvrhrEUdy3778tSt0bW
	 20NMPPD7/4pFLjkY0FWb1avgpLKuV8lSgrjw740vFZwbXg+WQR4Hcf8fmmVAofS7+PMnt
	 IUd95zifnRtE8noMQ369m0OGxRio5mtOxQju2oIa5HjyJRINdXdiVh5F8DFlAEPHwvztI
	 Ht4IF1IzIGekV+EtScOkSq5kEjtCR2xZ7mluYHWJ3NXKmIMLxb3msPbIVUTtqGHhdzchU
	 72wN5ZytAH3ky4KstzUuUud+UrskHaAGSPnHwZ3eTJwzvtI1IjxyIwAvKoZv37QM3jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NnNZfWyv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i2y9Qqau;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA3D1606A33F
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 06:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA3D1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NnNZfWyv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i2y9Qqau
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SU71274544
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 06:44:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rO1xgImxAE8hwlLn6maCXk
	EMTFhmOAlIq3jNCs2vmzU=; b=NnNZfWyv4bgNP8qXnh7AAo8NZEy/8+u+cLFbpX
	h3jx7QtomZZuKbUVhHxhOhQPwOmHHabxHGgVfYtuIFwAPcYBVW+/1GjJgfxMq/Gr
	qFNLuCiV9Ojsf4OjfAlEua55TgWUqXJrrk4Jd1UwO9H/CL9IvWbtKFrBFIGW6epZ
	XcE6RLAvJDY6gZHDYglSgmoWSX0AhDkSjf7bxPiVI/49u09frkgT7WXtvZvAXLX/
	ViJEG4E5IQ+J44cXWl4t3aycuzR/0gfCi0C5JPOEkio7jkvrSsqNMZ0bnN6jaFAB
	aAt4pZzNHWaW7eGzrr87IDxnKLKGLGqmvkSXgIIGaVjgirAw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxbhb9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 06:44:50 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3425098ae4bso3520550eec.0
        for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 22:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798094690; x=1798699490; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rO1xgImxAE8hwlLn6maCXkEMTFhmOAlIq3jNCs2vmzU=;
        b=i2y9QqauF+Hs7r4pPsJwqYaBEJqbsWVWa7tuN7mCPioezzOQY7T0wLezzBMyeCco1I
         DRpGNqnMiApVAKCk9qDaQUShnBwUlVRNXxJA+t2aGaRmJK3wHa+q84qrdXuzimFWBKeH
         I/cvPhwA/uuE9TM4Q69duXPoQS+eqYk54qfClNs27bHmsEUl+XGvjX3YREHkooUAJJ/E
         l6zjxpAUqK4u1zfn7v6GuND0ljQcFssnVze4zlqwR4+9+nLeWcHOOrNHCan978NVQGfJ
         GFXzl1I8hrGkE95tiV7jfu6YyOU7uYK65ZmlH5sWzGxPDG4jkv3FCDXhPoXgenwEClji
         4LYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798094690; x=1798699490;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rO1xgImxAE8hwlLn6maCXkEMTFhmOAlIq3jNCs2vmzU=;
        b=BX1BihBWMqgDP4KQ/s2+jQ+xiQF3YhjSGY/SaktSE3sqCyMuHhExcS0KR5l5nwCxQh
         f/4S7ZHDfaQ9CVw+iVeDc3NeUr6qMDuk2iHOx9Rc/z7A1AE8xKWD/BwOk7sPVTaABIEw
         4L47sv2xSLfHqWZkrB8ML1E4JDZrqYIbaQCSqdAlGsuHy7ONpaaqF1gMN+FHMWFpq6M3
         fEa8FDkAf6D6GVLj+0KGYwdyx3OPN0CWuuJjvaBlU9RRjOI1xvI4HoWnNqiMRkIjJo+h
         ujC8St35bwp0kMXwrCpt3dxPtD3tKSJiFAYlTZ32ab9DBCdxyuxX5oIeLKeJy3cYNZsZ
         p5Ww==
X-Gm-Message-State: AB4q+uGBtKCBB/X4UpPBAXnmW9a1Zp8Ec5JH9hBxJmpKgja+1jYaBAQU
	B7rHwe3AWcaU51iEFAh3EQn/cSslbn1wizu35LISnP2JrlgjTs4uM/b6psmw01S7LBd1B8VaAXA
	7B4TSqh5d6oNF190RrfVSjmpYsJeqOq2SzfhCTKaXwn7T0YQBBOKqexsEGb+CCh4dlGw5pxE=
X-Gm-Gg: AZFdTZeMinf3zV34l4eqprYoyDQ+6nWNv4MYi65RHQPpgrtIIQ8EYKSm3v1qY3JtkRk
	hoExBRvhj4mLR2UcuS0G/K3VHNqH3NzS5tkayahyacWRF2u1/Y/u4KxbDuoP905faNoCIc688W7
	5Z5RYwPwY4ex14FvLvjJobSUxlbnmglsFsH+ITbClSETDaDGZ+KElzWXwMP0ATCt58otU/QJa4S
	6ZbN8IJznd9btIk3D9I49kLXxp23HU2GwynhxH2BGOhw1Nvuc+fqKB7QPCpyb17sEXvCqaUSfyZ
	Qyxe7bajQ+cOwLRWRO2T3acLjJMTAU5WPHRMW1XjWfjVzYKrqxm3AhdFS4ymAuMh/73ofp/wD1k
	aXRqorxpcWV7wis0MIc6Dad/UNjmvdsTKX4GhWvRuLG4hKWh9t8Ipe8gKCkYhK8h6/xqO51Tqew
	1LLEG9ViFsv4swaCg=
X-Received: by 2002:a05:7022:b149:20b0:1c2:a14d:7ea6 with SMTP id a92af1059eb24-1c8b5f01f37mr8853687c88.6.1798094689451;
        Wed, 23 Dec 2026 22:44:49 -0800 (PST)
X-Received: by 2002:a05:7022:b149:20b0:1c2:a14d:7ea6 with SMTP id a92af1059eb24-1c8b5f01f37mr8853664c88.6.1798094688868;
        Wed, 23 Dec 2026 22:44:48 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52205088c88.8.2026.12.23.22.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:44:48 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 14:44:43 +0800
Subject: [PATCH] pwrseq: pcie-m2: add QCA6595 support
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
Message-Id: <20261224-qca6595-pwrseq-v1-1-b22d16c4fe78@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAFq/LGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMT3cLkRDNTS1PdgvKi4tRC3SRLA5MkCwtjI3OTFCWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgDBuh4KcgAAAA==
X-Change-ID: 20261224-qca6595-pwrseq-b904b883274d
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798094686; l=1651;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=R70nWKMEhHy9GjynYXpOgSxURhDTDPLlQYSY5+woTvk=;
 b=+chiCI5U7XaiFGMUYfGC2dWQLCxQBM9u5a0/Hksj8W/LvD4Cz5TVYPad8/BzC8dPQvXzkRQGY
 1MZYkEqr1qXDsICY5ovJPsiedGOhhyV3b8CjtPanw4S6R17DKaYOL8H
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-GUID: l8MhzXMqiuYjTfzuZuh9K3D3tN2Hw0Pi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNiBTYWx0ZWRfX1zccS6gfKSzZ
 ALH5LUSHQPN+JywrMTh8zZT0TbkwYK+phtY7hCKwS60wW+NS44zRR0sztmF21hNcFzWJyFDSdA2
 ymuASkCMKN590O+fbMlQdcgtQxSpIDU=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2cbf62 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=ohc_vuBGHJ6k7NFuzkMA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: l8MhzXMqiuYjTfzuZuh9K3D3tN2Hw0Pi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNiBTYWx0ZWRfX6t+KiecSrwyk
 s1OxaMoWmqaRgsHq7Wf9+3Ya0Wxqf20mTT2GmJbMohAHBAdNWlS5V8rhOFiD7w5bzyaUY0yrwyL
 M59iuHeYFIuJ3e3xxIHOPBwfYIwAmfUSXX0sZL8BdYKRJc+jy23zptKDH2785pX1azkFRvKhoCk
 vEx0SVQgOUXOBpSidkPLmgc7fxtNZ5lC65njNO12ITKpk15H6Q0+pnCXNlvmW2teDDOpo+yo7QV
 HjGvR5+JADUP2dzauSM1RWhP25E3iM60Q56aC+JPsnoMZOy48f4dgHOc09P6ftzM6lzbgQaJkXQ
 V8d62wicyCH6GTmZHc/esbeoiaPghgGF7FbZH8FPxtRy6T9q4xo3V3usib6+ht+QiYGe6LDJFd/
 bBvlYu73me+y16tMN7e5PRKk72SbFizF2zKWkP0sBMj/jjeHflWs3MqwFStW0HKBJxwQC3OPUa3
 Z+uj5q3O/BzzF/NPiMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1011 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240026

Add the PCI device ID (0x17CB:0x1102) for the Qualcomm QCA6595 (Genoa)
combo chip to the pwrseq_m2_pci_ids table. When PCIe enumerates this
device, the driver will dynamically create a serdev node with
compatible="qcom,qca6595-bt", allowing the hci_qca driver to probe
the Bluetooth function over UART.

The entry is placed before the 0x1103 entries to maintain numerical
device ID order.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
Add PCI device ID (0x17CB:0x1102) for the Qualcomm QCA6595 (Genoa)
Bluetooth controller to the pwrseq-pcie-m2 driver.
---
 drivers/power/sequencing/pwrseq-pcie-m2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/sequencing/pwrseq-pcie-m2.c
index 56c5d51293c1..48f437c86795 100644
--- a/drivers/power/sequencing/pwrseq-pcie-m2.c
+++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
@@ -215,6 +215,8 @@ static const struct pci_device_id pwrseq_m2_pci_ids[] = {
 	  .driver_data = (kernel_ulong_t)"nxp,88w8987-bt" },
 	{ PCI_DEVICE(PCI_VENDOR_ID_PHILIPS, 0x3003),
 	  .driver_data = (kernel_ulong_t)"nxp,88w8987-bt" },
+	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1102),
+	  .driver_data = (kernel_ulong_t)"qcom,qca6595-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1103, PCI_VENDOR_ID_QCOM, 0x0108),
 	  .driver_data = (kernel_ulong_t)"qcom,qca2066-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1103, PCI_VENDOR_ID_FOXCONN, 0xe105),

---
base-commit: fd2d5e9417a86d015a4c7b9759d2d3d6182fcd7b
change-id: 20261224-qca6595-pwrseq-b904b883274d

Best regards,
--  
Junlin Zhang <junlin.zhang@oss.qualcomm.com>

