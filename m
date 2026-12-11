Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010414;
	b=cBidALtvu/0oqlND3LM2Ra1oJEU3Z2DjSPUXEGs5e2Ol3cA5QdP5HBDYfqyqzYzAdfYJ
	 LMmXbPE2Oth8Z/aavcQWmxz3+nDMXS469HKC8dl5VNCynTop/gi9LwNT+vHU54qyWkCX+
	 ahhXtzK33pAuVLc2Lo2RYwe3MwU5pyIZiLK09FZONeq98G0m0tqlxBU5Hxl/I1iofJVLN
	 Dkdw2YJpeM15jwm6SaHrBE8Y08eIc09WYbvRKX+2vhXbXJzD8khXbTMBqv0IYAsAcHrUE
	 Hiy3HvXoF8JQL1/3LRo6xj00gnebJexOQuwTVgsf/w7gvHJM3NA1YxkvrAij71ZGc6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=;
	b=prEFcatUmRRliEUVkbrnJ8Z93dA9unjMoctqKK2x+Rfmcmp8oYjtaQt7/Q4ZdcDvuZwW
	 G4oDPwjvayQtQwU+Qjv1Bi7/VO7hn+Cll0cf4lfmEnoogKlB0JIkoR1q7yd+dsSubn3Y1
	 m+uqEkAb6po3D//s+NiggXcXq4YzEL2bMTc9kjMzf5iT2ueIYz8xrqdCGnO0rScnCW8D/
	 QwGMgwP9+1h8CGjsD291s+u/Hukb7C91kOAQJ1q40ZPbH0wbPpq0t9c+Alkw57kb/iuyU
	 R8MWTGOtymz0WEi17MDa3a8xYYMsaJL2Ol9azYBZEVz3etQ+Pi4RIw2l8zYBT7ySeMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fqMriXwI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BZpOC3gz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFD8606A32D
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 17:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDFD8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fqMriXwI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BZpOC3gz
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGubqi1221676
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 17:33:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=; b=fqMriXwILKsn5XBH
	yL06duT2MKdBPpkSsRXaj1oEqm7rb9sFFNuNWbe1VUS1U9th02s5Z0tOwIDu43M8
	XXpi4EGXwgJs7P4toobz6i0oODpZGA30fM2xbOQePf3zx7CvqdijvB2th3cGHdbn
	S2rrEQys7WQlbeOW8VhoiJJyArG0x8SS4ip3WfstvpC5MxNz6iEdH64B9C76uw7t
	mjX8KWnYcZikOrzHZ8GQ8U3BdbftUsNff6aTEP0QalfK33XvrciXCV6iT3smAUEV
	IC+becVLrzPY98cIPMiFmH3GdBaB8FpeIQCtKKWo/UUp3rVVHLGIdv/K0tsiL2t7
	RHO8Iw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8jhbh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 17:33:32 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso1769045eec.1
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 09:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797010412; x=1797615212; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=;
        b=BZpOC3gzqlLOO3lg9ke3IJWrWD4EDShWgPzetVfmidjoL2dNr9roERbN/5/P2oeuCQ
         B0l+/r4wyXkSbBieENOH+fb4Th4UVfCM/KAOo6hb5vRoYxc0w7E77+P1SyCnNTb62nCl
         +x4D8y11uoLiuVwnfMUeWqyXoE3QIeYvdos2yWHxN5CIipzDkZGwaP/qFbgyEoSoCCPO
         dZ36yNuCPgE+A9Ey11TeP3q3mNqWgE/vMldDc+nzC9l2TheDf2oQ96B6+7PGfRrh45qs
         m5OolBS1HDDWTOl4/PF93t/BIBWod3+gTGoAGbseOEHrhp7BljarYBGIbPOSfBG1iybF
         0o/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010412; x=1797615212;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=;
        b=zm0xdBTOGXSNwfzg+gxng8aWd9WIEzvKY70yurbKcPMYK7bEU/6uj4BJOIo5iDXjDz
         vQKw5Z0RFlEpGkpMZeVyRhBBMfyD5XUv5E0Sa9NM6EZsWSdTFxxYuklNTlYw2zEn1PRe
         9w7Ye0eIQHYN9+O725uj/mjEyrTwohXFccyRExASpCJktgBdrEsk7iGh0KE21L5b7his
         OCn65a9+Y9Ef42hMPt+XzGMnUtEZV4Ue+I2HZIUqaVQ74KeL4sKJhrwp7nfVcB5NYCIu
         FN4dGOFZgirf76VQDIyS3BgPwrVlMvYppSPiYuJlr2OqypduFK/5CHRVMvb0TkHxdey6
         rZ5w==
