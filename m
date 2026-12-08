Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737565;
	b=JUF35pTuktXkT5zKfk1FM5FJ0QWKcRDemYCf5QKoZDYcsLf/r4hvpQYJ25N2ghgjIvY0
	 2kRFFi8Sf8w/rF0dNxhd8dz7SZQnZPZXVrw5+B9V2C7fhHFqgcWSk/nCYhdhPP7pkhon0
	 qt/dvZCplOJlAIB8aoKgIMcHFvSUCpU5x2XTILzZcXiK3F+0l5i4+Abeg5RRKt6Q1EYJ3
	 gnBHqrb83gED3zKcNehs7kD/E/hhjKDJXoLONwBZVtCw8ZsHPC48Vgi3jFbcR46aYIx3b
	 ++jCPXFpv76MDj6sikCWTcaoxEuDZDzO74pdVG7SCbrPMT2gZCDthRbEc/bJvc1y9TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737565;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7cRxCFF2n8LOyV4RJBqulQrOymHL3bSvWr1zX4LJ5LA=;
	b=VvcsQqRjnlPOAW3Gky5pC4QcX5uCV8IHfU3Br2298nVW5+KxLUAmg25H8TK21OnaTpsj
	 Jp2kXs4BkoFdoKAU0kfgbPi6TkJ0YtpIc1WfxAgmuO/TjKiX2kAvLfrRCxv36tKZc3n13
	 4VqL6dR+Y0ep57nPcPcTwQE313rW1Bgfq0SsRd/qU3bbDNB0m5Wthj5aspYibKTm0t1HG
	 FcIq8FNlcxfhqqQmRrXZpf+DTK2JEhok4TdqNwQSNplyna3xuJ3Y5DyrOqPLrsFuyeqQf
	 6z9pL+4Z/W+MhuPSOVuDGd9Fqnng+aDCwmLuhLWQAdBaZyx7Ns+bDT6kN2RcZKqliZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YrOiqtwA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OeQPcscE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D38606A32D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 13:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9D38606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YrOiqtwA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OeQPcscE
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBGFm2219509
	for <linux-pci@vger.kernel.org>; Tue, 8 Dec 2026 13:46:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=7cRxCFF2n8LOyV4RJBqulQ
	rOymHL3bSvWr1zX4LJ5LA=; b=YrOiqtwAWb0BivFuDOWQt/YWEfJL04ApyJDwWU
	TYY5/j4B/a2/qYVzLBDwIplZZBRK+ZFYXIQ+nQxzTtRuzkkEqQ3pAYZ9WvhYIJM3
	/tM9SnD7QWqXk7m4z+9RRexFcQAENe8eXZ9JUzfCVKRqyOB1QSgMOxhdA/DK4UhR
	ffkE/Thu69N2iYmoI26NV9adKswcZetb1Gnu7WpljvBz4vM4HkDYuyrZXhFIqlVb
	2XQ7MP59TWQRx1WVw4Au56xaT0JH2AyRiV95V+1tGDtl1Dx9d1mZRar0NAXHUVVF
	pk1pn7Y4ltcOU9KxmFSibma4t+gw7CyyH/Aphk1HkzbbJ7xQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp9a5f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 13:46:04 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so4492364a91.1
        for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 05:46:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796737563; x=1797342363; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7cRxCFF2n8LOyV4RJBqulQrOymHL3bSvWr1zX4LJ5LA=;
        b=OeQPcscEnHh+s1tLVliX0CpbZj/PZ0tEDanU04xFC3QyDc5LLJxYDGX4oTlV7cXRZi
         useUPqvU6G/K5h+1XvZHn/E6mEXMSVg9/apFQRCA326KF3SycYHaut1P92sfPckoQsfa
         n6S7LrCuK7v1yVJSu9dTNq+xfNhT+YH0xHgC/XK/BEzBMkgzsTs/zkqrQMwQcbc5unYT
         uYDWMwSjA3uB4EDYf2MDBJBNho90QFVS71+SMJuJDHVoirWZxIgaDdlmBZEBBLv1GXtT
         LmE70ObxHJtv4z4Tcg55lmt3Rb7UJa0yvAiCVPNY5TTJt12PIbVeSFa9p2WKbzs/qbWR
         qLyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737563; x=1797342363;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7cRxCFF2n8LOyV4RJBqulQrOymHL3bSvWr1zX4LJ5LA=;
        b=eLFNzhHW1ahxxzDi3D2ABlNiISu8Z9R/aJ0B8SDOjD6FM12o4WxwSgM910wnGNzIIr
         v4WfHivJT7T7SMaFN/HJyA43v94sAbEMWBJibhaxdT/mK2dhyKxrmloKrax4i9Lzmdyo
         F6VmGHo+eZrOHSnra0kXKgu21o9ig77D8NO3MmCQhocGh4iBH8XjPGpEPulPaRn1+c2s
         MFaZfV2ajHjDT+8peCkZGIhXNc5E0fPoI9DbaJ9wJeOo+Hu0gXEtS+XJntsx18pqzL4w
         2Nh4h9jlw6g+KHe3Zf1YbwRDSs97wc1s2f8/aXxHxVwGMcEzQq4QYcgflZxU/nmxTVgl
         nJpg==
