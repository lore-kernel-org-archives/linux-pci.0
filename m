Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759155;
	b=rddyHuc3fLZ3GvhJ5jEYoMbIXgXmmHlX5oeAF+aGm05pBI87ob/dAaqang8IixzaRqmC
	 ew6yce2MzIDHGcvlija1di0jCeRS/5H1XT9IC3FzuvpI4hCI9bLTPfWL+OKiB69DABZoR
	 ZH5Cz2Xuuwx7p7FuGAfMNQS8L/PpW6PtNaiwgVhxFSMqvNTvb79McWnFN9ycAxrvfQVX+
	 CK5WeSG3b2vwZ+HuAn9CW/v5QS1VyXkL5DnxN5hcUWfAi57DIOtSpH9d2T9eoKrdnmida
	 pfpQicRj4dxQeB8s1/JPik3ZqWdS94wF57pONMk7i4KhKRYswKRxhA8/agDuB9oln1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759155;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Qtdpl96QCK3LSr/kvn5ssI95zrzY4QbO95cCT2YujnA=;
	b=1iH6yyZiWU8reS9+1Q5rxWfD5IFfUww6+YB8Qs4VMv5K7DxVI5WAIoeM0aYbI2+D1D8q
	 jMh/8QpLM4Ya+dsRQ651e5ukIZtiWiVK19DJuUj4htAOPBKneFEdksGLn4fEBy8CpdeWo
	 3ITXMx7kI/aXjsvNonzLug9sho/SDpYRUqAHcHn4/7X3wvSX9QDuoLlmYS40ZUFLe/3Gl
	 G+dhOOMa0x+szYjA2/7LW80C00n+6ZV0ygeD2TZ8TF08JSDed8NnsQnIqVpHi8oYD6g/j
	 9NIYob2Go7/QiG5N1dwIRva/OfJTQF5Gx5U2AwEMBMYPPwtQlS7ASTbjhrSVPPE7yWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GlG1XIo+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB47606A31D;
	Tue,  8 Dec 2026 19:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GlG1XIo+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 367A21F00936;
	Tue,  8 Dec 2026 19:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759155;
	bh=Qtdpl96QCK3LSr/kvn5ssI95zrzY4QbO95cCT2YujnA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GlG1XIo+0s777+VZzbTuqc1+8Ko/xXhSxVEUtOFaXutvI6lox1dqqvIQL4BVNqFuG
	 +hPplRZzfn0TbBKbJgEVDyBeRJkFbtR+O6rrNHM5zL1rEsl7F1MMOuBZwdWjR/QwuS
	 klBnt2JjBrbccEDGkpNc3/31jZCoKnhfV3U/mCf5yu1rPpfHN+4axGAu2CTMSomNvF
	 B6jLLvlp3/u14nM3Omu3sogPrA0TFUaMg7SkM4vK7XPPIoSO3uKPLH3VrHzpXbOZ4Y
	 k3Fg2HCjTsNmxHFb98RNlMNCl7bPDNvy3Kcaup0BTz8Mb6ZO6XLgPJSIWhZV0FGGRn
	 oa/jJMOkErhJA==
Message-ID: <7894ea97-aaa5-4931-abd8-db3bfb64a813@kernel.org>
Date: Tue, 8 Dec 2026 21:45:52 +0200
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
Subject: Re: [PATCH 6/6] PCI: rzg3s-host: Fix NVMe resume errors after s2idle
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, wsa+renesas@sang-engineering.com
References: <20261203093224.247349-1-claudiu.beznea@kernel.org>
 <20261203093224.247349-7-claudiu.beznea@kernel.org>
 <sashiko-outbox-247651@kernel.org>
