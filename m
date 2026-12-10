Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924810;
	b=zifHu0dQ0M6Gq3B30VorgG71rCKoTyGG4JXJL8sild9+IwqdOeuE3f8fltKfAUmjzZvb
	 fvLJzpC4YYC9XpK0qXRzOP+MJrn0PUAGkrwq89pvfKXwvVuJXSOIXjmUWI3YSckdNW2nd
	 zDK6qMR8JoM/bUzLfh1wXNxDAcNJjd9NmhqktlhPxC8B0sLmJXwyYS6K88TP3UU7/NZEP
	 BX49zbSPx0nc1nxhZ/AGGOpgqGt/7QEjOIlSQcgCz7qt3NNBqFzfJYnbcKmbznF0D1bpU
	 6g+86L8wxdl4z9i2Oba4rf49XcgLgm+PtaMtg3fbDCE4K0BdoDqtico6ZSQh1+/ulvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924810;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1wS6MQt3Q1/RmU72IH4aelOQIuifzPEjoXPaaS91kaM=;
	b=fRwimnPnXvWbaqz/xHNFNAIpQpmKuLugh1k4RMNmG0293ggBFxMjGTOvbTEIUK4814lo
	 Isvh3/6T8JgEvuf3pcg0EG0KhWT5a6sJxNahCvwkAhuiREB/MHdmmwBFdFyCgTxB2oNRz
	 ynKOOjtbR3VpasnDTQfTav/tlgoxJZQuWo/HAfQnHA4LQ1H292bXtLvJbLPy9E2ud9i1r
	 0JEwK9bHpDjgyPUN+l2TkNA3yeKV94CKGRykR5UcDJznU8A5YypkiMatolhVm/bhD3yV6
	 7PEcl0Ps5LAx1h6hckHoi6fZAVffc7pg4eU5zbSztPAHxm8o1m+MtLcN2OmLArpi0Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F1NB6qJ7;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53FA9606A327;
	Thu, 10 Dec 2026 17:46:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53FA9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F1NB6qJ7
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAUsXS3494981;
	Thu, 10 Dec 2026 17:46:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=1wS6MQ
	t3Q1/RmU72IH4aelOQIuifzPEjoXPaaS91kaM=; b=F1NB6qJ7+bbaceaJAWIPVm
	WbvgvtibuVm0cxUMRHK75HYYZrsSJEYaDEuJw/vxSODzdLFebI572wP0+sujnOnl
	dqBm4moKB91j7ZgI/fhk8KYfmWDY24Ssnq8z4K21yEFiM7V14/PIcxYjv2megRYr
	OZBRO9i9zmBaS0Dvkyp1ix7bq1YVKe1l2+J/FaAaR/0PE+2kM2UMMybpeVVrNjnR
	ZG8f+IDlJra4WtRq4PSMOPfoiIDSfRwfVRbXODhowyGdhXzJAGwTctlnlEn0FTZA
	teOzE82NoQuy44tyCIxdWPTWKvdv3aaKrWrljhzuT/zSFJ9uGv5Tz27rc6rIv17A
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qq4m4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 17:46:43 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGNPtD3523618;
	Thu, 10 Dec 2026 17:46:43 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxuu3qq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 17:46:43 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAHkfQN29098518
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 17:46:41 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E9AB658059;
	Thu, 10 Dec 2026 17:46:40 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 363E058061;
	Thu, 10 Dec 2026 17:46:40 +0000 (GMT)
Received: from [9.61.240.229] (unknown [9.61.240.229])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 17:46:40 +0000 (GMT)
Message-ID: <ba4cc1f3-99f6-4c13-9e8a-5e4631a092b7@linux.ibm.com>
Date: Thu, 10 Dec 2026 09:46:38 -0800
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
Subject: Re: [PATCH v1] PCI: Ignore Immediate Readiness for Samsung a826
 device
