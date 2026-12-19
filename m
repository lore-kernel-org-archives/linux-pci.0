Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797725471;
	b=Uw3jFOaMNk7ZsxYE+jIRaml+fWQTSQ9wB/+hBIP5hJd9QoMQ0j8qN2EEaDqJ3fXx5CgC
	 nDCi8hT85c3JaqSTSmu1XIdRtIYOtPHD8el4TDxIRp2sA5lkOZKv3IChr4vPgy6F6+rAb
	 KH88FKy8C3Qjb9Hhh+cmLvdnemttDGB4Kv2tja8inSa8Q6rs5rZXFYOE0nipeXvLgJkEq
	 nMg6oSIHEG9ao3n7YEYVTztofzm+j8/SSeuMkTnFUzPiUR8ahLICv3rgoR0MhD9Xnmh0W
	 WlpFFWe6500BnkDomphpD8+X8l9Xb3A0RCM2eBlojAqFqwhDgQvZp8vbabhjVBcvXsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797725471;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=hswIPOPhPIGQF53m5K+Hku3pLBAeeEH0OadtputNxWw=;
	b=DUR9ke8i9IDuQKDVhJgETyfJu2NMsyelq1+Wcvs6IcSOB6S8cjc8XfEfU7+LhTKTM4lC
	 eNIOsiDv/vE2EEx+bWYl/D2mon8UJ+oljRAbisiP1h74oXyQNBL05TZW8011w2Hg1ZaiQ
	 8IPbEnDAw/+8b40s8aPpRo8HjOn1EjaTyhqlsLILhuJArQwohDEkE4cEfRHnGlnnLEWNk
	 p1ViDb9PegwHscrn06vvCWeqzEHm0XF5Hz/TS8Hn11hugIsB+7xuFOFjiWSX2UAFf9qno
	 lSkMOHB30WWSP/d1dDtdyosvM0WmmJsKU7KVCnlzBrUq6Esw11+xjPjR5AnZ/5IDyEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=sn6XAFzv;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E185606A32F;
	Sun, 20 Dec 2026 00:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E185606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=sn6XAFzv
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jsMHT0gZqzKqVn;
	Sun, 20 Dec 2026 01:11:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797725461;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hswIPOPhPIGQF53m5K+Hku3pLBAeeEH0OadtputNxWw=;
	b=sn6XAFzv/cm8qPSQUSHVBTu/Jf98Xy3Vr0qeZwwwo5wO/CYrQC3zczvVvpWP8IkpmHcOgk
	HDNkSFG8LvJXN+hOZF3VzEFzVy0Fs5GT5q2ncrgYhfFBbEbdRG4f51H5guR08vr+Pds6gS
	ti50pkXgm5DlKoV0XP+tlr4kD5IEWu+LOxhacpFZp2AutfgeZFRjPXUXLwWzM8Tc5fcPQj
	NMAbCJEgvlKxcGiojgMxNznw+hPghSNKZPFl7QlWV3Oqp2SZAsTIPNMBa5QBE3fDash6mj
	EgW7V0mN92JSGNql+R8WjYOuq55uI6CMjSZPz8sTqI0iSjXIDxNlAblc9lAFsQ==
Message-ID: <02517eba-49f9-4922-a01b-592069607f31@mailbox.org>
Date: Sat, 19 Dec 2026 16:36:52 +0100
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
Subject: Re: [PATCH 1/2] PCI: dwc: rcar-gen4: Replace pe_rst GPIO PERST with
 GPIO reset aux driver
To: linux-pci@vger.kernel.org
Cc: =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Alex Elder <elder@riscstar.com>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Arnd Bergmann <arnd@arndb.de>, Bartosz Golaszewski <brgl@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>, Frank Li <Frank.Li@nxp.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Jingoo Han <jingoohan1@gmail.com>, Koichiro Den <den@valinux.co.jp>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Magnus Damm <magnus.damm@gmail.com>, Manivannan Sadhasivam
 <mani@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Randolph Lin <randolph@andestech.com>, Rob Herring <robh@kernel.org>,
 Sherry Sun <sherry.sun@nxp.com>, Siddharth Vadapalli <s-vadapalli@ti.com>,
 Vidya Sagar <vidyas@nvidia.com>, Vincent Guittot
 <vincent.guittot@linaro.org>, Wilfred Mallawa <wilfred.mallawa@wdc.com>,
 Xincheng Zhang <zhangxincheng@ultrarisc.com>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
 linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org
