Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608591;
	b=OcPP+WZ4YdxIe03Q5raLTA2rFdBf11jZcqmpAVyutM+k+9/rQcWwCAUDYTxu5nFkFdxB
	 SKM/mTrSQQQsChzPEsYRrNWdhDd9lnv0NlmmBv7HhT0wjgH01+KGZ1qSJa3YuKwgnAf+N
	 BQbZVYtOqvt5e6ZwNGmGL6e0RGQXviFBwpCnSDT/YuzrLnCeLbRb8qfqcub9T2+EHYf9k
	 yFWOtSiuhE/e51BIPnOe9LciAI8aIo3XWoEhXX1Cevn3HXkRFnKdQ64OliryvvdHeR67f
	 fMmRwSYwxv4fFtRGoUwk4KEMA7y+kW9PzKiVkshVoWTceqmNWYDn2wGGzAeh1LT5rRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ajtzek1gC1GhiAS0pxnHUzzHUZ07jM0ELPQun9DMmok=;
	b=iz0Zd4IZFNWcA/7JMkCcr4OEfWoY6jHAqnS1yv6GT+vRHmYjEhuenHJxl8jFVAhON3jW
	 h9oHuzx+ni52xsjrLFGKpK26JV0VEwC2C/NdxCWmusWdMn3RTfteDt7IlNcE1pXPaCZRZ
	 22snkwEDgHC6BIvhVnlL2RnkqidrzZ7aGDSMuW1xLjW6jOcU4y4X+3vIwt6ndi0r9/ApR
	 LCgRJgLvU3hOZvieDBQ57MKgmuqv3Vn7AxGq3+hfoS5q9XuksebPAOfkG0nLVSP9lknpF
	 JwryWeUK3iOFp293zeh9tdF+rpnx24bcROQ/ZBzw9DNhM+WqxNo4WkzgeNUoKMtBALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hj927/Jo";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EixDUKdN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65AAA606A32F
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 15:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65AAA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hj927/Jo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EixDUKdN
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEbvl31926161
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 15:43:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Ajtzek1gC1GhiAS0pxnHUz
	zHUZ07jM0ELPQun9DMmok=; b=hj927/JoiKApxsh/jHSQcXU13veAinMJmyWVbn
	zlPDebZb30Ssuotc+6SalSpghNxzX9APFaCqbnN+hHeLnWnoW5e3wthPW3MRd7xQ
	Gx5iYmxQoS46UwcrYCtqI14ixCpYWRTxKmQhNCxdexihVlCVyESLJC1N7INCsGM9
	1N84jZelAXdvTrZZSQAGob7VDf440fuDS7gGxuYgVariyzF2+suDcAsWfbs13Z3J
	g6NOcM6imjTWoNTwCkoKBSZ7kaBu46FiNO5uPWVKPlqfUibyJHBXIaKJc65pqS5A
	zzAIVnHyEe3G72cDwxQXqprMUaHfIDZUKm/Jh5BNspMFx28A==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3rqt1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 15:43:10 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e052d513b9so1560002b3a.2
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 07:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797608590; x=1798213390; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ajtzek1gC1GhiAS0pxnHUzzHUZ07jM0ELPQun9DMmok=;
        b=EixDUKdNUZT7Ys5P58IqvfOnsG1x/2Np3QPWWrAA+I3PV5nnmZYYuC9fheFwUoyXNk
         pmN9XiZWa9VKs2PV9EXrzrhKkYWunjV9yQYWpgR7+j/f9TInnv8305dP2l4dVnfWFbxQ
         lVmxxd4JP2C8KuNkjbFwiBDY2ZVOaZYI7uwuqFeEGTVH+p3Yq1KzXnKFpMNb9de+Ey3X
         jsBrdkHMtsSGxQ9uommhi4ZgyuYb7C0HratV9Tn6evTzUH/QCHypMdeGbCpY+/lOP7/P
         aRN+G+rM+8nSIQHmcXyPPj52FTxMpYq9DmpscyI/PYsN7IHmVroa0KC5mSluuzLkcb7r
         +IwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608590; x=1798213390;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ajtzek1gC1GhiAS0pxnHUzzHUZ07jM0ELPQun9DMmok=;
        b=aAiq3m0P/Wbfv89p2OyH837W77xqkt1LCzBhT4CgriXNI9IZeE8+TZb1oYMLnABzAQ
         a7Ran3v0tPkHJjQl1bRX3cd9OGJYgf84kRAQescFyQIU47R9mIuXZ29jOn1VPCqp5tVf
         WVfQKMfhuZ5nC8gY3rb0qFEqNvAV7NDv07IsvYV+/pZdOVYdl70Cvfho/qKFceVs+OoA
         nfly1c/r+tQ184/8L8HRa1CEoRPA/joNIxskeSjUIMFxsabVwd/Gho+BzUDeUazc1ZI6
         fSRRTngUcZEZeLPRfr+SOzvQK0FAILFZVpx0P7jOXQxpL2UMrcGYYSJ2y+CCwdD1Jr2B
         5VuQ==
X-Gm-Message-State: AB4q+uGxNy2fpCkPYt2B49rVBpD7t3C0vheBvVRJPZvgjQD7uJh6bQhQ
	lO9y+HQG2WVTNqA7RFaKvDynHa+N2eHVQEI1JFgOoO6iD4LOma4OrS441HkXY+RtypIOD3NC9Z1
	4g64fQ3gjNb0HlycTub+RwkA35ckQ64yr4hvM2g0mH9+H7RejLGpJGixB4qjk0PY=
