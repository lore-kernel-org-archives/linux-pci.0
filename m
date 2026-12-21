Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848600;
	b=uvCV9x9/mwrfUsMWYUJfSbTCB5gQ9qFgePnHnXbv+Sagkm2aF+aqTCJknHdzRYkGfuoT
	 ajjx86d+p1U8c6L3FMoI8kcC0+OOG23DMnsUF0WXpYgaiNd7Z7EOnD2/UF28X1cT3LaEx
	 sEphfrLGijk1THp7mAzfE6aio1Lu/zGp41vlus2NpHkTAQkoiB5aOEb2rwi92KFvF6LUr
	 tc0Gu6H4WZ8XGTbFrP/NZ0o+eIHD5IeORej20MJzc7AGbwpX4der4vfnLHsTTTnkhehql
	 Xzg+bpfEBqFggINEA6/UNsHnjQf5Z9eT90WbZMPnYYDb8QF1I7lc1ShhthgDIIm40gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QyoFV6X+4s1B6awWLBnEpWnhOjW4V75ixVQ26m/gFHk=;
	b=TygXJSKv0a1M55ZoSuk6TOUOX3Z+JpFMBxwqiuy39VM3gqBw1Hv7BGYpC1OGWvAojGuv
	 WkxNE34ANx/18UHcyykCvETw1o4LLfcKvBpW45nlnRmUBnWi+TkcJImADQaV4iSg0MEa5
	 QmaK8qXHyj3H4UEuaH7QYNn0+J327+oYoGmf5reCzsl2NKDvnN2xsHRd4to/VnOulVXdM
	 MhkAwI8jrzrwYKWPKR0RO2gZjU3Jxg6X0jPBDXNWDNgikI1GnIAUqHhToT7BOvo8KU7t7
	 3x5PH1narqQ7KBR71//5tjN1tMX40v6MmXhHTuMUD1j2Akyg9VkSOeEgkPfMfUXFAPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cd1r7zxy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SQvNkCtJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C04606A335
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 10:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C04606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cd1r7zxy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SQvNkCtJ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9oN1f3235718
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 10:23:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QyoFV6X+4s1B6awWLBnEpWnhOjW4V75ixVQ26m/gFHk=; b=Cd1r7zxyEUc1m/NQ
	/zrNweCuuvMNvb5Mo+uzYrmJJrFUJA5UjLE9DZIr4q6HqQCifz98YoxkRRy2rnIn
	DAC+VtHQCrWQTa6AQD+6N82ohVxPrKXcKOdT8Xen4+Nh21dsEHSPx6IZoSRp/7jm
	8s4f5Nd5Aod2Go1P/wWzEkl9ngN3R4PVCpEACQWLVB5E6AhCCTVXOEXc+sLmF5M3
	dK8CGUCYytMAAfpy23mtKN7EmYY9vHfjjR7zsCZ8LDY8gYAsqZxpsg+cDFR7P1+R
	ZMowZ7YebdVDQH7Nmv5YcLqs+JchT+5bO08Gb0WTo3GyYqIlG+J+aXrsSiGQKI08
	91mEJA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hwuws-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 10:23:18 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b574438300so5622095a91.3
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 02:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848598; x=1798453398; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QyoFV6X+4s1B6awWLBnEpWnhOjW4V75ixVQ26m/gFHk=;
        b=SQvNkCtJcl8LRc4oltuIvr2KDp30/QJoGJX3STzOqEoRg1pOXS40Dpz/KlrLmLJOUi
         ONZlIDt8kljX3EAaakasPQ4ayjeaC4jh35Z53KQ4NGWuwzpr2GBvmlIxj9JbrKvZRowS
         okibpIet6ZxutkNiLOPlkNQMNY3mv0KaRnLzTfxcM54CYT/o+DDINmjLaOne+3jg80A5
         6fxP6BbXqIDBMASFU0AmDFO0tKu1mtGgHJMoxnNWrd5qssSVFbbxnL9VCa37Gijd3QX+
         EewYp7Ux9rylua1cb6WOhq0/MaLxWwZVEe877yFZ3zuUu8ghoL2wRJxrunJulN6U5mlz
         xVUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848598; x=1798453398;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QyoFV6X+4s1B6awWLBnEpWnhOjW4V75ixVQ26m/gFHk=;
        b=pleSwdJWAYsuF+YLEpxKesTnaZaFp7D9hZAeZiLejx1K5JS4v/F8OdIhlmW1iP53Zj
         SPik4ghRG9kRSUv7kDu+CvYKrlhjgaaLK8dfIkG07e7D0dqnjohy5mkhsVlvxK3vJN6F
         miwxyBGIr5vkEP1DeEivhNeJbno0Jp/yEJQu0jsXVxL424c5NBa9WRy0bwYLObFArpdz
         B5O0w4P/B05DflLkOSWuB2SC6tvMKKGvfMONYrHWpzSyCsiIXmzcSFtfOvOPcmaEVuSQ
         QbnH/2ERlY0FWLK4xykkAD0DF8MIJYvU21c7MwKK0aKziRKio3XXT5M5LDVlm1VcH1m2
         pfKg==
