Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.238.129.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030783;
	b=YFpxYRtVptR91jAKH9pnjzqHlcaqAt9rLH6MVYBNnFivuFOPrTwmpcXlU+QCVmr8OPbJ
	 3Ks1omSNQJnqLf8hIQoVr4hBnBZH2JGV5srHPSf9pxB0Ivxxvb4OkDyKqnrCbqsZuP0nm
	 yqt5W3+MaujDGV4RzZ5TOmOkGxVMm+KeZLU2i7O2N9AvIFKGpGx56vaARNhyfV00KW+cT
	 e2Tn+jDocu6+Mbg7zb/zOZENLTE2UNLCi7dBB5o4MwETyQEpG4LnYvPJJdDZ4Fw7o8O38
	 yJkTIdYVrrB+WGpzy7IsJIK/mPRzTBD9wW0fqsL3RbcownUloa9foUyrq9U2A50RpIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030783;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=e95VYTPT5tQDddQZ4Wam6Up+T0vvBRITfOJA6qq7DZ4=;
	b=BtjLKxH36izaYZjqlTEZuxYiTLU/P9LUwm8VCMbrXkSAIXA7fz7LHiWUEP5QqoGd8oGl
	 1TE0hxuxOGnozI2YO8PxJaRSkNLvxRT/P+O2Ps/2uZkPbXm6jJV7DU/t0NcrNMZJqMyze
	 wU8tIB5+oHixbFoB0p/6VC7jSJUSVNComSYHujZn2E4vUkXOAo8WcehgK7SF/WNR+G3Yx
	 YKdS1tW24teBrrhwEQq3iwVlzSvhdy1uxPCACMcxp+Tr4FdTHAQl68koln8DRUM2phUm1
	 LH24vcfB78Kxqovk8SS+OWOxlILQEMBneW4We2Db9IFkH2egUHzCNnZ/f3MzuVfjC1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schinagl.nl;
	spf=pass smtp.mailfrom=schinagl.nl;
	dkim=pass header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=RSF9Uuuz;
	arc=none smtp.remote-ip=185.238.129.13
