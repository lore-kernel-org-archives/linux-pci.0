Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797995686;
	b=CVXi4QYZmdENZgoZmbfZYVl2MgzR30RMsXKjZYxR4Mh12LaauUdFf05+etLMukFbySIG
	 Zkt5EZYApj6/yzznwl/YGmUp0EaRQtw1oCevsXdHuFeEHDTZlPAPLKnLc9uGKIkGMcdIi
	 YZxvxOqevEM8JETLX2jXQMonp/w3SzBAI0NuVdHjVsBz8tZgrFY5V5HJ9dppnpE8F3RsO
	 3O3RGJ9EZXADEDFGLgvNpUNPrx0R1lzywWvXHuYP59OKd0ZaT5ouJAKwCsdMT6qFj9JcB
	 XkncGcm+cuInkSwOAMbVB2ZBhbpbodq788SX0X+wiPp+J2/1w+zFyS1weM1gPDuv8rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797995686;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kDzJuBWx9kiFsKPzmIAjpTSfONhNvnucUmkMXjwDWhY=;
	b=RiBU/80e+uaMhWLJRAmPonmLct/JuThLf1f8JC0dqN7E54oM2g+kReXfjOZREePkOPdc
	 qpM9QQdzF7C8FkbUp8Zfjv56lamA78EzdXIZlt7Y/823A3NLOpJMwVLolXNQMRlfdZFwm
	 sTqUI1sk1caY5UthNEIt5/T079+vavJHPRtqAU9+CMaJkchcJheYuvT/0aZzMzC9Ew2ni
	 VjCz0zogwgEgvviLpFyQRAg2NQqlLITIekgurDAst+zQhLaHbf+cRd1sjFxEclW73/dJ5
	 IAP7agqnegir+uKBdhNsl6BDOyOxEf1VUTTGSZ/jhK5DZlJM4/XkvC1xRNPyjQiXqtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNOXUAcL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gmqk4tB6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D090606A334
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 03:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D090606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNOXUAcL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gmqk4tB6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0kEYQ1208939
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 03:14:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kDzJuBWx9kiFsKPzmIAjpTSfONhNvnucUmkMXjwDWhY=; b=nNOXUAcL2cQg2wJj
	GirCAesesF233G0KD/3L6x6jKRIHaUmWMARftbm7kO0HmVhl/ltHgZ2g71Yjy3yw
	HgLV4puZIV/66bzZUgZcXoEZaKGmkNe6ppJmfPPfPsSycsdcpOMRJVp11PhLs822
	AukPs45s8Ao/w4wLNG9175VUYUb0gHj5TKc1E1IosStX9bf3swAg73skBxAMfyGb
	WTn2JXdEElISiuj4hV8lhKFiF2Zg+XCzhr8Ki8A9qJUyjDsOekoD2QbjV5ffCarT
	KVJiycvCQ2Kjxy1HC/LSxOAST7T2biQba5qELNZzgrzrlC61xSik1gN/GBmCJR5K
	rpbJRg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww399r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 03:14:44 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce139d76d1eso916380a12.0
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 19:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797995684; x=1798600484; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kDzJuBWx9kiFsKPzmIAjpTSfONhNvnucUmkMXjwDWhY=;
        b=Gmqk4tB6bMcaZzDwZngodg9T4g5kUidThXw1yITpScJ03TMi+/c7nW9Ku5BJEyldeD
         dHYcfD1lBIeGekWAAP/kkI91eZiEpfjwPPXGS161+2lvKGoQCTtDxawRYWuSXtLVh2ur
         gnPLJpW+OjY4Rp+gnyPKWC73wr8nXOi6dTvWYH772/v/fe7mw2A9ealJl2QKzlaCmh+q
         oZ5US6HuoGvfIE+TtUetgBvXLtFWaW+GRqspdxqtBHIez+R+F+3izaE7Al/Cf9MXcLyD
         fqxVfaWHQER07tl3DBcUp3obJ4l4seQ8db4jD71kNeVpQOhXyGfsNBYQiNOV7oNR0l6L
         uVBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797995684; x=1798600484;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kDzJuBWx9kiFsKPzmIAjpTSfONhNvnucUmkMXjwDWhY=;
        b=UqPpSEruuuC8Ql55gomip8+jKoESmu4v+ELRvLdQDA+2B1RCagsIdYgRqTHG8c42mR
         qf35NwjMykEMythNnxGR5YmJt9DJIQm7TytV3g19kSHnTS9T1DB55a/ka3Fp+TGhbhc2
         41181fo75jI1fnN8pnHLnlPBaHSh3NdI0uR0Pq8QL4QBYIMMAf8KeNNHjAtqOczwzscT
         xYk1nyEVQovZSMOTtJhGHjHu3+wzc59Zy8HUf8qo4bHjrLtl85RZA1X9lGl1WOmEAxg9
         xNAGjwBOL5funC5lft0+7JWWFlFDwMaVS4EoLK7dR5HZR3EXw2Vp4SKdadL6mgT3e03H
         PFXw==
