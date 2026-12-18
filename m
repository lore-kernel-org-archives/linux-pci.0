Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618527;
	b=0eH6XJh3LFYzNEWftYivIKrj0F1ExOTqOhgsrSjhWTuLtkhL/bF4Eqvc17gH64+pCRAv
	 XsVvfTzW/uOj3YiGKIbovn47/D4YqO0p/NMY5CGN95LL4mTzJ0N/rein8zSAmsg5gGEg1
	 kiTcC8yvVpXy6y2Slu1Yz+EjIPoEauS8ldZggtabD3gJgJn/zZxKqUVXtoz9prUuFsavY
	 zAsufIJlRxus0eSZNeh340aDgHo8DnYH9TJB54BPThu4eUYM7TU0yc7MNY6ToUMTcST/X
	 97+IJvK1t2whgPb/1SNzAorm+jpwZlC/ykfdFGQPjVVJIkjNqxxQQvpJm2snvMDL1Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618527;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+pYi7tSv92dB5iFDCDvOOe0Q2chy43naoM3JiOB58yI=;
	b=W9CUHcPDHqhLvvyugnNu+izRDm28UWFR/gXD57Kq3dzLs4kS83/XNdWH8/MFDiWkoqvc
	 VKx50j1XjP2mc8QhcfMoiY4VMqNze9e1lDx9mGnnRh1/c4AZpV7pnzOL7vROJGKMyXnre
	 0jg5aabQBZFCZAA9TI1vqZ/em0mDwcyWpYs2TDYKMSdcGkV37nB9FOtyyiGvJLgY6HLZr
	 040MyBPE/iZIKh99Wkklch1LV2nO7S+XpysS1pSGH79isf/I5u2LV33JL5WPnHJhWNn97
	 cCs4Qzr1uouw8VJxzFYcATTgXpUyHgXKakVFNVeqZBZh9MDacLWi+KcQ749ty862Lvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=liBeibtl;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD41606A33A;
	Fri, 18 Dec 2026 18:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD41606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=liBeibtl
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIG0RfP1789438;
	Fri, 18 Dec 2026 18:28:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=+pYi7t
	Sv92dB5iFDCDvOOe0Q2chy43naoM3JiOB58yI=; b=liBeibtlcmyTW9IvzafjEl
	YIIqFHsLBK4ikVEBBksEVJOajpoUvqIikDAoKEnQ2dr2HwMosBpgHw6nCKSiZ2E6
	+gc98J+KeBVntPU6MTlmhgNfepkf1fQcUEK2LH89x+ZqU2GU5dtrfhPvB3CpZJSZ
	JRozObQCTY2SWUtugRkF7kx6L6UGbgafLAqs/uiIW8usljf/HygNiukdheP53M/W
	cGE9ZYZpfSSK+W4yMiOtRQCstN8sY19b8/4/DBlS320Dm3HQYTOQ2k0SiTV3xMO3
	bUZqcFtVY8heP2LqVckayhwfJqQE7an6Ce7YMHpD02jFVAYNLSIT/pGibo8gY7fQ
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygn1ap8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 18:28:39 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIG4TjT3163933;
	Fri, 18 Dec 2026 18:28:38 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmdxqx7e1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 18:28:38 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BIISaUQ63308120
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 18:28:36 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4C7835805A;
	Fri, 18 Dec 2026 18:28:36 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 806C758051;
	Fri, 18 Dec 2026 18:28:35 +0000 (GMT)
Received: from [9.61.242.201] (unknown [9.61.242.201])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 18:28:35 +0000 (GMT)
Message-ID: <c04aa384-e588-49b3-b24b-c84473cd1bf6@linux.ibm.com>
Date: Fri, 18 Dec 2026 10:28:35 -0800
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
 <ba4cc1f3-99f6-4c13-9e8a-5e4631a092b7@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <ba4cc1f3-99f6-4c13-9e8a-5e4631a092b7@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b257b57 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=961kGTlGy0kBJomQJ88A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: r1SEh41WMkTAvnN3TtfiizJc_31WVsok
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MSBTYWx0ZWRfXzWW5SciXirGk
 fzcUXILbsP3gvaleiY9RGJM1m3PTXT5TnC//infkUJekGg2Vx+sjGX9Jd5oi/SySDUAM10SkxYU
 Zp5eNxHqN2Ojo2p+8bforyHZuXl5YOA=
