Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637515;
	b=Jwfc3g9oVA2PP0C+o8mQAyPjROZ1vxdjkOuJkI3CKZI8X/AEwhT2O4KHxRjBGu+o3r/h
	 Tpazuosq0Jc9gVZjYErIxERYF22fUVrP09qskzWfuruW8DcGQ6fP5Ip7/XuD9mBl9wpdv
	 CQ7pttweFRcLYhXhggvwFheZLUU5TM69qiP6CyRQU0fK+kVRpBMUh9jOSgoFeuSSBTy+B
	 DpYuz69S2MIwP0fGtrfI/427HEgqV5lVsyvH8HqIJlBuxLaYeweyKa/Q2iRLj8beiQown
	 /FfRxMI3TXJsk2Vr5DCPB6NZSKPkaKHC3QYWZsrZLu2ZLs7tORZ10iMjvgD+PX+H+vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Dw04RDGHghD68UWpwKM1ACrx+S9Fj3WiIh1ggxHfFJw=;
	b=UgigKgvkNP0kOTZPD9NoZiAuAqK8m9vI5Agf9WgepFQIItVx1eKG8mGIxkx3n35kMhEz
	 4Uthx2Y8WpN3VI16oMVfG7jUxmUh9cJQT0MPxuhEzSBjv36t8si9Jua7K7fwnHC2eHzbf
	 YNjXapgMQty+c0+amyL2yApUCf4QOXZKthQDR9AXGSzmCs4SEPFadYpWurLwQfgHo6jwC
	 MP3Io8IqhFYezVdWuS/B9HkXgR1IxUmv9nHFnLQKobgLUXBCQIPG4MhOCTNimInjBD3EE
	 xxat2e3bLJqwfiJk/ZdUvKQ+E89m3TmTdp71fQCh6MTNfLsH5sJOaBTuwkVQ58BodCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTgjuT3H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TY8Ct4sD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79BC3606A333
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 23:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79BC3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTgjuT3H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TY8Ct4sD
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRPo0638219
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 23:45:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Dw04RDGHghD68UWpwKM1ACrx
	+S9Fj3WiIh1ggxHfFJw=; b=NTgjuT3Hyywh0aRAhFVcREHcsYFQ66/HjnfScd/H
	H4GLHib8KQEMJsM8drMS+ZNpHrzJSbhYUtUggjYTcwXwO82+tL85DrTGaiPh0nf6
	pr9qLTCmzha6ItGWnzxcBWWngByh4kxno/hopMckifBgFKk5xWSJt7eRxPZmRQGk
	ZCSOlO/4s9d9jN7Y++72Pk2kD/46+F3ZKmxxTB9neLJ5CrfUEqaJzx95Ym2Yld7P
	GYoWOjsN+xcmh6plnR+jPgwQy1+sJfo4YOndacLogmLxSUxU2mZKyhY9IQg+wDZc
	TtywtxNBc/aNB63tZ0qnkvWckuIN6A+iW9DCNZE97IlZ0g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryjyc1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 23:45:13 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so2827967eec.1
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 15:45:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797637512; x=1798242312; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dw04RDGHghD68UWpwKM1ACrx+S9Fj3WiIh1ggxHfFJw=;
        b=TY8Ct4sDUJg5V5lubff9QILWY0R1qQwAfxP/nvL9qkawPQ0QiERPgJ8nNcIHt6daEg
         ParZTFtPV0fI9qxZvw+ZEgbILZ/oH6qy28s2svJm19nYaFL5zFk8lJvAeV+cAjkAaSTv
         XWMZQRfe/7THhQNK2/JXdTc3CFGa03SO7AVn8nUVb7LS/O5m4omAQs0yBHKRuMwIJMMZ
         x7ukx6cecmwswgOUMLCvMLFPd4A6Cj9TCcB6UmAcQB2hOB8pjgsGyl3v/mTyBc6kuGij
         1oeepXYCJiRoSGjUY4XfAZgpHT4OmaTODrTDMN1AvpeqoAsxSDByzj3cz1/XXhI2SJlU
         dA7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797637512; x=1798242312;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dw04RDGHghD68UWpwKM1ACrx+S9Fj3WiIh1ggxHfFJw=;
        b=GLaWrjx4pLDxerPizoYjbaFKKT4GP468HeksaoKeTtjUUh5RZ1TN4f+RAPdIqKaQ9G
         LPUXk8Siwt/zcD5m3uq4GBN8M98RV+xnEh5AbuL5Ymbf7xcwgDOTyqwRj6TAZnrfnPDZ
         cLz/dbtQPdn2jco96zw83EIX52t9lYJDFMWU0wmP+P5Np5TiLSp6ZPG0HkT8rZ4nkaUF
         4Ebfc9gWPOGTHTph7wQx7daiaNhkW+decbUmJHARDdh//2o4XjEP6nfgm2gzo5F5WIMk
         bjwAvFY5Yl4LTlIgRKVWelbdY6tpVvkrOqmP9k2mLli6Nibixb59bUOFgB1ARO50OxmO
         9E5Q==