From: Farhan Ali <alifm@linux.ibm.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        bhelgaas@google.com, lukas@wunner.de, mjrosato@linux.ibm.com,
        gbayer@linux.ibm.com, schnelle@linux.ibm.com,
        Kanchan Joshi <joshi.k@samsung.com>,
        Nitesh Shetty <nj.shetty@samsung.com>,
        Judy Brock <judy.brock@samsung.com>
References: <20261123225006.GA1117350@bhelgaas>
 <67707a70-ae59-4f49-8087-6ceaf9535db5@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <67707a70-ae59-4f49-8087-6ceaf9535db5@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: O7diFStfD9OmMuhi8-E-_jhV0S50YlII
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2OSBTYWx0ZWRfX9zVFb11h+ols
 P2M4y2zXu4pOwS8wOCtEO2Sg+DHFlUx20iKaPSt1bAo0emhgU18cxdrgj1ON6TJeHnCbsmCjZg0
 JnJl2e6kb9XrlX3p0lMFt8XerjvdIPsvTHztF9HFXISpG7EDy8ABnL+2xGehYxPcd0lyEtWBB1q
 mIq9uD0z6OtKTK04geCl+pUXYSvGGeHT5APJSCHHJB3np6jZaLlaCP4eeiCrUYK802Aq0TqkzQQ
 RapDR+bNRY8jFI5CDMq8jGPzgAS/fde/EZWtFgOF+3JwVihkhBqmGq76xmMyMtg24XSsjhbYHEw
 fn/p3zhsTj27jYPB8U3swEvXvhyu4Ul0Tsv3mJm78DRwwXITYVHgOmSCYFawDUwjqTqGVBlJ3kw
 mY4BtF/h4asWpaselMrOsqg905K5KURFF18oiDmhwBIG2Mju1019T4QpdUlAdxTllkTdfBfw1gJ
 n934hR338L0cf6JCU2g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2OSBTYWx0ZWRfX4q1T5o5+n3nA
 H7ejkeb9ebXVtdVv2ePf13taeiuuIIAMpQy4mYjwS4apJrsmyPtZ7Qf7PR+hcDeVNv++9h6SiMN
 zsOKPwiNQ1d96SJBzWSU9+7Lf76wrok=
X-Proofpoint-GUID: vsp7-X96SuUFYWFxhElVo-39kqFdAd7k
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1ae584 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=rE6RdX10vJxR5WqGd00A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100069


