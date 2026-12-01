Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141946;
	b=uQhA/moElJqcWxSkehW2V3bvMacd+LIH9p1hmWRxtGVLsn/brfBCi2gsCOEu1qU+Lkcc
	 0IASm3UeS0FEw41B6ZItEPLWprKXLPeVy2j1Tam/DPJaaWU0WIFHB4Rey+7gpt3cKIKS9
	 9SpKjt3879z/ILgL+E3epjSzTmnTT5cxUJ4lEZ3VmnDNLEvqIsyF+LpXWmiREqWuckfHe
	 kiiFmf6W+jxgs93eswYkor1DHymnD5S5QxKIjo9mQuh7QVpNDTo1Zhho4ZSO9XLhZLgbX
	 lRGrS1xORbydde2yYWIE6bp5peldphMG4iGww9YLF2hDBdl6VqaCDCPLbFkjitpFRuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141946;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=;
	b=2kcdxmZ5KVq0VK3CyIANBPUmh5Ev8x8DuwmlivF1xDiyKsc+TVk7eAeziEo83oDQ7F8U
	 I73jvLKYEB5ClfIA0MRMwJ/RN5a2u9NS3v94anBO1qPj94NUDl8mF4rQHF1/eEZImOGR5
	 a+0ARAlgPtoGU+bV8O7IupIjgtfo6ftBty7Sa+a44mPFaV4oJrfoLC16aPpOzuqImKHNN
	 yLYgm26h/Eu2Dk4O4HWFJkxNNTCrinMP8+HrWDl0//N1dR3w+jCnoakzjow4wWaTCOLHg
	 JZxPxeXOzKmjrLK2JAth6gP+kphYH9XPmdKLrj4h8xHlk962Gwlc4IvXirbJu30TUaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m55fQqOd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cIh+8mou;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA13F606A686
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 16:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA13F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m55fQqOd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cIh+8mou
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6oE0085579
	for <linux-pci@vger.kernel.org>; Tue, 1 Dec 2026 16:19:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=; b=m55fQqOdALcyKCmT
	8pAmQzDronwmREfxwFUIC6//Stp7QTQptYElqXD/is/1vR7lsxQ8b+vRx8V//v0C
	m7m2h+5WToobQvNBAy+6YXKNkB961zuJzIOopS0qTtA3iGpBeivgk3eQsrfxPDPY
	nTpn5KXu9FOXqTIso6t9JGLuQPsyigMXbJ2GaO0VSS9R5PHgQRTukd2c+huT+yR6
	ydEBGr0mUxoesKESOvH3R6tAugQA+BJKJzfa117NQN7EFoDNMSH24dczLn2wNW2V
	eC06ONvM0Bzq2EfvJT7ZIHw8aUiajM38vZbKG4S884YiVad71nX3OAwVAgfSbsDj
	3ci5wA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw79b4y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 16:19:04 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9210ec7cb34so144638316d6.0
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 08:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796141943; x=1796746743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=;
        b=cIh+8mouiUtOQ33+pmjiT4h6KT0g7LBzEN1esOQc9iaQikuyfs6JRcFAWhI/QrKo1n
         N0cR0KGG+M6XLFowTOOd67F8yniMrQCg3RlOCbfqXj8o7mRFjiT93xXHzwmipG28IA3L
         HbB9y3ycBeX6pRICeRIHoJf0PA9FG5tRvn2jjZwwKFezIPlCe9nQrl7hW7osrhwrMSuQ
         QdbAr5rxjWlHsjLDjyep6OaZfe8mcpdxyvT3ObbuaIMkz9qe+DY0Joy1d+wUVwbpHArJ
         N/d7Uy/VXz/jUiDNJzyC+3qFdDbT/j0b9omavlulhtnNV0qoi7Al84+VYQIjoFYZ7Knx
         DwBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141943; x=1796746743;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=;
        b=UHM24zUkOPCMyV80J+8aXOisZmfZ4tT3//JEemVh18CMLNclNHsG0xiIm+HyXvpqys
         6iXCxtPC0L80COZXE9TnEL9/EmUePuoIOSX/+OQHRjG1Txf1/xDd6tbJonl5Nbc0f+gX
         26zr7JnuNqDIYfmuhsL3Uu+UW0/7+QAHUQsVADk0L8bDHRZs6+Mh+psTFwZRsJQG9qNk
         IuleDQ14x8zgMaq7J8mBowWCbb2P6SPfYZvYNdyK97wA9xNzGIzEaInjlFbRIxunZ3wO
         gS8Q1IsTQmVUKGAeMhMaB1+AMlPObDJxUKA4xSuShg92jpO0elIj72Md3YsnTGwgny15
         kzkA==
