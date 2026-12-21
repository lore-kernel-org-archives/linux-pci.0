Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823772;
	b=4qOxQZV/YbkRmLW05VtCW3eHw07OImlZTm4w8GX0jk64PEKWrCdX+LXHAgzEYab2a8mD
	 r9UvntTf+UEjQkN5Bl3837M+jfdeCWa2mxMR/21mKk4F5YXBfRnXzDx/cjlx4PLz6JiqH
	 2rF0B/puXjEGMxiQb7Waid69FWGNJX+lPLOvxDylgPhnaZVMN8qwPJvI/tcb3MXwyOsSl
	 HwGKaJdGmPTNR6AyL9L/ygaWpH2Oz6TdsI3buQk7zOvTbpnDgJw1ecQ3gCnmhd0yFn5Wb
	 /+iG/0DeJlr7rjaqp1ToV4JYS/NRIUiPdA8omZBouja5xc9FOqfCnbjq5v/+xABOGhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823772;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=;
	b=2/91sU8k/F4bjFitMD+JXhPU503yeawj9UyDBysdYrlD3I0Ic8csvcEkWbKnJ8NCWNZr
	 ayV5s7VfKf7GqGjMc8LmczAlE4r6SfwjbvDJTFVTw6cMzLNfhN3GrSHg4JlQdfwbuh6s9
	 EKVBQuggOh7UH8xwMUx2rjjFL3ISqW48Z7K9gv5lk4qvL1/haaOQEwfVppbKNy4eR51bX
	 MfN6qSmX/1s2c6AEcC+0xt0hiushwu1zyAVONZvBTDfNt6gT2Gh0uRlMYqdrOI1cNeyNh
	 pQ312ZN5nxOtYlLyPYeW3OBopw1q9mBobcM8InNpV4dzMG2cKw4Ggn+8/dkgSQN7H2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lf1FEDj+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SNHB5FIl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A081A606A334
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 03:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A081A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lf1FEDj+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SNHB5FIl
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v4C41880247
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 03:29:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=; b=Lf1FEDj+2qclMp0K
	52KMLKXOCXR86swf+7ncyL+bts64ZYimfvAyd0NggIbB7HgC/36Ohci9RhhVmPU3
	YPB3XPh+lGMa8OAwg3rMUgC4Rn4EWpf0lSPFZkHY8gTFa2mhBxgEJjK/ABt4EEVH
	F7C4zab2kWHiw3CFbwJkh7dwSMlzmgHuB6h8Od+kf8/8+DbV5Ak/LieREztgtSd5
	QxKt8kzWUB8lMGbC9MkvpMKtJPEHYWr/nTwMiTTTdilMr0fYSqdOlDcaBwbnhrVV
	bX15vtshnCaHBQexjiBLyh7PjlpUD69eX2tfKRp0Sh5gX2vz5XQpRc4QPsS8Z2rf
	DaTg5g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6mkpn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 03:29:30 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9618804bdso3672743a91.3
        for <linux-pci@vger.kernel.org>; Sun, 20 Dec 2026 19:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797823769; x=1798428569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=;
        b=SNHB5FIl95b0dnIX+VlOUeTCokVqIcAMmAoqbCwPzTJCHXpPkCVMDcr4i7cehRPGNs
         Zu6YTT2tUxCGE8Mn7g80KhfpOLmfIDdPxBWmGsKVzpfNSYeGmmurhdTwsZxzEJi9GQra
         DiQ0EZY81XGNStENpndasgSesdCq4x8uBDneTLMepF2mNa7/x0tDcduYyxz8g1sAlJAS
         tr7RxiD43+K7EqK+O2Hyu/v2WRuMOorCF5V3jHOokTwFTj/hyPokOBxPS6cMbxqlNa/V
         AvtqRE8D2TEs+sxyNXzDkzbf8Ct8jnvaSyLBJpFT51eMQE0s6Ig7jpxK9+8jDCQQrWli
         j0/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823769; x=1798428569;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=;
        b=myPtf1nTERHUxHGyx/7R7j4XUqNSr0YYmJfjZsx9fcpaBDmje+oVYYqLtFZVRvXjWw
         ccPU5qWyCbEZsdqAFATa5L+7+v/iy2uMS4HIGLJctBe9kGkaEM1/RyLA4Naa6p2xpesj
         LOmivEtGS3S52QuOLBXsfNxEKVOGOK3DMN9VgD02MtksLSQSb59c4j4wvdYYe2l2kmWS
         ywafaKYdssEfD2MEkTahW12lWodWy//rEyaK0/afwkz69Pyh059j178O9fDtlDkyF1Kv
         OsaUBQfccEwjSQQHoo1fe0Dmg+vyD1U9qZwt5lQh/4V/B6idP8htCiuyJIbB/uU+5xop
         f29A==