X-Gm-Gg: AZFdTZd6IAbqm8GNJfwce2UyOS+QCAIGgsoXPA4k89EnnhWhKcQ09qLXn4KeQAZrFux
	eg/Bq660Wq3WVP94nSKBe0yHqBCOVWgN1oVwx8XdcUh85Wn7WS1sxxV8/Yfo+ejcgf9ozJCruEi
	kPdCRePb7ujqJElut+g8e249YKIl0I5JggCOZB83sgGFMajtUEgIlFjcxwzKKWrd/SglTV1ywaO
	rC7KyNBR9veDcYXcuPIErPqRNF12XRam2vHYNyvn54vTukmgp7CJNMirNFIhGSH0ex8Sr9Zcosm
	roZjUE0uN77N7EGCv9IZ2v2IVYwcG2h0RryIa40cmn/d6btbae7bCaFMdfKHPYoErjCGyUQKuld
	azbxZa8pYf9m0y+QwQ+oOOW6xrGYdpK0QnHRlg3XvEtGI1i/3+C++9pe004mABR78u+0898ywvK
	4agtpFMuc8wut8lIfvHA==
X-Received: by 2002:a05:6a00:4c90:b0:8f2:37f7:ddf7 with SMTP id d2e1a72fcca58-8f237f7e08amr1541216b3a.19.1797608589640;
        Fri, 18 Dec 2026 07:43:09 -0800 (PST)
X-Received: by 2002:a05:6a00:4c90:b0:8f2:37f7:ddf7 with SMTP id d2e1a72fcca58-8f237f7e08amr1541181b3a.19.1797608589032;
        Fri, 18 Dec 2026 07:43:09 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c0b2sm11012414b3a.4.2026.12.18.07.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:43:08 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Subject: [PATCH v5 0/3] arm64: dts: qcom: Add PCIe support for Nord GearVM
 platforms
Date: Fri, 18 Dec 2026 21:12:59 +0530
Message-Id: <20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAINUJWsC/3XN0Q6CIBQG4FdpXIdDELSueo/WhXAgaSkGajXnu
 wd201bdnO3f/vP9MwraWx3QfjMjrycbrOti4NsNUk3dnTW2EDOihIqckgp3zgPuldXY3DEMmCp
 RMSAgiCQofvVeG/tYxePpncMoL1oNiUmNxobB+ec6ObHU+69PDBMsyxIKKivOOTm4ELLbWF+Va
 9ssHpRGpuKDyfNvpoiMYVRCIYzcAfxglmV5AZsWSS0OAQAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797608583; l=2638;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=QXlJxd6JrXd9xRTZKTSfA23KAUnOL8Ei3PKP7LtEANE=;
 b=CixlTZuUGJE50oYM0psWnJStW5NxePkzfmye/vwu6eicf00KGqvgMHgLEner6Aj9irdnTWnOa
 iWkZ72TxAQoB+YhAT8BqEPdTCFjCh5KM5yszYlKek+jffeoGcpiYtzr
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-ORIG-GUID: -XYi6kh-d8KCs-N6JN3b8HPy70bcMKhz
X-Proofpoint-GUID: -XYi6kh-d8KCs-N6JN3b8HPy70bcMKhz
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b25548e cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=SSoX4p8rAKpyAt0p6LoA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfX5J45cv8827pJ
 HTK6dsLgFnwzQDm89g3J4tM5gd/eJD73QafxR29zLaI3mFBb0j9J3zd4TPGY45AF5UGkcoUeW4e
 EXVd3HeNO1/OEXOVxcr/WikJzfiqT5DqALwGuuP0Qf8lor1WEG2u+dtxyLv9HL9cij/UFlB5HoK
 6ds1/bdDcWyj34j2IFZ3Qrbr+hAFdlvRyWk328fdY1VpeJ0n/6VS+EofacocfEDeBrhLKo6pSpA
 EJPtO0tjgZdwY6MHZWUnmoz6Ep7gcTnQNKnu8RK7vl+k6A6Yzz7hFH8ZSte+4MJeHsh9TOZetXD
 547hokY4Cw8M3NpB4oPiL9Bu7Oehy1fE/ufes3fx37oF62CmQoUTKgVeYHfi38kLtKNhQmItYMD
 sKiPfUXxFinzL+7OOOxPhTWxFk9XM67PnTog99MDVLWpCYCCWGfBfiA6DxKpprel4oB7EbsqFnf
 mB06fw/9R2xtRfAamkA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfX25j4XzfGKoPp
 0bsObZyfVWye2aicxgt5+MmuN/dAlZH6kXFwoxjFSMz6dqvkLlK2P5YyFnSCyU3aXCK/Hqpe/Yj
 H6j+4vy7uNBgxZztYDyrYvV6fJaqL5E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180062

This series adds device-tree support for firmware-managed PCIe
host controllers on Qualcomm Nord systems.

The firmware-managed PCIe implementation is compatible with the
SA8255P PCIe controller and is accessed through an ECAM region.
Update the PCIe binding to describe the Nord-specific compatible and
the optional resources required by the firmware-managed configuration.

With the binding in place, enable the PCIe controllers for Nord
GearVM systems.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
Changes in v5:
- dt-bindings: Split the optional "global" interrupt into a separate
  patch.
- Link to v4: https://patch.msgid.link/20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com

Changes in v4:
- dt-bindings: Use "qcom,pcie-sa8797p" instead of "qcom,nord-pcie-fw"
- dt-bindings: Reword the commit message and update the subject.
- nord-gearvm: Update the PCIe compatibles to "qcom,pcie-sa8797p".
- Link to v3: https://patch.msgid.link/20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com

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
Mrinmay Sarkar (3):
      dt-bindings: PCI: qcom,pcie-sa8255p: Document optional global interrupt
      dt-bindings: PCI: qcom,pcie-sa8255p: Add compatible for SA8797P PCIe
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