X-Forwarded-Encrypted: i=1; AL+hErEKWxP87OznU1GpHXWSrZ3mAJU6FJ2FeNA+nIp8Zr9+Ph0xnjLJGJagqmNsD1T48lB/BymJOFl+gig=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwqa80tpO+ZWdjc5MJ097qvXMJ5sbc75XjPbxoE9lVgczL8yHN
	pKZtNRFvY9U+q8V9u/gw8FXM8DkNXu50ACKIl6FZ4cDf23vdHxZQCM1DgeVryOtiO4riD+055HL
	dU4v+XZ9IH6wMHETVfRTkKcMlpOwsi+tLdNaeZeQo2wy9GWr2YHc7Ob5HW5Hqa0liwqxezEg=
X-Gm-Gg: AZFdTZfkcu3aPm/CWFzdpISEXXz6cyZaH1uTTwVM3wGIBsmk7/xDPeSl1vp8cESvG5A
	Swby6YbDkrQ97XZQrrOBXaI0BxI+I+nE8iGPMCqDdtsYxg0Y5Sc1h93JBwOKWIiI7owKUU51s8j
	7fKMSQIJQBF1JfCdXzP0TN1v3ThQKe8b25a0FIvoic5tF2Lp4sLwiYVYCIaFvTQRXjQipl8Q5W6
	3Tu7v8nphEL07RKHex/L5CBZW81KQ1tpZGslVm0Xp4j0c68zsPhZx67FaDv2VL9Zbjykd7Ag5Sn
	f63LEHllHnJJoCi7yFpuThHpe4CK0A4vau26Ns7JTd4AUYE5ycoakyT3kE//qWOqf9dwSxcZW8E
	pHEm80IZUdv4X/j9Jel0HMzfAN0l4OZCsXXBSYtsefc3NhBZFEtXKw2kJg39E9eGbEmmLI6JqRC
	YSAftwMha3gcX2nn4BzBhljg==
X-Received: by 2002:a05:6a21:e08a:b0:424:d0bf:e02d with SMTP id adf61e73a8af0-430dcb31385mr4179937637.19.1797995683943;
        Tue, 22 Dec 2026 19:14:43 -0800 (PST)
X-Received: by 2002:a05:6a21:e08a:b0:424:d0bf:e02d with SMTP id adf61e73a8af0-430dcb31385mr4179907637.19.1797995683435;
        Tue, 22 Dec 2026 19:14:43 -0800 (PST)
