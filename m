Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740900;
	b=rFSVj1JNLY1tpFraI21D6kHefwQfjmyebDZfMoMR8sTPBbxVSQryyLL3DubjBjQEhvZH
	 lzTCp7OtlW04QdVFOaRbnvFUSDpDiBRmTaSc0JPRV9/Ea42PzpxNg9+vTwAx4NL6LXZ60
	 0mJFxEszF0Gapm8ekJxsmZSGlv+kZ7bDILrdLuh1vvn6U3JGsWKD6IePUx2+mbSy0K89b
	 Znkf7xUAfZqz3ZqgaBP0qwtM25HKolAamOTBVnDUBf9Gb2Kf/lZqXv04vD5whGynpSXFb
	 6o9Js0o+qjzYlwB5Fya1R0dl9Hdc1/+GFcUFv52fzlenw5YJSgeb9LAR7VzWpPHoz/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740900;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=KC+WskYwpq6U4aBx/HZEWBCkx3rGCNcB8E6dBUKePdc=;
	b=KLpNwbr1HZLOQzZYSDkh6isidAgxJXFdaWynpRuCEJRomGZr8kstH8dW0ex58L0h2416
	 k688N5PAKQedz50Li38IAMqCzZLzpgXs8801Rdp/zeYnXH/KYeTHxK8yWQpIqvI7X5TNL
	 3vCGelfOnaXbi871L+LuPPu16N50LljJDQi7TJ8dGyxaVArosCCX7I+y4LPp0xMdYYOvU
	 Kx9ezYM0YfJdY7RUXc9uIrOrgBPhG3VixxmlUIMvCrZHcRzLNx9zm4RhBAiZtZGWoDIsX
	 4GZIn1boX8MjBsj23CVBhM+NHsKIFM5SAaTxKIjIMHdF+GVMEwNQbsokwBmOeRvyfaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MWF5qXAz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AE1606A31D;
	Tue,  8 Dec 2026 14:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MWF5qXAz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21CBF1F0092B;
	Tue,  8 Dec 2026 14:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740899;
	bh=KC+WskYwpq6U4aBx/HZEWBCkx3rGCNcB8E6dBUKePdc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MWF5qXAz2GcXzzIncaihUizZA/CxWobXV92UHRDaKt0lGARQJZAV9gbkeGVODD6rN
	 QKJJlfUuTII7sxADzlFYOyVCJyYIZZYQJtcCzTRTzv59Mbb0DvGO7keafaSiz1DunU
	 qhIXm0hD2+g4ZnudvzQywv+IbRVb4qqxurMFgnE3sJJMniXSdZTD4+cV/3hFH4f1hq
	 S33b56NALXOJC82pgzNdNKYCc5BHs6hhqqCZ0Tor/l08Y16ogOch+Yv06DT9dtWRwx
	 nzqjMvP3gkCUu0be/1hs1R2uVHeowEe6qOdms4Ccaauuuey/aljJmOrub+7nE0EOgf
	 xd6W8vX11682g==
Message-ID: <123b1781-e395-4d41-8dfe-d50deb10e79d@kernel.org>
Date: Tue, 8 Dec 2026 16:41:37 +0200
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
Subject: Re: [PATCH 1/6] PCI: rzg3s-host: Follow hardware manual clock/reset
 initialization order
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, wsa+renesas@sang-engineering.com
References: <20261203093224.247349-1-claudiu.beznea@kernel.org>
 <20261203093224.247349-2-claudiu.beznea@kernel.org>
 <sashiko-outbox-247504@kernel.org>
Content-Language: en-US
From: Claudiu Beznea <claudiu.beznea@kernel.org>
In-Reply-To: <sashiko-outbox-247504@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/3/26 11:51, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found no new issues
> in this patch, but noticed 1 related pre-existing issue it does not
> introduce:
> - [High] PCI: rzg3s: strict runtime PM error checking in noirq callbacks
>    [1]
> --
> 
> commit 5b64ad6c833b947759b6bca40ab7aaa39c6c7bce
> Author: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
> 
> PCI: rzg3s-host: Follow hardware manual clock/reset initialization order
> 
> This commit reorders runtime PM clock enablement and power reset
> deassertion in the RZ/G3S PCIe host controller probe, suspend, and
> resume paths so clocks are enabled before resets are deasserted.
> 
>> diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
>> index 2c2ee9d4d3244..1dbe2a2a4bf1c 100644
>> --- a/drivers/pci/controller/pcie-rzg3s-host.c
>> +++ b/drivers/pci/controller/pcie-rzg3s-host.c
> 
> [ ... ]
> 
>> @@ -1960,13 +1957,19 @@ static int rzg3s_pcie_suspend_noirq(struct device *dev)
>>   	if (ret)
>>   		goto config_reinit;
>>   
>> -	ret = rzg3s_sysc_config_func(sysc, RZG3S_SYSC_FUNC_ID_RST_RSM_B, 0);
>> +	ret = pm_runtime_put_sync(dev);
>>   	if (ret)
>>   		goto power_resets_restore;
> 
> [ ... ]
> 
>> @@ -2005,18 +2007,18 @@ static int rzg3s_pcie_resume_noirq(struct device *dev)
>>   			goto assert_rst_rsm_b;
>>   	}
>>   
>> -	ret = rzg3s_pcie_power_resets_deassert(host);
>> +	ret = pm_runtime_resume_and_get(dev);
>>   	if (ret)
>>   		goto assert_rst_rsm_b;
> 
> [Severity: High]
> This problem wasn't introduced by this patch, but do these runtime PM
> calls [1] unconditionally abort system suspend and resume?
> 
> During the noirq sleep phases, the PM core disables runtime PM.  In
> rzg3s_pcie_suspend_noirq(), pm_runtime_put_sync() then returns 1 or a
> negative error such as -EACCES, causing the if (ret) check to abort
> suspend.
> 
> In rzg3s_pcie_resume_noirq(), pm_runtime_resume_and_get() similarly
> fails while runtime PM is disabled and aborts resume.

This should be fixed by the patch 2 in this series.

> 
> [1] https://sashiko.dev/#/bug/linux-53a16ad9-4c25-4208-9722-ccbc2f6de282
> 