X-Forwarded-Encrypted: i=1; AL+hErFWW9NnI3r3cOLtxZG/IWtJiZD962PWrh6xzCI8I15C33TCijlJWVM5H3OujAXRuVCafkNnCBn80co=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFdGBOaw9FXfKEccAq3FtfeHz5Jwo0d1Xfen9jwQZewagv5cYw
	B2faqwa9Skbb5zbdKJzufqqtWyL2RNBOfPyQk0H9SUjOAM1kT+RADQDH3I7+R8VDQbeP7waqVn7
	nc2sky3A0oE2Vm9MxdWwdfn7lczVkLM9sHMjCpTpYd2q7uHgiReLkd9maYIX9Wvo=
X-Gm-Gg: AZFdTZdr2FkitDss4qfY3r5POmqwXAS4Eb4QjhC8PrTFymd9JzDx5b5QpgZufCsxLoY
	zml4wbxPABblvqxq9qVUQ8KPupFZRFZG84sT5oyluYWyniKv3NcFNI1uzZAF84p/RNBBzMRaU7A
	Xxw25qKLf+vvSIc8JU0rHjQYX1cITN8uEHLN0PedxA539PL7pX2F/cEsyQDeKN+j+rBAufKkKGa
	k1s3kzgiytsiZcrgVz9G/DjYhWuF98obG7lWZd2/+t6/8Ph/y8EoPSCJqpaYjASL1v12U7pPrkM
	8i90Rquc1bfmUeB4gdDWyqo7yQUQDExZhvQmnsZ2qh5QTeUR7dH/BwlBUtIgjUg2Ja5geKEKIrn
	cTL5sTF5vOxauMl+JFkdRPRL7GDrFpR930g4ZzYoBfVoIbp5bLdnvTlD5N28OkvFxRVcH4bIUhC
	aISKWAllk8KA+Qrnyy
X-Received: by 2002:a17:90a:e7c8:b0:3ab:884b:65a8 with SMTP id 98e67ed59e1d1-3b9b3af2b8dmr5212193a91.26.1797848597686;
        Mon, 21 Dec 2026 02:23:17 -0800 (PST)
X-Received: by 2002:a17:90a:e7c8:b0:3ab:884b:65a8 with SMTP id 98e67ed59e1d1-3b9b3af2b8dmr5212177a91.26.1797848597018;
        Mon, 21 Dec 2026 02:23:17 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm8724349a91.9.2026.12.21.02.23.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:23:16 -0800 (PST)
Message-ID: <618da800-87bc-48ea-9441-b2c0e8cdb692@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:53:09 +0530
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
Subject: Re: [PATCH v2 1/4] dt-bindings: connector: Add PCIe M.2 Mechanical
 Key B connector
