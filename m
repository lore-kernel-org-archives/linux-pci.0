Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482212;
	b=DB1mB6oiF2Kqwhf++Uu0eO+zt71dUuxwk4S/D9vhqMBDEhGqoSGKzPea7i8a5zyxpcS/
	 wN3oOX3ABSYCA8ZcSQIk/7bPbGR3SgUtVsBUwfd+H9YhPk4sQvaPql9X0nbip1OqbaHUT
	 /orswoqiYmNlQn6NBBEcQZS2O7A+ekKfzApdOmk0FL7sPsjgMw5E3taazWdyXS2nuncl3
	 G4dZlSf+vlnfn7JS+hNFENrfNqLo4pPKPkpOu+0EOUmk2pOLTzCHjL7hU0S9nruJhQjZf
	 I3XSywW0ufCXh83ruuFq8GKAmsb6qI3KQopIqafK3pAJJlUBodvnA50qxFultmu2oVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482212;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uLQxKDXEv9vBMq/X8KLACBTtKX4mCZ6y+riGpgLQgb0=;
	b=YSCYcAJJBTxyEnJHYUC2kjQaa8gP4wPlxak20GH79tHUg8oMTppfdDJId6ReKiGX51qH
	 n8IkGXi62OeAD9LCgfReNw/s7VFIJUEgDONuJP1V3lhd7ayXxgv6P8H6+Col1GL7WEruG
	 7PHTwV/007cirXH3bGfkscIeuzKY31NUWi5aTckrbNKMeb8Gx2kZVqjpBVbuyttw9e2si
	 k8kn0U+EAN9a/VnvhZYJqxVbcRW4/iZtdFcqhnxAUul0bA/DhKpWJjo0QN1ym1iZYPIEr
	 vCDbhsce255DILyLalzQaU/h3+JGOMfk3j9P2tmIWFC/yP7p56nKdJAaJ3JH8Jn/Vwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=essSMrtH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GIPCilSo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 639AC606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 04:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 639AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=essSMrtH;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GIPCilSo
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bN341452030
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 04:36:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uLQxKDXEv9vBMq/X8KLACBTtKX4mCZ6y+riGpgLQgb0=; b=essSMrtHbKuORHoL
	MDhtzOUV53+EtnvY5vvsPsWhw7QT/Puwn6XcTahqz95ZVHKiPFvUGmFjSNC30vU2
	uJ2a42Ww+2cuv1cZDIGo3KkwpPzBKhTTZ2tEZiOoiQXWD6px1cOV4f5TH/GX9xMA
	8VgIHFDkjYASOvMNPYJeGSilE9GCTlRkWbEehWPXqXIsjJJO6lU/mGfXF/ur7O2k
	w7qiD0xiH4BYAo6d5chyniO2If3DoxRGnhyyW8aWBgVWOnq8RtNR5JgiFIPRM7HP
	3TyaPJfz2b44TNvPWdrF4LO0VHnDG20o1UDgH833P52gmJlVXpAxVLCeHsQJjGT5
	7qGY+Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbjeny-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 04:36:51 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so359960a91.1
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 20:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797482210; x=1798087010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uLQxKDXEv9vBMq/X8KLACBTtKX4mCZ6y+riGpgLQgb0=;
        b=GIPCilSoGLpBKQaKoYuLl+qJXo3Xc5rCC2OeAl94Vt+IwJPO5WgjO0KodsOPS80WE+
         6JVelXvmppFOT/qjRWt9AxMbbKXgdtaVlSt9FR4hSGRrGUrxJbvJ9h7dZIGOOawiJmAp
         n/G4tSjqOjLYw01lubFIuPeydn+fJ7du7DMPy1X94sZfMFdLFKQ0yteb99ukDjzrZPy+
         3/zPNHIWXsxv19jb1hPyPfJhWX5CTcN7Ql/rSYiX2aEquO5cMztYSUM4Cz7m8wux6wmk
         pTF03mvCnXB/8ZGJktijAhw1AC6hh/n8uqQ9JT/KMk5FAvGsR/ItXnnmFmxDHUMexGU+
         j+vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482210; x=1798087010;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uLQxKDXEv9vBMq/X8KLACBTtKX4mCZ6y+riGpgLQgb0=;
        b=iEVSBLKb8w9TH3miQnaAcgmH/8MoVPWzZxZ5WYTGO6AB2JOE3SwhqGJf7evUfBGeXU
         sI0QKY1pKdViRBRSSXHlZDzpNI9eJOiYJf1wBNWSovY3nmVsFle7TGsvmMl7gsvmHWQG
         Sq5NFvrSiwDjgbYzgFR57/dQ5UoYjwuSfVK3eCSzE577T3ttXe8lqHzeMrK60SoimVRK
         zZXfR/7uHiddux0xkB3R277fskGdtv0kewUdRwUiGjGwLVJTuaJBMUKIdovOCvFZZsuq
         Q+IDo3Mcxaanx9k34cssbqjHUJP1lHmQtUIr4qL9N/IZQ+adusG7eUhgdAzJowjrOgTy
         COrQ==
X-Gm-Message-State: AB4q+uHp38xqIosnL8pLqzd6w7Xpmx3/7lLZlrxpiv3MXuCVScX01rw+
	RDISjONCzD+5BVvVdszrGyTbln0cbKUOfk/PIkO2NVq7SBqC8cdiOs12znyuh7fstugXrLpscs5
	hzq2sGllvwwnekD9MR3hYoB4LSKYo2wTxqFmFXPv5HTcb5gGjjsH2mzssjkajgCgAUWRnZPE=
