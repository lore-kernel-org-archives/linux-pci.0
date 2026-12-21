Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879649;
	b=FvDNyVbKYAYPgX2vudTfl+wr5+tCfW6534A3tjD3gdXwp8Ho6mHj6xsbVECf/mWPIg3m
	 HseofbhrTAs/SwT7n45dNjdLtClPouT+9fmLz/wPoz70mfam7s2sm7DXeJicIxlHTFUDS
	 qcudh9zeQkdhgZp6UXM+dPcPCSPSyszva3QJaAyOX7PCSpl9w6qmquZKbFtGn1JqKSIWl
	 +Ln6FmvRAtrN3/3koonBkiAuGiwVJ5bXK4VgLBV9GvCWD7EirZc50uTQ+7lVnyvQonSIa
	 BYa7F04XVJ+/8P1a/yszk0GfH8tOvSn6fPllSGFK1CHV54Zl7NEfBacwVPqBn2IbQCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0Dx1zzohUyv05ZvmtlyFTwyDdaMRTawLnu0L7OQT4oY=;
	b=s7GP26il1+YBr5K2vx8N3OJZRvvJjPJSYnemLAou171IWtvyPROglqzughlPq/9Na4t4
	 3caHZyERIF0Nwlw6sFfZHuNqgc7GXOvFNoEQfl2ZEHWaVlz0qCvp/ab6qRwC84prmshPa
	 5xPwUVTDzWkKXz5E4dS93TOTczHOXJntaOHfnLN5Mq6pD4FWr/M/eH8K9uXIvtDclbyNb
	 XmGOmnzB0KliYngLCSz1LvV3718oeu33U81PXUQHep+WiP3tZhbgabqhTXr1KvrrqlBlM
	 6vk2xlmlBAhafi1OMqnzaF8dA95q7XrMVVmN53I9Ve0IAgDFXMnfVNgP4v2Okmtr4HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kockBJ9t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=URNRsZWT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CED6074F9D
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 19:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02CED6074F9D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kockBJ9t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=URNRsZWT
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQJtv1817441
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 19:00:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0Dx1zzohUyv05ZvmtlyFTw
	yDdaMRTawLnu0L7OQT4oY=; b=kockBJ9tsqtsYYI7FNlhh6uj1dgdZvGZhJ1G0B
	Ujjtjt4InEurAwusxSVz7B7m4CQ7dUBg2rsjUQO0Op8ikOcBa7mgK6SvynDglJXc
	88LpQRczgQtzKauSYVyJJ9sbE3Gy4H8hX3mC7OYbcPgqOZuwM6oL5gb3/ArLZCAw
	bGTBCDX4UnSePRxKZ2E5S1giFJkE/pVOGSc+w0bSch6+ZcQ03QqjdCe/SqMFkVMb
	2lPMSc2X6aXrCJRl6FUD0tGSty75SYTI5pWF5mIQZoOpTjh7HdNpdidzVrW0AtG1
	CNYajt58KOPHCL4QNs0zoLLaBY4fugCUsftUrql31Ybf3SYw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63ph1g6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 19:00:48 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0578f1d51so1244105ad.3
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 11:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797879647; x=1798484447; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0Dx1zzohUyv05ZvmtlyFTwyDdaMRTawLnu0L7OQT4oY=;
        b=URNRsZWTyKGAtsLUgfX79Pl496KKAyBLKADvU0uG/6uZAEWpDvP2mvppvYY86u6QDJ
         Fj9TIlQI/qRQNdRMKB7y92LBBPebNut3MWQZPA7fvThl4TEXwxAMnc3OK/kDw4raJ5RD
         ybxj0loljojb1WvmjhbgbU8Vx229JfqHP3FSqI0NUZyMlvRl3DFoJQGA4KP5hi/gGkZF
         w0BJREsMQ6wXYDEZzdct7u9QqFB6fAgzn2nejh0qe8n4GOx8Wla3/+yxzrnD5bjYp5in
         e1Q+5dx3/8ak1jDUa3jONIESzaETgaXtPMs+0DmJ1096nyvqlEShfM2maKuSzS8YL0HX
         Vtqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797879647; x=1798484447;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0Dx1zzohUyv05ZvmtlyFTwyDdaMRTawLnu0L7OQT4oY=;
        b=DBLyeW/SeuQByyNl8BYRzW3/S8/J4T0PGOPLqEIgadW2a7SFjAkLTbeM+cm52gHrwx
         jJQnpedkfyVjBYBQiEPSQYk1mWDQmQQeXmvmHq74SEhPqFkjJmy8twZs57vynrdqcvgV
         zWE+nRBcvjI3wqwOJ85OlRnXjx3005z2WI0Rj2WeNFWglLovQDdTKXvxOrUS8Q7GJINh
         xPbU++dBwzxE3sQB+GJj2d5vUbbEGTcfvtL2saoulafERTkNVVuMyiA63EEdziIwyoAj
         YbSJdgQVlGyKQm/lbIvSFABmmQp38TmX/K1R/drDoPQGC8SiVaQAS1YutagJ3KvZLws4
         /p9w==