On 11/24/2026 9:59 AM, Farhan Ali wrote:
>
> On 11/23/2026 2:50 PM, Bjorn Helgaas wrote:
>> [+cc Kanchan, Nitesh, Judy (scraped from lore Samsung NVMe traffic)]
>>
>> On Mon, Nov 23, 2026 at 01:53:08PM -0800, Farhan Ali wrote:
>>> The Samsung NVMe SSD Controller PM174x [144d:a826] advertises Immediate
>>> Readiness, so pcie_flr() doesn't wait after FLR, but the device 
>>> isn't ready
>>> yet and config reads return ~0 after the reset. This happens with
>>> firmware version SNA6SNA6 or older.
>>>
>>> This was seen on s390x with the nvme driver bound, by resetting the 
>>> device
>>> via the sysfs reset attribute:
>>>
>>>    # echo 1 > /sys/bus/pci/devices/200c:00:00.0/reset
>>>
>>>    nvme 200c:00:00.0: Unable to change power state from D3cold to 
>>> D0, device inaccessible
>>>    nvme nvme0: Disabling device after reset failure: -19
>>>
>>> Ignore Immediate Readiness on this device too, so pcie_flr() waits.
>>>
>>> Fixes: 10baa9b4df40 ("PCI: Drop unnecessary retries when restoring 
>>> BARs")
>>> Signed-off-by: Farhan Ali <alifm@linux.ibm.com>
>>> ---
>>>   drivers/pci/quirks.c | 1 +
>>>   1 file changed, 1 insertion(+)
>>>
>>> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
>>> index 4a02fc80755d..11c3b45afe78 100644
>>> --- a/drivers/pci/quirks.c
>>> +++ b/drivers/pci/quirks.c
>>> @@ -5790,6 +5790,7 @@ static void quirk_no_imm_ready(struct pci_dev 
>>> *dev)
>>>   DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_SAMSUNG, 0xa80c, 
>>> quirk_no_imm_ready);
>>>   DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_SAMSUNG, 0xa80d, 
>>> quirk_no_imm_ready);
>>>   DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_SAMSUNG, 0xa80e, 
>>> quirk_no_imm_ready);
>>> +DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_SAMSUNG, 0xa826, 
>>> quirk_no_imm_ready);
>> We already have:
>>
>>    996a59519af2 ("PCI: Ignore Immediate Readiness on Samsung PM9D3a 
>> NVMe")
>>    0f8b5d90d179 ("PCI: Ignore Immediate Readiness on Samsung 990 PRO 
>> and 990 EVO Plus NVMe")
>>
>> I wonder if something like the below might be safer and avoid an
>> ongoing series of quirks.
>>
>> The spec (PCIe r7.0, sec 7.5.1.1.4) says that when Immediate Readiness
>> is set, "the Function is guaranteed to be ready to successfully
>> complete valid Configuration Requests at any time" and "software is
>> exempt from all requirements to *delay configuration accesses*
>> following any type of reset."
>>
>> I thought that meant Completions for config requests would always have
>> Successful Completion status, but I guess one could read it as "device
>> must respond with a Completion to an access immediately after reset,
>> even if the Completion is RRS."
>
> My interpretation of the spec was also a successful completion of the 
> config space requests. As Niklas mentioned we see the problem with 
> devices running an older firmware version. Maybe Samsung folks can say 
> more about how these devices actually implemented the spec with 
> regards to Immediate Readiness.
>
>
>> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
>> index 7c6f2aba8144..c9f95852e83d 100644
>> --- a/drivers/pci/pci.c
>> +++ b/drivers/pci/pci.c
>> @@ -4457,15 +4457,13 @@ int pcie_flr(struct pci_dev *dev)
>>         pcie_capability_set_word(dev, PCI_EXP_DEVCTL, 
>> PCI_EXP_DEVCTL_BCR_FLR);
>>   -    if (dev->imm_ready)
>> -        goto done;
>> -
>>       /*
>>        * Per PCIe r4.0, sec 6.6.2, a device must complete an FLR within
>>        * 100ms, but may silently discard requests while the FLR is in
>>        * progress.  Wait 100ms before trying to access the device.
>>        */
>> -    msleep(100);
>> +    if (!dev->imm_ready)
>> +        msleep(100);
>>         ret = pci_dev_wait(dev, "FLR", PCIE_RESET_READY_POLL_MS);
>>   done:
>> @@ -4534,16 +4532,14 @@ static int pci_af_flr(struct pci_dev *dev, 
>> bool probe)
>>         pci_write_config_byte(dev, pos + PCI_AF_CTRL, PCI_AF_CTRL_FLR);
>>   -    if (dev->imm_ready)
>> -        goto done;
>> -
>>       /*
>>        * Per Advanced Capabilities for Conventional PCI ECN, 13 April 
>> 2006,
>>        * updated 27 July 2006; a device must complete an FLR within
>>        * 100ms, but may silently discard requests while the FLR is in
>>        * progress.  Wait 100ms before trying to access the device.
>>        */
>> -    msleep(100);
>> +    if (!dev->imm_ready)
>> +        msleep(100);
>>         ret = pci_dev_wait(dev, "AF_FLR", PCIE_RESET_READY_POLL_MS);
>>   done:
>
> This change looks correct to me, feel free to add:
>
> Reviewed-by: Farhan Ali <alifm@linux.ibm.com>
>
>
Hi Bjorn,

Just following up on this, will you be sending out a patch with the 
changes you suggested? I can send an updated patch with your suggestion 
if that's preferable?

Thanks

Farhan