X-Gm-Gg: AZFdTZeugjRa2WsGTLFOScjnMtrtjtYUp6UVkvY/oEt0dhyTOHT5aQqCrXDQn7OpSq6
	6sMcKC7xFFmT48DIlpAAIUA/oY0aDKENoWX9XT2RJdSBGkPC0Kc5CUEz1bVndoYjOehn3cI1zQY
	mVdNMvTef7VFSKchrcy9CYVqV5C97mEqrlnipWqv5DIXTBfSilNQm0OD/emkn94SnDnXfxZ/+7x
	daxWCx8+PeKmKV75CGMoLKe+oUtXzfHeB5mEpwg8Rr0bbZ9aIeAPfqufFb78+W2/G4yJg7lkRsv
	ixFyunVFY9ardHFochkCjsKEhaWe/E1Md1EIXoM3pgLDmTmVRKwzrOT7y6Wgf/tKnIi6PjUTxKW
	dvHv1CqYRXAJbq0XcYZJTuk/cipF/PiAJXrGmxZBCi8BPj39F8NMyGjaWR4X04Xbur+hc2aH5QU
	t9/MTf1YcnJ1kEtsAXaQ==
X-Received: by 2002:a17:90b:2dc3:b0:3b8:ba9b:d4ce with SMTP id 98e67ed59e1d1-3b97001d951mr381333a91.58.1797482210129;
        Wed, 16 Dec 2026 20:36:50 -0800 (PST)
X-Received: by 2002:a17:90b:2dc3:b0:3b8:ba9b:d4ce with SMTP id 98e67ed59e1d1-3b97001d951mr381318a91.58.1797482209623;
        Wed, 16 Dec 2026 20:36:49 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm14197600a91.6.2026.12.16.20.36.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 20:36:49 -0800 (PST)
Message-ID: <aab60e22-46bb-42d4-9d6f-80417a1e1cd2@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:06:46 +0530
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
Subject: Re: [PATCH v2] PCI: rockchip-host: Fix hibernation with endpoints in
 D0
To: Igor Velkov <iav@iav.lv>
Cc: linux-pci@vger.kernel.org
References: <20261211-b4-rockchip-pcie-hib-v2-1-22ec8411a23b@iav.lv>
 <4da56019-c0c9-4e2c-a365-e4ecabf1ac45@oss.qualcomm.com>
 <20261216-203601-re-fb0395c0@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261216-203601-re-fb0395c0@iav.lv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: cwRik0vxNiQxg3K8X6Zssixi9p31JWvC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNyBTYWx0ZWRfX2FyiDsmM30/Q
 HhQDl5OM//rDOGzKlH89VLsbIZtYyVO42eTFRLIjREr4xH3Yp29RAG+8KOuguZYMW/yEfH70v2K
 bzQ6Kx6O+H9ZbaldWpRM8yVV9ON4dI0=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b2366e3 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=Voq9KbNEHqn6v3obbhgA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: cwRik0vxNiQxg3K8X6Zssixi9p31JWvC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNyBTYWx0ZWRfX9YSZ5jQ5MGT4
 f8fCc7m1iex7nMXILG+YeN8KYzkcSfaJBL+i663a6IBha78Ku92Ym5oAUh+zthWdIeQzJDIo4qe
 Eh+TmaYrWxqAyTlaLpqZEHZKBBj292klZ8XfdIAunTlMp3M5vDtVabiRx191BE4RsAiSJK27iLC
 0vpT+xlIX/cv9qc3B/liD9Ku5tMYfcQU5SOvk3nYU2suhgiqxggztZLtwDtajxC4O4I3RsAWwkG
 CevIDOLQEhoCtysODlZ9IUEZuBYM7cC+EtWsljLQgl50bPd7BTtq/nBK66YWFdzxlXJtJCbzHuo
 2RALHtR9mkYF4DRLUHD3+MWHA16k9QovCZb31ZpeyfgzYeCOJmwy+hyfVE8DgLDSw5e5tSd57qv
 TImLXzeEnuurxzUU2eMuP03B4H/PZUpTJxT+EoS2BtTkTg/XdVMsNbdSptuFRC46hQrwpY+BekS
 7vDB3/BhCgOnE4ZVeUw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170017



On 12/17/2026 12:21 AM, Igor Velkov wrote:
> On Wed, Dec 16, 2026 at 15:02 +0530, Krishna Chaitanya Chundru wrote:
>> In hibernation case why can't we force device in to D3cold even when endpoint
>> is in D0.
> The PCI core does not put the endpoints into a low-power state on freeze
> (pci_pm_freeze_noirq()), and thaw follows right away to write the image,
> possibly to a disk behind this port; on Kobol Helios64 all SATA ports
> are behind it. With the JMB585 there in D0 the link did not enter L2
> after PME_Turn_Off, so powering the port down at freeze drops the link
> from L0 just before the image is written.
why can't we register with poweroff_noirq and keep device in D3cold after
image is written?
>
> After the image is written the system powers off; on restore,
> restore_noirq powers the port down without checking the endpoint state
> and brings it up as on resume.
>
>> if we left the device in D0 as part of suspend, endpoint may still try to
>> access host and can crash,
> suspend_noirq returns before it touches the controller, so while the
> port stays up the controller keeps its power and clocks. Firmware
> suspend powers the port down as before. The restore teardown is the
> exception; v3 keeps the chained INTx interrupt off across it.
>
>> and in certain cases link itself might not come in
>> resume.
> If the port stayed up, resume_noirq returns early and the link is not
> trained again. With the NVMe left in D0 under ASPM L1, 5 of 5
> s2idle cycles resumed without an NVMe reset and the NVMe was readable
> after each.
Then why do we need to powerdown phy, clks etc and bring it back on
resume/restore ?

- Krishna Chaitanya.
>
> Igor