X-Forwarded-Encrypted: i=1; AL+hErFnF9luznrfTnBH1oIN1J1/gpKQxdlrr1HpbWo1wFJ03NPfu6SJ9TuTRoTsStRRgsGZnoRWgOeYfzU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Et1oKFXTyZ/SqisegPKKmMwO+njPQfnDI8vZT+XwjfyL2AN5z
	AH+kxoby2954vsce6utMILJwZYqxy1gB6jqT3nfJm991CpnyhaqburAu+npmNzhnPVsPz1/7SaK
	eW3ZHUkDqUQUOTZUEimpPqJH221qW2+l4vY8h5YbMYujdUKbj3T32lG/pDGfNFhQ=
X-Gm-Gg: AZFdTZeDQJDFR/iq5LFwBKQFjnAdO+fJQKcvVkcB0gpBt3/K2WrceOADqDk49mCil7v
	E2oLJynCbDGJ0N9TEmOh5kUk2Kx1+P8AHPy5jZXuygMCWr1N2T5gUm/0FPhCeqmkD4w2Ijcj8AM
	OCq7XgDXeeCKFz0Yr7qbg7yBPWckk4EPr9QfvkKDqAMX7TOhK/h6bjMQB+dtyJ6anlHMk87Pypl
	7dxI9gduheruWSsD0pyewaTvVUWkS6QMK8uTwjY+YGjiceS+twubq0Rkp7mVAo/LbzgweKIjeGJ
	TAkKCtbd1EIzUV/SJEWZREo6ZFEVpJNk2wZfwlvk3awdxiQ4rzOHZvIFEfnvMh7kk5dyxwA9NNC
	gvn0bwUc43XTewd0YhmW7u7rMUEDSgUddEhy5gluonO/2DWwSf2G3tfPqKyum4bOFHss4qILBUw
	==
X-Received: by 2002:a05:701b:42c4:20b0:1b3:af3a:e78f with SMTP id a92af1059eb24-1b614e010e1mr2737208c88.27.1797010412141;
        Fri, 11 Dec 2026 09:33:32 -0800 (PST)
X-Received: by 2002:a05:701b:42c4:20b0:1b3:af3a:e78f with SMTP id a92af1059eb24-1b614e010e1mr2737164c88.27.1797010411565;
        Fri, 11 Dec 2026 09:33:31 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c391sm6839356c88.14.2026.12.11.09.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:33:31 -0800 (PST)
Date: Fri, 11 Dec 2026 09:33:27 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Alex Williamson <alex@shazbot.org>,
        Alexey
 Kardashevskiy <aik@amd.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Catalin
 Marinas <catalin.marinas@arm.com>,
        Jacob Pan
 <jacob.pan@linux.microsoft.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Joerg
 Roedel <joro@8bytes.org>,
        Jonathan Cameron <jic23@kernel.org>,
        Jonathan
 Hunter <jonathanh@nvidia.com>,
        Kevin Tian <kevin.tian@intel.com>, Krishna
 Reddy <vdumpa@nvidia.com>,
        Lukas Wunner <lukas@wunner.de>, Nicolin Chen
 <nicolinc@nvidia.com>,
        Robin Murphy <robin.murphy@arm.com>,
        Samuel Ortiz
 <sameo@rivosinc.com>,
        Shameer Kolothum
 <shameerali.kolothum.thodi@huawei.com>,
        Steven Price
 <steven.price@arm.com>,
        Suravee Suthikulpanit
 <suravee.suthikulpanit@amd.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Thierry Reding <thierry.reding@kernel.org>,
        Vasant Hegde
 <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
        Xu Yilun
 <yilun.xu@linux.intel.com>,
        Ashish Kalra <ashish.kalra@amd.com>,
        Herbert Xu
 <herbert@gondor.apana.org.au>,
        Jonathan Cameron
 <jonathan.cameron@huawei.com>,
        Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
        patches@lists.linux.dev
Subject: Re: [PATCH v10 10/18] PCI/TSM: Add helpers to prevent disconnect
 while in use
