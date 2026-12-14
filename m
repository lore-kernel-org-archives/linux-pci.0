Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228433;
	b=y+OKzP00w10Rj39dYC7XVdmmk9zfLQIzpe0e5I2XkqwGTfTneLVe9mNEwBxFIG70+DAf
	 HcneoqnQou1bV1B6pNUlFg/UEQ0wHXiH/0t4NO4HSNWP84EA+VoP9cKdedin6JROP44FM
	 FypDoVbBLDNgMTC8lxIKpp4Zl9pF/oiHSn8Zho/ZBNCCR8QLlCqROYkam9xveB99JZlrl
	 QTsCMxz1sfFtAnAeEA3usYK6Ze6v61/bZWXZMDbzGBYcOggg9bi3LvgZ4Re5W2pPxLeov
	 UUlGJ7+tEYONZ1VcDLlbel9gXfnqxRWKuLrIrb5GjH0jgMJ63qicYTAEo51xSGoHOow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228433;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WwWv55+X9/q+bHYjct5KjWY9T58AaZjDJIvojFI7pCY=;
	b=3oFRXozJCoIBikdK6wm9oEo8zjVmq/lhIHMA8yPZ7XNb9LHNu0atnUr++yCksAGs03yA
	 nUiKglKboHzeZ5TaXihzUvwAQuARFt1IlXCCqnXb7MPkdO3DzgSfsTrRO2cXWg4ZLxZFG
	 FANZKpiHTXT/BvfkY63rXKkzFFkDb2UAgRfT+C4N8pbb34yTDfzDetQe5rVOyBR7cb66t
	 j4mto0T/zt66M3ecp2mAtW5tsU0R0Bx05z6GbonWHAGI1FEDq6HEM22XkgPQL8p0zZbfG
	 Ic4LuUmjEcpHZWdOmooZIL74RKmPlD7eNZyN5OiaAllqpOhu7bZv7ghAlFMHCSoCVVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANtJGNCU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500A3606A31D;
	Mon, 14 Dec 2026 06:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANtJGNCU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D5D91F00936;
	Mon, 14 Dec 2026 06:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797228433;
	bh=WwWv55+X9/q+bHYjct5KjWY9T58AaZjDJIvojFI7pCY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ANtJGNCUw+xF5mZ3T+sPHZCTgK021e86GujUcikIE6SkqCGGXafZMRGGMSlzx9zkc
	 HZOW1zTpDPutjj9MWjfNllDDPgFWdxQzJuuoTcUaYKKQ+Fb9wjpp1JjC8nOJbKrcML
	 s/78Gtilc8N1RQRYUGoxoxgZSC50GtOKGDvwQJ2w9GPg6r1Rn5f0WNuJ51ixjLFdP4
	 su8Q2jtCx+6FEmKVuy0DWdvW+Mge+28pkspJQsndEw/0xSYNpS+sWQy0Lal7ArMVoG
	 GtYmYHvGiIhJCWbKFNH1PriwgvU+d7qqueGFLFLZHjHxf77S1lJkUXZ2nu8zgxNCxv
	 1CpAasQM/IInw==
Message-ID: <78c63f27-f729-432a-8df5-9b967b5ba844@kernel.org>
Date: Mon, 14 Dec 2026 08:07:09 +0200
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
Subject: Re: [PATCH v2 7/7] PCI: rzg3s-host: Fix NVMe resume errors after
 s2idle
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, wsa+renesas@sang-engineering.com
References: <20261208201605.4099948-1-claudiu.beznea@kernel.org>
 <20261208201605.4099948-8-claudiu.beznea@kernel.org>
 <sashiko-outbox-257430@kernel.org>
Content-Language: en-US
From: Claudiu Beznea <claudiu.beznea@kernel.org>
In-Reply-To: <sashiko-outbox-257430@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi, Mani,

On 12/8/26 22:38, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] PCI: rzg3s-host: s2idle awake path triggers MSTOP in
>    rzg2l_cpg_resume()
> - [Medium] PCI: rzg3s-host: s2idle awake path runs before
>    host->suspended check
> --
> 
> commit e11a4960c20e494518bbb2ee368245ad46f4f592
> Author: Ovidiu Panait <ovidiu.panait.rb@renesas.com>
> 
> PCI: rzg3s-host: Fix NVMe resume errors after s2idle
> 
> This commit skips powering down and reinitializing the RZ/G3S PCIe host
> controller during s2idle when pci_host_common_d3cold_possible() reports
> that D3cold is not possible, and calls device_set_awake_path() so the PM
> domain keeps the controller clocks enabled.
> 
>> diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
>> index 97bd9f0128dfc..887bfeb54e836 100644
>> --- a/drivers/pci/controller/pcie-rzg3s-host.c
>> +++ b/drivers/pci/controller/pcie-rzg3s-host.c
> 
> [ ... ]
> 
>> @@ -1947,11 +1948,19 @@ static int rzg3s_pcie_probe(struct platform_device *pdev)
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
> Does keeping the controller awake across s2idle regress resume on RZ/G3S
> and RZ/G3L?
> 
> On RZ/G3S and RZ/G3L (rzg2l-cpg.c), pci_aclk and the disabled no_pm clock
> pci_clkl1pm share MSTOP(BUS_PERI_COM, BIT(10)), and the power domain sets
> GENPD_FLAG_ACTIVE_WAKEUP.  With device_set_awake_path(dev) set, genpd
> leaves pci_aclk enabled across s2idle and skips pm_clk_resume() on resume.
> 
> On s2idle resume, rzg2l_cpg_resume() -> rzg2l_mod_clock_init_mstop_helper()
> calls rzg2l_mod_clock_module_set_state(clk, true) for the disabled
> pci_clkl1pm, decrementing the shared mstop->usecnt and asserting MSTOP
> once it reaches zero (first resume on RZ/G3S, second on RZ/G3L).
> 
> Because rzg3s_pcie_resume_noirq() also returns early when !host->suspended,
> MSTOP stays asserted and downstream PCIe drivers resume against a stopped
> controller.  A separate CPG clock driver fix was mentioned on the mailing
> list, but it is not in this tree, so this patch breaks those platforms.

There is a fix posted for this [1]. It is a clock controller specific fix. The 
problem mentioned here may affect other devices as well. What is the procedure 
in that case? Should I re-spin this patch once [1] is integrated?

[1] https://lore.kernel.org/all/20261204094532.1052522-1-claudiu.beznea@kernel.org

> 
>> +
>>   	if (host->suspended)
>>   		return 0;
> 
> [Severity: Medium]
> Should the host->suspended check come before the s2idle check?
> 
> If a prior rzg3s_pcie_resume_noirq() failed, genpd_finish_resume() leaves
> the PM domain clocks enabled while the error path asserts resets and keeps
> host->suspended set.  Inaccessible downstream devices move to PCI_D3cold
> in pci_power_up(), making pci_host_common_d3cold_possible() return false.
> 
> On the next s2idle, rzg3s_pcie_suspend_noirq() sets awake_path before
> checking host->suspended, so genpd_finish_suspend() keeps the clocks
> running for an already-suspended controller.  Checking host->suspended
> first avoids walking the bus and lets genpd gate the clocks.

Will take care of this in the next version.

Thank you,
Claudiu

