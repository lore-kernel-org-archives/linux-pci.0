Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797995166;
	b=aJmyxPFc4dgKFo6QJQ6lMa/kI6ElhWKRjGemYjiQ9yd2dvdemCEaG+sgIXnC9JQgyNVF
	 SkKwitI+9RgGzCrOo4xAHANMXaQrDXyoHHz5jkn7g86dNM68esPFKkAWcxZtr26/tyWsh
	 H+iD/sxAVBunGztQRkMcnvHwU5n801WoB5s/JrVH3TzauTcT0Kfzvd9+K/qHX5SN30b19
	 64HYXwmikvUcRssZv0Ofe7UwvaEHpqzbD1eUHqzSD/ruZBd6kigT4cnvnYz2Yi+bxwaVB
	 MUW8qa+2EXDdAp6iHUHXYsUdWCt7Umhzc8xamn5+yn9x9Ce6+H8BHN7w9NKIf248dcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797995166;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N0S5VdVEthWXrV0zx+3qgLg1ifSXiMGzWL0KnbJCKaI=;
	b=usbxOjJifFIPJ5T01OE8eRlpcetjIo6FGtaqUYuY/18WIHS0mQPavvQXP4JUueh6z7/h
	 GVtjcFqf+FGDjBI8JTP/8VoFa+6Qmayt4hz6Wh7PCpF/mzUsDEFvjSU5GmWaYPSYW8BZc
	 /UcSmmX+WX24VVVsEdJE9tNCJNNuinjn91eagdkbXRqRlE3C6dNCZT9vNxxJCaecyvvX5
	 fOsENk3jOOeLrwS0p9Pg1NigddRpwSzWK59N+ya/ZaZfcNuldGtBIIW6clf7NfoRwWtty
	 d52WaKDAT/xTWDcUBkR1ofKL+3ucSN7C8Geqts4p6L4GsM+h892MgyQxRv2ex213dhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LixFLLHW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d05xKamV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFBF606A338
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 03:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AFBF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LixFLLHW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d05xKamV
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0kVSf680146
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 03:06:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N0S5VdVEthWXrV0zx+3qgLg1ifSXiMGzWL0KnbJCKaI=; b=LixFLLHW6OvJ4dkQ
	B8a46yFS93FYR4ERF2PNV4KGv+4tjNJGTHnJfQGeYrkLvqoPxSg8YwnKWcMZJWEH
	OrPI8we2CZ0XePlJvbeDn+fSZBlNoBNzbag1nTXnwbs84k89dbE7daUakOzd8SKM
	kWQZZim/Lzj/L9bNOdFhASgoBo1cR3nHaDSVjqeXf1L9MjlbezONuZZw4HRTeo39
	FbLPSuUTCvmfzMIoYkTtksQwjDWuwQ0b49zpPvwnwc/OtG/Xjhn9xmdLHb50GpG1
	UxgvOyGsSDOAnPxGjKAiUXbn0xKSCX4b2fyjO7gT/US/0s+Z3FzhwXZsXuuiGQjz
	tOIEyw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb27vp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 03:06:04 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd652c0385bso969880a12.2
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 19:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797995164; x=1798599964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N0S5VdVEthWXrV0zx+3qgLg1ifSXiMGzWL0KnbJCKaI=;
        b=d05xKamVSu3ZHKXoT6WFW+YnywSsAhmZwccPBCtvW+np6ud4Cn+zafNgtVmb9bnA8O
         pwIOSkO2Hb91Tso0LWki8b5Y4yubB3+Hy2Kvt5Jy/FvWHyqBKLDBFBeAfrzbBxOqTBDh
         KSwSHDEgytaybGir0cm2wVBHH43yoeiTkbid1fZ66Fvm0T5RnoKt9xhQUPpZT0Z5/Rrl
         E9juqlYf5sKCjJhBpei1t4/P501kATJrueqUI7BDScMSGJDvN9a9ZENfnAx9HTNnwWjr
         2wpF9eX54UIeXaENyQVc+KIjOk+aOp7u67a9fQ8NDAsXz5KWIwReTpWho4JgVXpS4+0j
         eWoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797995164; x=1798599964;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N0S5VdVEthWXrV0zx+3qgLg1ifSXiMGzWL0KnbJCKaI=;
        b=vqfXvEzz7cy2Zo1Zm8EWvKlePi9uSS/PGSzLVusYtDe94ObnZ2UU3/8U2hbqmvwJIA
         kYspaWhihFTBvd6AHAPL3E8vnVki1Lhxgo6kAeQreNQFPoB0p0xXmYsR6TtP1+DK+ZU/
         W4eBoGsLoD/HXtF3lvk7mkKN9mRGdvliPiqKftbxFYTe/TFsi/Z0owxqVA4Aello7314
         1k0nosXRrFPr2nTbZXVjB7gnaYj3Mcu9mJlHQi0kO+M4TOjOre2JmzZNrGfb3KIdYkL0
         jUZdCVNXwa7lYtEjmTu8CUf/IvmyfaUkxlTcMWXQqrhHRkifiZw01bWB7RrRqNndyHIH
         GN7Q==
