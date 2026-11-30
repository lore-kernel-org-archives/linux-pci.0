Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056093;
	b=gGeAU+7Ac2CaC9xRWZc5YfUdMIEu//M8U9J9M7/KKJgydzuKGQjQJcK0zmMBVX3wpzB5
	 MFQxl1VEftprGTFzlHTn6VJMVa3CsbdNONXtYBZz3Zo4o8vaHT1nE40OVC8Q7KZ/Z/Czi
	 4cYY9Kkr0clZfYx+4a2NOJJdXE363i7deoBVssdRiYZoOrUz0fk1/KeQM7kpaS4ONHz63
	 +zGdsTZkQDmvDDN0fxfaN5Uqha78+CNAhrugfT5U6L1iThlTDgEQUGxoin6iofD04cbX4
	 r/e7v1Xa0JM6H/98pdM5q0gopMEPjhT2COUgv2/kMvtwA7nlEpDaczJBG86EePUbcQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056093;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:
	 In-Reply-To:References:Subject:Message-ID:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-FB-Internal:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=2xUonZlVuqsx4LV/ja6DGD2FjeT6y1V72hanWxh27+I=;
	b=f/KAf0ly7CGi4Tlw58qRxNR2avCTOPgFpqCMd/Q0I4HDIdWx7QtNVxB3+gA8TvqAADmj
	 czYQ17iDYh3fIXy5p77JJDzlSCoMZzVqRvFGAmgSXbyVGr3iweMtcV2UfECdHHJMKKmqn
	 uE5JMS/mNISd33QZTFsH9E/IPtemgaFf80DYO8gyKI9dYNE+P+dXalio8LyiUy0M2FfXl
	 EuUZaDf2tMI6jFroVc+AK6BdEhZL6L0wt5vPTbFwSLwzo/5WWdoJ/2l8r3cjh2RwlKzQ7
	 3wF0xmiwHosNMPGxogCamIh9iL3eB8TU6AtnnFEsAC+1lAZbpvJGGyQFmRNvuzMhf8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=meta.com;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57D7606A320
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 16:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A57D7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUG1htY2563805
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 08:28:12 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7wh49g4u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 08:28:11 -0800 (PST)
Received: from twshared36151.31.frc3.facebook.com (2620:10d:c085:208::f) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Mon, 30 Nov 2026 16:28:10 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 106BF2FCE6224;
	Mon, 30 Nov 2026 08:27:55 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>,
        Moritz Hiller <m.hiller@pc-heini.de>
CC: Bjorn Helgaas <bhelgaas@google.com>,
        "Rafael J. Wysocki"
	<rafael@kernel.org>,
        <linux-nvme@lists.infradead.org>, <linux-pci@vger.kernel.org>,
        <linux-pm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261127104637.219891-1-m.hiller@pc-heini.de>
References: <598ee2b4-32aa-4ad3-99c7-db7f9a7e7736@pc-heini.de>
 <20261120180814.GB1810@lst.de>
 <20261127104637.219891-1-m.hiller@pc-heini.de>
Subject: Re: [PATCH] nvme-pci: wait for MMIO to come back after resume from
 suspend
Message-ID: <179605607505.3037597.13015411363566738180.b4-ty@kernel.org>
Date: Mon, 30 Nov 2026 08:27:55 -0800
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
X-FB-Internal: Safe
X-Authority-Analysis: v=2.4 cv=L9iI0OT8 c=1 sm=1 tr=0 ts=6b0da41b cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=zTyVSQpn9glcjovb:21 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=VwQbUJbxAAAA:8 a=4XjnheqNxR2ywbiGcb0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: O0ObktVHbjdIdIWvDxm_JUZvdoweYlr_
X-Proofpoint-ORIG-GUID: O0ObktVHbjdIdIWvDxm_JUZvdoweYlr_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfXzKcK/7g39bf6
 nPSSu/44aPrEs6xzCTKQI0xJPQBm3h4JDl6kakfNa41mkf/31YTEo4LjWu28YZx1/Tc4ZlB7Nae
 Vdee9uLJ3bVZIBlfamRvlHvvmeqOck0mdyU5VfpRfzU8GY9+J8CrUSmy//rbLEvxhZkgmGRAIp6
 w2DJlLpKUVO7oLNkXTnftxJ9AESQTyJ8ciPn3AsCwy4qZdiemCZpelv0V7jy00UVwh65A2wM+P4
 hEmHx33CkHPWNo8J+7DJkCvMvpfPLHDsv0F3VvjdAvni917zMBQyVy5uhGZocIBxSVaGjPBfACA
 /sgeaQAP0CsVTLdDUegAWbTJFBoiwSKP6iex8sX2269f1lbB37M8lkGBZ3D4BGmuuZiv7N0o0qO
 FKTzrU5Jwe3XasYsz2LfJudZaNO2yK8KGK/pGduvAjFRsfSCHEwHzcW1eIugJIH1xirOJg/NfuV
 OPRG3sJECu/pW51IeWA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX43RINJj7IJfc
 iNxbomAyE19mOqAnoSqE7GQcwdP3JJvCsPVcnVIKl0+YRNO5bwUczjrNxBDH4yQhwZQsHyi10Fh
 c+j/5Nb0IfbZgo6/OhyOHsSEKoC3W0c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01

On Fri, 27 Nov 2026 11:46:21 +0100, Moritz Hiller wrote:
> On an ASUS ROG STRIX X570-F GAMING (BIOS 5044) with a Samsung 9100 PRO
> attached directly to a CPU root port, the root NVMe drive sporadically
> does not come back after resume from S3 (roughly 5-10% of resumes):
> 
>   nvme nvme0: Disabling device after reset failure: -19
> 
> The single readl() of CSTS in nvme_pci_enable() returns all-ones about
> 200 ms after resume. At that point config space answers, the link is
> up, the device is in D0 and there are no AER errors. The controller is
> not dead, it just needs a few hundred milliseconds longer before its
> MMIO space responds.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvme-pci: wait for MMIO to come back after resume from suspend
      commit: b2e0423d643818158371825a998401cfd257c74d
--
Keith Busch <kbusch@kernel.org>

