Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593215;
	b=tf+SlIO1hc32qaxWt2mqDZA8141dwjExdgCzztWxMamwOi/fcA6quy6nSa526dDKMIi5
	 V+zLn2U3JsJD4fc0zDLLjYfHIAIGQTZ7BgjrnI7Bn7cXe2Dv134xufapQg9XYCy6sWsk8
	 JOWCEkfjQ4c7DBW/y/9jlNn7FLs0dZewK1j60s15t/gSYE95TsByqAw2yOdZ3LqOzFH9k
	 S1uM0E7r5W0DsPJLD2cZzCQX67xtoDjXeZ/HbAbBDKRzX9LxV65rb1hBf7qYU9UEE0Jx3
	 auhQWsnk3KNpS0R+LSh4IIW7ZvwSM+HoL2u/K8+nzcfFYUljrCAuTOVvjMQhi4++/aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=NgV8Kg0UmREPNSQuqbvkafOM3Jgq1fqRtZmELKXT49o=;
	b=Ymzd0nXJRwTU5LpDNMtRaOXgeODaH5BGFl+4v5x1EtACY7Q8MKj9YamXMLaloIml0oUZ
	 2ITo1H3dEEr11wi+gn13Fd+gEcfRXk5KiOU1Fbbzo+vtFON82quozw8FDmpFxHgWTUVTb
	 qggzc4oY+mJZYoEAnzYaKvUztDdhRoVe+T/Nxmdz4Y4mYvPO9Nn4o4HJipvg2ziv7njE/
	 /2j7kSONBz/yoqsxb9BthCupgboWLwmGqm8pfPvR6M600OrQwkamxvt1AjlA6DVGjXGBb
	 aYP1NTN1MUiFgHw2Ky+UbJwhHZFz7ZC3AuiTUtSqY4Aisi9aCNa0sC5j3tc4ya4JttA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rff84PyX;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87EDF606A335
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 01:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87EDF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rff84PyX
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f14dd53363so37520925ad.1
        for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 17:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798593215; x=1799198015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NgV8Kg0UmREPNSQuqbvkafOM3Jgq1fqRtZmELKXT49o=;
        b=Rff84PyXaoDqyF5YWrVk2LvAzBwxqI5utI+sx4taD6Hji/ABHHxK7+2YyKmFI6BTJz
         PSRiCTlJmxaCPI0sf6bks0bqTCFF1CmvbAf26Za5O20gwAFGBkQuzzrz0Ye7TVjiW42U
         Mgin1hpGzaUdXcJ2ml4riqL2aXPfMA/c9BXvJn0uKM0km6xHMJgc5dn/hdvyEA2VALiO
         VQ+shZkozjUawUOzp1ai+dKYXGvT0ol+aWPRCHiZoc3WyT8/oY3qhoVi18cIU4o4x3uV
         Lu5sjcb0ns1QoOWZBDyk8GOb55VpsBTFSh9r9eSLvUGphgWv2ePdDPVDoj0hEdoNPqNO
         N8Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798593215; x=1799198015;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NgV8Kg0UmREPNSQuqbvkafOM3Jgq1fqRtZmELKXT49o=;
        b=dYsnnU8oW3M0HzE6eIk9xzf9sd36V9/Tgis8MgKlxyNv4LG8sbDWpwgOFhvTmdTm65
         gowADLmwys+ycuxy+5ns13IXjI7bU1J1Fk0i41IPKQ4ynKSwAZjGQJstUFNADoXZKaY1
         8yAfLXxRXpnR91gmpWfoPcPy6VKxltFYIAhYKcskL1k2aGN4OEgcT+rvyOtxrmrLR8VL
         xjIl+XeOnzW3fIOeMqiISfpzIv7OOlsgveVmuTDOqch7fAXn5JBYxFsABF9ytUvnjX5S
         uQvDbPRFjtgliOJ0oiRb/ltB30CAURV84qFmpvEgARYeKR4W0N3xzOHt7hiG3GCNYUDV
         lekg==
X-Gm-Message-State: AB4q+uH3A0EwRxKsVwigoxJnSwTbwXwrnE/7f4HCiDsWA1obrGvBEdij
	Q86EzfeN7moEvV9EuoSnECdT6bV6Og9LMz/4DV9E0Gu/5QuN0i2MkA9S
