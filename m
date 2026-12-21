Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824375;
	b=5gE3YsQlWF2DXGch12JTIKwHwDeE6sdrUMwsul7xw8b1j8uiwf4D7tRSj6kB99jn+Z4P
	 TusJjNwKHkabVtsLxEplApG+mLedgWCKQbiJOPMYK6/HJAg6jcULLhDSKB1S5C+ZBaxeJ
	 XCwFaJ5aAqiV63wULq6D9oKadTQGHbsjp/kG3R1joEJ0H0QcHcEwFcbVKfJFiJZPa793p
	 H1FqdO2vbircZzbANbrWajr4hVRsSUpefsiwtY4hslKIU5HI8MEaKaPrm75lLWgPNxp6g
	 o9mmQT+qdG9sWoCEH65yhZ/SiZcijjCK/lUHvSDUgibE8xmO8an+Bm7kt9igjqO0low==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824375;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gqGEqvXWQV3w3OhcluerEausfJ6pTnjTZX4w5Go8z08=;
	b=SV69gvT+cPHxq3lH10Wb69zwoR6z3xtfl0nwdCZOh4TM8uWXI6TN2j76UnCSROaaWaA7
	 0ryper552becYW5w4wMDFjB8syOA5X5fUN/B2le6uGVB9VW3VWJQInNpD/AKUF2c5h2Gu
	 6PbGK8oez6pkx9HK7gJgOnpeQ31iCUGubQoO7+E0HzZrQPclhHScH6/cU3NUn4Vu5lUPq
	 WqaV+cQOt5X5nkZbKh5crsrYNz2ARELdAAFjaYQ+VC9Qz5j/JpPtIFuqJl9yE6eX53ojg
	 TlNTIydnrls3DAZ72XQgf5DMhtAECD1JiqwPxx+kqVcPG4vMBsS7aoTdZuxJdbqqMBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QnkAxGAz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JuDQUIeJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96922606A334
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 03:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96922606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QnkAxGAz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JuDQUIeJ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0wDiq2051490
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 03:39:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gqGEqvXWQV3w3OhcluerEausfJ6pTnjTZX4w5Go8z08=; b=QnkAxGAzJJJCJsI1
	X1NDrz4gczampxLy6aSzxMMzjNwheBYDeKX+fMVGGJjGxIb0g99pZFUtODl/Y1aw
	bkQriwAC0R6WcJb7b3uza2nANnIf9+cwKYsPnZgRZY7MyNv0thQlfNTT5sD6yQnP
	IFosLqJzBq6qwwLN2h+42lJwUX/rLjnMFPq5pMmNa+akT1nGiF2Z8tCwPYwyqA7v
	QsvDYzKtStNAlrls1g8OzSKJEbOPJ6X9qhRf0kF5TUISDOT8FOB1sbxY11hVcYwR
	REaWW8xWg7NKbF9KV8rgAmsjcoG1qbawPfSyMqrScJk2tpUKx8YGgafTSgQdkNZ0
	Au3mOw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hvk8k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 03:39:33 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e1b177df04so2630627b3a.0
        for <linux-pci@vger.kernel.org>; Sun, 20 Dec 2026 19:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797824372; x=1798429172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gqGEqvXWQV3w3OhcluerEausfJ6pTnjTZX4w5Go8z08=;
        b=JuDQUIeJvRsiTrsrd48gNJ5EfJHzm7OYCq78U9BrrJAw+SxsK9QZ8Is+oyMU/FFW4j
         DLM9gldpYB2buPvpmLRCJGgA3QHsi5Z/bP85jQniudXFlf/6KaZ20UNlbTjjzh3eMtq/
         9SAONBM36gmGImm1MR36fMzWDEc4ePHOYVdXsf8LHcDVAo6m3lBts8zspfXn9dNt14LP
         Mq+n6j7N4/KHP0EWh0qf7oPN8d72OQvkVxtDw00r9WHRcvHXuJqwNu7pdifWm+IqDDwq
         axYC8Hi0gDdJI+OKCbxd/6PJJUqDEnZKZCTagwFcF6LhfW1mPtHJyJsql4aysWGT7Wby
         4vbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797824372; x=1798429172;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gqGEqvXWQV3w3OhcluerEausfJ6pTnjTZX4w5Go8z08=;
        b=iPtvaCKAhCMpCDVQ1XlM9ZG91VpLTE9KT6wKwc/7pL9jiR33z/lqfCuSEKrGpz7dYj
         I3erDCy7VKQD2jSOFWV8fMLx3bQAzjanbv+5YiThYNE7IYebx7J75LsKNFRvCcinHKAZ
         aa0a0kkMiFLVaVX8oF/Aiu3Df5YUjMRwc558+tQq12QT5e5M0NyLU2GVn625AwMSwVjT
         gwe8Ircn/HT82QbL++yX/zNXFFXpIlnvDIiJlNcuX8aLXoxlQ3nc9cuxIq3uG2qaCAIP
         dsW7pfd952/wqnGlcWc//O+KDVwY0kHHLOGyykAbtwe/HR5/FmcgT7D4P/MHCiYHpFrL
         V8xQ==
