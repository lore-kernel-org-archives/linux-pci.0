Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522650;
	b=EsY7YOtN4Qfr9l979/JLEkKslxhDTU+XW8HPAKEanJuDo5m73scgy5BAn1BHq0IHwVxI
	 p8WBlYl8Db5o4K5JE56hbTbEM/bRNVMXhz7dxYev7pcb2zihilRsuqzbzO0c1Q2o1XSLt
	 hmZvPow2TDYD+VP/+sgid/Cc4cSD1yWO5WHxTPIdM6e5nM6O8MS/Z5+7ZDRz8Z0EKfKGg
	 eJk9mhFugf8qdl/NzAjdS05cZIDMvDnbe1oSWg4NyfocPtV9iXhx/aY2FAzKLWROG/N0e
	 YbGP9R7Ot56a3iFSWJCRSzSGmFfeoP3q0Lpba3hGU54kXIM86SEKGqJ55fDXcSb+PLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522650;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=yB6Lmz6wf+P6JXGk1to6mFxpnb9KF0THeowPyZshYLw=;
	b=OjbuFNDwbTFBZq0ApxZkfGD6/gDUHvPkYt0m5imTEKS7d9D6+MDhHU23LfRQJBRRaw0L
	 CWv2ZJI9w2UeuvhUD+V3kyy6sPWB2H2vbOVhCS4QLD4Ti65RtX5deIR+sUtRiI9n6JGyb
	 dZTep/6870ig3/il9cjLzQsBEeNY8nObHUMOaRylfedzlTHMW+CjhErVcYGOJ5zkiL0Dn
	 ioVmfmIqmWHzemgp41qb0gc+HS4SmbfI8V0nWeO5UHgGKzHn1lXZ5Slv3tUh3bA6tASpw
	 lruRIhe9LAjsA+OX20BzbDI/+oR3iE6xPx83jkfM9ZL7YtRoIB3D6RZlNjupBolfFXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VPk9H+JB;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2275E606A333
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 15:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2275E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VPk9H+JB
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHF9NXt3676527
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 07:50:49 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=yB6Lmz6wf+P6JXGk1to6mFxpnb9KF0THeowPy
	ZshYLw=; b=VPk9H+JBn1LHwlnbqVC5svKLWU6NF7LJ20ljRi5uHVCGp0Ha+Cboq
	oHQ2g04VKMT86LzIEv4Vv5heSn75S5aJMcntmMSzqtiT828Qqb24Jv6sWEdS3EGc
	1XgAldI+y5Y7Dj9iL5yjC/QVTQ3JSh/XGUUoclN78XzP1ZmkmqZpUU4lK4RdR36l
	N4zbxioQTxvG4ITLNGXIlbjXeQ9C4/G1EicAI1SXIk0+S7zr5aZzeEDDlrs1Qnr9
	QV3KuPc4N7XQvRMqezg4NPAOHUE+EUxSxpRCM1llJ7EEKeqvMOaywryGq9wRWGLt
	2NqjrjbC6cO4U8VvVh6sAlheFWVQR3qFQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jmcnca1gd-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 07:50:48 -0800 (PST)
Received: from twshared0334.02.snb1.facebook.com (2620:10d:c08b:7f::bde7) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 15:50:46 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 8C8DA30D6EDD4;
	Thu, 17 Dec 2026 07:50:44 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Moncef Mechri
	<moncef.mechri@gmail.com>
CC: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        Mario
 Limonciello <mario.limonciello@amd.com>,
        <linux-pci@vger.kernel.org>
In-Reply-To: <20261130-nvme-xps13-7390-quirk-v2-1-fe966855ee42@gmail.com>
References: <20261130-nvme-xps13-7390-quirk-v2-1-fe966855ee42@gmail.com>
Subject: Re: [PATCH v2] nvme-pci: Ignore StorageD3Enable on Dell XPS 13
 7390
Message-ID: <179752264457.3006236.872028993778927472.b4-ty@meta.com>
Date: Thu, 17 Dec 2026 07:50:44 -0800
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
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MiBTYWx0ZWRfX7wEgJjF1UuSk
 uVKxk8x8F9hocj3KVBF3Ty/f6vSqEo2xoE90CpYSadzl5uF07X7bw2+U+Gp+uxsphg6A9SiMPkG
 utz48n2W0tfKYWm2l0yckNbG69oDdO0jwcLoAPs0+zKXdpblPDpa3bl6NSkM/hZWaLKEsheqDuN
 imJPV26/xTFQKpb5crHc7ayeHJYtOMfa8i2O685KxB91TqMv8OoIpVXS4xHbcWf6eHXN91L1S4l
 e342Hfc8EshTCNTCRE+FkB2TElbZQSfL2/KQnBOJfoLcoiH6vWR949iRTXAxPLjPWaIrFsQFX4F
 Ub40hOmEuClmzksc99/tH1QwHLbcdVySoBKVXR0LkLYZeuDdJ6FCZ/nkdp9vWechnfCK6DSUQ8Y
 8IpXLvomNb4dXUhslxHL0N1hMikqRRgkL0qTYzQ/9OoA0fvP2x+HDP4c+JIzM1k/qlH2mnPFGg+
 2d9VESjTfy1qQc7Wfnw==
X-Proofpoint-GUID: 4mQ9CDKn-hy2EkMa1ErVMIzidjACs8c6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MiBTYWx0ZWRfX2oudpD8/jpis
 XS4WlDyJCqbJbb8aEAm2exkPHQaUP5Peq3WbI/3IZ1GFJTeVqIWcwvOjh3vdUWly//iwBmjoLwh
 32vmuQQKq+OUDIhTX9XTePbdDUrV2GI=
X-Proofpoint-ORIG-GUID: 4mQ9CDKn-hy2EkMa1ErVMIzidjACs8c6
X-Authority-Analysis: v=2.4 cv=GfaCDgXL c=1 sm=1 tr=0 ts=6b2404d9 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22
 a=VwQbUJbxAAAA:8 a=OZUzch_xAECqYjzicYIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

On Mon, 30 Nov 2026 11:21:03 -0300, Moncef Mechri wrote:
> The Dell XPS 13 7390 firmware sets StorageD3Enable for the internal
> NVMe slot. With an Intel 760p in that slot, honoring the hint selects
> simple suspend and puts the controller in D3hot during s2idle. The
> CPU package reaches C10, but the PCH SLP_S0 residency counter does
> not move. The laptop draws roughly 0.8 W in this state.
> 
> Booting with nvme.noacpi=1 restores 556.8 s of S0ix residency over a
> 596.7 s suspend. An Intel 760p-specific override measured 556.5 s of
> S0ix over a 596.5 s suspend and roughly 0.2 W over a 5.8 h suspend.
> These measurements are from a 7390 with BIOS 1.29.0 and an Intel
> SSDPEMKF512G8 (firmware 7002) on Linux 7.3.6.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-pci: Ignore StorageD3Enable on Dell XPS 13 7390
      commit: b7c9c2391afe3e971840ce8adba1b0bbe8a34b40
--
Keith Busch <kbusch@kernel.org>


