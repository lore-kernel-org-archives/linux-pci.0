Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291333;
	b=rBazBFNQGcOaUcalxSYjRBIleWJptMKvOX8sox+7v/qglx6euLYRcnBzFjcZ6JKbdDkt
	 KSBKIbMhzdYOTUbe6/NytP8Uja+9lyfqYAiPvzqNQ3f3dXaN9rLIdi6DjEOPYx6mxhKp6
	 O+U0vEynXcc0LUGfxQeIL7m18/p39lZUtWnbAVQryEahsaO+BPtvlilDpmzyuKt7IX1Wy
	 EYrUf7thFlo6JCEE83ICMjrnkfvOpwBK5xNi88kQjf8mXiayAG66nqNyEA10TqgXfgpFe
	 tRprRColeEfdF/VEWnRxmq235IJT9/J3DnhEOoBeQPz+uDIcTjQgVbesyXig8ZcSkvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4kQSoTKXQMZgQuU8SycHkx1p3QEj9+rogeaPyAp1lk8=;
	b=VfUbP6GoVzRXFf+GGYcx1PshI91gwHBGvMerzlGiN1wFxGO/s9nNySVisLX7CAzH5wlD
	 IFQMAwOPCJ6UsYOHc/m8nBxduZtvhLAcqIKeFXBDE+YaNJPa/idaKop5QKemVHoJdQuWR
	 CmUxotHaESp1N3FEZi3VkUTXweA8I4TnaTJkxDnV2DD/C2CiK9gB1nsB6YSCN2Zd6ibvt
	 SJpfzDafseEsJJAnaujG4Q5jW5kB1neXzcoMlZb9Nja5rBeel3ddCLxBK6iC/kD66/K1H
	 6nDnFHYGEECo30o13cbw2lnUpan+kL8ZeWdxEyQAz4ZkYVnJtx1motDEe04/K8X2WMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQaZkcMc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Xjp8F/d1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188C3606A32C
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 09:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 188C3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQaZkcMc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xjp8F/d1
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kAi32838494
	for <linux-pci@vger.kernel.org>; Thu, 3 Dec 2026 09:48:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4kQSoTKXQMZgQuU8SycHkx1p3QEj9+rogeaPyAp1lk8=; b=SQaZkcMcnnSP7TSg
	GaXJT2OfkiDzDvLDKLSO75xJDtq3HSoC5DPyewcau71xkpM/lFOMgYtrqLGvnu6p
	11UYijG2f/rLPbXyBONxT+w2IkD4jJ9CM8FnSBuVEO8VQ1qaQzWAZQ16mf2sidJt
	/3YvpZhWfKaG/E+6zkGIIm8n9qe51oZdqzImC3EkHhKaAWi8yBQtKRk+zepgfA9o
	I3EpEMctQM7+6JHkGhspWmTjnZh7yyAM6GmVDxjETCyRSM+4/DifoeBueIC05o0l
	Qc6v2Fcnu4G0lfWmjwrpOzuE02CQr57+MJcMHO3RjENE6QWSL2T2vgHMN0qrw1VG
	4+Jvdg==
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y795k9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Thu, 03 Dec 2026 09:48:51 +0000 (GMT)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71be386bb06so785611eaf.1
        for <linux-pci@vger.kernel.org>; Thu, 03 Dec 2026 01:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796291331; x=1796896131; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4kQSoTKXQMZgQuU8SycHkx1p3QEj9+rogeaPyAp1lk8=;
        b=Xjp8F/d1FopRylvEcmiPkiqzwoi5eMakezSGf7knbVyaMzu8jXw5+gk/SsYkOXBaLq
         Sj85x94D4CqVjASHjase77JFsc0FBasrApwLlsWnw+5P9jO/sIRNB4znAWp1qs+zsjU2
         rmSDYOIAiuoNTQ4m1rpZNcGmjEIx1GNAI+n9QT/RjVBHHwWQdREilxw5c418kqIN1Z7b
         j1x7MJzN6Cd1wCTDAE4ganzUrlyGYFBs9BOY3r8QMp3JBI532lIFsvgBw+RMwsnrnHW7
         DSGvY7vsD77d2xTcq9CeuwvL1230QszzpY5oZBdFG+BQaFBvqhkt2V1lX9XRHXCqL8eT
         1V0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291331; x=1796896131;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4kQSoTKXQMZgQuU8SycHkx1p3QEj9+rogeaPyAp1lk8=;
        b=1bGFhR49ZDDUiqnr+bIDlgtIoMTxFUl2VjhZL83M8Z9p6LzddoQFgoeSFNIyKxsB0p
         gHo1N5neZ/u5WTBC9sHoNOzJCCCv3LeVDShvMhQ/XFp0aXL0XPbzIoM+X1OWQ7u0MCjK
         a3wDk+DAEmx6X9kDctbpHN/VvbeuXV4/HwhUzAqcWyXnfGIULbK4UW1aYDr4OX1iAIe2
         7JojtSXluMnDvJUF7+e9nhndsNfnfXeS2BYk240hhOmDd9t4nj0EEURQQR1CWar5Klj8
         +tPb9k+iLoX4cm1yoe6cttOf8PH2W/B6HeLwy+57IY5+6xCFf+r5kvfpkAXTQwb/JkDN
         aUrg==
