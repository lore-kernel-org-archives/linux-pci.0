Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616177;
	b=eQpTFNeQM2iPZMPWg5G/ixJGw275pcAHjvQU2RmqhO2rYI1VUoxPPLJsyP7iooQ0A7OQ
	 7bMegbGUge+pLNkuDwGsXF5wwSU31NlR9+WOghJvI9/FK2u/CNnXfbJkQ5iPgpdzBzmUW
	 McCS7ZQeyQrxESfUn42YoM11UhkfCBQnu54PcWCS7cTrPX+kkCPyqlrr4XaDTGbkBZ698
	 a508MqcTPpPpuH8txCa88khfrjH10s7hhOE0vlvHvrMp6UDm3ywJms3wbd24Mb0vepKm3
	 zvezcyVgQ2WLgC3Foi8gsMrZoBGAl3gdq+VzoR9JadlKGr9KtVIRSEcM/nh1wzmFCfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616177;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
	b=bczOeJxOQGv/duKcF1crgfzfXQ58qEx+Nas0IpSrqMZs5u1ljCTYC7GZyVJmw42++fjZ
	 iFNoAwuOxlC6AvxmVrpkIUISioQGXhK6ds4i1zQfu/4fNf3h1K1IJGNP7loe5PJe1PizH
	 UhWNKsW7mFH+GingOsMfzxHAfikuYuQxgAmTocf+SXkOb5N5TFVMI5G2xZGwoDvqfd+Nu
	 DZgIWa792NhK5tK1gpz+JUX9dNf/yG4D7jEUdAQ29e5VHB3y5Tp4wt332c0rcsHnvslGH
	 TlHdE8x9y7iHjp/pFQW7iZHa8YFj2UnaUQl+KAZ3obH1LYDn562D1fzfYpWLfJT+iGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83ABC606A337
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83ABC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtubg755489
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=; b=HLAxnLJOGM8TuE2l
	DGJzrtg1KV5RjtdP+XEdRLIGjH2bjc8gBuczODLymRTe9vLYxiWuHCwmSk7G8fLn
	J2WPVwomUb66exRAfNtfosEYnd0+niyGCEcCrM26TQ/AYgZUP9R53iOze58wBPQK
	+LRdQSnf7mnYNWDTGRI9eSYcCBcupe2mnbzzudMOdN2dtT8noomIU2odDVDiUPFM
	HtGKsy7FrqNklE1N3u1FX2HfZVYD0H37xTU00BOIbIpLKUwIj1Fr+ErP/SdOjp0y
	SNCVOfVFwAid9UbkZd6CDIRGg0rrJENCyZ8XDz27CCnxhPPe4RSF5XlqnQb3qKp5
	I/NwdQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e154f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:49:36 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2602095eec.1
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 09:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797616176; x=1798220976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=TYCXuc9kfYC46JlXtJwWUxqJBAQmWthzIAXYVFQUQ3R/1+mACvoxm15QSEXFx5RGW6
         qgsAVPNSVldm3PUwn5SKG9AKevTvXSASuEl4TP5xkKDSIluNU52o472cy2r0csjTY/Zb
         wyvejg2JhFJpydxkYDfhyqtiYOyPCUuLriDkSYs6qFxCPEf1UGUPq6iqDAnqRQGsSS9T
         3sexFP6aO+t+4WdRAnBExTYOap7H3zI84vUEYD6J/TLpR/bLx4ZUxXcwoAgigyUWhJ/7
         SJSL4IEBjszMu0WgyUArAfc1rIOJarefr1a+TwFBv602yRy8jbvahGfB4qkZ1WRFRqjm
         v/4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616176; x=1798220976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=DS3LzLhKziTLyFCG11a3zJNr4ALoOo2tZFrXW0ypVlQkwsMLmZK0qhWEf7KTglT9F5
         RMGDJVxXtY0E1yje/re/0dWY4rwjuYtbCdZvFyGAS/HSgu6oKXYC4jyJzsrpPGffoloO
         E3uATJsXvR2B2bY/8NkubEvxHr5FIiTfb1tdMo+tcqPaootGPEDJjOZipg2DIXVNdHR4
         u8e3xs2prAkPZTrw1AQFEs6C+CxnRFIGQsoUZgpcOpnytHkcmHAajjrHxyXXU0QP/BRi
         4+tM/8h+KS7ZPsPzKDNUvJtZNusTB2gkHJWpUydOBVk6iP1MMf4xzJJzUvofKP0jvlZk
         ZbjQ==
X-Forwarded-Encrypted: i=1; AL+hErErlkuyCDZ75BjUSD2kVwdzWGG0KbsblL4A2k16sn6QDHzacQFNkGNRdQUAieF+Oyk0ohvnEFbKyVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE6ozZZPfxA7cwtpvfpT5ujLVgx21dw+A5OLoIzqJ7fPRLiWc2
	rCa4w+seBfNoMz6p5B5tn2jWx348SWVHQnhEbNvvOhhW9UgQ2bmlS7mgvenlRoYjYivr0aJgxFR
	NGpzYWrH+vi2a8WRHd1kbD+gDkckcopituE0j6hL2oESXnROfJmA9E/aDAARnqtc=