X-Gm-Message-State: AB4q+uHeu+OiL/9m2fE4xN8eO0k+K34hfz57PpBU6oojayZ8EQEDV2fr
	IVUa+E6tZff9avhu5xpfHkvzRlqQXTCLjkfi6yngztIFuJCFM9BypVBQ2+zd7wXUU1hdWBdC/dP
	bVkE2HTysPOjNDRAyCX5QdtbGklQr0Ozs1x9e/E5zJApk3/xuwfmyy7A5p2h0QNmGwHqySJ0=
X-Gm-Gg: AZFdTZeyVHHBJi1jb5XDqVTNo767FBFe1ANaE7PqUERS1PT4JVD+LnVanpND9cMac3L
	KHQdlIko5aASFVxZupk+XAWt7br+cR2Lw2onUNJPjGCQs/7exVDTdA8dTyBkSw0rH6I+s5FGEDz
	wzfJEv9cz/iyCeqBfnisLWZur4Oj9nkxkdUxgdSraymNZDx7rBmmCvc6KveZDzgBAfN22LcXDzF
	4860A8yiepF0IonCqBDIDj0/h9Z6/xMR6WnjTnfvgLfz/4evJaDQ+SWG03jxB6fA/8yQjEkQalt
	EO6MSi71ygrdSnNSVK+HcZMpR1pn3m/35IHOya4uiBfWfW91gPcna/PmQ6DTqoqsYey6Fv17SQG
	ABLScq36AofgnaMk2rePxoeVT05I7LbEhinyjHoCX6vQiYU0LZali7sF3LknxKSqtbzC6uGowGh
	IlC/CSL7k=
X-Received: by 2002:a17:90b:4ec6:b0:3ad:1b31:92d8 with SMTP id 98e67ed59e1d1-3b5e066c4fdmr11949603a91.60.1796737563256;
        Tue, 08 Dec 2026 05:46:03 -0800 (PST)
X-Received: by 2002:a17:90b:4ec6:b0:3ad:1b31:92d8 with SMTP id 98e67ed59e1d1-3b5e066c4fdmr11949581a91.60.1796737562745;
        Tue, 08 Dec 2026 05:46:02 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd406afsm4692217a91.12.2026.12.08.05.45.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:46:02 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Subject: [PATCH v3 0/2] arm64: dts: qcom: Add PCIe support for Nord GearVM
 platforms
Date: Tue, 08 Dec 2026 19:15:54 +0530
Message-Id: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABIKGGsC/yXMQQqDMBBA0avIrB2YRgjBq5QuamZsx0Uiia1C8
 O5GXb7F/wWyJJUMfVMgyV+zxlDRtQ347zt8BJWrwZCxD0MOQ0yMs1fBcUVe0HjrOia2NBDUak4
 y6nYdn6/b+TdM4pdzA/t+AOYyFptzAAAA