Message-ID: <20261211093327.0000346f@oss.qualcomm.com>
In-Reply-To: <20261125081121.379481-11-aneesh.kumar@kernel.org>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
	<20261125081121.379481-11-aneesh.kumar@kernel.org>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfX9mzcQS7cAIW/
 zMyAFTzRCYwKPlIBOzz23+W/LS5jSb1r7m/3EFIIq1vi2jdwUTz8R/ojCrvuKaXEUvQaOiZjFMt
 dRrkpl7U8Tq9BTv2PtN7ktQ38e3exbHZsAmMPoYWNO2HDAJQ8TGP9uVB3GYdeIpziKE430V4byW
 z7Too/jMreO+PL2M5MpdeY8nUi2Him3A1NsXP2SH3dE3vMCO2tYx25+ZHGbalXE6PnemG104i6+
 HTK6dnu0NDoMQjfd6pi2DWluibAqATG1QZO80J73mS0jGtnUiHUoXRMBner16nXDnfy9oXaCQ3o
 E93uGd+nGQ3YPfuRkqMb4TxQ1JSgAMSFfdCjFOqweeZFtmAw+7zsGabN/Z7mXf5F3FAN3KDJMPu
 9+GBrnJyQlKYLw6AQtIG41O9/Zt+/smdDuhrV/QxZmMXpOegog1y6hHK9drjpNiCW39GC/Akx9Q
 eIycJv2BjOMab8Sisxg==
X-Proofpoint-ORIG-GUID: NgbTgb3SRdpMZ-IOnXhuFj0X02apO_zJ
X-Proofpoint-GUID: NgbTgb3SRdpMZ-IOnXhuFj0X02apO_zJ
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c33ec cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=FjBJzdB_s8kSv88HrT0A:9 a=CjuIK1q_8ugA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfX2X80/83xvENP
 ycEipiZjfsyN5VIzpICiR1wiu9oYS3sXovbUMmcLYpRfG0T7+kE/veEH1ZWomIRC9kLMLMPhALM
 0bIOhcE4kCqouoKG15WYZKr7Ht0r8Cc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110069


> diff --git a/drivers/pci/tsm.c b/drivers/pci/tsm.c
> index 1423c64dc9c8..73f16a9a78ef 100644
> --- a/drivers/pci/tsm.c
> +++ b/drivers/pci/tsm.c
> @@ -292,6 +292,51 @@ static int remove_fn(struct pci_dev *pdev, void *data)
>  	return 0;
>  }
>  
> +/**
> + * pci_tsm_context_get() - Prevent disconnect of a device's PF0 TSM connection
> + * @pdev: PCI function whose PF0 TSM connection must remain active
> + * @tsm_dev: TSM that must manage the device's connection
> + *
> + * Verify that @pdev is connected to @tsm_dev and increment the DSM user count.
> + * Each successful call requires a matching pci_tsm_context_put() for @pdev.
> + * The caller must prevent removal of @pdev until that put, for example by
> + * keeping the VFIO device open.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
> +{
> +	struct pci_tsm_pf0 *pf0;
> +
> +	guard(rwsem_read)(&pci_tsm_rwsem);
> +	if (!pdev->tsm || !is_link_tsm(pdev->tsm->tsm_dev))
> +		return -EOPNOTSUPP;
> +
> +	/* The device must be connected to the TSM requested by the caller. */
> +	if (pdev->tsm->tsm_dev != tsm_dev)
> +		return -EXDEV;
> +
> +	pf0 = to_pci_tsm_pf0(pdev->tsm);
> +	guard(mutex)(&pf0->lock);
> +	pf0->dsm_context_users++;
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(pci_tsm_context_get);
> +
> +void pci_tsm_context_put(struct pci_dev *pdev)
> +{
> +	struct pci_tsm_pf0 *pf0;
> +
> +	down_read(&pci_tsm_rwsem);

Trivial: Perhaps use guards in here.  Limited gain but at least
consistent with the get().

> +	pf0 = to_pci_tsm_pf0(pdev->tsm);
> +	mutex_lock(&pf0->lock);
> +	if (!WARN_ON(!pf0->dsm_context_users))
> +		pf0->dsm_context_users--;
> +	mutex_unlock(&pf0->lock);
> +	up_read(&pci_tsm_rwsem);
> +}
> +EXPORT_SYMBOL_GPL(pci_tsm_context_put);