Received: from [192.168.55.107] ([223.196.174.143])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm10251626a12.24.2026.12.22.19.14.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 19:14:43 -0800 (PST)
Message-ID: <92dafde7-4761-4153-b7c2-734b701c9596@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 08:44:37 +0530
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
Subject: Re: [PATCH v10 3/4] PCI: dwc: Add dw_pcie_mask_msi() to mask chained
 MSI without freeing domain
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Jingoo Han <jingoohan1@gmail.com>,
        Manivannan Sadhasivam
 <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Nirmal Patel <nirmal.patel@linux.intel.com>,
        Jonathan Derrick <jonathan.derrick@linux.dev>,
        konrad.dybcio@oss.qualcomm.com, linux-pci@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261221212829.GA3235269@bhelgaas>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261221212829.GA3235269@bhelgaas>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b3ca4 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=R1tN6bRAe/W5zvjsDQapNw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=JMrPHZUasLYAkcdIk2cA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: RxXJclBF6_JWjIuml2E6IXYah5CecECt
X-Proofpoint-ORIG-GUID: RxXJclBF6_JWjIuml2E6IXYah5CecECt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxMCBTYWx0ZWRfX4Tzfna7B/CaV
 I8Ti8AcCLXS1aKjsqxZd7pfgnYkOaHUIEZV0zvV9eJLVk3J3wAhBGCDbdayJSqejth82mB6VUtc
 BC60P1KvPqprmMymX4AoSqdVmLowr/Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxMCBTYWx0ZWRfX/DdJV0DCm7/1
 m8zHyRCTJIa9LasGFEvR+El+mRAWpONQn5B7m5P1iPERMNG8Fixg7MgDc4NdEp5F334HuSsPGDE
 6uNiHGAm4mXWBBR189ZXbpOlUrBsXekefOnfkHAAT40Mkfb0N5P0/X2grp36ugrgvRk10CMM5lV
 ULz/KRcEUwKSY4jEPrl1whVPMNn+Ale7QxXw7rWuT3BO8/QywBogIRUxfECdPcdQ4n1BSWXlsp0
 c/0ltRW3BYP4Ix/6MzA1MB96BzLFKV0mJZ+rIpejS0JKtrGvl0+XQ5NcXy5OUUSe9gamduhNsRY
 YSq12U/JspjmaKSEQALXlNEqAF0auW78K3uWo3fxfV0Jue73EynbrBYukcRc6TbjorpUCvpfAg2
 WNaR1Mti5B5UamvqgNa4qKrs10Qfj3YjbU/61+nt/XDlmo8atK0CadxabFRYXhldb8oY0UM5sJH
 JVbystbPxHaSn4QnLig==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_01,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230010



On 12/22/2026 2:58 AM, Bjorn Helgaas wrote:
> [+cc Nirmal, Jonathan]
>
> On Thu, Nov 26, 2026 at 10:47:01AM +0530, Krishna Chaitanya Chundru wrote:
>> dw_pcie_free_msi() detaches the chained MSI handler(s) and then removes
>> the MSI IRQ domain via irq_domain_remove(). That is correct for the
>> dw_pcie_host_deinit() teardown path, where PCI devices have already been
>> removed and no MSI mappings remain.
>>
>> It is not safe to call from the shutdown()/reboot path. device_shutdown()
>> does not remove PCI devices or tear down their per-device child MSI
>> domains, so endpoint drivers that do not free their MSI vectors in a
>> shutdown callback leave live MSI descriptors parented to the domain.
>> Removing the domain there orphans those descriptors and leaves dangling
>> references to freed memory: during a subsequent kexec CPU teardown, IRQ
>> migration walks irq_data->parent_data and can dereference the freed
>> msi_irq_domain.
> This sounds like a fairly generic issue, not anything qcom- or even
> DWC-specific.  There are several other drivers that implement
> .shutdown(); did you audit them for similar issues?
>
> vmd_shutdown() does call irq_domain_remove().
Yes Bjorn, we checked it, Since device_shutdown() does not remove PCI devices,
some endpoints may remain in D0 with their MSI vectors allocated. Even
endpoints transitioned to D3hot may retain their MSI mappings. Therefore,
removing the parent MSI IRQ domain during shutdown is potentially unsafe.

