Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484252;
	b=l5U4USBNK1rCGObNTUKSdb1SE7d+/xeZ7uCfnUhArX/hPQU2hm4y6NIsd/WBn6rdmesM
	 e1lBVrJit9rbdIt9HLmcdUnvBd11qzJ+YJaMwL5AQ5o63LyvO+y/tr/kvETIAjeSqTJf+
	 rEAuWI8cBn+7/tBQLVFnmNaX4thP8aOFHyxASrYXebMzwGs/A20n9DdJMY2Dr0Wc2P0Jc
	 UdxWz0kiqsl9yq0DtlWkg6sTg8YqWbBFsXuXsMmlIDQ8VU7Gi/owir143Ddhz6p2vs3X8
	 dq/3urogkCUxoOIJctNuVSpaQwI4gW3ez71sGrz5plihG+gain7PoSL84Pmpk1ZIRrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484252;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=//xmFSL3wY/CVpZ9vKOJoQugkDmuPNER+uyZnMiBAa0=;
	b=ddPROjJaKhtZ0Ai3xwlxz71jdBu+y7BAROlS1viZQmVIYb3bFkvitgJTw4x/jm1kcXil
	 Uiy7C6qA7jGTJOG4Xuqkf5PP6KZHeI2Jw3r8vlbQuhxBHzioFlETo1Gm/iPTzK47cqRwl
	 o+bdxQXvAEY01z2pj59+UZOOFLOzrkWsYJeQT7FiwPEATEWll25eUE/clFxqh9srtGGCz
	 7+b0HyTBQBt5q5OkhFW1SHWkETkiQmm6gEqXUPxZV2Cem0yCfMhNmFBj+SOZqEl9V5MOx
	 h34iJndw56jbiUiTiuqjGLZxJvzaVrLqc+gIOgjRS1+ncGXqVUJE23iIa3+XUJqn7Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLsbvnkP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VJ2/iE+4";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3352A606A320
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 05:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3352A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLsbvnkP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VJ2/iE+4
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bOgC3584592
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 05:10:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	//xmFSL3wY/CVpZ9vKOJoQugkDmuPNER+uyZnMiBAa0=; b=dLsbvnkPCC2RSwkG
	IFAr/o/GvXyO/HkEJ7xmjDRj/UtqTneOHI8GNeVKncZYUKHsJVtBNvmZopHz2ZOa
	ioTTKwf8QS10E27qjeYtEg2ch2b7VjNLKzaMxAWRQYUvaskFJK2RkVAEeet51zpo
	upSBn1RvIiLX0IiNqgrH/p0ogA3raORCm4UyPJ18fsfASwH7AiSM7R9oDOt1jQmj
	hMvSStiJTZ1tQW4Fp1iYhO2JcfR1/6T/DUvmTP9xW315kfGlHI3LtRdUdAxi3mum
	q3tmuVrJkRNpoBq+eIKybEh+PUhqqal1Jvpq7ksKyGaPfTQrYt4sBUWsZatt5dZJ
	vlsMSw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse741qx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 05:10:49 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso385537a91.1
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 21:10:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797484249; x=1798089049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=//xmFSL3wY/CVpZ9vKOJoQugkDmuPNER+uyZnMiBAa0=;
        b=VJ2/iE+4Z5APDtk3jUMvuH5+wQzoyaODDg6CNiGdlfAD4ixfh2+gl9soZe6YVEJQ6I
         T5GT0C5KsCLb5l3v7Y/UV4bmI36btI9WYIHznk6KA6vYvQdjn3n+gCgc112jUTOxd8/a
         JMjsasOTMlop6Hue8esjdwPzBFPQDmSlbrzMhjJvHQsz2fsN9nx8zYsZRX0NvO/yyujA
         fkYEGbx8fJ2t2JvUcKQEo7A4uIWPERdmYY9gfur6hMfUC9Jj2HaU1LiUVaI/vG2pLNPW
         +KFdOmSwb0LBXuTTNUcjMyQrd/F5gjwctwTq5Qn9xLdji4Rc9veLhUR8ORZOUpRiyRqB
         loFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484249; x=1798089049;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=//xmFSL3wY/CVpZ9vKOJoQugkDmuPNER+uyZnMiBAa0=;
        b=XUzi3hR2WOLdzqtPzDmAzCbEh92xpCGRpssDYNJmQDkqDmlmgaiYdfo6/3+AlUFPnP
         DMj1Wg2i8N00jiMppdPoUUUESvP/kyPqr/7aTQNM9383kAOPda5vAHd7FgjdF1c1Kxub
         hRu3MneiuIEVgvl/eDhyiNHnp8hGzChutOL4z9P1Hozk/fEkaNtbLr4J+NhXLVfQYTpC
         fB5WXjzJYdrQhJha+hTrOrAOW4FSTaeg0a5fDVxV/BpZ/upSC2B4M5JJZOtk/Qs7Q7Hw
         sQgUHhlxgwqJ31B6fEgLqB4z+mIdeCBe1dwZWUE5nadlyRyY1IY1m6uWRG1veJBcp2+3
         eqoA==
