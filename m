Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871734;
	b=CXPO65DnPu+NdjwLO03w9MPhdMPFG87KhWmO8t/cSzfsF9PME+jHuo+CXWSrf46RXJnc
	 8gA8BE+yBypiCsA84sAisQliRm5ZwcTegAyeXL2Y0ZMiLd0hWyHXEq1SivEKl7Jhj6eJz
	 7pF420e/l2oXnZW3s4RMJmsvKauu+Pv/OOoITwc7oimlkBWlNhe7xIgswp0/vqeOMjidI
	 1YrIskdpIks0LUBcVzq13xTNran23rtbVlnBULE59GXpfaDKNXVxEA/kfctuSFTkx1X9j
	 NXB2adrNGBzshMFNi5+1ZuEoShe1CItRVC+13MxYg+ZaM6P7O2oGnkxKIw2sXavBo5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871734;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9Zhd76XMu/MCgjcVuDip5ApVcPJTl6SwwK2n2Vf26d0=;
	b=13s8E0oxgi/RpbaWcAFCaOiCCQ2RInjZsAjvKQaVXhMZUBcsjW89LOXnB5/rTuq7YeEl
	 7z4jrXBCbi4zoDY6IWu18VVOUpgwVNDEjdIqU92DOfbkVW9kOGewcC4Wwv++ryY7OGiZ5
	 T6qdWTIclHq7j/myYo5aRm35OxdklR4No1AHBLiiJD+qMjS+xQ+yqco+MmVcyq8FOOP0b
	 E/7KNIfLj1E0sRErclB2+yBSgeXTE0DvXKqVPWX23ODlqNTlsXsIApn1IiyyuqywfTMXb
	 rvgc92gPZwu4/02fTIQFTyDJ25cKa6+381WNBnvDuZ/A8sNEIcksxCVVGW6mIf1ak5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nvlnzBD9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sg++Zlfn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EB6606A333
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 16:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26EB6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nvlnzBD9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sg++Zlfn
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFRHpi405434
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 16:48:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=9Zhd76XMu/MCgjcVuDip5A
	pVcPJTl6SwwK2n2Vf26d0=; b=nvlnzBD9xOvb1DwaJl9EVo3N9KjADjt0s+FJ4p
	teT2y71NJA0D2lByzLm3UIpgbG+krpXncdlsmi6HITswp31qFAX7u14lDA5bCdpg
	HkVjOMLPh3Fmi7WgSdrKnlAgEBjWEGIVrSAauftVUp2Yzq8z5ioaGGwMctPOQqP1
	yybRe8QMA+8nPwX46Cx/M//UXUazH2KxDfkFwVVZQS9dA1MCytgHwYHs2ql1ytWL
	X5fLtgfHnnh8ShePibBGvLlzFdEKRmA6+0SnGYw7YlAPIXezDZEaHjbDJr3u1AEi
	230k/NNauvWRvN4A9/1y/odGU7gxRN/Xifswfmf4tvYl2UnQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6t62q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 16:48:52 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f596583959so17754945ad.2
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 08:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797871732; x=1798476532; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9Zhd76XMu/MCgjcVuDip5ApVcPJTl6SwwK2n2Vf26d0=;
        b=Sg++ZlfnivEX5Fm2xdmy++L9V3cGVBKQ9Fvi2OP233K8eIM+SoE4mWB+F5ZaTds/bA
         7/APbUrwrwK7iO3cZ5AhfShpNAlIQB9nmYAyTy1OLr4INNXxWxWXfslZjq+nxt0jQSTA
         I07NH1sZ12hzvgrd0f2cy55IiXxzlQuGiM5BePRSxspytYFKY68wSI4q4kJ+MzACb1O1
         +V1VKIuyDR0PTcxxoyOKD33YJd4CKFiZz96Fr+LVPh/kiVbrrXae15AZs6Gm7uP3xD79
         Mlk006trZNb71uM82qa7+NmOygiqgzfneni2jfS5UtLmuQ1vww44LxEITH+OLhgZzxNb
         tROA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871732; x=1798476532;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9Zhd76XMu/MCgjcVuDip5ApVcPJTl6SwwK2n2Vf26d0=;
        b=cMcfeiZYG54FsE94T9q6V3zvHCjqCydSC3XiXyjNNyYp6ZdNtyAYORKSSVPHq8TUOi
         /xKvoeiLwGFtnG9Bx1e/8fvtWHPQhIu5tYXrF2hx+2sQMFli62OCYH/CZrHtLJ6vy3R1
         1rlbAiD4UgpZi1NiXax0e2JEmJaOzw2KXJlSREd6oHFWKY1vfU3XmzvpltUUTJpC6R3W
         pTIrO+hGp1dw0yC0qvnCO4rZ9gOOsJtciUF5Pk7b7VNtwGcepH6YHcnU94bJ/n1gtl0I
         ultzSrMuvFhAzJVjulDLo8d1RPt1YCamRmAmtlQHLSiS3iMbCM6/Lb96UQ6IGc6wqsq2
         cAPw==
X-Gm-Message-State: AB4q+uGKhR9ns1zOJd+PvLcxEUlfXKDFTqWIKQnhW8AlvpL0Tb3YMTRI
	0lvq9JXMXtltLOWP/o48c7K/39/GDyvOh1CqEH9v90nxiIzxYHFVLdqoZYQi4zBUGnQNdAKZnAT
	8tv24npGe1VflnG1oGDobeKV0xCa1151VyT594ZuaM9H8Mr61UVYDCT7/KRFHelQ=