X-Forwarded-Encrypted: i=1; AL+hErF7xfCdvVX+9z11uoPWzzc7pqEnRXMkKGFhbnZIhs33WorQoAGG/UhQ6nULwjzkPCsxU9djKxniVeE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwHho974fyugVwaJpcKWCAkBWQTyB5UI5ST7QCFgxlAnYPN9bb
	jANa4pqyuyFgQ8PbAyxKSJkD46bte+WjQGhQGjBe51Agls2BmLSJMD/cATgFw3tFergqdgTXhSn
	in/uzjL/8/UIveqOCv+W8/HoXjSnpALbDuRGrMovp6yrw/UYy9RCzE+ogUI1xboU=
X-Gm-Gg: AZFdTZfFNpCVgL8z950Y12QTHoOl0ZC4+YxnQc+ojRaBLFGtevejx6BZnmTxuYtjiLw
	62sYpd60ZRIZC8M6rwOVMdb94bN1YptxaTvf6ruQZKKtg/vZ1JkRIBQXbL7v0lnTXJdxHyZKFQO
	9TK6jZJafwYpEfGx6bfz8jeEjWD524aY76BJMGytosgWeGk29Yh8iW3se81f7R2Wnjhun50PUiK
	fQt20wUmF1Gs22+yY2u9J5Bc1T+Dc6XFRAoKXS7q07S7TyQEcLi1mnPml9a8bJ29KjseW9Ac0+N
	Vrmlm/JZXBw98SW+4oISdSBOrLWpFzdiy5OSuvNucf90I/STz/VzxRB64vFuTTYqLjekXmy5KHb
	TDqRDnXdHdahmgayAuQLMXYdaQi8qZ4bzPrcSbzfY61bNZvIF+cH7RdM6b5PSIqil+6WS08Me0h
	//ROhyIBhORekf9Rm8
X-Received: by 2002:a05:6a00:b91:b0:8e3:8263:7cd9 with SMTP id d2e1a72fcca58-8f2460e9088mr3789509b3a.15.1797824372210;
        Sun, 20 Dec 2026 19:39:32 -0800 (PST)
X-Received: by 2002:a05:6a00:b91:b0:8e3:8263:7cd9 with SMTP id d2e1a72fcca58-8f2460e9088mr3789499b3a.15.1797824371686;
        Sun, 20 Dec 2026 19:39:31 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm4131234b3a.16.2026.12.20.19.39.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 19:39:31 -0800 (PST)
Message-ID: <949d9185-78d3-4523-99f3-f488e5a9a72b@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:09:25 +0530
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
Subject: Re: [PATCH v10 2/4] PCI: dwc: Force L2 link entry on shutdown/reboot
 without D3cold check
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Jingoo Han <jingoohan1@gmail.com>,
        Manivannan Sadhasivam
 <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        konrad.dybcio@oss.qualcomm.com, linux-pci@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261218221413.GA3065552@bhelgaas>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261218221413.GA3065552@bhelgaas>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: wQ6M3sa73Om4TWL2Mfa1VK2zzotZXOj1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMCBTYWx0ZWRfXyyIKtyB7Lqu4
 GFwy/FoZclJN11itSe0r7xO1SnRuBpS2HvFEqbNGt6+GdU0OYR8SQeYb/rTzPV0AW/tyGtjnPym
 3EejUpOrVzN4PQGZCZ7kvKLmdGDLB94=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMCBTYWx0ZWRfX0gYEIXX495ym
 lv9BAehiIY9YxztejsfktD9VsPouYuJpQLVqX4YFZcBK8HBIWBGBr0I61/qrZPfFdWyM6sF9hUP
 /oRSTAOFrODgYeBEm0S9Nr044IwqtZNLPLr9GTgH+vWZJq4fJwOcHq5siJKASSfHaYJMMfg/3zN
 /wvYYdBx011EMY1FESTdFYEHevn+AhZzLP5BcHQEJqz63bn7uZ4VOQesrAHBMRbVTNvSAJXf6Zq
 bbSKINO2p7rGPNwyB2ENGAQ64f9wIUVStvDSNGC/694qJneJdX5IHfuhr6WzYxb1zTjNQ0pA5aw
 jsxn8wQmvL+Gec9i01JEvsFfGYRyBejSBPs1ZB4ZXaU/iMPVlI5ZkIjRnPUZ33d+tucv4TeGq8x
 cXe6VudT72CTCvHLmpL2SCBkm2aIVRtlUp8BdMn/nS3mRK+8HuJv3fjmyZXUUuZJQTuuC9IjdoJ
 O8upK1jNzc5P1rBm5ng==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b289f75 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=oNA7PWFDFhcFqdGfczEA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: wQ6M3sa73Om4TWL2Mfa1VK2zzotZXOj1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210010



