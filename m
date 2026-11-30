Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042174;
	b=Mu4v7LE0vr3x28/1zR+yfRc4375tz5DIvx+gEkbuQ8T5QOYnjHobJ2ZIm0r5xHp9qZYE
	 h1V+bju62Z++nwfinZspdnC1x8VDaXqpMO2Btfzu0TgZvWJeOV/qp1D4eXZh9o0Kc/AyI
	 37DJJhtT3vosm+Nk7GHZrJRh5zHXNPYPOwmtgytEjuMTk+L76P0NoL8yf2BA8isZwlTLW
	 rkkV9RvxFTFvhXgMBPJTzHAs94kUYvBHouEg/pZ1fP99DQ2ldsZvyJ6TOCWqdwXrGwn2P
	 sLqzunYJhrAEOrcWOtmnQaWovA5K9egM/0lx9bAFp8f2+jkFA9HrOkf917OodXbsVVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042174;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2Zc/dF4fyqFQ3ZriYnhInCkS2afyQp3WHwuq0MPj0Tw=;
	b=3EbTyvfvM7EA1MmlKrCfGmnCPy3Hkjj2HQI4mlxNTuNC7mcJONeaK2jaKgDj5X1wn0Aq
	 uoCuM1S/NGfgb0EbRe6SFsEiZ9xINYw16S4g8FWI+nSgHbjjbNDGaywA0UDxGTqmHoXva
	 2YhcdErc/ms1bzfxxSwaao5k5o02GXfAQDjReLtaOqRmJDIVI9yi/qpwOwLL7RbuSpGyh
	 KTj7SmpXhN1cSvJGZ2Zj8rrLqOaFPbVfoF5pSPHzUhgmGPzK+0aevYsJfD/UD9L0kIWjp
	 hUTv2oyHohOBS3yksA9S7x0SmmYiuEPblDvJPDLjBp+eOZTI6FvGXfexRObR4N8TpqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jf61f0KD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HFrdSwFy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A9E606A325
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 12:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A9E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jf61f0KD;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HFrdSwFy
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V0fk2004036
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 12:36:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=2Zc/dF4fyqFQ3ZriYnhInC
	kS2afyQp3WHwuq0MPj0Tw=; b=Jf61f0KDLDdO90SGwKsIRBq6ozONrmhDLo7F4V
	/7hzo9x9ffTR/VDRj5ZApl6o0WzFH41C0LDkyy53a81fjIKJ5giiRlK+Bvyq4frb
	sqZaj7buMrPmTwV3PEJkiACle3m7+Gsbh6B+OGBqwRgnjG2Ir/H9G+6hUjmIXPDB
	bDActShZclefpu7aCTM2n7V/DU42HlgJ/ACEm/FSpOK1d80x0CIZiBMv7jqy2OWr
	y1xIqnaCxy1pfS3xkxm8CnbrHQMHpes+axZNP2wHpnSF86aKWkEKHN5UTT+0wjR7
	cw3xxH2HiS91jRBZ40XxaSwCDPmYJ2qB5KFuDG6yTlHXQ0Hg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477hb7m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 12:36:12 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb91e288d7so8048429a12.3
        for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 04:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042171; x=1796646971; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2Zc/dF4fyqFQ3ZriYnhInCkS2afyQp3WHwuq0MPj0Tw=;
        b=HFrdSwFyIJNUfI8NiHQUg59C17KeJNoBWUqSNPDfBwJbDOTvQJs0Vdo0Snsf3V49Q8
         WoA6wYvfKGLgw4oh6TsB8PTL4Gn4N7uWzvevTYuG+VAhfQLssHgA3O+ewabwisAxOdb8
         OrnAVJUze5J/YgHHwTwlGqp+9Fgqc8xBls4MsBsHFrvnazucUPLQGaeWmrLejQlaaqtw
         ddiStPqsrHcFOJdnikPDZ6SUzYjw1eBgXhmFT0xEGwUZysMgmimIQVQ2IrBiaZkehjdM
         zZLPPNGUAcU4QlpWGScGwCqqbRpPOoqjQ8NPgCNRINx2KJRLRNDI4nJfEgKFyoCXGZ+k
         9fAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042171; x=1796646971;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2Zc/dF4fyqFQ3ZriYnhInCkS2afyQp3WHwuq0MPj0Tw=;
        b=s6sGzolIct9MxFUI3lFfZJ98btg64K6J3MqsnapCBlXuCidDUvUfD25jioMsDf02Tk
         0XljPn7t3fHzCULij5xD+SgGyZNYVM7Dyaa9HnIN5+902YB6HnBSF1POcDNTTTkSolJK
         IoWnA404pyjJGRkPOdbqhRDyvnWElF2i41RM7Epuky2gM1PhplY/qdf7CM6nqXuvCBtJ
         ECxhK6eE7neGUjYtoMxqb9ZoOiorRSaW6h30Zuz40d2UnLBmYZzviM5IqWjc9RPbI61C
         24WEPjT+4mdh4JMDjHQ25wz78Ahjk1GgDoSDFV7241Lp+wn1JnP/reBrnPJk323yhTqG
         j89w==
X-Forwarded-Encrypted: i=1; AL+hErFrluXLXHvpEOVl+I3NPo7tigtQYYtjn5w+ffM+HsWk1IQpeSL6zRZlu5TqOgegi/x32RU8ZInyDtk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bu87F8u0eE64l7VLoyiWV3rBWmG7gv16tfweXtsWYpkptz7fj
	ls7tupEpJJ/NEIdSQ2Rev/9hkQ6canKDbWfTh8n5Sb/Wyca/wC6SkMr5l7l6Dhtt5PWSbn2Jjxi
	FAxBq+humtNG+yfR0JPGkW/I1hPwgV4+Hjnzs1fUuHzBQDegFX3MWe/wc+qiiyuo=