X-Gm-Gg: AZFdTZepIRsb1+4GwLrsSyXpPsPDn6kMPgCbxVh3xOxAWNvPYoJkDBVU92jtrs1BUuh
	eK75YrEl2XY/qRgBcMfg6uXIpK5CQd+F577eLsC30hoXtGValOp8ls6LJA0wwPudE3BlQzGV3th
	DboRZlxgtIj2+Ca+YuYhE9wr37WP+tG6qlhXBq5qVefnfANFgSLeQlJre3ecQ4sP+NkIEJ6+gdj
	qN/JDcSd2bgM4YRe6PGespCaGsQJdVJrMn3/0xwlv/n5gULfSbBeUNXvt764AGarfTFYSzJXAdL
	9/sTJaWZW9G69HYz+RF+AVdvnkKlMYrgH7hVGwA7Wf4wPjfvIqVjR+ZoJcU1eoMDlmLM7ybPq+g
	wScdjeubQD6wWuRIZ3CAiayuJ1sPCQfAMxMX75qtF7Tl5anIqs/nJ4yKPjH7Kcy9N5+qFfsNl3j
	NRSS8hstMwA2U4GULAUg==
X-Received: by 2002:a17:902:f684:b0:2f7:2041:54b2 with SMTP id d9443c01a7336-2f7204155cbmr37540095ad.9.1797871731489;
        Mon, 21 Dec 2026 08:48:51 -0800 (PST)
X-Received: by 2002:a17:902:f684:b0:2f7:2041:54b2 with SMTP id d9443c01a7336-2f7204155cbmr37539765ad.9.1797871730857;
        Mon, 21 Dec 2026 08:48:50 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm48988945ad.37.2026.12.21.08.48.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:48:50 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Subject: [PATCH v6 0/3] arm64: dts: qcom: Add PCIe support for Nord GearVM
 platforms
Date: Mon, 21 Dec 2026 22:18:40 +0530
Message-Id: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGhYKWsC/3XOQQ6CMBAF0KuQri0pLS3gynsYF7TTSo1QbAE1h
 LtbcGOibib5yZ83M6OgvdUB7ZMZeT3ZYF0Xg9glSDV1d9bYQsyIEioySkrcOQ+4V1Zjc8cwYKp
 EyYCAIJKguNV7bexjE4+ndw6jvGg1rMzaaGwYnH9uJye29v7rE8MEy6KAnMqSc04OLoT0NtZX5
 do2jQOtR6b8g8mybyaPjGFUQi6MrAD+MPyT+fENj0xVUGAs04Yr/oNZluUFfzTCiFUBAAA=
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
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871724; l=2873;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=99MpLgNLaFGu8uux1DvMps9hXF77v/3EDShp4mLHgNM=;
 b=i0HBi0ZmTikVd+F1Zc4YB8IJ41LK0QRDBrAQpKyABQg/GG34jLx3fNV6UEqDxcjoBVAEip1FF
 hMyPqxDahrvAnn1LKapjE654Xa/j7dbhNb+NoLFXJ1tWNLHVPpjvn61
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX6oYg40PaLSWv
 Ri0Oqtgm0EX71ylMgQgALlUvHeyhdp6VdsfAEw5A/FcDBJC3qDPVVFsFQ5MJYlIhgLIvaXhJsZi
 s/cldDVr67G8ojPuuv1VRQnB/+x8i9E=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b295874 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VQxoK0paFTOsteqDeRIA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: dm-JDTtvaoVEJi9IyRK-IPiOiQPLF5eB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX0Ui5A2Au1tkw
 VAJimM71p5QPvQargF/sNR1qMiqwMOq5M5drSGhWEx/nfs/M2skxL90zACIz4OGsA4fpXQaRYQw
 9YMMRRQphw1zgLgT6wDcj+Dbp7bLf+1ZRXUPSR26lDyQ858JZ5PQjlNkDGvz2ZjqAT8W302Rgv1
 Qh5orLhEDLA21f9WBeAldSJKc/r1KuPsyHe3kCBzbc5Nk7QwPiSfvLMn51ZCQQ4+5VbRN3JD/o7
 n59BkOF5srDUO3CHIxaMHCUVc4dtl1CSQDjGfOU5jiQYuVFTZYiMt190NMQvY96a3jbSiICoONi
 9VqLtE1Lkg9IXVwyI6e5Gp64ZJgOcFwK5+CKIsqW315pkjpqur6ZmUE2MnpFBZObaQOPd2AfEys
 9Rs4kQhFeAoScaMBD1NXuV770d5SvBuVRtBF4wJnglD1Pr5GbTzMe7J17Drj4XeW24kKjQk8nTy
 RlXWoG9p1IE+sOjLymg==
X-Proofpoint-GUID: dm-JDTtvaoVEJi9IyRK-IPiOiQPLF5eB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210040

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
Changes in v6:
- Clarified the purpose of the global interrupt and update the commit
  message.
- Added reviewed-by tag in 2nd patch.
- Link to v5: https://patch.msgid.link/20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com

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
      dt-bindings: PCI: qcom,pcie-sa8255p: Add optional global interrupt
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