X-Forwarded-Encrypted: i=1; AL+hErHp13v9msgXJAsCsteMXm55GjDjZUmJdNbKDOYRHkeEXsGuAZmQmc0DmaPdKzEdhiBOrz87Fks9CTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFICaUqoCIyscKJU1O9cNZhWbrD+/VA/tCUvEB5D8WNY6VaRDXI
	qvyebvgQncvzd3k5ru0LHx+ZEqk00iPvqGOc0WyMnaiQH93/+BMogRlj+TUvLSYWJvs5B1t7upA
	mXWwVKj0aGlU8Wr/QleV6Oae0h9ZhEiL2zNUlGTZYcdA9NyisfG2qDhI9dKR4TeE=
X-Gm-Gg: AZFdTZei6Q+dMfnTOCrjlDcs6ByGKYfPnLqCOrjTvilNMr2ENbNAv/wwtmabbCb6vnc
	bBsf61jcLPOItxhmxp5jM5kjJkKqJw7DTFHoHjqN89JhQCWjU3nth2YQ+wQj28R4VTEtB1fd4P/
	ujMwHC6+5RvoDz6qX/43i/+bNUDyEFfMN52nfJWcINfzlT2Uylniwr8PtrLQJmGQTa/EaFDYQbk
	n2hFNayngFQvmjTiLkDvXLsr9QN0NTMtTJeC1TbCkJzX0r0FSpqORoK6m8YuIwdsplETA1hjPuH
	B1gZM+F8he6nxMjAq1KXg5WPTIXNXQBI8Bv6x970rdLyl7smlxTbWQ9xxFfqfLqQ7nqU5BMikQv
	/R05hrZP905bqxF1njk6QOL1+P2RXAAa1mCYa5CG09kdBo15/RROk4SgoclB7ZsQ1BYL4BkY5t4
	TJS8dX5ztYExV3m8sGSq1ghQ==
X-Received: by 2002:a17:902:e805:b0:2f7:163f:e4c9 with SMTP id d9443c01a7336-2f7722cca5bmr40375505ad.32.1797995163659;
        Tue, 22 Dec 2026 19:06:03 -0800 (PST)
X-Received: by 2002:a17:902:e805:b0:2f7:163f:e4c9 with SMTP id d9443c01a7336-2f7722cca5bmr40375205ad.32.1797995163123;
        Tue, 22 Dec 2026 19:06:03 -0800 (PST)
Received: from [192.168.55.107] ([223.196.173.155])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e6667esm51153345ad.62.2026.12.22.19.05.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 19:06:02 -0800 (PST)
Message-ID: <cecf925a-76a0-4c92-b233-111f839b8426@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 08:35:57 +0530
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
References: <20261221192450.GA3205223@bhelgaas>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261221192450.GA3205223@bhelgaas>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: SRh0fSoEASIbPNAxy4PwojR39uveUYRF
X-Proofpoint-ORIG-GUID: SRh0fSoEASIbPNAxy4PwojR39uveUYRF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwOSBTYWx0ZWRfX5Ctq7Jvpo9xq
 724PxFhFXQHhRWqYyasZf/h2wvbQrFvTGBU6FC5oOkIFvzNCCxrDguyjhJciM0cdiow4jephTqN
 Kn8bbcaRe/n/MQqkS21hpgjf4ko9/ho=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwOSBTYWx0ZWRfXwN0OzozBF+LR
 SnASyDGn201tvASw6FSuERoGva8NokhuqBeyVqi8jLIG/+RfltSRu8Zerd3YIcDMT7FqDK33Sx0
 pm5Q+CyYzUliP/FlO2wUoKwmWBb4ylkI68Olb85FEklkK9nZaTaOmobZIsg5z8gppYEmqQRViPN
 j3pmw4TcMU2Tv5xLIXe3nBKd/CVq/zpnKpNGUe2DD60JzZ9S/UCBMFARlBR1VkM6RLlgqLUoyEC
 1ioncIx/qgChjd1vKiq96zPVLUmrd1IlXcmBNDbgWCij8c0gTFIXOgkqvxTvwF6GxyhBn3hny99
 FzXhzQrdcZPzHLrcLlkfU7buEnLR82Y8gcqn2EcREQjxBksDxwX8M+jJ+l6+fxEpxuGrSZv1/fz
 GnD2acDeZ2ZDCjNxR3NAI7HCDXmmnWoACQgW1Qp9W+nywBqeXSb7uTL1NuklwAAgWAcuTj8GtRL
 H9kikxg4KZtubRNjo8w==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b3a9c cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=CFYN0o9zTCzbqv5cRVBZAw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=kmOFee5fUp4JfWR6fc8A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_01,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230009