X-Forwarded-Encrypted: i=1; AL+hErGKURtAwIz8Q+iwZSaaUb3pd+TxaQFyRV2CKInSsZOB099ySqg6ojpOuJmzRbAqarZAFpYl5M1UKts=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqVE/b+UdBt7NliAVg1iWBxtRNMnUrZx9upI0HyLDirnt2raP/
	aydLan7eMr1a7aOAMYESiwWD0aE80ov4/VFn0ejyqAGhvU1dIbpEhYOg8qoIyMKcGz5jvz4vRE7
	VAiuS5F39/DYLB/9LphHGzk/YQ7J701cSrKewXZw5tbgZoHX4KKhf6/yegSfLHgs=
X-Gm-Gg: AZFdTZf5joF477ApKvcO6m6PNXZqpXSMByWLYNGjng0AQvP8t/2FuMQGJQh1kEldV+t
	sSrMz533GoFOHsOved5eQzE9BqYJzv1+BtMgO0pL4pth7iSgW7R/yvmnu89v82rBGUmmEDPQfj7
	vPNsxWOjcT2DeHBLFA/3ubCNnSBtTses3SAFeINdwGeUHnsx/ZR5pgqLRwZ7bT3h37J79VvO9hY
	D6gfxLNRopQAqhqWf2RNNm3zP7LMKp9VzfhuvL9astLQVgh1U3lVf061OgzqG2T1wTEiOBqj6Yx
	6/mB+OiKqEXeCUDQYvKl1T5texUQtXnP8BIpjdJtmkJ/bwL7JVHi79dIl6h6emvN6+16RlF94l9
	BvJJhDodk1Qc7nQjm0k0qZx+t+HDxxeLh4tKEgmQiZIv8MwKdf0XgWYEfzJwEP57ftRBpLduE6W
	1qurxv7S8i+0iNNt/c5TjkQXIzwA==
X-Received: by 2002:a05:7300:cb85:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a9a3af162mr137561eec.23.1797637511971;
        Fri, 18 Dec 2026 15:45:11 -0800 (PST)
X-Received: by 2002:a05:7300:cb85:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a9a3af162mr137530eec.23.1797637511371;
        Fri, 18 Dec 2026 15:45:11 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm250430eec.10.2026.12.18.15.45.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:45:11 -0800 (PST)
Date: Sat, 19 Dec 2026 07:45:05 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] PCI: qcom: Mask PARF_INT_ALL_3 events on Nord
Message-ID: <ayXFgQ0uMEITi8C8@QCOM-aGQu4IUr3Y>
References: <20261210082249.828845-1-shengchao.guo@oss.qualcomm.com>
 <20261218190646.GA3027310@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218190646.GA3027310@bhelgaas>