X-Forwarded-Encrypted: i=1; AL+hErHWmOs2m69FmtI6047XBcSnygDzaFrRl4xsCrqyECivVIgICRaTRz36H7eUMOgrTwqRGve565bg+vw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc7XJH1CHiI6M/2xpyzCzmputs6noKPayVDqHYbtibBzK3rZv7
	PDgjQpQL8UlwKt0d8ohV+5T2iapXvrrBn8PoR6yexZhWG/tw7wjVGbVnLr5LguJCYlZHSjlr2jz
	cvE3VxgHUN3XORZebxUSA4JPoCxtmjdXydMkjBtU4YZjDMqbUD2z0xb1DGnBpefc0riwvCkU=
X-Gm-Gg: AZFdTZfEgxTuCf3J0LAlOxrA+yrn9Te6xuQ+21qFyz7oq1t85zTz9ttR3Ub4G8LTV6H
	8eyp6ZwI00uL06i3BqkOOEgPHM8hZ1oX/pVkhGxhSpx+ZIbQkHnCBCMcHlZluYeD9JL5rD4DkE3
	xB11xOpZu6mm0R0D5ymI304h66ATd0OeB8n7uLpN0Rf5he2tGYhLGxGNMkTlYXagoD4MGx3kiiZ
	zNlTgeA4mIIGqX8Ghvr6XY9wYGQB6xDWkxnNHhpffO/oAeyiRqk2zFdozN5JIouhCD17A+QDMJ5
	LdEh/M6Ku+IxxeprFlOYCzqvfvyjxcVn5mtMyPBXIlszotLmpyJ4vDCaE4RIklVgditrWZHM+7S
	8gHF6YcT6qjKl1PqCQoAqdMB6/X6VQyeCquwcngl/kskPVKcPKOE6fhnVUIE+eknJSGbpLZ596Y
	5szhFee20VIghCRT/0
X-Received: by 2002:a17:90b:3841:b0:3b9:60ff:efdb with SMTP id 98e67ed59e1d1-3b96f52ddc3mr588879a91.0.1797484248868;
        Wed, 16 Dec 2026 21:10:48 -0800 (PST)
X-Received: by 2002:a17:90b:3841:b0:3b9:60ff:efdb with SMTP id 98e67ed59e1d1-3b96f52ddc3mr588841a91.0.1797484248306;
        Wed, 16 Dec 2026 21:10:48 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79aed4dfsm6783951b3a.26.2026.12.16.21.10.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 21:10:47 -0800 (PST)
Message-ID: <f8d06873-0144-41ab-a283-831c936a2157@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:40:43 +0530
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
Subject: Re: [PATCH] PCI: qcom: Skip ASPM enablement walk on resume
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261216232153.GA2723569@bhelgaas>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261216232153.GA2723569@bhelgaas>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyMCBTYWx0ZWRfX7QZ3RAvKhueR
 oAEdLJca3t7NX8It0ImiXi/0zs4YB3okKquAVIK2XhRqPn1PJ2mTB/nUVXktoLLNWmrTJRSIJb9
 70uHeU3T7D27YfpLL6+3vMkaSh7Sv9g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyMCBTYWx0ZWRfX4QEhbDSN7K/y
 Y2/4fjCfo8ZVk2yWFD6no4uRCqENB7V1x3Phh+3hz/XFT1DdLQxHgilyQFQqwDelBTVozEhTDYu
 hnMiJvWwVq6eaMVyHThSosNFyjOZAYGf+0o9TuxTyPmo1V0zgwAGmqnca2KNCI5M2oSSlAkdC2p
 OE1MbXE8zRayIhnB4WqUUU6kcgLjlFvAFms9xhQBMarkQlIbOTFQ11Lxvf32Qj3gTpXRdIiwAKR
 O+cpqhCMyd/siytpEAoM1bpkNbT+y1HTHQ8KISZBo3+0rxY+CbRlnUoFJ9WafaKxirRvp3Tnx+b
 NVW3Ah6R2l+P4DWPfOOf7pG60tLqtbOE98mIZyoyPrvL2iJXhZfAGFr0uNIBqaswCTynk1FicbB
 OpKXlJ8lmphkIw0rkfoJXvYZ7dvEqUy6uJBhZ1SUvq2CSGvdcqazDRlWpaqmLQS+1dIQU9vxWFH
 jCHX9ZCWA65loHcYOPQ==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b236ed9 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=zn68OQBuKaFsmQ9XGhUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: PJG1aAsAWTus3IYnPIk-_ta83SDczWIH