On 12/19/2026 3:44 AM, Bjorn Helgaas wrote:
> [+cc Rafael, linux-pm]
>
> On Thu, Nov 26, 2026 at 10:47:00AM +0530, Krishna Chaitanya Chundru wrote:
>> dw_pcie_suspend_noirq() normally calls pci_host_common_d3cold_possible()
>> to check whether every downstream endpoint can be put into D3cold before
>> bothering to move the link to L2. If no endpoint supports it, the
>> function returns early and leaves the link up.
>>
>> Querying D3cold support during shutdown is actively harmful, not just
>> slow: pci_host_common_d3cold_possible() requires every active endpoint
>> to already be in PCI_D3hot, and returns false otherwise. If any endpoint
>> is still in D0 -- which is common, since endpoint drivers aren't
>> guaranteed to have suspended by the time the host's shutdown path runs
>> the check fails and dw_pcie_suspend_noirq() returns early without ever
>> moving the link to L2, leaving it up right up to the point where the
>> system cuts power/clocks to the controller.
>>
>> Add a force parameter to dw_pcie_suspend_noirq() that callers set
>> explicitly to force this behavior, still call
>> pci_host_common_d3cold_possible() unconditionally, since it's also how
>> pme_capable gets set, but ignore its return value and force L2 entry
>> regardless when force is set.
> This is already queued up and barring disaster will be included in
> v7.5.
>
> But I am concerned about the direction this is going.  My
> understanding (possibly incorrect because I'm pretty naive about power
> management) is that on x86/ACPI, there are cases where PCI devices are
> left in D0 during system suspend.  But I think the link typically
> stays up in those cases.
>
> I think it makes good sense to want the link to be in L2 and host
> controller power turned off for system suspend, but I think this
> should be done by having the endpoint drivers suspend devices to
> D3hot first.
>
> I don't think drivers that think their devices are staying in D0 will
> be happy when the link goes down.
Hi Bjorn,

The patch is needed only in shutdown case, when the kernel comes later it will
be fresh kernel start.
we are not going to use this in suspend resume case.