X-Proofpoint-GUID: YrVKqPwe24IilK9bu33xqcqfzdKC9i2Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5NCBTYWx0ZWRfX5LFp72dx10lq
 +/TiWKY/MMSDbz3CtMdtjs6Q+d0IfD4N+DbRuxtFGYyxn9/Uy+l9wXuYkRWZhUyJCPX14ScDN6W
 3pQCHs3XJQ75uMbnquFbZELjpPAiwREwiJXfdBV0ew3zsFG0VlI6Bo7B/wPa2cfl3cJNBlBptBE
 8dKG79sIVFgUI1mMFEimZol3oyhhsqAQz8ApMThcaxeiLnZxwc2GRW/HTaBtQ+CFoqjgRXs0bh0
 BXzhQDg/3PVOZU1tNcfCQ0TD4rXWBuTyypOwYf+bDBtghdY4FH8dd2p7elS9+i2vHtU4EL+lkIM
 mqFk+2WctmcPAMWBjZGVmFL7w1tLiBFneMrBD266al2v4DQAlABAVLYRbnMtfHYIMqv0ipIzemT
 lpNlpMplttAA/7xdatPJfKoGoug4uWcfgzMS4rNz0Dc9bRZALpbgodcl1nWlFfg35JQzXRlrtOd
 PYOIgSuMBAetVsRjExA==
X-Proofpoint-ORIG-GUID: YrVKqPwe24IilK9bu33xqcqfzdKC9i2Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5NCBTYWx0ZWRfX+PqWiAjqRKxe
 ngv1JBzszh+2LD7aJVaf1O+/EkbTUsnCEKgknOiiO2vgZsrNuJKZFV3JJilzyYl6uBoNt7q9EUL
 +Gpq/sOLqO5FOHHe2RYXox5eBZjHXBo=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25c589 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=ji4-GX6csshvNUGukUAA:9 a=CjuIK1q_8ugA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180094

On Fri, Dec 18, 2026 at 01:06:46PM -0600, Bjorn Helgaas wrote:
> On Thu, Dec 10, 2026 at 04:22:49PM +0800, Shawn Guo wrote:
> > On Nord, the PARF_INT_ALL_3 interrupt group is unmasked out of reset
> > (PARF_INT_ALL_3_MASK reads 0x43fff), and its events are routed to the
> > same 'global' IRQ as PARF_INT_ALL. The driver neither handles nor clears
> > any of them, and the global IRQ handler only looks at
> > PARF_INT_ALL_STATUS.
> > 
> > Some endpoints send a Device Readiness Status (DRS) message after link
> > up, e.g. the SK hynix HFS001TFM9X186N NVMe drive (1c5c:1069). This
> > latches DRS_MSG_RECEIVED (bit 12) in PARF_INT_ALL_3_STATUS and keeps
> > the level triggered global IRQ asserted. The threaded handler then runs
> > in a tight loop with PARF_INT_ALL_STATUS reading 0, starving other work
> > and stalling the boot (RCU/SRCU stall warnings).
> > 
> > Mask all PARF_INT_ALL_3 events and clear any latched status on Nord in
> > qcom_pcie_host_init(), after ops->post_init() and before PERST# is
> > deasserted, so the mask is in place before the endpoint can send DRS.
> > PARF_INT_ALL_3_MASK is reset along with the controller core, so doing
> > it in qcom_pcie_host_init() covers every path that resets the core:
> > probe (before the global IRQ is requested), qcom_pcie_reset_root_port(),
> > and system resume through dw_pcie_resume_noirq().
> > 
> > Fixes: f75d2d64fff1 ("PCI: qcom: Add Nord PCIe controller support")
> 
> Since f75d2d64fff1 is still queued and hasn't been merged upstream
> yet, would you object to squashing this fix into that commit,

Not at all. Feel free to squash, Bjorn!

> so
> there's no bisection hole, nobody will trip over this tight loop, and
> it's one less thing to backport?

Sure, it makes sense!

Shawn