X-Proofpoint-GUID: g-jNDOOdz7uzxuTcykheiJ9_L9IXS48b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MSBTYWx0ZWRfX/171Xs8gycMo
 P5Jkx3DG13oW6UxWHHRpp08Drg+biZrQgy2AspQg30QjxHdmgO7x86J7Gb2gWuj0nfbYnbA8/Us
 UTbcVKEciEaN+tqtjEOZEdCKdM/q4sGuYQ+2gyyz5t6UIUHmJ4cquOFbbyiANC+/cDK6Kh4zLEb
 0bXMMdG3sFFgCJYOXkL3AemM6wMvWgk4oXAqsh0tQ07u/zeQ04RcIT+CxPPhUe0E2DJH/YrwY+y
 ruk6XDqKg6aMqfRe+MGDlvnm85ZzNt3qYq8xIeBhTdVqkfvxDdl7CV02rh3W0qPgnb1V3qlvY5B
 jPXeRap9qAjgjAF3sqIkIBxpPg9hXbxSXM3P47mn837DkL51G+q2k/CTFq4mH2iwvfbalO4X/Oo
 CCthVz8xGM3CHHf1Q8c+2hn4zgeoGlsiRhgKm0xEHv6GSlg4+YGOhutuKF3KJCcwSrTI2dDEN7M
 iAJuZyiqEAPoHCp/oGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180071


