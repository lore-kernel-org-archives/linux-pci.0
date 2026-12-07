Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654673;
	b=cCmwmlWd20NKujaQGfgnZJIXAxn0eLfzL0UMaHSCj7GO+PIEv0glWI6iPq3r/mYKHyMD
	 cjhA62ic33JV6X/siymsMbVXxGzOCAVviweoiXjFImV7486S2EPy3Pw7afMzTUfqwo9G2
	 oSc5uCdc+HuLrJi5Q4FEstoZtF+uycKw/HuJojC4S7Rcy3uPU7aWPMTQrnsTKmFCBMnUw
	 FnUapDX4syN2RdZLzkRvfdrZJxIhp7U2JwhkKyL9qEWqsJAf6QD2p8ZtT+mMYDwL1iQqw
	 Pv0m3A34o/g7n7Xjmwalea3ROnSVQ5N8tToWEcrWyVYGvFuQHF2qhkNtTRXTmk9/2Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654673;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0ZJqO701kP8LeqrOoRdPyOJW9HC5t1x9bjyCZpZNgkw=;
	b=So5lfIjV1LnocO9kBXuXu1mwzNJoufviI2/bv2ZHNV8jtPRLeAVyaB0PjaoJugTelKeK
	 9A7OUWwQldWdesv6OSQnMlbQo2v4qQemOM8KYqVl0FnFNHpBczKBcOEtAXg1+iYH0muFE
	 1TwMTblr81wgbGb7RzgsCAWdFvpE70VUb+iGY3o6LbLd65o9IL6EM7uhJ5SY7S+pQAChG
	 FmyRDTxgXlBkevuF5CpRtEBoYO8sVTPmWvcwdsUPD6Yh347z/F+OGKlbMlWEk6u03Z9Fu
	 MPxw83bANJnyKUHlPk9nwSPpPXu+rHleXk5EvDq9fWP5dpVwaN6tfwouvce167klUtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EvkSgieK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kDUrTRWR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5770D606A321
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 14:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5770D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EvkSgieK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kDUrTRWR
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ9PV4162282
	for <linux-pci@vger.kernel.org>; Mon, 7 Dec 2026 14:44:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0ZJqO701kP8LeqrOoRdPyO
	JW9HC5t1x9bjyCZpZNgkw=; b=EvkSgieKiwJmqyKtQhnvlVt24zgF9oG6lxnmGS
	XUiZeOCkabgrJ1DpasvYJfD+ayzQvkNJZlA8W3rYPVSrpIWbHlVlL5Up5YSZJobG
	e/fTx5u/BwLRaHQFDflbHaotS+esH2Swgr5TRj02Y/jihXO+sBiHfflGJRelYS1H
	s9HN1lEM13Hwptk7ThtxIGNJ0rxHFY1smMM4nyFSdf4lzGEx6AzjxZ76vwU0QiQj
	YkJPEAkGpHqEVm8EqubDHMQ8SoJaraFpoojZddK4FZKb5L1GcigWo6djWZEQqaRT
	ZI1a0g+J/OuvIT9AQzYWLOA1Zz0hoUFUlf9P/JR3sd9Z+5WA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt13h6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 14:44:32 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3b4208826so2704269a91.1
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 06:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796654671; x=1797259471; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0ZJqO701kP8LeqrOoRdPyOJW9HC5t1x9bjyCZpZNgkw=;
        b=kDUrTRWRSPkNCE9d2KcS8rZMWT9vZ95jObjSCeXHgPWwa0hH0ML25YI/Z13AACqZs4
         gGqqbSq9GN/1CfvA5mZQPV+OzeEk3hNGuoHOF0SgfnUZXbraAqFKC1AH3d+o8AnAS6Az
         HeyXpLrxeFrQXpHnlHYzpJ3Eg80Mtprjdvk7MYCsvYk4E/ZCCuHhRiJMkjlaSJhknBU5
         7paqoAKWp3qQkDAYVCUG6TngmkKg3jAMObfYtBK+IDFk0bE1OlEVlxZYMe39CMApuT0o
         2iHw4wQUIY3RzN0maPBRRypV4PDOgRWdTFEM645k8QooicAa4C/FJUsbgqHXfLUnjoL/
         AILQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654671; x=1797259471;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0ZJqO701kP8LeqrOoRdPyOJW9HC5t1x9bjyCZpZNgkw=;
        b=mh7Et6EN4cZZyXOT7KY86b36hQOTypwBuQ8HQFUI/vNYoIrYW2A6//XBDC2wsbqa/t
         fCxXT/Zbui7W6oxkTX4s8U3HNLWaTrAFGvv23n2hjfsYj8citrR0HDhXb2YyQ/QCAkgA
         UpEkkqU3N6zwTkIR7HSbqV66QzFjLPiqsn9Oci24aSLjbRILfsFRQuBldQLMYsabTFMw
         HrJFAkBYM/kZkMyG/U15e4a8/k7K63n4zgVWcJsXf8SAJ3ozPG/009npuLd38c/PZpG/
         BUCw5ijWEHymhSH0rjjfMhKduXGLb/jztFqLK2dv5dCnEDMGNLnVxh6LoUsptVTdFQiF
         qcEw==
X-Forwarded-Encrypted: i=1; AL+hErGL7/nCND4EIwYY/geWf2gZ9EWEON+EJvabLUIMODwD290pm+ceHekQDbxDJAkC428OgAFjy+mTd5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3FOD/sC828PHMRvxRFteFWBXW99111yiqRyyC6ECP6xS9msmZ
	ZlNNeQbhHrG+rO2ijLXJnlgDRXcIioHpiTM3Fzw/BOEf6IxnmkcTkuPivEj1JQJsOWr5oEZsfEP
	efA9ST7Zt5Ff9AY+L9yOC3eIVPUdoZo8VIzI0onhPVhj3sJmJq28B40OMojN1BmE=