On 12/22/2026 12:54 AM, Bjorn Helgaas wrote:
> On Mon, Dec 21, 2026 at 09:09:25AM +0530, Krishna Chaitanya Chundru wrote:
>> On 12/19/2026 3:44 AM, Bjorn Helgaas wrote:
>>> On Thu, Nov 26, 2026 at 10:47:00AM +0530, Krishna Chaitanya Chundru wrote:
>>>> dw_pcie_suspend_noirq() normally calls pci_host_common_d3cold_possible()
>>>> to check whether every downstream endpoint can be put into D3cold before
>>>> bothering to move the link to L2. If no endpoint supports it, the
>>>> function returns early and leaves the link up.
>>>>
>>>> Querying D3cold support during shutdown is actively harmful, not just
>>>> slow: pci_host_common_d3cold_possible() requires every active endpoint
>>>> to already be in PCI_D3hot, and returns false otherwise. If any endpoint
>>>> is still in D0 -- which is common, since endpoint drivers aren't
>>>> guaranteed to have suspended by the time the host's shutdown path runs
>>>> the check fails and dw_pcie_suspend_noirq() returns early without ever
>>>> moving the link to L2, leaving it up right up to the point where the
>>>> system cuts power/clocks to the controller.
>>>>
>>>> Add a force parameter to dw_pcie_suspend_noirq() that callers set
>>>> explicitly to force this behavior, still call
>>>> pci_host_common_d3cold_possible() unconditionally, since it's also how
>>>> pme_capable gets set, but ignore its return value and force L2 entry
>>>> regardless when force is set.
>>> This is already queued up and barring disaster will be included in
>>> v7.5.
>>>
>>> But I am concerned about the direction this is going.  My
>>> understanding (possibly incorrect because I'm pretty naive about power
>>> management) is that on x86/ACPI, there are cases where PCI devices are
>>> left in D0 during system suspend.  But I think the link typically
>>> stays up in those cases.
>>>
>>> I think it makes good sense to want the link to be in L2 and host
>>> controller power turned off for system suspend, but I think this
>>> should be done by having the endpoint drivers suspend devices to
>>> D3hot first.
>>>
>>> I don't think drivers that think their devices are staying in D0 will
>>> be happy when the link goes down.
>> The patch is needed only in shutdown case, when the kernel comes
>> later it will be fresh kernel start.
>>
>> we are not going to use this in suspend resume case.
> If we only want this for shutdown/reboot, and not for suspend/resume,
> I think the problem is naming.  Using "dw_pcie_suspend_noirq()" with a
> "force" parameter doesn't convey any information about this being a
> shutdown path, and controller drivers might misuse it in the future.
>
> Maybe this should be done with a "shutdown" helper?  Something like
> this?
>
>   static int dw_pcie_enter_l2(struct dw_pcie *pci, bool pme_capable)
>   {
>       if (pci->pp.ops->pme_turn_off) {
>           pci->pp.ops->pme_turn_off(&pci->pp);
>       } else {
>           ret = dw_pcie_pme_turn_off(pci);
>           if (ret)
>               return ret;
>       }
>
>       /* ... existing L2 wait / stop_link / PME handling ... */
>
>       return ret;
>   }
>
>   int dw_pcie_suspend_noirq(struct dw_pcie *pci)
>   {
>       if (!dw_pcie_link_up(pci))
>           goto stop_link;
>
>       d3cold_possible = pci_host_common_d3cold_possible(pci->pp.bridge,
>                                                         &pme_capable);
>
>       /*
>        * Enter L2 if D3cold is possible, or if the platform loses RC power
>        * during suspend (regardless of D3cold support).
>        */
>       if (!d3cold_possible && !pci->pp.suspend_poweroff)
>           return 0;
>
>       return dw_pcie_enter_l2(pci, pme_capable);
>
>   stop_link:
>       dw_pcie_stop_link(pci);
>       return 0;
>   }
>
>   void dw_pcie_shutdown(struct dw_pcie *pci)
>   {
>       if (!dw_pcie_link_up(pci)) {
>           dw_pcie_stop_link(pci);
>           return;
>       }
>
>       /*
>        * During shutdown/reboot, all endpoint ->shutdown() callbacks have
>        * already run, so skip the pci_host_common_d3cold_possible() check
>        * and force L2 entry unconditionally.
>        */
>       dw_pcie_enter_l2(pci, false);
>   }
I will take this patch as follow up patch, as existing patch got merged.