X-Forwarded-Encrypted: i=1; AL+hErF6lYZM4mFpee2wqfXTvz8NxfblqHaYgVz2pWd4cLodLgd0vAOs1jiLFr1cNnTfE6fyQZgLR3uQPDE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qMn9x1T+wDisBPodG1KKL2BzQtYXnn3iEd+9QZ6vz64ilf+uI
	ZlXyRisUvpQzDQygvzYInuY9lGESO7HmkiqGkru2WsRksMhyzCRfr8wDB810qBI3HBKyxKm1Tct
	5pyCZhZ/uXfpoQLWoiCFujJfQVI32fmMg7AQ02NOM6qyqJDIighITnzs5NSgTkvE=
X-Gm-Gg: AZFdTZfcBZLsozknr4dXWzJ0D+vWI/Wz9f41UFIfDquO8c4PWiHaCzIbgNmPOZqTEeM
	6ZCX+LwzT2j9FRP7zQ2kGZNquucHR7gDxDPFz+U/xoVkTKrSMtjgiLVGp0Q40HP1BVvPDxMfE1n
	msHKMt7wKW4a+r7w2ix5KqNA4qzRS3derjolueVDYsroj1b5PecNyG/YdF5vEuNs2/e9lxkc47+
	mm2ObVT5cuzWNRr8y0DHwEQIZ/i0fiJmxrt34pLsRwj/iCRP2r4TTtyTBygnr5GWR3cJqfCiugn
	xu7scuFJTCzENRnBr1LivxstYJeuxwSpiXFBNEy/SCdNkWAjGxB5fCRsVvuzGWaojYDiPgHn6xY
	Kg2wxaRsWL2Kh4hbwVGJPYdRHMO9a21gT9ir9kl1ByCiY8N7eWv+gh0PEW9E5+PzU1np1+4iqa2
	iHG/tbEtJjh3zo4hpWtyEP+IuP+iuRR9/Zfg==
X-Received: by 2002:a05:620a:6013:b0:93c:c96c:a5a8 with SMTP id af79cd13be357-949bab3f274mr6755467685a.53.1796141943095;
        Tue, 01 Dec 2026 08:19:03 -0800 (PST)
X-Received: by 2002:a05:620a:6013:b0:93c:c96c:a5a8 with SMTP id af79cd13be357-949bab3f274mr6755459885a.53.1796141942421;
        Tue, 01 Dec 2026 08:19:02 -0800 (PST)