X-Gm-Gg: AZFdTZcNbIaDO0PKONfPqAU2AyUFLAfEsmAllPbiAwgblv7xYycc8/9VQlx4CtAuV3M
	FvBiu76ZZPMzjDKXmccBUhJ0vxrIWt1A4JlDcp0Z2pb6Fb/ZgVh3ILuJ+sxXsO41TTR5tXTtbVc
	025vabfqq/btx1L2nRc6d1Csise7QxENMaC2xTD+EaM0ldHL1PrQny3221WPAvSxdCyAyF1oNzA
	xr1G8kgcSxk7IehJVI3H/t0NcysdVEYWFQDLxhTt2h2r1OKx+i+II3iexfMiPNSdK5oH9c8wU29
	1GLlJg+SEDZ/unf1L81n7g+ljXfVZ0b/XX4/owUHTbLPzq6dA+uobiQxTvS1kiAARiO7XawX27j
	qGF4BrfsKPmBTAKQMM/6Uhhn1nuDsoKg/2EEckW/h7Ev0tfsiOOnyGCTP6vCIAPp29ScvdS3Pdw
	NORsZx6A==
X-Received: by 2002:a17:90b:534b:b0:3b3:c6b1:2277 with SMTP id 98e67ed59e1d1-3b5e066acf3mr7258806a91.32.1796654670968;
        Mon, 07 Dec 2026 06:44:30 -0800 (PST)
X-Received: by 2002:a17:90b:534b:b0:3b3:c6b1:2277 with SMTP id 98e67ed59e1d1-3b5e066acf3mr7258773a91.32.1796654670372;
        Mon, 07 Dec 2026 06:44:30 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22838870a91.1.2026.12.07.06.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:44:30 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Subject: [PATCH v3 0/2] PCI: qcom: Add support for firmware-managed PCIe
 controller recovery
Date: Mon, 07 Dec 2026 20:14:23 +0530
Message-Id: <20261207-pcie-controller-reset-v3-0-1c9217745e70@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEfGFmsC/yXMQQrCQAxG4auUrA3UEafWq4iLmv5qpMyUZBSh9
 O6OuvwW7y3kMIXTsVnI8FLXnCp2m4bkPqQbWMdqCm2I29B2PIuCJadieZpgbHAUDuNw6KPs+4i
 Oajsbrvr+fU/nv/15eUDKd0br+gEZFNTWeQAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796654666; l=1615;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=GG99vBxPprhA4VRVwUHf2p00jIcCOdABQesPIr6mGjI=;
 b=1zEHu6fe7ahPlx8loQdUKAWMvXGvu7nsvaVhRAqW9sqpkpMeiDu8DD0wKwksag+jfU0ReFTAA
 hkCYU7WJ+QEAG7/m1vCjknZzJeoGx+r7IXnd9YLSiJrHtPL7xf+Qlx8
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfX5hj+YUbwrR1Z
 ptSZF87+bxniKcT76OHBYJcKaZOoXTbL/JyBCpfIJzu/S1iViHelztO26mTS2RIbXxf6FlyMNvh
 xWymzRp+CYuNLVyG027gA8W7xVaaq4s=
X-Proofpoint-GUID: jLRvPtHi0dJDfGJXk-R7wGdUhop98p4o
X-Proofpoint-ORIG-GUID: jLRvPtHi0dJDfGJXk-R7wGdUhop98p4o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfXw0B74yDTBA0F
 qiPUh1I/ahGuQW8lYmQvY8O3SW7HXgAj7M+yJ2SlVfcPArkw1W+AfkXso8HjfA1LBbDyeqeKRWC
 w/scpTO6mbQkz7sqy3XjU9/7T3yMkpVZ2aVeH9N9VuvsmMz5VfiwoGs6ksur6Ile2t8PpzJxU+o
 X1XYp6VQB/JTyCcrzZs/cVih4jV1SRvipOxtJMsMUzT03TEsUJf2zzuJVwTnWWP/9TpMJsGjQgL
 1DeECMl46bTyfO9WeygnecjO+X3VCi3gr443o9vhS+ZhZZ0sDd5f28wZ3rrzCUObkFBMMGEVoHN
 e5oOgzpe02bB2vbLgGA2mrOV9lOyqJSF2biPzrRjjPLqS3h9aNJZgnB2FZap+XYuGEZQ0UU0djE
 wq6jJr0anuYRwm4JhydZYHzi7DgWlxR23hwOy6Xvb8ytzMYItIf2+LahuEQwFaNR/PPbIL/g8zp
 PbiT2k36Y9LQDWDqGhQ==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16c650 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=Vo1K_PxMkAQpuwCxzZIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070048

This series adds recovery support for firmware-managed Qualcomm PCIe
controllers.

For these controllers, firmware manages resources such as PHY, clocks,
resets and LTSSM through the power-domain framework.

Patch 1 adds Root Port reset support by power-cycling the controller
through Runtime PM, allowing firmware to reset and reinitialize the
hardware.

Patch 2 restores the DesignWare MSI configuration after resume, as MSI
register contents are lost across the controller power cycle.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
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
Mrinmay Sarkar (2):
      PCI: qcom: Implement .reset_root_port() for firmware-managed controllers
      PCI: qcom: Reinitialize MSI on resume for firmware-managed controllers

 drivers/pci/controller/dwc/pcie-qcom.c | 41 +++++++++++++++++++++++++++++++---
 1 file changed, 38 insertions(+), 3 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-pcie-controller-reset-2da896c596e7

Best regards,
--  
Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