X-Gm-Gg: AZFdTZcow818+DOfAjlryWZ2hUZd0VM18zphJGF5T8EsOd5vuI1EWkXfiAv+N/Xg7C4
	3RMLpFM1xg1hwctSKJ5RLBeWnTHG1HcnnwbZbdzes3zANCq4kmEDBj7blge41OE0cP/6+DNLcvV
	zBj9UJNW8fOhc0UM8Dp7QSIUMJzMJLFurGZGCOLcApH7dRQPpsj4dslkE25o71YcyMTX16V9zKs
	d4Ir4EIYoZ5QUVSNVY3kAMyEQ84Wyf6D9PQsIe3esjqer7TQP4AnvpaF9tzDYEUhuAqndMj4+yM
	lB1zOvWNKkSawF/w7uHrtoHj48jIsswXpvN21j/ATO4YNKT9AYaeLIZ6tBdTeuB0QdoSBTWDuTV
	QRCxVynn2uIpz/SdmreZHHrg2Y3aKPSvRLfaEUuqZQidnDPpQBBmpMvoaw+cjzFa8WfU7
X-Received: by 2002:a17:90a:d2cf:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b41c9e46b9mr34119782a91.26.1796042171400;
        Mon, 30 Nov 2026 04:36:11 -0800 (PST)
X-Received: by 2002:a17:90a:d2cf:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b41c9e46b9mr34119738a91.26.1796042170906;
        Mon, 30 Nov 2026 04:36:10 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25665550a91.0.2026.11.30.04.36.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:36:10 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: Add PCIe support for Nord GearVM
 platforms
Date: Mon, 30 Nov 2026 18:06:02 +0530
Message-Id: <20261130-nord-pcie-fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALJtDWsC/yXMTQqAIBBA4avErBtQC5GuEi1Kp5oWFtofRHfPa
 vkt3rsgUmCKUGUXBNo58uwTZJ6BHVs/ELJLBiWUlrIQ6OfgcLFM2B/oVnSmlYa0KbtSQaqWQD2
 f37Fufsetm8iu7wbu+wGNQtT/cwAAAA==
X-Change-ID: 20261130-nord-pcie-fw-dt-d8a18e684b42
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796042165; l=1308;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=jIuVJoTQa9gw5sfhEigAYMbUp53ewhZuvx3dPWzEfOw=;
 b=8YM1kUvoAaUpZ50GyLBB2Uq94AkEsBIj0I5/RZ6ffku01BZoY08RgLdff1jTVaUi9PePFLyrR
 FdnUkcrr7IMAy7EkhqhWbMwgdwG7vHtk/oYNB0BSubHuKqKsRCWbA2Y
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-ORIG-GUID: 4_AzBBAYyI5pdVcx_-C_n0YwczZbTeEy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXxunbUDjKaK2e
 e/xZMzEOwLpNCDVrelTdiuWT5+Bqk+vrAGAJ6MEGkY5GOnqknjbzkwyKVwPRNnif7Qfzad2s/lm
 nHkzQyj87CQMF2BGoOB69E4kYcmCrCo=
X-Proofpoint-GUID: 4_AzBBAYyI5pdVcx_-C_n0YwczZbTeEy
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d6dbc cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=E5eVi-bR_aSOTfPJQPUA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX2jqv0P3iqADt
 drfkUMQN3mM7Ikx1c0VXt9RtBU6HQGXT3tFFhhl5jBYkGQrlU1LOH/QcM3cmtKKfhM+BmzJbq72
 YHopkSVoOAxjk3sZD8Id702+WMhpWzEpVMnrv+74Zq8k5gByRQgJZIgnyNcHJGqb9wz+ph4flTy
 cuvrfaV00w5OYVeAhmECBRnyS1m2x6aIF6Aakjy0jmDKLtX5syzgdiEOjHHeyYBFd46V7AzszE0
 jItMbkn1Xp1GNAmbN6oeZWEO+APqT4SODJatfkBPJmy7mtAVhflZSgJ+x3srx9EfYKRXAUG1yCC
 9MelxRKXKKlPpkfKsjd+H+hMU8oLdsysRMiszb/sEMx7SfInULHJ38SQeolpMmNPRTn1/jTqNfH
 Zsif3aUn5lykpejtQHm3DEoaBbfFS2J/+xEtaIq+B1IbeEYqtPDbz6C2OU1WUya9kyWaR8A5Y5V
 y0t6cGOm8NGMY7Y4aPg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

This series adds device-tree support for firmware-managed PCIe
host controllers on Qualcomm Nord systems.

The firmware-managed PCIe implementation is compatible with the
SA8255P PCIe controller and is accessed through an ECAM region.
Update the PCIe binding to describe the Nord-specific compatible and
the optional resources required by the firmware-managed configuration.

With the binding in place, enable the PCIe controllers for Nord
GearVM systems and expand the SoC address translation window to cover
PCIe host bridge resources.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
Mrinmay Sarkar (2):
      dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord firmware-managed PCIe
      arm64: dts: qcom: nord: Enable PCIe controllers for GearVM variant

 .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 15 +++++--
 arch/arm64/boot/dts/qcom/nord-gearvm.dtsi          | 48 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-ride.dts             | 16 ++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi                 |  4 +-
 4 files changed, 77 insertions(+), 6 deletions(-)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261130-nord-pcie-fw-dt-d8a18e684b42

Best regards,
--  
Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