Received: from 7of9.schinagl.nl (7of9.schinagl.nl [185.238.129.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8EF606A337;
	Wed, 23 Dec 2026 12:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B8EF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=RSF9Uuuz
Received: from localhost (7of9.are-b.org [127.0.0.1])
	by 7of9.schinagl.nl (Postfix) with ESMTP id 38BD622D8AD9;
	Wed, 23 Dec 2026 13:59:34 +0100 (CET)
X-Virus-Scanned: amavisd-new at schinagl.nl
Received: from 7of9.schinagl.nl ([127.0.0.1])
	by localhost (7of9.schinagl.nl [127.0.0.1]) (amavisd-new, port 10026)
	with LMTP id Mf_nHUUyTow6; Wed, 23 Dec 2026 13:59:33 +0100 (CET)
Received: from dovecot.schinagl.nl (riley.are-b.org [10.2.12.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "dovecot.schinagl.nl", Issuer "dovecot.schinagl.nl" (not verified))
	by 7of9.schinagl.nl (Postfix) with ESMTPSA id 8D83A22D8AD4;
	Wed, 23 Dec 2026 13:59:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schinagl.nl; s=mail-9296dc5e;
	t=1798030772;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e95VYTPT5tQDddQZ4Wam6Up+T0vvBRITfOJA6qq7DZ4=;
	b=RSF9UuuzJJzlZ5qJ+y1XFcgYVeyonM8yw6eCKr+Gfqnh2JPdw4cTBVd4dg93UgUQagqS0X
	aB/hVa2Ns1F1YK06BNg9VEBabxMs61RzKJ7Fmhe5IfYcfvAJdYfSJD/AFpzp1xeMAZ8qTe
	Ik2DWc7dB6Dv+gpTRaOrfzjsbARtATqTYielhyYkpP8JFIniQhTw9duwXethrVxbLGspsY
	g/5B8B8wVh4XkoMgZPOUChZMa3CWXGHZWbHv40YBn71oBjPBZzRigHA9YXo2se0EHnsQcW
	zVZ89068xEmwwfCQZFKiCcVFqSLCn87AE/BlL0g3GsD7arzplI+TD7Pj+8rUew==
Message-ID: <e8636bf8-fa7d-4ca0-8fee-dcbe036212a2@schinagl.nl>
Date: Wed, 23 Dec 2026 13:59:31 +0100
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
Subject: Re: [PATCH] PCI/PM: Restore bridge bus numbers before platform
 power-up
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Oliver Schinagl <oliver@schinagl.nl>, linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261220141807.22462-1-oliver+list@schinagl.nl>
 <79bbf352-98d6-4856-b264-982cff8d9b6a@oss.qualcomm.com>
Content-Language: nl
From: Olliver Schinagl <oliver+list@schinagl.nl>
In-Reply-To: <79bbf352-98d6-4856-b264-982cff8d9b6a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hey Krishna,

On 12/21/26 04:56, Krishna Chaitanya Chundru wrote:
> 
> 
> On 12/20/2026 7:48 PM, Oliver Schinagl wrote:
>> From: Oliver Schinagl <oliver@schinagl.nl>
>>
>> After S3 the bus number register of a PCI bridge is back at its reset
>> value of 0 until pci_restore_state() writes the saved copy. On resume,
>> pci_pm_default_resume_early() calls into the platform first, through
>> pci_power_up() and platform_pci_set_power_state(), and restores the
>> saved state only afterwards.
>>
>> Firmware may need those bus numbers in the power-up method. On
>> Broadwell-era MacBooks (tested on a MacBookPro12,1) the _PS0 method of
>> the root port that holds the AHCI SSD (RP06) polls the class code of
>> the SSD behind it, until the link is up and the class reads as mass
>> storage, for at most one second. AML locates the device below the
>> bridge through its secondary bus number, so with that still 0 the class
>> never matches, and every resume waits the full second:
> Like sashiko pointed with this logic on some platforms we may end up in
> accessing the config when the link is in D3cold.

Thanks, I didn't spot its reply, So i'll investigate what shashinko found.

> 
> And it looks like the issue happening because you are trying to poll class
> code of the SSD after resume, do we need that poll logic in first place, why
> can't we have the logic to wait for link up only and rest let the PCIe
> framework take care.

I have no idea. I only told AI if it could remove that 1 second of delay 
that was found. I'm not familiar at all with PCIe or D3cold states, so I 
have to rely on you experts to steer me better here.

Olliver Schinagl

> 
> - Krishna Chaitanya.
>>
>>    pcieport 0000:00:1c.5: PM: pci_pm_resume_noirq returned 0 after 1074549 usecs
>>
>> Write the saved bus number register back before powering up a bridge.
>> pci_restore_state() then finds it already in place. With this, the root
>> port above resumes in about 70 ms, the fixed delay in _PS0.
>>
>> Signed-off-by: Oliver Schinagl <oliver@schinagl.nl>
>> ---
>> I've been using this for a while and it's shaving a good second of my
>> suspend/resume time. I'm not sure how this affects others of course,
>> according to my AI Assistant, who helped me figure this out and solve
>> it, stated that this was a _PS0 bug that should be solved, and not a
>> macbook 'guard'.
>>
>> As I don't follow the list, please be so kind to include me in the CC.
>>
>>   drivers/pci/pci-driver.c | 18 ++++++++++++++++++
>>   1 file changed, 18 insertions(+)
>>
>> diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
>> index 7efe808..e589b1b 100644
>> --- a/drivers/pci/pci-driver.c
>> +++ b/drivers/pci/pci-driver.c
>> @@ -609,8 +609,26 @@ static void pci_pm_default_resume(struct pci_dev *pci_dev)
>>   	pci_enable_wake(pci_dev, PCI_D0, false);
>>   }
>>
>> +/*
>> + * Firmware power-up methods may access devices below a bridge, which they
>> + * find through its bus numbers, so put those back before powering it up.
>> + */
>> +static void pci_pm_restore_busnrs(struct pci_dev *pci_dev)
>> +{
>> +	u32 saved, val;
>> +
>> +	if (pci_dev->hdr_type != PCI_HEADER_TYPE_BRIDGE || !pci_dev->state_saved)
>> +		return;
>> +
>> +	saved = pci_dev->saved_config_space[PCI_PRIMARY_BUS / 4];
>> +	pci_read_config_dword(pci_dev, PCI_PRIMARY_BUS, &val);
>> +	if (val != saved && !PCI_POSSIBLE_ERROR(val))
>> +		pci_write_config_dword(pci_dev, PCI_PRIMARY_BUS, saved);
>> +}
>> +
>>   static void pci_pm_default_resume_early(struct pci_dev *pci_dev)
>>   {
>> +	pci_pm_restore_busnrs(pci_dev);
>>   	pci_pm_power_up_and_verify_state(pci_dev);
>>   	pci_restore_state(pci_dev);
>>   	pci_pme_restore(pci_dev);
>> --
>> 2.56.1
>>
>>
> 