X-Gm-Gg: AZFdTZeNaWHOGUCU6llNJfEi5JtE9dNGBla9o54j1aTY4YkRChA5OGsrcqjMhqTREjA
	I/Kd5MnUlnqdfZDBZULToqlcpyMzQUUfULrNfgcYVJSindnVMUpcbhjHl21dvkeBk+8xWLfB14w
	4+sH3GHLGMEBi6j+up7L2RizA4E8/F2xx5nios5zaPc9382S3OZI4HxZAYq/EwwIXkq27UPaKYh
	ZYVMIz+OF/Tp1oqIf5S9MsRMW1H7/g9x49+KGW9D8olIsWyhRm9SmoMmOZfMX/WZnxJv0bhXp/k
	x+jM6beyndM5GO4OOKYD7Xf8XpNiB2a5Qu4O1M1AZ06VEZ5xnhS+Ld8BQekgvf5KDlnTySb62BJ
	nBnIcjZZ5OrvUyu54uadSNkTk3r0qTIKOD++h/ErnaJR3HBOrHZIvpk7XC2z9Zv3gbA7Twy/YhV
	WmZtph1szZtdi+ScVLiwasik50n/hvj4GUEgeV73FGFHNmo8mGyLkUyS7RfkbJQWYx8iwS2QbTc
	HfYxhP/oLj/s0dzrnpGHiV38k3AfGsbNLd6Czdi4ByGU7wNYs5b+ui5wC42/DkXwdJr3LEmUDQ8
	J6woEi5FWh6Aq2Hgv9q9p1Qeqfh96/QEh6qpafKZOfz1LZndUIDVZvlAo1qu1XRsXr1Iuyq0lQX
	G6CQKo2Q=
X-Received: by 2002:a17:902:f64c:b0:2f7:645d:d0d4 with SMTP id d9443c01a7336-2f772384645mr189915355ad.61.1798593214685;
        Tue, 29 Dec 2026 17:13:34 -0800 (PST)
Received: from [198.18.0.1] ([203.175.14.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b814c1e4sm112103785ad.65.2026.12.29.17.13.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 17:13:34 -0800 (PST)
Message-ID: <c1e12c48-f913-441c-9651-d452de250031@gmail.com>
Date: Wed, 30 Dec 2026 09:13:29 +0800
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
Subject: Re: [PATCH] PCI: dwc-plat: Drop the unused platform_get_irq() code
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>,
 Rob Herring <robh@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
 Pratyush Anand <pratyush.anand@gmail.com>,
 Joao Pinto <Joao.Pinto@synopsys.com>
References: <20261224080623.21783-1-manivannan.sadhasivam@oss.qualcomm.com>
From: =?UTF-8?B?6LCi5oGp5rO9?= <enzexie86@gmail.com>
In-Reply-To: <20261224080623.21783-1-manivannan.sadhasivam@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 2026/12/24 16:06, Manivannan Sadhasivam 写道:
>  From the initial commit onwards, this driver never used the IRQ index 1
> obtained via 'platform_get_irq(pdev, 1)'. It earlier used IRQ index 0, the
> 'msi' SPI interrupt, but that code got moved to the DWC core with commit
> 5bcb1757e637 ("PCI: dwc: Move MSI interrupt setup into DWC common code").
> Also, the DT binding for this platform mandates a minimum of only one IRQ
> ('msi'). So this code breaks the platforms that supply only one 'msi' IRQ
> like the ARM64 FPGA platform mentioned in the bug report, with the error
> below:
>
>    dw-pcie: error -ENXIO: IRQ index 1 not found
>
> Drop this unused code so the driver conforms to the binding.
>
> Fixes: 5a3aa2a8fae4 ("PCI: designware: Add driver for prototyping kits based on ARC SDP")
> Reported-by: Enze Xie <enzexie86@gmail.com>
> Closes: https://lore.kernel.org/linux-pci/d1676e34-1c4a-4b10-92af-a98f2d9c6279@gmail.com
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> Cc: stable@vger.kernel.org
> ---
>   drivers/pci/controller/dwc/pcie-designware-plat.c | 4 ----
>   1 file changed, 4 deletions(-)
>
> diff --git a/drivers/pci/controller/dwc/pcie-designware-plat.c b/drivers/pci/controller/dwc/pcie-designware-plat.c
> index 14d94e761229..64fc554b0ddc 100644
> --- a/drivers/pci/controller/dwc/pcie-designware-plat.c
> +++ b/drivers/pci/controller/dwc/pcie-designware-plat.c
> @@ -74,10 +74,6 @@ static int dw_plat_add_pcie_port(struct dw_plat_pcie *dw_plat_pcie,
>   	struct device *dev = &pdev->dev;
>   	int ret;
>   
> -	pp->irq = platform_get_irq(pdev, 1);
> -	if (pp->irq < 0)
> -		return pp->irq;
> -
>   	pp->num_vectors = MAX_MSI_IRQS;
>   	pp->ops = &dw_plat_pcie_host_ops;
>   

Hi Mani,

Thanks for the fix!

I tested this patch on our ARM64 FPGA platform running
Linux v6.18.8 with the following DT configuration:

     interrupts = <GIC_SPI 31 IRQ_TYPE_EDGE_RISING>;
     interrupt-names = "msi";

With this patch applied, the PCIe RC probes successfully
with a single MSI interrupt, and the endpoint is enumerated
correctly.

I also verified that MSI-X interrupts and network traffic
work as expected with a PCIe Ethernet adapter.

Tested-by: Enze Xie <enzexie86@gmail.com>

Thanks,
Enze