- Krishna Chaitanya.
>>>> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
>>>> ---
>>>>  drivers/pci/controller/dwc/pci-imx6.c             | 2 +-
>>>>  drivers/pci/controller/dwc/pci-layerscape.c       | 2 +-
>>>>  drivers/pci/controller/dwc/pcie-designware-host.c | 9 ++++-----
>>>>  drivers/pci/controller/dwc/pcie-designware.h      | 4 ++--
>>>>  drivers/pci/controller/dwc/pcie-dw-rockchip.c     | 2 +-
>>>>  drivers/pci/controller/dwc/pcie-eswin.c           | 2 +-
>>>>  drivers/pci/controller/dwc/pcie-nxp-s32g.c        | 2 +-
>>>>  drivers/pci/controller/dwc/pcie-qcom.c            | 2 +-
>>>>  drivers/pci/controller/dwc/pcie-rcar-gen4.c       | 2 +-
>>>>  drivers/pci/controller/dwc/pcie-stm32.c           | 2 +-
>>>>  drivers/pci/controller/dwc/pcie-ultrarisc.c       | 2 +-
>>>>  11 files changed, 15 insertions(+), 16 deletions(-)
>>>>
>>>> diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controller/dwc/pci-imx6.c
>>>> index 865438ffde87..5a410e89534f 100644
>>>> --- a/drivers/pci/controller/dwc/pci-imx6.c
>>>> +++ b/drivers/pci/controller/dwc/pci-imx6.c
>>>> @@ -1788,7 +1788,7 @@ static int imx_pcie_suspend_noirq(struct device *dev)
>>>>  		imx_pcie_assert_perst(imx_pcie, true);
>>>>  		imx_pcie->drvdata->enable_ref_clk(imx_pcie, false);
>>>>  	} else {
>>>> -		return dw_pcie_suspend_noirq(imx_pcie->pci);
>>>> +		return dw_pcie_suspend_noirq(imx_pcie->pci, false);
>>>>  	}
>>>>  
>>>>  	return 0;
>>>> diff --git a/drivers/pci/controller/dwc/pci-layerscape.c b/drivers/pci/controller/dwc/pci-layerscape.c
>>>> index 7c9fb3bef682..8481fe5a0bf0 100644
>>>> --- a/drivers/pci/controller/dwc/pci-layerscape.c
>>>> +++ b/drivers/pci/controller/dwc/pci-layerscape.c
>>>> @@ -370,7 +370,7 @@ static int ls_pcie_suspend_noirq(struct device *dev)
>>>>  	if (!pcie->drvdata->pm_support)
>>>>  		return 0;
>>>>  
>>>> -	return dw_pcie_suspend_noirq(pcie->pci);
>>>> +	return dw_pcie_suspend_noirq(pcie->pci, false);
>>>>  }
>>>>  
>>>>  static int ls_pcie_resume_noirq(struct device *dev)
>>>> diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
>>>> index ab343ed53ba5..0837bb9e67e0 100644
>>>> --- a/drivers/pci/controller/dwc/pcie-designware-host.c
>>>> +++ b/drivers/pci/controller/dwc/pcie-designware-host.c
>>>> @@ -1229,23 +1229,22 @@ static int dw_pcie_pme_turn_off(struct dw_pcie *pci)
>>>>  	return 0;
>>>>  }
>>>>  
>>>> -int dw_pcie_suspend_noirq(struct dw_pcie *pci)
>>>> +int dw_pcie_suspend_noirq(struct dw_pcie *pci, bool force)
>>>>  {
>>>> -	bool d3cold, pme_capable = false;
>>>> +	bool d3cold_possible, pme_capable = false;
>>>>  	int ret = 0;
>>>>  	u32 val;
>>>>  
>>>>  	if (!dw_pcie_link_up(pci))
>>>>  		goto stop_link;
>>>>  
>>>> -	d3cold = pci_host_common_d3cold_possible(pci->pp.bridge, &pme_capable);
>>>> -
>>>>  	/*
>>>>  	 * Enter L2 if D3cold is possible, or if the platform loses RC power
>>>>  	 * during suspend (in which case L2 entry is required to notify
>>>>  	 * endpoints before power loss, regardless of D3cold support).
>>>>  	 */
>>>> -	if (!d3cold && !pci->pp.suspend_poweroff)
>>>> +	d3cold_possible = pci_host_common_d3cold_possible(pci->pp.bridge, &pme_capable);
>>>> +	if (!d3cold_possible && !force && !pci->pp.suspend_poweroff)
>>>>  		return 0;
>>>>  
>>>>  	if (pci->pp.ops->pme_turn_off) {
>>>> diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
>>>> index 0ece9c433229..f774fc6d2a24 100644
>>>> --- a/drivers/pci/controller/dwc/pcie-designware.h
>>>> +++ b/drivers/pci/controller/dwc/pcie-designware.h
>>>> @@ -902,7 +902,7 @@ static inline enum dw_pcie_ltssm dw_pcie_get_ltssm(struct dw_pcie *pci)
>>>>  const char *dw_pcie_ltssm_status_string(enum dw_pcie_ltssm ltssm);
>>>>  
>>>>  #ifdef CONFIG_PCIE_DW_HOST
>>>> -int dw_pcie_suspend_noirq(struct dw_pcie *pci);
>>>> +int dw_pcie_suspend_noirq(struct dw_pcie *pci, bool force);
>>>>  int dw_pcie_resume_noirq(struct dw_pcie *pci);
>>>>  void dw_handle_msi_irq(struct dw_pcie_rp *pp);
>>>>  void dw_pcie_msi_init(struct dw_pcie_rp *pp);
>>>> @@ -915,7 +915,7 @@ int dw_pcie_allocate_msi_domains(struct dw_pcie_rp *pp);
>>>>  void __iomem *dw_pcie_own_conf_map_bus(struct pci_bus *bus, unsigned int devfn,
>>>>  				       int where);
>>>>  #else
>>>> -static inline int dw_pcie_suspend_noirq(struct dw_pcie *pci)
>>>> +static inline int dw_pcie_suspend_noirq(struct dw_pcie *pci, bool force)
>>>>  {
>>>>  	return 0;
>>>>  }
>>>> diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
>>>> index 1ce5f700b9cd..10c508f96ec5 100644
>>>> --- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
>>>> +++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
>>>> @@ -1047,7 +1047,7 @@ static int rockchip_pcie_suspend(struct device *dev)
>>>>  	if (rockchip->data->mode == DW_PCIE_EP_TYPE)
>>>>  		return 0;
>>>>  
>>>> -	ret = dw_pcie_suspend_noirq(pci);
>>>> +	ret = dw_pcie_suspend_noirq(pci, false);
>>>>  	if (ret)
>>>>  		return ret;
>>>>  
>>>> diff --git a/drivers/pci/controller/dwc/pcie-eswin.c b/drivers/pci/controller/dwc/pcie-eswin.c
>>>> index d08277e8cc69..04fe45e137b9 100644
>>>> --- a/drivers/pci/controller/dwc/pcie-eswin.c
>>>> +++ b/drivers/pci/controller/dwc/pcie-eswin.c
>>>> @@ -367,7 +367,7 @@ static int eswin_pcie_suspend_noirq(struct device *dev)
>>>>  {
>>>>  	struct eswin_pcie *pcie = dev_get_drvdata(dev);
>>>>  
>>>> -	return dw_pcie_suspend_noirq(&pcie->pci);
>>>> +	return dw_pcie_suspend_noirq(&pcie->pci, false);
>>>>  }
>>>>  
>>>>  static int eswin_pcie_resume_noirq(struct device *dev)
>>>> diff --git a/drivers/pci/controller/dwc/pcie-nxp-s32g.c b/drivers/pci/controller/dwc/pcie-nxp-s32g.c
>>>> index 386e44dd0477..cb9cc9327d85 100644
>>>> --- a/drivers/pci/controller/dwc/pcie-nxp-s32g.c
>>>> +++ b/drivers/pci/controller/dwc/pcie-nxp-s32g.c
>>>> @@ -365,7 +365,7 @@ static int s32g_pcie_suspend_noirq(struct device *dev)
>>>>  	struct s32g_pcie *s32g_pp = dev_get_drvdata(dev);
>>>>  	struct dw_pcie *pci = &s32g_pp->pci;
>>>>  
>>>> -	return dw_pcie_suspend_noirq(pci);
>>>> +	return dw_pcie_suspend_noirq(pci, false);
>>>>  }
>>>>  
>>>>  static int s32g_pcie_resume_noirq(struct device *dev)
>>>> diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
>>>> index a6a0e3ecd921..532779295734 100644
>>>> --- a/drivers/pci/controller/dwc/pcie-qcom.c
>>>> +++ b/drivers/pci/controller/dwc/pcie-qcom.c
>>>> @@ -2480,7 +2480,7 @@ static int qcom_pcie_suspend_noirq(struct device *dev)
>>>>  	if (!pcie)
>>>>  		return 0;
>>>>  
>>>> -	ret = dw_pcie_suspend_noirq(pcie->pci);
>>>> +	ret = dw_pcie_suspend_noirq(pcie->pci, false);
>>>>  	if (ret)
>>>>  		return ret;
>>>>  
>>>> diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
>>>> index ba8e6b297674..e3807da316c8 100644
>>>> --- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
>>>> +++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
>>>> @@ -1071,7 +1071,7 @@ static int rcar_gen4_pcie_suspend_noirq(struct device *dev)
>>>>  	if (rcar->drvdata->mode != DW_PCIE_RC_TYPE)
>>>>  		return 0;
>>>>  
>>>> -	return dw_pcie_suspend_noirq(&rcar->dw);
>>>> +	return dw_pcie_suspend_noirq(&rcar->dw, false);
>>>>  }
>>>>  
>>>>  static int rcar_gen4_pcie_resume_noirq(struct device *dev)
>>>> diff --git a/drivers/pci/controller/dwc/pcie-stm32.c b/drivers/pci/controller/dwc/pcie-stm32.c
>>>> index 349618ea5b9c..7b3a8c1b04a4 100644
>>>> --- a/drivers/pci/controller/dwc/pcie-stm32.c
>>>> +++ b/drivers/pci/controller/dwc/pcie-stm32.c
>>>> @@ -78,7 +78,7 @@ static int stm32_pcie_suspend_noirq(struct device *dev)
>>>>  	struct stm32_pcie *stm32_pcie = dev_get_drvdata(dev);
>>>>  	int ret;
>>>>  
>>>> -	ret = dw_pcie_suspend_noirq(&stm32_pcie->pci);
>>>> +	ret = dw_pcie_suspend_noirq(&stm32_pcie->pci, false);
>>>>  	if (ret)
>>>>  		return ret;
>>>>  
>>>> diff --git a/drivers/pci/controller/dwc/pcie-ultrarisc.c b/drivers/pci/controller/dwc/pcie-ultrarisc.c
>>>> index 514e08a12b5a..8cf8b81a0de1 100644
>>>> --- a/drivers/pci/controller/dwc/pcie-ultrarisc.c
>>>> +++ b/drivers/pci/controller/dwc/pcie-ultrarisc.c
>>>> @@ -187,7 +187,7 @@ static int ultrarisc_pcie_suspend_noirq(struct device *dev)
>>>>  	if (pci->suspended)
>>>>  		return 0;
>>>>  
>>>> -	ret = dw_pcie_suspend_noirq(pci);
>>>> +	ret = dw_pcie_suspend_noirq(pci, false);
>>>>  	if (ret)
>>>>  		return ret;
>>>>  
>>>>
>>>> -- 
>>>> 2.34.1
>>>>