- Krishna Chaitanya.
>> Add dw_pcie_mask_msi(), which clears the chained handler on the MSI
>> parent interrupt line(s) via irq_set_chained_handler_and_data(). That
>> masks the line(s) at the irqchip under desc->lock while leaving the IRQ
>> domain and the downstream MSI mappings intact. disable_irq() is not used
>> here: the parent lines are chained handlers, so the standard flow-handler
>> disabled-check never runs, and on irqchips without .irq_disable (e.g.
>> GIC) a lazy disable would leave the line unmasked and a late MSI could
>> still reach dw_handle_msi_irq() and touch unclocked DBI registers.
>>
>> dw_pcie_free_msi() now reuses the helper, so it is exactly the shutdown
>> masking plus irq_domain_remove().
>>
>> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
>> ---
>>  drivers/pci/controller/dwc/pcie-designware-host.c | 17 ++++++++++++++++-
>>  drivers/pci/controller/dwc/pcie-designware.h      |  4 ++++
>>  2 files changed, 20 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
>> index 0837bb9e67e0..c81424e2f95c 100644
>> --- a/drivers/pci/controller/dwc/pcie-designware-host.c
>> +++ b/drivers/pci/controller/dwc/pcie-designware-host.c
>> @@ -227,7 +227,16 @@ int dw_pcie_allocate_msi_domains(struct dw_pcie_rp *pp)
>>  }
>>  EXPORT_SYMBOL_GPL(dw_pcie_allocate_msi_domains);
>>  
>> -void dw_pcie_free_msi(struct dw_pcie_rp *pp)
>> +/**
>> + * dw_pcie_mask_msi - Detach and mask the chained MSI parent interrupt(s)
>> + * @pp: DWC PCIe RP private data
>> + *
>> + * Detach the chained MSI handler(s), which masks the parent IRQ line(s),
>> + * while leaving the MSI domain and downstream mappings intact (unlike
>> + * dw_pcie_free_msi()). Safe for the shutdown() path, where PCI devices
>> + * and their MSI descriptors are not removed.
>> + */
>> +void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
>>  {
>>  	u32 ctrl;
>>  
>> @@ -235,6 +244,12 @@ void dw_pcie_free_msi(struct dw_pcie_rp *pp)
>>  		if (pp->msi_irq[ctrl] > 0)
>>  			irq_set_chained_handler_and_data(pp->msi_irq[ctrl], NULL, NULL);
>>  	}
>> +}
>> +EXPORT_SYMBOL_GPL(dw_pcie_mask_msi);
>> +
>> +void dw_pcie_free_msi(struct dw_pcie_rp *pp)
>> +{
>> +	dw_pcie_mask_msi(pp);
>>  
>>  	irq_domain_remove(pp->msi_irq_domain);
>>  }
>> diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
>> index f774fc6d2a24..677e5423c5e4 100644
>> --- a/drivers/pci/controller/dwc/pcie-designware.h
>> +++ b/drivers/pci/controller/dwc/pcie-designware.h
>> @@ -908,6 +908,7 @@ void dw_handle_msi_irq(struct dw_pcie_rp *pp);
>>  void dw_pcie_msi_init(struct dw_pcie_rp *pp);
>>  int dw_pcie_msi_host_init(struct dw_pcie_rp *pp);
>>  void dw_pcie_free_msi(struct dw_pcie_rp *pp);
>> +void dw_pcie_mask_msi(struct dw_pcie_rp *pp);
>>  int dw_pcie_setup_rc(struct dw_pcie_rp *pp);
>>  int dw_pcie_host_init(struct dw_pcie_rp *pp);
>>  void dw_pcie_host_deinit(struct dw_pcie_rp *pp);
>> @@ -938,6 +939,9 @@ static inline int dw_pcie_msi_host_init(struct dw_pcie_rp *pp)
>>  static inline void dw_pcie_free_msi(struct dw_pcie_rp *pp)
>>  { }
>>  
>> +static inline void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
>> +{ }
>> +
>>  static inline int dw_pcie_setup_rc(struct dw_pcie_rp *pp)
>>  {
>>  	return 0;
>>
>> -- 
>> 2.34.1
>>