X-Change-ID: 20261208-nord-pcie-fw-dt-2c683d0d60b0
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737557; l=2125;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=aSwxSfVl79B7MqFFr2ATl3CG2dJnaJInUPxd42MVZwE=;
 b=5JOHjcT05L755r8A8JVSs/4cLGwN04Oi10gou54+KhPZE2xGKTYHI7nwIC2x52u9dkUadQI4h
 NdPa/g291NZAg5G6X8KyutA6VT9f8aHSffYOsKsFtx+Ki6lB82CbvTj
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX0n0qBZN4py/x
 2T3HWhYqfUE59NfAJr3WM7ZqpjT+4e/f1lgPdPHf4vPqS3Ne7gc5D7aNd+dYQ8jSXc1kxKoQOmV
 wC4XvA/WxiSfWp00ivQq1HIcqOW46E8=
X-Proofpoint-GUID: 7rGEYItQNlS5Z8FYlTo8HC-xejEFSQ6G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX5egDL7afzvzF
 06Rw56t8cKhWfSCYhhpTaxf7XCtce36T23Z9xNhqadYoX7ZZ/QcNN29s/5/NE44QF7U/8IJhiqH
 BqWWW7KH7DBXccG4KRhyTlE4GluearzfNSBKSeMH+TKu2kcm8vwxqplbnKFI1GB7ZlaT0Y6ThFw
 4nX/o/dmMFFqrTO6jKlo3YOvL5F4RgigGp4O9XJ24+SgPtKNwYfEYgJceV8iLzxAVKG/BZS6/37
 QtFVIt91kRyXzXopupKFnp+3PHasAn98/al5GSypTd9h42efBArYQbLtUGJjiNCZ+Xs94iKKYwE
 RduOjPOstrenshwlLByYwUcYQwVdcVfWV8cClbyNLfe8p5AbyFjlQY60sqZ5YkOaFJRuNzs1u3y
 LL9wP4TWwYXlLS79/D1TkazGlowXwHpvHa3g5lRveI4O1PeNgTJGllnEPnMPpephiU2wqYYLaCu
 3JlbJAa7hDAwlq3FVHg==
X-Proofpoint-ORIG-GUID: 7rGEYItQNlS5Z8FYlTo8HC-xejEFSQ6G
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b180a1c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=QN75CjHGRuF__t6-RjEA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080047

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
Changes in v3:
- Drop the per-controller "ranges" overrides from nord-gearvm.dtsi and
  reuse the "ranges" from nord.dtsi for the GearVM variant.
- Add the 64-bit prefetchable memory window to the PCIe "ranges" in
  nord.dtsi, shared by the embedded and GearVM variants.
- Drop the soc@0 ranges/dma-ranges widening, already applied in
  commit af534dd07eb7 ("arm64: dts: qcom: nord: widen SoC bus to 40 bits").
- Rebase on next-20261207.
- Link to v2: https://patch.msgid.link/20261201-nord-pcie-fw-dt-v2-0-fde9a08b1385@oss.qualcomm.com

Changes in v2:
- nord-gearvm: Use PCI bus address 0x0 for the I/O space ranges of
  pcie0-3 instead of matching the CPU address (Sashiko AI review).
- Link to v1: https://patch.msgid.link/20261130-nord-pcie-fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com

---
Mrinmay Sarkar (2):
      dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord firmware-managed PCIe
      arm64: dts: qcom: nord: Enable PCIe controllers for GearVM variant

 .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 15 ++++++---
 arch/arm64/boot/dts/qcom/nord-gearvm.dtsi          | 36 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-ride.dts             | 16 ++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi                 | 12 +++++---
 4 files changed, 71 insertions(+), 8 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261208-nord-pcie-fw-dt-2c683d0d60b0

Best regards,
--  
Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