X-Proofpoint-GUID: PJG1aAsAWTus3IYnPIk-_ta83SDczWIH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170020



On 12/17/2026 4:51 AM, Bjorn Helgaas wrote:
> On Thu, Nov 26, 2026 at 11:14:34AM +0530, Krishna Chaitanya Chundru wrote:
>> qcom_pcie_host_post_init_2_7_0() walks the bus and calls
>> pci_set_power_state(D0) and pci_enable_link_state() on every downstream
>> device. It runs from pp->ops->post_init(), which dw_pcie_resume_noirq()
>> invokes on the resume path in addition to the initial host init.
>>
>> On resume, the PCI core has not yet restored the downstream devices
>> saved config space, so the config accesses performed by the walk fail.
>> With a PCIe switch in the topology this is easily hit, producing errors
>> such as:
> "The PCI core hasn't done config writes yet, so our config accesses
> fail."  This doesn't make sense to me.  Are there particular writes
> done by the PCI core that make a difference?  Can you clarify?  Is
> this really a timing issue, e.g., the accesses done by this walk
> happen before the devices are ready?
As part of system suspend pci core will save the config space and when device
goes to d3cold and comes back to D0, all its config space contents will be
reset,  so in case of switch when we want to access particular endpoint config
space, the DSP's, & USP's config space should be updated with subordinate bus
number etc, with out that config request will not reach the endpoint. Since in
this case restoring of config space is not yet done, we are seeing this issue.

In case of direct attach, this bus numbers logic might not any impact since it
always TYPE0 request and it will be terminated at the endpoint itself no
routing is required there.

- Krishna Chaitanya.
> Why does having a switch in the topology make a difference?
>
>> pcieport 0000:02:01.0: Unable to change power state from D3hot to D0, device inaccessible
>> ath12k_wifi7_pci 0000:03:00.0: Unable to change power state from D3hot to D0, device inaccessible
>> pcieport 0000:02:02.0: Unable to change power state from D3hot to D0, device inaccessible
>> pci 0000:05:00.0: Unable to change power state from unknown to D0, device inaccessible
>>
>> The walk is also redundant on resume: the ASPM link state is restored by
>> the PCI core as part of the config space save/restore. Skip the walk when
>> the controller is resuming, which is the case while pci->suspended is
>> still set at post_init() time.
>>
>> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
>> ---
>>  drivers/pci/controller/dwc/pcie-qcom.c | 3 +++
>>  1 file changed, 3 insertions(+)
>>
>> diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
>> index a6a0e3ecd921..bd1ffbf5c21a 100644
>> --- a/drivers/pci/controller/dwc/pcie-qcom.c
>> +++ b/drivers/pci/controller/dwc/pcie-qcom.c
>> @@ -1174,6 +1174,9 @@ static void qcom_pcie_host_post_init_2_7_0(struct qcom_pcie *pcie)
>>  {
>>  	struct dw_pcie_rp *pp = &pcie->pci->pp;
>>  
>> +	if (pcie->pci->suspended)
>> +		return;
>> +
>>  	pci_walk_bus(pp->bridge->bus, qcom_pcie_enable_aspm, NULL);
>>  }
>>  
>>
>> ---
>> base-commit: 647e1e846730c6aad27e9b858df292f5d4377f63
>> change-id: 20261126-qcom-aspm-resume-881010149a0a
>>
>> Best regards,
>> --  
>> Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
>>