Received: from [192.168.10.120] (146725694.box.freepro.com. [130.180.211.218])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38319asm2867169085a.16.2026.12.01.08.18.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:19:02 -0800 (PST)
Message-ID: <001f1f92-df18-4cd8-a08a-00ecb91482e8@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 17:18:57 +0100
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
Subject: Re: [PATCH 1/4] thermal/of: Add thermal_zone_get_zone_by_node() API
To: manivannan.sadhasivam@oss.qualcomm.com,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261125-glymur-thermal-fix-v1-0-b93a9feae156@oss.qualcomm.com>
 <20261125-glymur-thermal-fix-v1-1-b93a9feae156@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261125-glymur-thermal-fix-v1-1-b93a9feae156@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX8snjKC9SJGlh
 SWR3XikVFr2ejAPpBh6eYW+27NU49ZLYWBQoP0/g+GI/l943F2eMkXghDH8ve6irYM2lbAa9Lce
 RRhV7Ml9OCOtyQ/sL3hcwtwuhTNea5FD7G8Sg0B12qvMRoey/3GSkO7tMu66lTpDhApEQUmWzM0
 er/mgJYlFh/rPVjJdxtsbjCPwccLHhEYaG8dDWV6y1B1syme1LvElWJ6ZEcrVmg0qNEInfs0hbT
 a7j/ZOwXvofFbS2O2pLTLpb8cPm9iZCCMgZV2t2zJoGc50Ksq4pghxgfoLrWW7SUlAgpBQdGKVx
 Jwh0oFXUHNpA/CD4s2luJ/TulgmSKvrKasqcycSaDJJGGbAF+hapZNk3PKnOPf79qfEDA0AOQMS
 WCmUC0UpRDWzDG6yY4Cvqj6SnAYFAHCE4H4l+5qtk1ivp+oiLwbvMHIWey4X6Qq+IaX7nRU94zy
 MlZwQteoCVOSTV7IoRA==
X-Proofpoint-ORIG-GUID: ZwIWy3ssQBGBsbEg7ZCQD-Ocd5Z7OxEI
X-Proofpoint-GUID: ZwIWy3ssQBGBsbEg7ZCQD-Ocd5Z7OxEI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX9tfXBvOTaCzM
 pbWIuLwXpyuHCXZHczrZUV9Z3IVqq3vedr8Oc0VbBUNgcKc4nu1vyflCuBXrJW15ltJw7Vm63ym
 05B1RkT+/rFnm/EBIjTlLa0iA5Z7Xpo=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ef378 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=uw/3876vWhRnNVL35W6mqQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=D1S0m3lUjtf2td8vFFAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010064



Le 25/11/2026 à 11:17, Manivannan Sadhasivam via B4 Relay a écrit :
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Add an API to allow the drivers to get a registered thermal zone from OF
> node.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>   drivers/thermal/thermal_of.c | 21 +++++++++++++++++++++
>   include/linux/thermal.h      |  8 ++++++++
>   2 files changed, 29 insertions(+)
> 
> diff --git a/drivers/thermal/thermal_of.c b/drivers/thermal/thermal_of.c
> index 9e96fb1b033e..e38f67c19c8e 100644
> --- a/drivers/thermal/thermal_of.c
> +++ b/drivers/thermal/thermal_of.c
> @@ -530,6 +530,27 @@ void devm_thermal_of_zone_unregister(struct device *dev, struct thermal_zone_dev
>   }
>   EXPORT_SYMBOL_GPL(devm_thermal_of_zone_unregister);
>   
> +/**
> + * thermal_zone_get_zone_by_node() - get a registered zone from its OF node
> + * @np: device tree node of the thermal zone
> + *
> + * Thermal zones described in the device tree are registered using the name
> + * of their device tree node, so resolve @np to its registered thermal zone
> + * by that name.
> + *
> + * Return: a valid thermal zone on success, an ERR_PTR otherwise (-EINVAL for
> + * an invalid argument, -ENODEV if no zone matches @np and -EEXIST if the name
> + * is not unique).
> + */
> +struct thermal_zone_device *thermal_zone_get_zone_by_node(struct device_node *np)
> +{
> +	if (!np)
> +		return ERR_PTR(-EINVAL);
> +
> +	return thermal_zone_get_zone_by_name(np->name);
> +}
> +EXPORT_SYMBOL_GPL(thermal_zone_get_zone_by_node);

I don't think it is worth to add a new function for that as you can 
directly call thermal_zone_get_zone_by_name()