Content-Language: en-US
From: Claudiu Beznea <claudiu.beznea@kernel.org>
In-Reply-To: <sashiko-outbox-247651@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/3/26 13:11, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] PCI: rzg3s-host: missing select PCI_HOST_COMMON causes link
>    failure
> - [High] PCI: rzg3s-host: s2idle awake path triggers MSTOP via
>    rzg2l_cpg_resume()
> --
> 
> commit 7fbedf2fb7e05ca948fe32fe8ee79c121d940a34
> Author: Ovidiu Panait <ovidiu.panait.rb@renesas.com>
> 
> PCI: rzg3s-host: Fix NVMe resume errors after s2idle
> 
> This commit skips powering down and reinitializing the PCIe host
> controller across s2idle when D3cold is not possible, keeping its PM
> domain clocks active via device_set_awake_path() and tracking the suspend
> state in host->suspended.
> 
>> diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
>> index ad75e68952590..67a338cece3e2 100644
>> --- a/drivers/pci/controller/pcie-rzg3s-host.c
>> +++ b/drivers/pci/controller/pcie-rzg3s-host.c
> 
> [ ... ]
> 
>> @@ -1936,11 +1939,19 @@ static int rzg3s_pcie_probe(struct platform_device *pdev)
>>   static int rzg3s_pcie_suspend_noirq(struct device *dev)
>>   {
>>   	struct rzg3s_pcie_host *host = dev_get_drvdata(dev);
>> +	struct pci_host_bridge *bridge = pci_host_bridge_from_priv(host);
>>   	const struct rzg3s_pcie_soc_data *data = host->data;
>>   	struct rzg3s_pcie_port *port = &host->port;
>>   	struct rzg3s_sysc *sysc = host->sysc;
>> +	bool pme_capable;
>>   	int ret;
>>   
>> +	if (pm_suspend_target_state == PM_SUSPEND_TO_IDLE &&
>> +	    !pci_host_common_d3cold_possible(bridge, &pme_capable)) {
>> +		device_set_awake_path(dev);
>> +		return 0;
>> +	}
> 
> [Severity: High]
> Does this fail to link vmlinux when CONFIG_PCI_HOST_COMMON is not built in?
> 
> pci_host_common_d3cold_possible() is a non-inline function in
> drivers/pci/controller/pci-host-common.c, while
> CONFIG_PCIE_RENESAS_RZG3S_HOST is bool and does not select PCI_HOST_COMMON.
> 
> When CONFIG_PCI_HOST_COMMON is n or m (for example when
> CONFIG_PCI_HOST_GENERIC=m is the only selector), linking fails with an
> undefined reference to pci_host_common_d3cold_possible().  Adding
> "select PCI_HOST_COMMON" to PCIE_RENESAS_RZG3S_HOST would fix this.

Will update it.

> 
> [ ... ]
> 
>> @@ -1984,6 +1997,9 @@ static int rzg3s_pcie_resume_noirq(struct device *dev)
>>   	struct rzg3s_sysc *sysc = host->sysc;
>>   	int ret;
>>   
>> +	if (!host->suspended)
>> +		return 0;
> 
> [Severity: High]
> Can skipping suspend on s2idle leave the PCIe controller hardware-stopped
> in MSTOP after resume on RZ/G3S and RZ/G3L?
> 
> On RZ/G3S and RZ/G3L (rzg2l-cpg.c), pci_aclk shares its MSTOP bit with
> pci_clkl1pm, which is in no_pm_mod_clks and remains disabled.  With
> device_set_awake_path(dev) set, genpd_finish_suspend() skips
> pm_clk_suspend(), leaving pci_aclk enabled and mstop->usecnt nonzero.
> 
> On s2idle resume, rzg2l_cpg_resume() calls
> rzg2l_mod_enable_crit_clock_init_mstop() ->
> rzg2l_mod_clock_init_mstop_helper() for every module clock.  Seeing the
> disabled pci_clkl1pm, it calls rzg2l_mod_clock_module_set_state(clk, true):
> 
> drivers/clk/renesas/rzg2l-cpg.c:rzg2l_mod_clock_module_set_state() {
>      ...
> 		/* Allow updates on probe when usecnt = 0. */
> 		if (!atomic_read(&mstop->usecnt))
> 			update = true;
> 		else
> 			update = atomic_dec_and_test(&mstop->usecnt);
>      ...
> }
> 
> This decrements the shared mstop->usecnt to 0 (on the first s2idle resume
> on RZ/G3S, or the second on RZ/G3L) and asserts MSTOP.  Because
> genpd_finish_resume() skips pm_clk_resume() and rzg3s_pcie_resume_noirq()
> returns early, the controller stays stopped when NVMe resumes.

This is a clock controller driver issue for which a fix was posted here: 
https://lore.kernel.org/all/20261204094532.1052522-2-claudiu.beznea@kernel.org