X-Forwarded-Encrypted: i=1; AL+hErHIHBD68Km3FydAn1e/mxTMGRkml1/94MiCZnwFhF2epcGrNgrRR8OwFC6cK9L9STGP+JFgB6cbcu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6GmehoxPRIRsmAyKsVTUTcMihfWGx+BQs6XodI/9mRVNdKI4R
	0uGsIlK718gCCsGGtblyLTCKaIZMWIYsiapU9eGUEIHPZVvU1KynmN51Mvwx3IzM45T1IzZz2Au
	zXbq0k8icB4q8/g+O/7B0fz2U3zbOfHPrhe8w9o63/766HG3LZLiLngNOGS8LHuU=
X-Gm-Gg: AZFdTZdQkEokvqyJh+CqTqFLRWoFon+WttECqbNCE8IEsyf3dfaxe/FytRR3TC9DalB
	0H/HX3WRqIK2h2ibsJ44YZWHaFIN5rARV2nM95UnZ1RSqbWVKtP227Y4/mtJvMPGkNsLpkfaDqO
	AjXB+bqSJcBNmAz/9VCrj6VPz35BTaUnq+s0RF9QiJbtK4SkOIGuaxejNm4i85CJm4Vc3CUeGJ0
	OGVXdHJcoq6HL7tUJ8EpmtUtEEcOFXCk7MXh/OjBfPrXzFf9tYDbuPDCQxcfY7N8hBDfkUKXgVK
	3fRWM2HCbIfbLAysbL6v2GGCGOTwxdZKqPa4ZhASD/4ikxmX9/jCBjIsQmb4JnZX1s4QG9lhQLS
	0/uTTkZE+SYudqF8TEkbX13rmfR+Dhm8DL8BXem0kSde+dMS0X6BcXNGxNUlJlO8E2Yifs6faJv
	dvZXouY0GVTd82dIg/OA==
X-Received: by 2002:a17:90b:5107:b0:3b5:32db:12d with SMTP id 98e67ed59e1d1-3b9b3a97c09mr4021515a91.16.1797823769374;
        Sun, 20 Dec 2026 19:29:29 -0800 (PST)
X-Received: by 2002:a17:90b:5107:b0:3b5:32db:12d with SMTP id 98e67ed59e1d1-3b9b3a97c09mr4021496a91.16.1797823768884;
        Sun, 20 Dec 2026 19:29:28 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm1136009a91.3.2026.12.20.19.29.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 19:29:28 -0800 (PST)
