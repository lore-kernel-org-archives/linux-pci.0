Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497519;
	b=VK1YruaN29rykDU/eoQfBGDTGUbWDov6PZqwdpGA7tx0fg8azTS67xHTidzNuO+XKNFh
	 mFelWXVTT4kscCCo68solGyNzISKng91T6RPS+odonsbX/U4hvNGJeocTfyzHzc1EVDFy
	 vJkEValtTsHuwxIrTmvPoEiFe931GgElo7ik5HV/ys3/phHNEjTZdeDq1QYFwuUHmSBPk
	 Kwl0fCD6+8ucbVFMcYyp6oSWxKNtGQERLsJUcmpJ1jAbp8aLo3NwgeEM/j5HGu4fPnPWd
	 DtX5bWzaDeGk2wdzX5G7uAHHxtUWvezBnCN9FREw2pF/kO5W9OfgT86da4adzK4yQbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MU0mg9eulO3LIpArCENGqFytp9P2vN7fwXXr4xnCfY4=;
	b=2V2wujJDvECHYxs05jCX6x6JddvMKkVB23kX7zKYaBc7pTQhGjLczq1Ss1mm2Qv0ul6K
	 XnMH3xTzjV7e+cthA7ZlkhqGUT8gXgwNY6CbYUELFrtSmhDyiN1F4OSqYnNSi0K8qoa6n
	 ihtg5ZXtiAkEneMCtFvG9vsqYOLrpbj1ZGD7S1QU7ufsYOPRXr6sIfVGCdFcWd451ECB2
	 go+WZHajTCMe5drpNJgtXVKDHxP/Scugerqedj0l209as7b04iRQ+2DYS30ABn4dCCrGC
	 7qBJQk5fRU5pvd4E/2ducAdWbpuNWFmgDVdEB1gTUzTwqLlvD36Vx+ebPH6C/W51Iwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhpuIs3y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N4Jlod+Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE29606A33D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 08:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE29606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhpuIs3y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N4Jlod+Y
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c4Wr806689
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 08:51:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MU0mg9eulO3LIpArCENGqFytp9P2vN7fwXXr4xnCfY4=; b=lhpuIs3yEDtq8zVU
	HbfU65OoQC6WjSTaM/W/Wfbqh9+3rXwCkJAZFnsDBBa4rgE/JysaBnaLurjjYluE
	yoMzJ5z3udHDONpx0tDMrSMUXO0hwfso0TMl8emKrK7OfFK6cdHfLOrzyAWm3UB4
	vRjQ2kRtTq3nYEE7CPrlEBRIJQk8aD+IzsmH1yp5Q2trpSM235nGGME/e3xpLin9
	8uWfClU9i+Su4T6dpnoPeiP4pfFc89PoRAFWhjfAs8x3T0rk5xlgIuwrvmI60S1X
	UORguzwsqC0I6g2O6pqhb2nAYleCZMBptCRwZZBRRva6A6bwMV/Jp+EExnIY3dAF
	cUVGlA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cv55v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 08:51:55 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so523284a91.3
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 00:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797497515; x=1798102315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MU0mg9eulO3LIpArCENGqFytp9P2vN7fwXXr4xnCfY4=;
        b=N4Jlod+Y3MkUcj3zpBnRG8zyZioAH9NGx7ZAxHGmP8Qmsk/w5bTdTxUjk+NAE2lsMS
         C2c05X6mpP7t5ov7xla0MJhX6hf5Z4xtWZngpT3RgvWs9kISJEMHkDPQDb6773wdw58b
         WL9g2L1C6Skj+bvVkB9rrG2/fSaxYFmOldjC0o//qVyS2q9b37NlYmdWoWJ0GSziZhv3
         iFpt66ul2FTO7asuwBIW7Ef3gyvO0/WUjVSt3M6hM4vvuMl/C2wXtDOXwftfatn9ALO9
         Q5J2ESNNrfbJyeA+62vgIPw08/00uGIA+PvRvzYV4Z2uZU+0ba+RhCrkYH4a3vu8DOm/
         R59Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497515; x=1798102315;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MU0mg9eulO3LIpArCENGqFytp9P2vN7fwXXr4xnCfY4=;
        b=ykGWz2cJfXPbxaRS1h9Utu747H1k0UeumxwywsmVzBfRmK/qek+c2U3lh7ExYQCNy0
         DfBZpIaAEV//0WJmdml+QGBuZKKtHWWfStCilGlI21IDJjH8QaGrja8hVSI0s9cPtVvV
         /LVo2MNaqbd9tkojGCsGGH1JjaAt+X3W4BXHBhbtGCwwtceBFEpAxCTactGkWUCtwXdr
         OAfqpIdBZ/M48a8f1VSA5UFE77oy0HbIN+s6rbvnrApyztQeNqy9sBGxeawBgi3LU9ox
         U+SpstdUH7XlvDP4XrLOT1Oo6Nr2spVnWVCPDwY/sEWwxN5ZMHNrUQanBTZ8tfo89Xrq
         pcqg==
X-Forwarded-Encrypted: i=1; AL+hErELpr4Xgwj9diVYqt8lkXHc5EMoi78N0G+dDNe07wOi27fcy1beFn51V7SuZ0Z/BXgXLf1GmjxOzGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGIjPxZTDUDwxeTn5NeozlJEI8ZH7DnqnsrgwMTIuVDtfdmzuK
	cj5giRPlsuRa4+Y+QpRkNxcmwDSjo4KYw0Ppqv1Ur1o+GIc/xnHUfHrskfwe69amLRexq//j/KW
	QsOQ28vdGtRHaiu+x5o2Ma+rTxCA2AQj/70Sv1kjX+KFYHi6siE/gQEWXkllSfgc=