To: Rob Herring <robh@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, alchark@flipper.net,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261122-pcie6_fix-v2-0-2e0fe615d90b@oss.qualcomm.com>
 <20261122-pcie6_fix-v2-1-2e0fe615d90b@oss.qualcomm.com>
 <20261123175406.GB55094-robh@kernel.org>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261123175406.GB55094-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: j95rBATSBHqXUxvRJbwCDZ8h_DxYiXi6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX5Zn5dAEhHGrc
 GdTrrtzdM+i6fsPIoGFXx1GPkXAc2kb5dLj9fQUFPr9ODSlMGBD52VdiqahHe0uk+ModmM3GLvB
 JlMd21VJv3mSbXhDj75homO5BFTzDD0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX0aFyaiLF+ZJ3
 XR35pAsPjVuGYFiqsOYu3NSsvmJRZfchdvU5Hy6AWmcl6Jt/JNQKxrHgDtYofGKdXohk9zw+Br4
 MT4DlFqcvYzwIEnXi4VifkiwvtRCmIqRNi1SYherZA1lGWU25FMV0ue9kziHooReqBCTrIhGlTv
 1B6MsOdGi5ia4Mlcrdqm6xLwJUxcOKIAY9XWWEvYO4Zdm+rXdx/qd835e79wQruknRL/B34cEXC
 lUHT1O6m6euSarWkZ5ZmGAEjMgLPexL9+3oTe/bfRB3P4uwSJLATr9Bv7pp8nagYfEt8eI0hSaW
 EK2z79Vpm2Wd3ElrxagM8VflbHtzDXV8BLVS3m7zccubWiqCGQgZMCaBPGYcDpiR3rVoGd0D1j0
 1Sx5rdFgwqdZ4yhzfZlhCWoCgG4cioSMZb3WuQtuUpiCAiCXtTZhrT/Jgq+TLNFb0mXHECL5IKw
 DHgou1DDNhHxXhTEUoQ==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28fe17 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=Bx0QupU5tBS18O0XEUQA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: j95rBATSBHqXUxvRJbwCDZ8h_DxYiXi6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210027