X-Forwarded-Encrypted: i=1; AL+hErG52lbJJV4TUEIlz+Ojp4cvNr1QoeFD/T9qnWFN9H89YGg+yLuSyczRSR6Dbb9EYfEOd8TMNWYqEeY=@vger.kernel.org
X-Gm-Message-State: APuU4Z96LFfIQWxxEvTGz3axEaI2O8A5hfA4d8NjaNyLiorB2LeMg6RK
	cq4JVXhI2R2CsBfw2FH2VlTV0Tg/GSHLDCeHp3z7sn1idpISOE6REX1fMe8lE/S7OdPDSujGhzY
	KoNFkytkgF7KxoatwgLib/XtuUSdkIrzNK75/9kgmvnkt0tHMiFgpONrof3MrEFQ=
X-Gm-Gg: AZFdTZd43lkgAdQbQn5kQM+WaOut3vJgMsm9OFTeXZXG/eTJfxv/Cw+946yLKyEvm/N
	D0uH0OmExIB9/CGGdNlBCbm2Sq2/OpWE8z47eNblx5Bt/31zFl+SEkTcKPqQWKLLMUjewgzSbJb
	FbcJD+oXtH3jEjhWR9dvS38qNYFOHBzxrhiNtqguoHolIFmtyv+mM0u52YEWZ7zHxdCUuXLhm5r
	Od3A4u6bUi+BEooWnw20JLqEsUY2wNu/lwmPKMm7kqIykjB2mtlmcckePtu1QWllliM+f4mV7RQ
	qszh1zuC5/kTr1/km0AypreO41q7vmYDB83XlynClXxzJ7s0u3K/lIQJfNr7hMlgnEFxW7H+xav
	IS8x3RupGYv406eXq8GAZezEGL3nJtvRoVx3G+ZG8QAWwkjbyImuIZHBalDev9nWnwdWvUbKlCA
	plFGNJbm4xUwJnS7rivQ==
X-Received: by 2002:a05:6820:80a:b0:71b:81a5:8bad with SMTP id 006d021491bc7-71b81a590dbmr23836188eaf.87.1796291331007;
        Thu, 03 Dec 2026 01:48:51 -0800 (PST)
X-Received: by 2002:a05:6820:80a:b0:71b:81a5:8bad with SMTP id 006d021491bc7-71b81a590dbmr23836006eaf.87.1796291323092;
        Thu, 03 Dec 2026 01:48:43 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631682200esm30784666a34.2.2026.12.03.01.48.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:48:42 -0800 (PST)
Date: Thu, 3 Dec 2026 01:48:39 -0800
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Lukas Wunner <lukas@wunner.de>, Will Deacon <will@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof Wilczy??ski <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Nirmal Patel <nirmal.patel@linux.intel.com>,
        Jonathan Derrick <jonathan.derrick@linux.dev>,
        Frank Li <Frank.Li@nxp.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH RFC v2] PCI: pciehp: Fix AB-BA deadlocks between
 reset_lock, pci_rescan_remove_lock and pci_slot_mutex
