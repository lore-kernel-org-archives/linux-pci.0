Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740977;
	b=VyMa+/g+pnepxDpUNuGTGS1ywoLviNa34Jo/J2w9HCsDP/k3c1QLndDt4bYklt8CZ5So
	 i1HvkjIxSnFxApJVWFlojxWRUsTuPQwumQ5WwZHgQloF1HW3Hx31d0oEAxFMwfkP3vODa
	 WeWzSNTqwb6g7vfj0vo2PqN/4Kly9yq709Yx4kr4sIcFOn/eCToQ7mEf4eDCoIYeWI6MX
	 uIP4aChTS+EgFxbUIo2sNQFKM3xJE4+HPJJiYaWjQFqD2ZPip6Ifa8h6MWu8tYhK8U/Jg
	 CkEMn4/2B03pFZYBZx4nwaft3lUuoGh4yyKay4nttqf6qLvhKvYfnORBt3YHSKw+8vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740977;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=XJ4e0V0HSkFfx9G07o6TfGmlkq6+kj37b36xjg+9Ubs=;
	b=hpioB9P6BRD48fARjV8Eq0+zezZUGmVEJjqrrmAPD/90jGvNjarCuAokfvES8/1mkLvX
	 taq5GKphQLFqiGnkDBNJOeNpWPmCUL5aP9mYdx8UJboTS/4lryOK9gxv0BF2WhM0nBfzY
	 qivKEPACMFk6HbfDhsFlg7F2qkb+K/rbQZ8tHXddUE5ROSHcOEYyURVbTyaGXFh4tXEnx
	 N1rnMRmgHP2Oa3fFKx41hq1x8fIs1NslXdmAAjWXv2NiUNZCn9FXgy7D+vLwOVvVJqV1k
	 LaZsQhVkhOAFNNZzcDcuDtPpX3tm76MUI0BWcFQfzsO2Qlu/Kr2en9f7c1mvENMalKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QPM6zGrN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265F9606A338;
	Tue,  8 Dec 2026 14:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QPM6zGrN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4707A1F00936;
	Tue,  8 Dec 2026 14:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740977;
	bh=XJ4e0V0HSkFfx9G07o6TfGmlkq6+kj37b36xjg+9Ubs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QPM6zGrNUHOhBVamUJE95TaSTBoyA32FBpJIu5q18k/GO5IjXBev10DFBnDYnAbYD
	 2Uyuu13+I7JVoOypLLHjhL5IMhwGqvVHVshhXD4py8fEXicMFh25gs+AH/PUNgG0DJ
	 Js5V2DykCa+ccP9pq06YWDOCZ76QQ/g4BGUoddUqkxZ1JE3uPU/eJfiH2JGdTOMvF1
	 mUCcEw/2O/5fzOiQtxmLQrEYeIz5PUs2X5pgbhrg0532+CyrqPiy/1Zy7X7GdvkDs3
	 dd/OB6mllQS8uHJ/BxOgFlRUddhC/XuTrVrAuHk9lt2ZOsVm5fSTK++iJYfVJb2YyF
	 Gy4UE29nltiBw==
Message-ID: <c48a06f0-47fc-4c32-82f1-84fdfa3799b8@kernel.org>
Date: Tue, 8 Dec 2026 16:42:55 +0200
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
Subject: Re: [PATCH 2/6] PCI: rzg3s-host: Fix runtime PM handling in the NOIRQ
 suspend/resume phase
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, wsa+renesas@sang-engineering.com
References: <20261203093224.247349-1-claudiu.beznea@kernel.org>
 <20261203093224.247349-3-claudiu.beznea@kernel.org>
 <sashiko-outbox-247527@kernel.org>
Content-Language: en-US
From: Claudiu Beznea <claudiu.beznea@kernel.org>
In-Reply-To: <sashiko-outbox-247527@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/3/26 12:10, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] PCI: rzg3s-host: second suspend after failed resume
>    underflows clk/resets
> - [Low] PCI: rzg3s-host: inverted genpd stop/start order in changelog
>    and comment
> --
> 
> commit d950b9cde70f06d5719f83c5c0372210d7beeeeb
> Author: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
> 
> PCI: rzg3s-host: Fix runtime PM handling in the NOIRQ suspend/resume phase
> 
> This commit removes the pm_runtime_put_sync() and
> pm_runtime_resume_and_get() calls from rzg3s_pcie_suspend_noirq() and
> rzg3s_pcie_resume_noirq(), relying on the generic power domain noirq
> callbacks to power the device off and on.
> 
>> the generic power domain .suspend_noirq()/.resume_noirq() callbacks
>> (genpd_suspend_noirq()/genpd_resume_noirq()) invoke the driver's
>> .suspend_noirq()/.resume_noirq() callbacks and call
>> genpd_stop_dev()/genpd_start_dev() before and after them, respectively.
> 
> [Severity: Low]
> Is the genpd_stop_dev()/genpd_start_dev() order inverted here?
> 
> In drivers/pmdomain/core.c, genpd_finish_suspend() calls suspend_noirq()
> first and genpd_stop_dev() after it, while genpd_finish_resume() calls
> genpd_start_dev() before pm_generic_resume_noirq().
> 
> The new comment in rzg3s_pcie_resume_noirq() has the same issue: it says
> genpd_resume_noirq() "will enable clocks" mid-function, even though
> genpd_start_dev() has already enabled them before
> rzg3s_pcie_resume_noirq() is entered.
> 
>> diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
>> index 1dbe2a2a4bf1c..66a5adf9db7ec 100644
>> --- a/drivers/pci/controller/pcie-rzg3s-host.c
>> +++ b/drivers/pci/controller/pcie-rzg3s-host.c
>> @@ -1957,19 +1957,18 @@ static int rzg3s_pcie_suspend_noirq(struct device *dev)
>>   	if (ret)
>>   		goto config_reinit;
>>   
>> -	ret = pm_runtime_put_sync(dev);
>> -	if (ret)
>> -		goto power_resets_restore;
>> +	/*
>> +	 * Since the power domain's genpd_suspend_noirq() will disable clocks,
>> +	 * there is no need to manually invoke runtime PM API here.
>> +	 */
>>   
>>   	ret = rzg3s_sysc_config_func(sysc, RZG3S_SYSC_FUNC_ID_RST_RSM_B, 0);
>>   	if (ret)
>> -		goto rpm_resume;
>> +		goto power_resets_restore;
> 
> [Severity: Medium]
> Can a second system suspend after a failed rzg3s_pcie_resume_noirq() now
> underflow port->refclk and double-assert host->power_resets?

OK, will add a prepare patch that introduces the host->suspended flag presented 
in patch 6 of this series.

Thank you,
Claudiu