On 11/23/2026 11:24 PM, Rob Herring wrote:
> On Sun, Nov 22, 2026 at 12:15:51PM +0530, Krishna Chaitanya Chundru wrote:
>> Add the devicetree binding for PCIe M.2 Mechanical Key B connector
>> defined in the PCI Express M.2 Specification, r4.2, sec 3.2.19.1. This
>> connector is used to attach WWAN Adapters to the host machine over
>> interfaces such as PCIe, USB3.1 Gen1, SSIC, or USB 2.0. The slot also
>> accepts SATA and PCIe SSD Adapters, which use the same pins.
>>
>> Interfaces that share connector pins are described as one graph port
>> per pin group, with the endpoint number selecting between the mutually
>> exclusive interfaces.
>>
>> The connector provides a primary power supply of 3.3V/VBAT, along with
>> optional GPIO signals: FULL_CARD_POWER_OFF#, RESET#, W_DISABLE1# and DPR
>> for WWAN Adapters, and DEVSLP, PLN# and SMBus ALERT# for SSD Adapters,
>> plus an I2C parent for the SSD SMBus.
>>
>> The function of the GPIO_0..GPIO_11 pins depends on the Port
>> Configuration, so they are described by gpioN-gpios properties with the
>> function of each pin per configuration documented in the binding. The
>> Adapter configuration is either sensed through config-gpios
>> (CONFIG_0..3) or fixed with config-state, which defaults to WWAN PCIe.
>>
>> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
>> ---
>>  .../bindings/connector/pcie-m2-b-connector.yaml    | 332 +++++++++++++++++++++
>>  MAINTAINERS                                        |   1 +
>>  2 files changed, 333 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/connector/pcie-m2-b-connector.yaml b/Documentation/devicetree/bindings/connector/pcie-m2-b-connector.yaml
>> new file mode 100644
>> index 000000000000..4760863ff4f7
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/connector/pcie-m2-b-connector.yaml
>> @@ -0,0 +1,332 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/connector/pcie-m2-b-connector.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: PCIe M.2 Mechanical Key B Connector
>> +
>> +maintainers:
>> +  - Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
>> +
>> +description:
>> +  A PCIe M.2 B connector node represents a physical PCIe M.2 Mechanical Key B
>> +  connector. Mechanical Key B connectors are used to connect WWAN devices to
>> +  the host machine over interfaces like PCIe, USB3.1 Gen1, SSIC, or USB 2.0,
>> +  selected by the Adapter's configuration pins. The slot also accepts SATA and
>> +  PCIe SSD Adapters, which use the same pins as the WWAN interfaces.
>> +
>> +properties:
>> +  compatible:
>> +    const: pcie-m2-b-connector
>> +
>> +  vpcie3v3-supply:
>> +    description: A phandle to the regulator for the 3.3v/VBAT supply.
>> +
>> +  full-card-power-off-gpios:
>> +    description: GPIO output to FULL_CARD_POWER_OFF# signal. This signal is
>> +      used by the host system to turn off the entire Adapter. Refer, PCI
>> +      Express M.2 Specification r4.0, sec 3.2.13.1 for more details.
>> +    maxItems: 1
>> +
>> +  reset-gpios:
>> +    description: GPIO output to RESET# signal. This signal is used by the
>> +      host system to place the WWAN Adapter into a power-on reset condition.
>> +      Refer, PCI Express M.2 Specification r4.0, sec 3.2.13.2 for more
>> +      details.
>> +    maxItems: 1
>> +
>> +  w-disable1-gpios:
>> +    description: GPIO output to W_DISABLE1# signal. This signal is used by
>> +      the host system to disable the WWAN radio on the Adapter. Refer, PCI
>> +      Express M.2 Specification r4.0, sec 3.1.12.3 for more details.
>> +    maxItems: 1
>> +
>> +  dpr-gpios:
>> +    description: GPIO output to the Dynamic Power Reduction (DPR) signal.
>> +      This signal is provided by a host system proximity sensor to the
>> +      Adapter to trigger a reduction in the radio transmit output power to
>> +      meet regulatory SAR requirements. Refer, PCI Express M.2 Specification
>> +      r4.0, sec 3.2.13.4 for more details.
>> +    maxItems: 1
>> +
>> +  alert-gpios:
>> +    description: GPIO input to the SMBus ALERT# signal (pin 44, shared with
>> +      GPIO_2). SSD Adapters assert this signal to indicate to the host that
>> +      the SMBus device requires attention. It is not present on WWAN
>> +      Adapters. Refer, PCI Express M.2 Specification r4.2, sec 3.2.14.2.1
>> +      for more details.
>> +    maxItems: 1
>> +
>> +  i2c-parent:
>> +    $ref: /schemas/types.yaml#/definitions/phandle
>> +    description: Phandle to the host I2C controller connected to the SMBus
>> +      pins SMB_CLK and SMB_DATA (pins 40 and 42, shared with GPIO_0 and
>> +      GPIO_1). The SMBus is only present on SSD Adapters. Refer, PCI Express
>> +      M.2 Specification r4.2, sec 3.2.14.2 for more details.
>> +
>> +  devslp-gpios:
>> +    description: GPIO output to the DEVSLP signal (pin 38). The host asserts
>> +      this signal to tell a SATA SSD to enter the Device Sleep power state.
>> +      It is only present on SATA SSD Adapters. Refer, PCI Express M.2
>> +      Specification r4.2, sec 3.2.10.1 for more details.
>> +    maxItems: 1
>> +
>> +  pln-gpios:
>> +    description: GPIO output to the Power Loss Notification (PLN#) signal
>> +      (pin 8, shared with W_DISABLE1#). The host asserts this signal to
>> +      notify a PCIe SSD that a power loss event is about to occur. WWAN
>> +      boards use w-disable1-gpios for this pin instead. Refer, PCI Express
>> +      M.2 Specification r4.2, sec 3.2.18.1 for more details.
>> +    maxItems: 1
>> +
>> +  config-gpios:
>> +    description: |
>> +      GPIO inputs sensing the four CONFIG_0..3 pins (pins 21, 69, 75 and 1
>> +      respectively, listed in that order in this property). The Adapter
>> +      grounds or leaves unconnected (NC) each of these pins to tell the host
>> +      the Adapter type, the host interface in use and, for WWAN Adapters, the
>> +      active GPIO_0..11 Port Configuration. Boards that only ever use one
>> +      Adapter type should use config-state instead. If both properties are
>> +      present, config-gpios takes precedence. Refer, PCI Express M.2
>> +      Specification r4.2, sec 3.2.15 and Table 3-18 for more details.
>> +
>> +      Table 3-18. Socket 2 Add-in Card Configuration:
>> +
>> +        CONFIG_0 CONFIG_1 CONFIG_2 CONFIG_3  Adapter Type / Host Interface   Port Config
>> +        GND      GND      GND      GND       SSD - SATA                       N/A
>> +        GND      NC       GND      GND       SSD - PCIe                       N/A
>> +        GND      GND      NC       GND       WWAN - PCIe                      0
>> +        GND      NC       NC       GND       WWAN - PCIe                      1
>> +        GND      GND      GND      NC        WWAN - PCIe, USB3.1 Gen1         0
>> +        GND      NC       GND      NC        WWAN - PCIe, USB3.1 Gen1         1
>> +        GND      GND      NC       NC        WWAN - PCIe, USB3.1 Gen1         2
>> +        GND      NC       NC       NC        WWAN - PCIe, USB3.1 Gen1         3
>> +        NC       GND      GND      GND       WWAN - SSIC                      0
>> +        NC       NC       GND      GND       WWAN - SSIC                      1
>> +        NC       GND      NC       GND       WWAN - SSIC                      2
>> +        NC       NC       NC       GND       WWAN - SSIC                      3
>> +        NC       GND      GND      NC        WWAN - PCIe                      2
>> +        NC       NC       GND      NC        WWAN - PCIe                      3
>> +        NC       GND      NC       NC        WWAN - PCIe, USB3.1 Gen1         vendor-defined
>> +        NC       NC       NC       NC        No Add-in Card present           N/A
>> +    minItems: 4
>> +    maxItems: 4
>> +
>> +  config-state:
>> +    $ref: /schemas/types.yaml#/definitions/uint32
>> +    description:
>> +      Fixed Adapter configuration for boards that do not sense the CONFIG_0..3
>> +      pins, given as the state number (0-14) of Table 3-18 of the PCI Express
>> +      M.2 Specification r4.2. It selects the Adapter type, the host interface
>> +      and, for WWAN Adapters, the Port Configuration used to interpret the
>> +      gpioN-gpios properties. Ignored if config-gpios is present. If neither
>> +      property is present, state 2 (WWAN - PCIe, Port Config_0) is assumed.
>> +    minimum: 0
>> +    maximum: 14
>> +    default: 2
>> +
>> +  clocks:
>> +    description: 32.768 KHz Suspend Clock (SUSCLK) input from the host system to
>> +      the M.2 card. Refer, PCI Express M.2 Specification r4.0, sec 3.1.12.1 for
>> +      more details.
>> +    maxItems: 1
>> +
>> +  ports:
>> +    $ref: /schemas/graph.yaml#/properties/ports
>> +    description: OF graph bindings modeling the interfaces exposed on the
>> +      connector. Several interfaces share the same connector pins and are
>> +      selected by the CONFIG_0..3 pins, so each port describes one group of
>> +      pins and its endpoints describe the mutually exclusive interfaces that
>> +      can be present on that group.
>> +
>> +    properties:
>> +      port@0:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description: |
>> +          Pins 41, 43, 47 and 49. The endpoint number selects the interface:
>> +            0 - PCIe lane 0
>> +            1 - SATA
>> +        patternProperties:
>> +          '^endpoint(@[0-9a-f]+)?$':
>> +            type: object
>> +            properties:
>> +              reg:
>> +                enum: [0, 1]
>> +
>> +      port@1:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description: |
>> +          Pins 29, 31, 35 and 37. The endpoint number selects the interface:
>> +            0 - USB3.1 Gen1
>> +            1 - SSIC
>> +            2 - PCIe lane 1
>> +        patternProperties:
>> +          '^endpoint(@[0-9a-f]+)?$':
>> +            type: object
>> +            properties:
>> +              reg:
>> +                enum: [0, 1, 2]
>> +
>> +      port@2:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description: USB 2.0 interface (pins 7 and 9)
>> +
>> +    anyOf:
>> +      - required:
>> +          - port@0
>> +      - required:
>> +          - port@1
>> +
>> +patternProperties:
>> +  '^gpio([0-9]|1[01])-gpios$':
>> +    description: |
>> +      GPIO connected to the GPIO_<N> pin of the connector, where N is the
>> +      number in the property name. The function of these pins depends on the
>> +      Port Configuration selected by config-gpios or config-state (Table 3-15
>> +      of the PCI Express M.2 Specification r4.2, sec 3.2.13.3):
>> +
>> +        GPIO  Pin  Config_0     Config_1     Config_2     Config_3
>> +        0     40   GNSS_SCL     GNSS_SCL     SIM_DETECT2  IPC_0
>> +        1     42   GNSS_SDA     GNSS_SDA     UIM_DATA2    IPC_1
>> +        2     44   GNSS_IRQ     GNSS_IRQ     UIM_CLK2     IPC_2
>> +        3     46   SYSCLK       GNSS_0       UIM_RESET2   IPC_3
>> +        4     48   TX_BLANKING  GNSS_1       UIM_PWR2     IPC_4
>> +        5     20   AUDIO_0      AUDIO_0      RFU          AUDIO_0
>> +        6     22   AUDIO_1      AUDIO_1      RFU          AUDIO_1
>> +        7     24   AUDIO_2      AUDIO_2      RFU          IPC_5/AUDIO_2
>> +        8     28   AUDIO_3      AUDIO_3      PLA_S2#      IPC_6/AUDIO_3
>> +        9     10   LED_1#       LED_1#       LED_1#       DAS/DSS/IPC_7
>> +        10    26   W_DISABLE2#  W_DISABLE2#  W_DISABLE2#  HSIC_STROBE
>> +        11    23   WoWWAN#      WoWWAN#      WoWWAN#      HSIC_DATA
>> +
>> +      The IPC_0..7 functions of Port Config_3 are vendor defined, as are all
>> +      functions in CONFIG state 14.
>> +
>> +      On SSD Adapters (CONFIG states 0 and 1) the same pins are SMB_CLK
>> +      (GPIO_0), SMB_DATA (GPIO_1), ALERT# (GPIO_2), PLA_S2# (GPIO_8), and
>> +      LED_1# or, on SATA, DAS/DSS (GPIO_9).
>> +
>> +      Only list the pins that are wired to a host GPIO. Pins used as a bus
>> +      signal in the selected Port Configuration (I2C, I2S/SLIMbus, HSIC) are
>> +      not GPIOs and are not described by these properties.
>> +    maxItems: 1
>> +
>> +required:
>> +  - compatible
>> +  - vpcie3v3-supply
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  # PCI M.2 Key B connector for WWAN with PCIe interface
>> +  - |
>> +    #include <dt-bindings/gpio/gpio.h>
>> +
>> +    connector {
>> +        compatible = "pcie-m2-b-connector";
>> +        vpcie3v3-supply = <&vreg_wwan>;
>> +        full-card-power-off-gpios = <&tlmm 121 GPIO_ACTIVE_LOW>;
>> +        w-disable1-gpios = <&tlmm 122 GPIO_ACTIVE_LOW>;
>> +        gpio10-gpios = <&tlmm 123 GPIO_ACTIVE_LOW>;
>> +        gpio11-gpios = <&tlmm 128 GPIO_ACTIVE_LOW>;
>> +        /* A zero phandle marks a CONFIG pin that is not wired to a host GPIO */
> How would that work exactly?
>
> In any case, that is not supported in examples as the report gave.
Hi Rob,
The idea was to let a board mark a CONFIG pin that is not wired to a host GPIO
with a zero phandle, as cs-gpios does:
config-gpios = <&tlmm 124 0>, <&tlmm 125 0>, <0>, <&tlmm 127 0>;

gpiolib counts the empty specifier as an entry and returns -ENOENT for that
index, so a driver would have to request the four pins one by one and treat a
missing one as "cannot be sensed".

You are right that the example schema cannot express it, and decoding the
CONFIG state with a missing bit is ambiguous anyway. I will drop it from the
example in v3. A board that cannot sense all four pins should use config-state
instead.

Thanks & Regards,
Krishna Chaitanya.
>> +        config-gpios = <&tlmm 124 GPIO_ACTIVE_HIGH>,
>> +                       <&tlmm 125 GPIO_ACTIVE_HIGH>,
>> +                       <0>,
>> +                       <&tlmm 127 GPIO_ACTIVE_HIGH>;