- Krishna Chaitanya.
>> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
>> ---
>>  drivers/pci/controller/dwc/pci-imx6.c             | 2 +-
>>  drivers/pci/controller/dwc/pci-layerscape.c       | 2 +-
>>  drivers/pci/controller/dwc/pcie-designware-host.c | 9 ++++-----
>>  drivers/pci/controller/dwc/pcie-designware.h      | 4 ++--
>>  drivers/pci/controller/dwc/pcie-dw-rockchip.c     | 2 +-
>>  drivers/pci/controller/dwc/pcie-eswin.c           | 2 +-
>>  drivers/pci/controller/dwc/pcie-nxp-s32g.c        | 2 +-
>>  drivers/pci/controller/dwc/pcie-qcom.c            | 2 +-
>>  drivers/pci/controller/dwc/pcie-rcar-gen4.c       | 2 +-
>>  drivers/pci/controller/dwc/pcie-stm32.c           | 2 +-
>>  drivers/pci/controller/dwc/pcie-ultrarisc.c       | 2 +-
>>  11 files changed, 15 insertions(+), 16 deletions(-)
>>
>> diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controller/dwc/pci-imx6.c
>> index 865438ffde87..5a410e89534f 100644
>> --- a/drivers/pci/controller/dwc/pci-imx6.c
>> +++ b/drivers/pci/controller/dwc/pci-imx6.c
>> @@ -1788,7 +1788,7 @@ static int imx_pcie_suspend_noirq(struct device *dev)
>>  		imx_pcie_assert_perst(imx_pcie, true);
>>  		imx_pcie->drvdata->enable_ref_clk(imx_pcie, false);
>>  	} else {
>> -		return dw_pcie_suspend_noirq(imx_pcie->pci);
>> +		return dw_pcie_suspend_noirq(imx_pcie->pci, false);
>>  	}
>>  
>>  	return 0;
>> diff --git a/drivers/pci/controller/dwc/pci-layerscape.c b/drivers/pci/controller/dwc/pci-layerscape.c
>> index 7c9fb3bef682..8481fe5a0bf0 100644
>> --- a/drivers/pci/controller/dwc/pci-layerscape.c
>> +++ b/drivers/pci/controller/dwc/pci-layerscape.c
>> @@ -370,7 +370,7 @@ static int ls_pcie_suspend_noirq(struct device *dev)
>>  	if (!pcie->drvdata->pm_support)
>>  		return 0;
>>  
>> -	return dw_pcie_suspend_noirq(pcie->pci);
>> +	return dw_pcie_suspend_noirq(pcie->pci, false);
>>  }
>>  
>>  static int ls_pcie_resume_noirq(struct device *dev)
>> diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
>> index ab343ed53ba5..0837bb9e67e0 100644
>> --- a/drivers/pci/controller/dwc/pcie-designware-host.c
>> +++ b/drivers/pci/controller/dwc/pcie-designware-host.c
>> @@ -1229,23 +1229,22 @@ static int dw_pcie_pme_turn_off(struct dw_pcie *pci)
>>  	return 0;
>>  }
>>  
>> -int dw_pcie_suspend_noirq(struct dw_pcie *pci)
>> +int dw_pcie_suspend_noirq(struct dw_pcie *pci, bool force)
>>  {
>> -	bool d3cold, pme_capable = false;
>> +	bool d3cold_possible, pme_capable = false;
>>  	int ret = 0;
>>  	u32 val;
>>  
>>  	if (!dw_pcie_link_up(pci))
>>  		goto stop_link;
>>  
>> -	d3cold = pci_host_common_d3cold_possible(pci->pp.bridge, &pme_capable);
>> -
>>  	/*
>>  	 * Enter L2 if D3cold is possible, or if the platform loses RC power
>>  	 * during suspend (in which case L2 entry is required to notify
>>  	 * endpoints before power loss, regardless of D3cold support).
>>  	 */
>> -	if (!d3cold && !pci->pp.suspend_poweroff)
>> +	d3cold_possible = pci_host_common_d3cold_possible(pci->pp.bridge, &pme_capable);
>> +	if (!d3cold_possible && !force && !pci->pp.suspend_poweroff)
>>  		return 0;
>>  
>>  	if (pci->pp.ops->pme_turn_off) {
>> diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
>> index 0ece9c433229..f774fc6d2a24 100644
>> --- a/drivers/pci/controller/dwc/pcie-designware.h
>> +++ b/drivers/pci/controller/dwc/pcie-designware.h
>> @@ -902,7 +902,7 @@ static inline enum dw_pcie_ltssm dw_pcie_get_ltssm(struct dw_pcie *pci)
>>  const char *dw_pcie_ltssm_status_string(enum dw_pcie_ltssm ltssm);
>>  
>>  #ifdef CONFIG_PCIE_DW_HOST
>> -int dw_pcie_suspend_noirq(struct dw_pcie *pci);
>> +int dw_pcie_suspend_noirq(struct dw_pcie *pci, bool force);
>>  int dw_pcie_resume_noirq(struct dw_pcie *pci);
>>  void dw_handle_msi_irq(struct dw_pcie_rp *pp);
>>  void dw_pcie_msi_init(struct dw_pcie_rp *pp);
>> @@ -915,7 +915,7 @@ int dw_pcie_allocate_msi_domains(struct dw_pcie_rp *pp);
>>  void __iomem *dw_pcie_own_conf_map_bus(struct pci_bus *bus, unsigned int devfn,
>>  				       int where);
>>  #else
>> -static inline int dw_pcie_suspend_noirq(struct dw_pcie *pci)
>> +static inline int dw_pcie_suspend_noirq(struct dw_pcie *pci, bool force)
>>  {
>>  	return 0;
>>  }
>> diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
>> index 1ce5f700b9cd..10c508f96ec5 100644
>> --- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
>> +++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
>> @@ -1047,7 +1047,7 @@ static int rockchip_pcie_suspend(struct device *dev)
>>  	if (rockchip->data->mode == DW_PCIE_EP_TYPE)
>>  		return 0;
>>  
>> -	ret = dw_pcie_suspend_noirq(pci);
>> +	ret = dw_pcie_suspend_noirq(pci, false);
>>  	if (ret)
>>  		return ret;
>>  
>> diff --git a/drivers/pci/controller/dwc/pcie-eswin.c b/drivers/pci/controller/dwc/pcie-eswin.c
>> index d08277e8cc69..04fe45e137b9 100644
>> --- a/drivers/pci/controller/dwc/pcie-eswin.c
>> +++ b/drivers/pci/controller/dwc/pcie-eswin.c
>> @@ -367,7 +367,7 @@ static int eswin_pcie_suspend_noirq(struct device *dev)
>>  {
>>  	struct eswin_pcie *pcie = dev_get_drvdata(dev);
>>  
>> -	return dw_pcie_suspend_noirq(&pcie->pci);
>> +	return dw_pcie_suspend_noirq(&pcie->pci, false);
>>  }
>>  
>>  static int eswin_pcie_resume_noirq(struct device *dev)
>> diff --git a/drivers/pci/controller/dwc/pcie-nxp-s32g.c b/drivers/pci/controller/dwc/pcie-nxp-s32g.c
>> index 386e44dd0477..cb9cc9327d85 100644
>> --- a/drivers/pci/controller/dwc/pcie-nxp-s32g.c
>> +++ b/drivers/pci/controller/dwc/pcie-nxp-s32g.c
>> @@ -365,7 +365,7 @@ static int s32g_pcie_suspend_noirq(struct device *dev)
>>  	struct s32g_pcie *s32g_pp = dev_get_drvdata(dev);
>>  	struct dw_pcie *pci = &s32g_pp->pci;
>>  
>> -	return dw_pcie_suspend_noirq(pci);
>> +	return dw_pcie_suspend_noirq(pci, false);
>>  }
>>  
>>  static int s32g_pcie_resume_noirq(struct device *dev)
>> diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
>> index a6a0e3ecd921..532779295734 100644
>> --- a/drivers/pci/controller/dwc/pcie-qcom.c
>> +++ b/drivers/pci/controller/dwc/pcie-qcom.c
>> @@ -2480,7 +2480,7 @@ static int qcom_pcie_suspend_noirq(struct device *dev)
>>  	if (!pcie)
>>  		return 0;
>>  
>> -	ret = dw_pcie_suspend_noirq(pcie->pci);
>> +	ret = dw_pcie_suspend_noirq(pcie->pci, false);
>>  	if (ret)
>>  		return ret;
>>  
>> diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
>> index ba8e6b297674..e3807da316c8 100644
>> --- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
>> +++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
>> @@ -1071,7 +1071,7 @@ static int rcar_gen4_pcie_suspend_noirq(struct device *dev)
>>  	if (rcar->drvdata->mode != DW_PCIE_RC_TYPE)
>>  		return 0;
>>  
>> -	return dw_pcie_suspend_noirq(&rcar->dw);
>> +	return dw_pcie_suspend_noirq(&rcar->dw, false);
>>  }
>>  
>>  static int rcar_gen4_pcie_resume_noirq(struct device *dev)
>> diff --git a/drivers/pci/controller/dwc/pcie-stm32.c b/drivers/pci/controller/dwc/pcie-stm32.c
>> index 349618ea5b9c..7b3a8c1b04a4 100644
>> --- a/drivers/pci/controller/dwc/pcie-stm32.c
>> +++ b/drivers/pci/controller/dwc/pcie-stm32.c
>> @@ -78,7 +78,7 @@ static int stm32_pcie_suspend_noirq(struct device *dev)
>>  	struct stm32_pcie *stm32_pcie = dev_get_drvdata(dev);
>>  	int ret;
>>  
>> -	ret = dw_pcie_suspend_noirq(&stm32_pcie->pci);
>> +	ret = dw_pcie_suspend_noirq(&stm32_pcie->pci, false);
>>  	if (ret)
>>  		return ret;
>>  
>> diff --git a/drivers/pci/controller/dwc/pcie-ultrarisc.c b/drivers/pci/controller/dwc/pcie-ultrarisc.c
>> index 514e08a12b5a..8cf8b81a0de1 100644
>> --- a/drivers/pci/controller/dwc/pcie-ultrarisc.c
>> +++ b/drivers/pci/controller/dwc/pcie-ultrarisc.c
>> @@ -187,7 +187,7 @@ static int ultrarisc_pcie_suspend_noirq(struct device *dev)
>>  	if (pci->suspended)
>>  		return 0;
>>  
>> -	ret = dw_pcie_suspend_noirq(pci);
>> +	ret = dw_pcie_suspend_noirq(pci, false);
>>  	if (ret)
>>  		return ret;
>>  
>>
>> -- 
>> 2.34.1
>>