X-Gm-Gg: AZFdTZeVHqKsC3GJQ8ZFK/Npv4Qs7RnVnvVU5lwgxEwq2/Z7eYODcNevlaqjDFXTAwo
	QjuJTII+YXobuh5FAjyMul2hDo+++G9Bi6406gZmVb55tGdHhqDH44HwNxpGWQG1GVa5Gt095IK
	b1m5No8eK1Mht2hYznb/+pSOZvBHdCrRVGMpZPTTXc4lwk/Iz3P0mQp/x7fld5Gj+2GPEC6/r8s
	QcMmN/OAnw8Kn2BSrfReaRvuo215B705DNxJMp5oC/0GcNcpO8iuSRJpOMKLjk3KzYa7rMy+nwG
	1Km+cSMh9uyadpwDkAsbZLBaZBVkGwkXqXfvCz/XGVzKARPEaeV6ZZ5WMah5NagvRXbUKK/OuuI
	GeO7992bipF2Mna1qBVD7Zs8NhNyRHQ69HEYMH7cRGryrJCpazbAxlhlkI5yxDssRFOOzwzpmPd
	5Aj/sw+V0mUCOfAArIN/cf0+uvpnKOKty0hg==
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010646eec.28.1797616175927;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010598eec.28.1797616175314;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm33340719eec.10.2026.12.18.09.49.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:49:34 -0800 (PST)
Message-ID: <1f462fa9-4afa-4279-a9ed-3fbcfc1fe54f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:32 -0700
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
Subject: Re: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done()
 callbacks
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net,
        jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
        vishal.l.verma@intel.com, djbw@kernel.org,
        karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
        ogabbay@kernel.org, yangxingui@huawei.com,
        James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
        linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-crypto@vger.kernel.org, qat-linux@intel.com,
        dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
        linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
        kvm@vger.kernel.org, virtualization@lists.linux.dev,
        intel-xe@lists.freedesktop.org, newtonl@nvidia.com,
        kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-4-icheng@nvidia.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261217091617.24097-4-icheng@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b257230 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=Gq4w8IQdo50gm2Gex1QA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: H6QwRhJn-StYrpBMmZBS3VKXPCxDZRsr
X-Proofpoint-ORIG-GUID: H6QwRhJn-StYrpBMmZBS3VKXPCxDZRsr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX4J5aUNknM9UA
 DnJZ7oK3u570OUhveSlCcl2l7tDIjGA6HSogvOwAfTI1xdj8od2YSwKfTQEmEZ3t/MArxXRB8S7
 7y63PryLwpY/dSFHq8Z6XrtliqqAAadiCKGNkR+M5J9DRJddC7FgSTkjpbtRzN9KiNVIygsKCVM
 93SIVt4SrzKGVWrsRAXJ6kGYGQGX28izXMlyQFDBOF3piH1h8a5QtJi41bpRhBoTyp+b/8jT5vX
 pyTTHiaNv86cgQMIbb7GMWP/Adg2LHi5c7P1eb5dc325mZsh6YCF+3rkcgqsNmxaEfMHMLcm4+T
 txqtTmNaWuvrnl3DkC747+alKyH1jCFeSyDFB3BMJpgF8DgguSsSv3EYAJyO+4OIbU5AvIJZN5x
 VaFvBv68/V0UHAIx0L4mNyFNxFIZG2xk59ThPjXMMBJdQukMyImislC1pVg02pShI7+heqF/KLi
 15YwocezfrULnskRALg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfXxdQDGgM/dzrH
 c7AG/zYX3pSyqF6S1emss8PXCJR9v7OGoFWIr/2mjHFM8nfpCI2oacW5UkD9I3rxB3wUp4PL8KY
 QoloPcLfZyCv57HJNZhmxoWCt0mMYks=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180070

On 12/17/2026 2:16 AM, Richard Cheng wrote:
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index f4c86ac3dcfa..782e776fcc89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -964,7 +964,7 @@ struct pci_error_handlers {
>   
>   	/* PCI function reset prepare or completed */
>   	void (*reset_prepare)(struct pci_dev *dev);
> -	void (*reset_done)(struct pci_dev *dev);
> +	void (*reset_done)(struct pci_dev *dev, int restore_status);

This needs documentation.  As a consumer of this API in a driver, it is 
unclear to me what restore_status is supposed to be.  What values are 
valid?  What should I do with those values?

The error_detected API has an enum for the parameter, and the enum 
values are described.

 From the changes to qaic, it kind of looks like maybe restore_status is 
a bool, but you've defined it as an int.

Not only should the documentation be here, in code, but I think 
corresponding updates to pci-error-recovery in Documentation are also 
warranted.

I don't think I can properly evaluate the changes you've proposed to the 
driver I maintain without additional information.

-Jeff