Message-ID: <axE69w6N+lIfM0wZ@hu-qianyu-lv.qualcomm.com>
References: <20261126-fix_deadlock_1126-v2-1-c0ed50bc7b04@oss.qualcomm.com>
 <awyT2eWWL12bLxcH@wunner.de>
 <237a9b5170ecbda43074cfb07b3eb04458dc1b9d.camel@bootlin.com>
 <aw6clF7BdEESiMHc@wunner.de>
 <4c2839a6fb889d0b66d6b6da03a74bce85849ab6.camel@bootlin.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4c2839a6fb889d0b66d6b6da03a74bce85849ab6.camel@bootlin.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfX219Y60lEcpQ2
 ooB7kz65FJqimqfKhVvG/tKxl5LXha1K6twtLL/QymuX1cVlX9rRFthfTl37+iQ4+03kH7mdzLw
 ezwuB2oiJwZNU+u6JTZPqirXSy/lS94UvbczG6MSHNpqmhLAIB9n44XHbIZSZR1IfitnR1IADdr
 u4+sedUqUyTJ3RnlKrfbGfJ32lshhrjqMOKDnYZA8sByqtCaBKM+dsroe+M+gpO4MHJbR6uxKPT
 RAOITkCywWLoDZOiRM8yaQPPUs9OgWEHk5P4ec6ZKTscR8Mo1WhLF/UzOHqW2jcYBVBCXYQXvul
 o4CJbsbrt4wsCqSVsFR0GILFJwimq0YHPSx+6am2Eyt/PgZ4QVcrBx32CI/4lBcTgkzgTe+Xdk9
 GTIL8Z8WITuYtJ4vCnV8CjW3O1GyyCushUeFEfOkJOKgRN+1IQjo3FEA1HH0++pOjbLBUIkUhtm
 FjGfop/eE3teTtw7WAA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfXyF4qANerb3jq
 c+2xzLok+tRgBymN3MQhdlfOQJ3Pg7uOYtyahbXxhz44bZelCIBSCvSMl4/u9zaYh9r6uwACb7E
 pQITlYeq7pjS11ZcGsa4jQ4V7G/be3k=
X-Proofpoint-ORIG-GUID: HQj2WI7q1MCe_MlYAKvH5TPHuL--TxwQ
X-Proofpoint-GUID: HQj2WI7q1MCe_MlYAKvH5TPHuL--TxwQ
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b113b03 cx=c_pps
 a=V4L7fE8DliODT/OoDI2WOg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4xUZYcEH8nrxTIL8ZX4A:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=WZGXeFmKUf7gPmL3hEjn:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030038

On Tue, Dec 01, 2026 at 11:50:15AM +0100, Paul Cercueil wrote:
> Le mardi 01 décembre 2026 à 11:08 +0100, Lukas Wunner a écrit :
> > On Tue, Dec 01, 2026 at 10:08:18AM +0100, Paul Cercueil wrote:
> > > Le dimanche 29 novembre 2026 à 22:06 +0100, Lukas Wunner a écrit :
> > > > Why is it necessary to lock rescan/remove for a reset?
> > > > This looks wrong.  I suggest removing pci_lock_rescan_remove()
> > > > from pci_host_reset_root_port().
> > > 
> > > Manivannan said in the v7's cover letter:
> > > https://lore.kernel.org/linux-pci/20260310-pci-port-reset-v7-0-9dd00ccc25ab@oss.qualcomm.com/
> > > 
> > > "Added pci_{lock/unlock}_rescan_remove() to guard pci_bus_error_reset() as
> > > the
> > > device could be removed in-between due to Native hotplug interrupt."
> > > 
> > > On the pciehp side,
> > > 
> > > pciehp_unconfigure_device()
> > >   pci_lock_rescan_remove()
> > >   pci_stop_and_remove_bus_device()
> > >     pci_remove_bus_device()
> > >       pci_destroy_dev()
> > > 
> > > So if you don't get the unscan lock in the reset path, which can happen in
> > > parallel, you risk a use-after-free.
> > 
> > The proper approach to avoid a use after free is to acquire a reference
> > on the pci_dev which is at risk of being removed in parallel.
> > 
> > E.g. in drivers/pci/pcie/aer.c, add_error_device() acquires a reference
> > on the error-reporting device and that reference is released in
> > aer_process_err_devices().
> > 
> > It's unclear to me which device you expect to be removed in parallel:
> > The Root Port?  That can't happen via pciehp.  The Root Port sits at
> > the top of the hierarchy, there's no hotplug-capable port above it
> > which pciehp could bind to.
> > 
> > I guess the Root Port could be removed if the user exercises the "remove"
> > attribute in sysfs.  But again, the right way to protect against that is
> > to acquire a reference on the Root Port.
> 
> Yes, I agree. I was just trying to show why the pci_lock_rescan_remove() was
> used there, I am not arguing that it was the best solution.
> 
> > But maybe I'm missing something and you want to protect a different device
> > than the Root Port against removal?
> > 
> > I've gone through the review feedback to v6 of Mani's series and I don't
> > see anyone reporting a use-after-free, so it's unclear to me why the
> > pci_lock_rescan_remove() was added in v7.
> 
> I'll send a patch to change it to a reference grab.
>

Add a reference alone doesn't cover the traversal: pci_destroy_dev() does
list_del(&dev->bus_list), poisoning the field list_for_each_entry()
follows to advance.  So the iterator can still land on LIST_POISON1 with
every pci_dev pinned.

None of the walks in the reset paths holds pci_bus_sem, eg. __pci_bus_lock
and pci_bus_resettable.

- Qiang Yu