References: <20261028172133.20903-1-marek.vasut+renesas@mailbox.org>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261028172133.20903-1-marek.vasut+renesas@mailbox.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: c493a5259a9a7df534b
X-MBO-RS-META: 6prgpuqp5b9uc8ftj7dbb7f9kfqogrip

On 10/28/26 6:21 PM, Marek Vasut wrote:
> There is currently one user of core DWC PCIe struct gpio_desc *pe_rst
> field, which is R-Car Gen4 driver. This driver already does convoluted
> handling of both GPIO controlled PERST# and reset controller controlled
> PERST#. Simplify the situation using reset GPIO aux driver.
> 
> First, eliminate the pe_rst GPIO from DWC core, so it is not in the
> way, this is the easy top half of this patch.
> 
> Second, deal with the resets using reset GPIO aux driver in the R-Car
> Gen4 PCIe driver. The R-Car Gen4 PCIe driver currently handles two
> variants of DT description which can be passed to it:
> 
> 1) Combined mandatory PCIe core resets and optional GPIO PERST#:
>     pciec@nnn {
>         compatible = "renesas,r8a779g0-pcie", "renesas,rcar-gen4-pcie";
>         ...
>         resets = <&reset 624>, <&reset 1121>;
>         reset-names = "pwr", "core";
>         reset-gpios = <&gpio2 2 GPIO_ACTIVE_LOW>; // This is GPIO PERST#
>         ...
>     };
>     The PCIe core resets are requested already in pcie-designware.c
>     dw_pcie_get_resets(), but the reset-gpios GPIO PERST# has to be
>     handled later, in R-Car Gen4 PCIe driver host .init callback,
>     to avoid interference with the core dw_pcie_get_resets(). The
>     GPIO PERST# has to be requested by index since there is no
>     reset-names entry for it, using the first unused reset index.
> 
> 2) Separate mandatory PCIe core resets and optional reset controller PERST#:
>     pciec@nnn {
>         compatible = "renesas,r8a78000-pcie4", "renesas,rcar-gen5-pcie4";
>         ...
>         resets = <&reset 345>;
>         reset-names = "pwr";
>         ...
>         pciec40_rp: pci@0,0 {
>             compatible = "pciclass,0604";
>             ...
>             resets = <&reset 815>; // This is reset controller PERST#
>             reset-names = "perst";
>         };
>     };
>     The PCIe core resets are requested already in pcie-designware.c
>     dw_pcie_get_resets(), and root port reset controller PERST# used
>     to be handled in rcar_gen4_pcie_get_resources(), but now the root
>     port reset controller PERST# has to be handled later, in R-Car Gen4
>     PCIe driver host .init callback, to avoid interference with the core
>     dw_pcie_get_resets().
> 
> Ultimately, this simplifies both the core and the R-Car Gen4 PCIe driver.
> 
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> ---
> Cc: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
> Cc: Alex Elder <elder@riscstar.com>
> Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> Cc: Arnd Bergmann <arnd@arndb.de>
> Cc: Bartosz Golaszewski <brgl@kernel.org>
> Cc: Bjorn Helgaas <bhelgaas@google.com>
> Cc: Frank Li <Frank.Li@nxp.com>
> Cc: Geert Uytterhoeven <geert+renesas@glider.be>
> Cc: Jingoo Han <jingoohan1@gmail.com>
> Cc: Koichiro Den <den@valinux.co.jp>
> Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
> Cc: Magnus Damm <magnus.damm@gmail.com>
> Cc: Manivannan Sadhasivam <mani@kernel.org>
> Cc: Neil Armstrong <neil.armstrong@linaro.org>
> Cc: Randolph Lin <randolph@andestech.com>
> Cc: Rob Herring <robh@kernel.org>
> Cc: Sherry Sun <sherry.sun@nxp.com>
> Cc: Siddharth Vadapalli <s-vadapalli@ti.com>
> Cc: Vidya Sagar <vidyas@nvidia.com>
> Cc: Vincent Guittot <vincent.guittot@linaro.org>
> Cc: Wilfred Mallawa <wilfred.mallawa@wdc.com>
> Cc: Xincheng Zhang <zhangxincheng@ultrarisc.com>
> Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-pci@vger.kernel.org
> Cc: linux-renesas-soc@vger.kernel.org
> ---
> NOTE: Thanks Bartosz for helping me figure the GPIO reset aux driver out
How can we proceed with this patch ?