On 12/10/2026 9:46 AM, Farhan Ali wrote:
>
> On 11/24/2026 9:59 AM, Farhan Ali wrote:
>>
>> On 11/23/2026 2:50 PM, Bjorn Helgaas wrote:
>>> [+cc Kanchan, Nitesh, Judy (scraped from lore Samsung NVMe traffic)]
>>>
>>> On Mon, Nov 23, 2026 at 01:53:08PM -0800, Farhan Ali wrote:
>>>> The Samsung NVMe SSD Controller PM174x [144d:a826] advertises 
>>>> Immediate
>>>> Readiness, so pcie_flr() doesn't wait after FLR, but the device 
>>>> isn't ready
>>>> yet and config reads return ~0 after the reset. This happens with
>>>> firmware version SNA6SNA6 or older.
>>>>
>>>> This was seen on s390x with the nvme driver bound, by resetting the 
>>>> device
>>>> via the sysfs reset attribute:
>>>>
>>>>    # echo 1 > /sys/bus/pci/devices/200c:00:00.0/reset
>>>>
>>>>    nvme 200c:00:00.0: Unable to change power state from D3cold to 
>>>> D0, device inaccessible
>>>>    nvme nvme0: Disabling device after reset failure: -19
>>>>
>>>> Ignore Immediate Readiness on this device too, so pcie_flr() waits.
>>>>
>>>> Fixes: 10baa9b4df40 ("PCI: Drop unnecessary retries when restoring 
>>>> BARs")
>>>> Signed-off-by: Farhan Ali <alifm@linux.ibm.com>
>>>> ---
>>>>   drivers/pci/quirks.c | 1 +
>>>>   1 file changed, 1 insertion(+)
>>>>
>>>> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
>>>> index 4a02fc80755d..11c3b45afe78 100644
>>>> --- a/drivers/pci/quirks.c
>>>> +++ b/drivers/pci/quirks.c
>>>> @@ -5790,6 +5790,7 @@ static void quirk_no_imm_ready(struct pci_dev 
>>>> *dev)
>>>>   DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_SAMSUNG, 0xa80c, 
>>>> quirk_no_imm_ready);
>>>>   DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_SAMSUNG, 0xa80d, 
>>>> quirk_no_imm_ready);
>>>>   DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_SAMSUNG, 0xa80e, 
>>>> quirk_no_imm_ready);
>>>> +DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_SAMSUNG, 0xa826, 
>>>> quirk_no_imm_ready);
>>> We already have:
>>>
>>>    996a59519af2 ("PCI: Ignore Immediate Readiness on Samsung PM9D3a 
>>> NVMe")
>>>    0f8b5d90d179 ("PCI: Ignore Immediate Readiness on Samsung 990 PRO 
>>> and 990 EVO Plus NVMe")
>>>
>>> I wonder if something like the below might be safer and avoid an
>>> ongoing series of quirks.
>>>
>>> The spec (PCIe r7.0, sec 7.5.1.1.4) says that when Immediate Readiness
>>> is set, "the Function is guaranteed to be ready to successfully
>>> complete valid Configuration Requests at any time" and "software is
>>> exempt from all requirements to *delay configuration accesses*
>>> following any type of reset."
>>>
>>> I thought that meant Completions for config requests would always have
>>> Successful Completion status, but I guess one could read it as "device
>>> must respond with a Completion to an access immediately after reset,
>>> even if the Completion is RRS."
>>
>> My interpretation of the spec was also a successful completion of the 
>> config space requests. As Niklas mentioned we see the problem with 
>> devices running an older firmware version. Maybe Samsung folks can 
>> say more about how these devices actually implemented the spec with 
>> regards to Immediate Readiness.
>>
>>
>>> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
>>> index 7c6f2aba8144..c9f95852e83d 100644
>>> --- a/drivers/pci/pci.c
>>> +++ b/drivers/pci/pci.c
>>> @@ -4457,15 +4457,13 @@ int pcie_flr(struct pci_dev *dev)
>>>         pcie_capability_set_word(dev, PCI_EXP_DEVCTL, 
>>> PCI_EXP_DEVCTL_BCR_FLR);
>>>   -    if (dev->imm_ready)
>>> -        goto done;
>>> -
>>>       /*
>>>        * Per PCIe r4.0, sec 6.6.2, a device must complete an FLR within
>>>        * 100ms, but may silently discard requests while the FLR is in
>>>        * progress.  Wait 100ms before trying to access the device.
>>>        */
>>> -    msleep(100);
>>> +    if (!dev->imm_ready)
>>> +        msleep(100);
>>>         ret = pci_dev_wait(dev, "FLR", PCIE_RESET_READY_POLL_MS);
>>>   done:
>>> @@ -4534,16 +4532,14 @@ static int pci_af_flr(struct pci_dev *dev, 
>>> bool probe)
>>>         pci_write_config_byte(dev, pos + PCI_AF_CTRL, PCI_AF_CTRL_FLR);
>>>   -    if (dev->imm_ready)
>>> -        goto done;
>>> -
>>>       /*
>>>        * Per Advanced Capabilities for Conventional PCI ECN, 13 
>>> April 2006,
>>>        * updated 27 July 2006; a device must complete an FLR within
>>>        * 100ms, but may silently discard requests while the FLR is in
>>>        * progress.  Wait 100ms before trying to access the device.
>>>        */
>>> -    msleep(100);
>>> +    if (!dev->imm_ready)
>>> +        msleep(100);
>>>         ret = pci_dev_wait(dev, "AF_FLR", PCIE_RESET_READY_POLL_MS);
>>>   done:
>>
>> This change looks correct to me, feel free to add:
>>
>> Reviewed-by: Farhan Ali <alifm@linux.ibm.com>
>>
>>
> Hi Bjorn,
>
> Just following up on this, will you be sending out a patch with the 
> changes you suggested? I can send an updated patch with your 
> suggestion if that's preferable?
>
> Thanks
>
> Farhan
>
Hi Bjorn,

Polite ping on this patch and how we should proceed with this?

Thanks

Farhan


