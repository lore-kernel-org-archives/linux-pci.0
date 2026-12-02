Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208119;
	b=o4YZFstskXge7jecyiiPRyiSimql9qN0+iEI6aMvTBuvMLFjK7S6ACnqUSrZP9pqRvvs
	 ARlGUERoIdf2JsZp/BExM4ZXvx0lz4m8oiCbOxtiIRpKO1IUc5rCPdjU/qKTpEtlxtM16
	 +IUWUrxlTjdz0eZcfuVrrXWx1GApMhN7CHDPSabZvcfz14nyDWdIDKYCjJbVWfU365toQ
	 dCRn/jehri2Y3KptPcg4hIpCZrvKtASMkUVI+k+RQy/XNASz1k21nBmBuwTh75GIS/53n
	 txYwLjBV3e9i+B7gC9onhSR2SVJZ2OsTXHEUD/sQMRLbuIthtMrom4xMIGM+rDLJb5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208119;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=g4WJflX+VXb5phh2NYJDm4hHXT+agwyfTIRMJ891xks=;
	b=wWv0OU12dLGPC97tmXuhjcT9fQCVvEPjYDXs2GfDHaHC6P0fwnDC5toGxu4wNyYYBZlX
	 q2CzVBBoDQg12UnMxGV6reSHsC66I5Oq3TpSTsVAvAqRDRHlbaAlIv+D1FNLFWUAuDDwy
	 3gP2lrJ0QglvEqEUSDsmqnVNS2Lge2020Qfp9xHJNxAseJJ6FKD0vvUvpBjuPibztihNd
	 5Aam9Rsrsz5ddpn5I4B4ErDsGDDlZE98aGBWtcWHFWE9jRyMD9gN7QW6kG1f6SrTofwfK
	 wG7RULhA6CkrlMloT40zwhxoIfvUERTo4YDHb2Il83xIg1I6joV8+Q7Kvr2cLTVqnMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HoTkzr+w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60824606A683;
	Wed,  2 Dec 2026 10:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HoTkzr+w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE7E21F000C1;
	Wed,  2 Dec 2026 10:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796208119;
	bh=g4WJflX+VXb5phh2NYJDm4hHXT+agwyfTIRMJ891xks=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=HoTkzr+wUnsDqpb81I3oAlMTj+6dLJ7axvtTydk2d5+TdaX/Dn/cZ+jvFINfKUjwv
	 oZdsRiEZjceiHAnh+NxULkgLq2sjo8NUd6N8U/ieLPKUXVOa95SI4wmJyhOvZlxUHE
	 blm6idfG8HjYzt3cDFalAuAr84rmDkZg5XdMCZau0REU1jfFcY2u5auZCVSQcMkKNz
	 U42KLKlGli3ad4MxBsRoZNyBvcaic9OSJZWsz64Ef3dJfPXZnxYbLVJU/meA29oa6L
	 GwdQQaA5wT70kpySM61c+0ID1GVLTK8aRrcwjNaek3MqgffJ0uPz1CKI/L3Pw1K7V9
	 22FgbilU1x+NA==
Message-ID: <b5130a29-2423-4f52-93b7-3a5ba81d368d@kernel.org>
Date: Wed, 2 Dec 2026 12:41:54 +0200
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
Subject: Re: [PATCH v7 02/14] PCI: rzg3s-host: Fix runtime PM handling in the
 NOIRQ suspend/resume phase
To: Geert Uytterhoeven <geert+renesas@glider.be>,
 Manivannan Sadhasivam <mani@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, Magnus Damm <magnus.damm@gmail.com>,
 claudiu.beznea@tuxon.dev, linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, stable@vger.kernel.org,
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261019065025.2146539-1-claudiu.beznea@kernel.org>
 <20261019065025.2146539-3-claudiu.beznea@kernel.org>
 <179562477303.5580.355686478965853081.b4-reply@b4>
 <f4805e08-06ac-4668-a081-668b180422f2@kernel.org> <aw0ilS-KC-QhAx9T@debian>
 <30b8a78e-6c0a-4c82-9992-82db173fda1b@app.fastmail.com>
Content-Language: en-US
From: Claudiu Beznea <claudiu.beznea@kernel.org>
In-Reply-To: <30b8a78e-6c0a-4c82-9992-82db173fda1b@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi, Geert, Mani,

On 11/30/26 11:59, Geert Uytterhoeven wrote:
> Hi Mani,
> 
> On Mon, Nov 30, 2026, at 08:18, Manivannan Sadhasivam wrote:
>> On Thu, Nov 26, 2026 at 07:04:28PM +0200, Claudiu Beznea wrote:
>>> Genpd should also enable the power domain before this driver's probe().
>>> Genpd calls genpd_power_on() through platform_probe() but the clock power
>>> domains implemented for the devices that uses this driver [1], [2], don't
>>> implement genpd .power_on()/.power_off().
>>>
>>> On platform drivers probe:
>>>
>>> platform_probe() ->
>>>    dev_pm_domain_attach() ->
>>>      genpd_dev_pm_attach() ->
>>>        __genpd_dev_pm_attach(dev, dev, 0, 1, true) ->
>>>          if (power_on) {
>>>            genpd_lock(pd);
>>>            ret = genpd_power_on(pd, dev, 0);
>>>            genpd_unlock(pd);
>>>          }
>>>
>>>
>>> pm_runtime_resume_and_get() calls genpd_start_dev(), which is, for [1] and [2]:
>>>
>>> genpd->dev_ops.start = pm_clk_resume;
>>>
>>> This enable the clocks for us and is what genpd calls on its own though resume.
>>
>> Ah, this looks like a broken design. A genpd power domain must power on all
>> resources required for the consumers to work in its power_on callback.
> 
> You are talking about powering the domain, through the
> 
>      generic_pm_domain.power_o{ff,n})(struct generic_pm_domain *domain)
> 
> callbacks.
> 
> Claudiu is talking about starting the device, through the
> 
>      generic_pm_domain.gpd_dev_ops.st{art,op}(struct device *dev)
> 
> callbacks, which are called from Runtime PM.

That's true!

Thank you for clarifying,
Claudiu