Message-ID: <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 08:59:21 +0530
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Ryan Brue <ryanbrue.dev@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Priyank Rathod <rathodpriyank@google.com>
Cc: Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>,
        Lyude Paul <lyude.paul@maintainer.cc>,
        "Derek J. Clark" <derekjohn.clark@gmail.com>,
        Mark Pearson <mpearson-lenovo@squebb.ca>,
        Timur Tabi <ttabi@nvidia.com>, John Hubbard <jhubbard@nvidia.com>,
        linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
        stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
 <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwOSBTYWx0ZWRfX07unaQ3HnPN9
 TSSxFC7zuoXcdWs8IP3g5rcCWWLtrD3dZFusADMFft1wETid3VrEao935tJRB7EFbeBJu16iig0
 hDNyrUBbzBrJcOdYvK/ud6KbWMXnuegwcC7ygA94NMaDIeHWDBctGNLxX1MlF59A7H7osZyJ7CJ
 JMRotdUhdnRbhKCSvp7K2gkVGKyrHhb2RSIzTzyAa2U1KwvVy39s5XnWLaMAyG30u+lOUYdoaUs
 eHpnGOqtckU3Y4uJI8A092NvJGeVXFstqdHjezIgl1Nifz+IjGzSIp19/4ovnOPaqyv11yzXipz
 YEzQTQsKAn/ix6De1prLkWzzpKkEQvP/RDihmE23zEQZ/iDRqjvjcdD9LRldaKyQX2iv4kN/PyP
 iDtUoq3i66b7FlcYzAo4KFvCCuePNs9Gk7Wm1TDX0PPonGyJm8R2V3rZi/j8kLvBbm46zXmaBSu
 20bBMCxhIrM4WvKuj8Q==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b289d1a cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=yoSAFr9Fk3RZ6z5cpnEA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: REbDi3fHntzLrHofqr_TibEjfCUdxNhO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwOSBTYWx0ZWRfX3tLa17FIBiXC
 d1nPQDLjLncc41wiw1ODXNLdvfIug/ERDsX3/D94ilQKwzvnYsDAH5rRT+6YTx6ZSceJrdP3GN4
 vNJCO6OQPpGQIZ8bo1NNHBsTLrN6OeE=
X-Proofpoint-ORIG-GUID: REbDi3fHntzLrHofqr_TibEjfCUdxNhO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210009



On 12/18/2026 11:07 PM, Ryan Brue wrote:
> Hi Krishna and Priyank,
>
> Thank you both for the reviews. Since you're suggesting different
> directions, I'm not sure which one to take. I'd like to hear the
> maintainers' preference before sending a v3.
>
> I tried Krishna's suggestion, and added a DECLARE_PCI_FIXUP_RESUME quirk for
> the AMD Phoenix GPP Bridge [1022:14ed]. It clears PMEs that have the port's
> Requester ID, and waits while PME Pending is set (bounded), and leaves any
> other PME to the PME driver. On my 16APH8 this does fix the problem, the
> dGPU stays in D3cold, including across s2idle. When the fixup runs, Root
> Status already reads 00030009 (the stale PME plus another one pending), and
> it clears both.
>
> Priyank's concerns about the quirk are fair. It would apply to every system
> with that Root Port, and it doesn't synchronize with data->lock. The port
> only uses its own Requester ID for its own PMEs, and it's resuming anyway.
> So on other systems, clearing one costs at most that wakeup's accounting.
> The race would have to have a real PME queued behind a stale one at the
> moment of resume, and that PME would only be delayed until the device sends
> it again.
If we do it on the PME driver, then you are adding this code for all the PCIe
vendors, if you find some problem in quirks logic try to fix that.
>
> The alternative is to fix it in the PME driver under data->lock and give
> anything other than the stale PME to the work item, as Priyank suggested.
> That's close to what v1 did, and covering the suspend interactions there (a
> runtime PM reference, flushing on system suspend) made it noticeably more
> complex.
>
> The alternative is to fix it in the PME driver under data->lock
>
> I'd like Bjorn and Rafael's input if possible. Would you prefer the quirk or
> a fix in the PME driver?
If this is generic problem it should be in the PME driver, but it is a problem
to your specific platform, so it should go to quirks only.

- Krishna Chaitanya.
>
> On the pme_poll: as Priyank said, it polls the PMCSR of the devices below
> the port, so it wouldn't clear Root Status.
what is stopping us to clear root status with the help of quirk
>
> Thanks for the probe() note Priyank, I'll fix it if the fix ends up in the
> PME driver.
>
> Best Regards,
> Ryan Brue