X-Gm-Gg: AZFdTZd4x5uNWbj2SIBAsjICk8EzEANnflQls3Ci8eu6SBLLk3JzBKMUdkt3bPz3pqA
	RBkftn3ZOPTfHzmpL5Z8GuHHjXW4IjhrgPjmOGQlMf5Rv4IaSF6Oac+mLHJxEE7XfMm2B5U8qhl
	rsGnq70ITlMc7F4kV1ooGI5nlzNAlChmdYcLOypxqWdkDX3fpDlEoPa1GEQd2ILS1V4BTQS2+Pe
	XQZZK2huKJXnBmtPvvfyAiiCBcRVVqZC5UwChQuiQcVkT86DkyfOkVEgFJSAeqDPZA9P+SKvlCp
	+VwCTRdmUE4WoiWzkD0theSGqmz5es3ZCfdiUohECv71UmixIoJ/bI2QJPeYQ5DyBHVBxGa0e6F
	wFZIJOuzqB8n0fgaEmK5g6IX4T2TNkyvIF8npnQGL99HCYZUdffdwtNRxp4PGp/RvJFgxJawY9V
	YSY3x5HCdSsBu1aPBGGA==
X-Received: by 2002:a17:90b:4a8f:b0:3b9:a25:a2f7 with SMTP id 98e67ed59e1d1-3b970265ef8mr738921a91.38.1797497514548;
        Thu, 17 Dec 2026 00:51:54 -0800 (PST)
X-Received: by 2002:a17:90b:4a8f:b0:3b9:a25:a2f7 with SMTP id 98e67ed59e1d1-3b970265ef8mr738908a91.38.1797497514012;
        Thu, 17 Dec 2026 00:51:54 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c03asm7854998b3a.6.2026.12.17.00.51.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:51:53 -0800 (PST)
Message-ID: <7894943c-597a-4f9a-bac5-79a8893d0b70@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:21:48 +0530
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
Subject: Re: [PATCH RESEND 1/2] PCI: of: Correct pci_set_of_node() return
 value documentation
To: Xilin Wu <sophon@radxa.com>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Stephen Chen <stephen@radxa.com>, Junhao Xie <bigfoot@radxa.com>,
        Daniele Briguglio <hello@superkali.me>, dragon@radxa.com
References: <20261127-pci-of-disabled-bridges-v1-0-3bedcbe51cda@radxa.com>
 <20261127-pci-of-disabled-bridges-v1-1-3bedcbe51cda@radxa.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261127-pci-of-disabled-bridges-v1-1-3bedcbe51cda@radxa.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b23a2ab cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=ksxQWNrZAAAA:8 a=EUspDBNiAAAA:8 a=zv_5qE797hUBxoToDSIA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX/1rIShJLlW9Q
 UIF7Y5XXgNRDqagV6PE/f//qGT3gFNmnPSZNyGmOkkKHv9hSgbtfMqQiJu4v5dwkDnGsj/zHD04
 Nco9z2hriZ/nVGFFrn208cvzXPeqvpU=
X-Proofpoint-ORIG-GUID: n-wue7mnW9JBHQTyKV1H1FuS7Phzhazu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX9TR64mesaKMh
 /4rsxeCQZD+pJf7iM18p0c3p0AEmLG8CcO31lTxjkecHEVrssIAo7WgSOtTF13UD3Ynv9ErFM8r
 n2FkAPZnR0YZAV7twTVWExKZNrjEl4nb3RKpYWOiub6BbZ3GNAbd9jo2RYxh7uXDHFHHLAt9DPF
 t98g7M8qhVGYp24GIFpYF41BhB9wX4orrwaFnoYt2cy8eE8EC+W74XA9mkDdHAf2tFCpTS7PrLJ
 wXLSNH46LkxXFULBMWHWWZDNldMT5NjXlfEVi7DjZ7A9ibl4RfmuTdA7yBB/cMLGmVDREKdnU7C
 zFodMFzdaBbrONbvaoGk7bpJCdWhW3pY42+dImvxdLlmo9uAlsN430VTd20aC3hFJQjMZ+DWHAE
 4+aOihrxEEpV43DuywLNKCwPXj/JJD8hcCDrrn5/qorlQ79JlGiacj/FdhT5/eoRKVwQ2wAAYDq
 XrF8Psu2xCDFdDTAZsg==
X-Proofpoint-GUID: n-wue7mnW9JBHQTyKV1H1FuS7Phzhazu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170035



On 11/27/2026 5:19 PM, Xilin Wu wrote:
> Commit 1a8c251cff20 ("PCI: move OF status = "disabled" detection to
> dev->match_driver") removed the availability check from pci_set_of_node().
> The function now returns 0 even when the device is disabled in the device
> tree, but its kernel-doc still says that it can return -ENODEV.
>
> Remove the stale -ENODEV description and use the kernel-doc Return:
> heading for the return value.
>
> Signed-off-by: Xilin Wu <sophon@radxa.com>

Tested-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

- Krishna Chaitanya.

> ---
>  drivers/pci/of.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pci/of.c b/drivers/pci/of.c
> index a51dff91b196..9e82c79be3d8 100644
> --- a/drivers/pci/of.c
> +++ b/drivers/pci/of.c
> @@ -24,8 +24,8 @@
>   * pci_set_of_node - Find and set device's DT device_node
>   * @dev: the PCI device structure to fill
>   *
> - * Returns 0 on success with of_node set or when no device is described in the
> - * DT. Returns -ENODEV if the device is present, but disabled in the DT.
> + * Return: 0 on success with of_node set or when no device is described in the
> + * DT.
>   */
>  int pci_set_of_node(struct pci_dev *dev)
>  {
>