X-Forwarded-Encrypted: i=1; AL+hErGEr0OZW3jXxtfLbmV2Ij9ol4RiDjLMuMufwGOWubTT96rCCorTtCfHjwrmPwbyFwe2bRpzk2/4Qco=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/W0fvR7M5RN9GvobdXL2EBaoijs+3JFWi6q9WZ7k0WHPtLiKl
	As9axIfi3lKKAn0Vt83UddoS6dYvERS+rGdEHLAplxfvJg2nLW8TiAcNf9YzuBUPEzSKSeiaGc1
	T0wtDzYUdbfhtXui4lSFeM2bcG7jNkWiS0Fhe5lTGgCd7FXL1wgOnLOfTEZpW3MU=
X-Gm-Gg: AZFdTZdG+7TppEzSYvtxNhP5Rb6xi1DMBn8Tvb3KLxUtz3gdh2xJcsoi4LwJXoNuVDi
	4aZ001OfUGkv4RvrUfXsynxR+L7Qa1nA5z8D7lzMCY9u0IkHE+Va68DNdETTtN6PCKuEIx7OeB0
	wOlzgRkRiyMK4KtGOQ9xRoPGYfKqYz1DByJhT895+xiXdynpRnJk41C2fu2bdCPXCKUXCn0ltdR
	WfyNUP+YoyJr/651hgv8F1g3EEtr2EgCa29USOC5FpasFKIcPv2tcxZlx5sPkXExttKrsk4vKEe
	SQBOUPGcjqG4g59vY6hxeGcmOOtesn65QVWWaPuAGJK6UnphCnQHXILhnehLLFihvkWVjK7A1uY
	1D1vtRI/q70M/P896vw7m92jbNtu7L7eqbYJ1HrYKNAO51Np8EHMe360o+uL3mtRMZR7ZxLQlKi
	uCDtDtcdqCkJA5iUeqvA==
X-Received: by 2002:a17:902:e84b:b0:2f7:2723:668d with SMTP id d9443c01a7336-2f727236e35mr38503525ad.32.1797879647322;
        Mon, 21 Dec 2026 11:00:47 -0800 (PST)
X-Received: by 2002:a17:902:e84b:b0:2f7:2723:668d with SMTP id d9443c01a7336-2f727236e35mr38503285ad.32.1797879646843;
        Mon, 21 Dec 2026 11:00:46 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm41978945ad.28.2026.12.21.11.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:00:46 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Subject: [PATCH v4 0/3] PCI: qcom: Add support for firmware-managed PCIe
 controller recovery
Date: Tue, 22 Dec 2026 00:30:40 +0530
Message-Id: <20261222-pcie-controller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFh3KWsC/4WNTQ6CMBCFr0Jm7ZBSfiqsvIdhgWWUGqDYKURDu
 LsFD+DmJV/y3vtWYHKGGKpoBUeLYWPHANkpAt0144PQtIFBClkkUiictCHUdvTO9j05dMTkUbb
 NuSx0XhakIGwnR3fzPn6v9Y95vj1J+/1sb3SGvXWfQ7yke++fY0lRYKJLmSiV5aTExTLHr7npt
 R2GOATU27Z9AazI6wjTAAAA
X-Change-ID: 20261207-pcie-controller-reset-2da896c596e7
To: Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797879643; l=2469;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=4heZZQwLzWq1qISSUptE3GCCUj1e3kHMHPPt87k9+3k=;
 b=6Gw87Z6n4HG2Z8FpJ+2ljMpwuHF9sAkaItd9CJS6aBBOucZaC/yRvhB3xCuMMH8NS76U6ALLQ
 ELls15gL6w6BpTAeN1hbBPA6eBT5NFgUAgu3D5X1IBU8o5ecMHcUH8H
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b297760 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=bO3nxO6J_sSa8RsG3WgA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX0+J0c1/DNdzM
 Zq/0rqIIRtX/OvkLXBiIm175M3nmHF8gQDGgkVlnu/9Ywm2dIQQCCvnGnww9RpsWS1csS0M905l
 JytnTro1eZ+plZTK7/aeNPcZiWrigWM=
X-Proofpoint-GUID: 4rXswHZY2Nx-rqWxBzFv1GmQAymt9dBD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX+FG10BPbI+VH
 yKpvXLMuUthoOVdc7fzanm/teGwt0hKvAKqRA6jojIyP00nZ7niwLs+cQN9A+URgj7AEkjjXmYC
 IhtyaSUVi5UbpFcFeaO8y99TWnkpWyYDiKbyUtxepWmspydgO4lnj11j7ENIYC0YuTpBn2jMSNc
 rPtBX3EMe4vwRZ0qoFJisosgFyTdA5SJPy2PlbEXecn5jlWjHNBv62uXWkMogrVyBZ5BYloBc6l
 6jFJHGG8/hnn6VWdQYO0Y6EOgVDxdQMyjoK0zslOW8YizCR8d9yakRRO7RyRs8ESvUO9J4spylY
 aCWTI6dx9zEALAfYUmpf6BdS1MoH+vsUDFSpWU7KmRTVMNLN48fcrOiZTwgRA9p3ayjTcpR5Rbb
 QThFtgqOzmls1EGNiKH/wNrONyAdKqP3BUrsMI5X2Kgvpm05FzLUb1H/If4CXI4xwrfGByD7MsA
 RDZScGd2X4ID+7u3nmA==
X-Proofpoint-ORIG-GUID: 4rXswHZY2Nx-rqWxBzFv1GmQAymt9dBD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210043

This series adds recovery support for firmware-managed Qualcomm PCIe
controllers.

For these controllers, firmware manages resources such as PHY, clocks,
resets and LTSSM through the power-domain framework.

Patch 1 adds dw_pcie_unmask_msi(), the counterpart of
dw_pcie_mask_msi(), to restore the chained MSI handler(s) after a
controller power cycle.

Patch 2 adds Root Port reset support by power-cycling the controller
through Runtime PM, allowing firmware to reset and reinitialize the
hardware. The chained MSI handler(s) are masked across the power cycle
to avoid DBI accesses while the controller is off.

Patch 3 restores the DesignWare MSI configuration after resume, as MSI
register contents are lost across the controller power cycle.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
Changes in v4:
- Add dw_pcie_unmask_msi() as a counterpart of dw_pcie_mask_msi() (new
  patch 1).
- Mask the chained MSI handler(s) before the power cycle in
  .reset_root_port() and restore them after resume, so that DBI isn't
  accessed while the controller is powered off.
- Link to v3: https://patch.msgid.link/20261207-pcie-controller-reset-v3-0-1c9217745e70@oss.qualcomm.com

Changes in v3:
- Rebase patch 1 on top of latest commit.
- Use struct qcom_pcie driver data in resume instead of overwriting it
  with cfg in probe, which broke qcom_pcie_shutdown() in patch 2.
- Link to v2: https://patch.msgid.link/20261127-pcie-controller-reset-v2-0-17467b64f5f5@oss.qualcomm.com

Changes in v2:
- Guard reset_root_port() registration with CONFIG_PM_SLEEP and mention
  the same in commit text too.
- Link to v1: https://patch.msgid.link/20261016-pcie-controller-reset-v1-0-51779736cf12@oss.qualcomm.com

---
Mrinmay Sarkar (3):
      PCI: dwc: Add dw_pcie_unmask_msi() to restore chained MSI handlers
      PCI: qcom: Implement .reset_root_port() for firmware-managed controllers
      PCI: qcom: Reinitialize MSI on resume for firmware-managed controllers

 drivers/pci/controller/dwc/pcie-designware-host.c | 19 +++++++++
 drivers/pci/controller/dwc/pcie-designware.h      |  4 ++
 drivers/pci/controller/dwc/pcie-qcom.c            | 49 +++++++++++++++++++++--
 3 files changed, 69 insertions(+), 3 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-pcie-controller-reset-2da896c596e7

Best regards,
--  
Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

