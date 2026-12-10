Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869117;
	b=blpAYdRFEut/3HvYcO+U2SQb2Z6muGp5TikKh2O1Z8xsh4QgTxrtRd1WG6UEq+ccOQ1z
	 5m7YHQiAy98kASIzlj2elRIIoN6FpWBaBmoteq1pBYYaXtmOfw0AyFhhEbrlAuYTusW40
	 1UR4e9tGufGmsnLB+tLlJLjAoqbBQOobmPJAZX3LsNf09CzFzP+ijeJrjrgQw6tLR6TjL
	 UAQMPsCcDwJz3+ZktRn/VKUsxc04PD/qct7NGVkaH4Mfdk9DKtQTsJNNeXjurDIZciQPU
	 lYrK+X7JGpUr5vzTstTlKkqIIopPlTSNRdTginRYcQo8ZVNOj4DBseGwij9UlLbcobw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869117;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=bxBBTUpomEWAJ44yP5+Vo/kklnYDNaxjGTdXsQCA51I=;
	b=1ZPRjmx5i6FlvS2t5OCqOu1ZOtTNfh2o7L0S8McPotVsInC2YmR2fTT8qROpZnWD9XZr
	 /lM8+9nHnUs7oOg2FKCd1oG6+6OqS7vqQ/uPd2g8O49rvmOlMasYCIvkQOIL5p53PrXPz
	 61ZSo3TZPhgsD5Ij9OC969l7mWorLW455lxWkzMkBNzFaZ0z+UCJ2O7wrKGdoYzNTkvvb
	 Z3T+YBPa0xDB4X1WrhvJKku/J3mkM8f1Xk6rQgBESQK3HBXhghS0Wo8v/QPCBDim189JL
	 8jOv6sGpUWp7NsNAFD16Wt2LxAgi+ibZ1mmX1bjITfGcfUDjd4poEpCjd6iH2BlaSGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AyX8kIfH;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05DE606A323
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 02:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A05DE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AyX8kIfH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=bxBBTUpomEWAJ44yP5+Vo/kklnYDNaxjGTdXsQCA51I=;
	b=AyX8kIfH2tpKpMp8h28BsEj3GYbXDwfIOxeG1Y/8i+KG/llROK96SfKS1MRykZ
	vxeHRmG0K3qTstIw55k0bOVNG/SlrnJ3Je+NlViaxlilnnx76SQibFirjenWxvUp
	MnLTdo8xrI87ITiZswgkgxYP7j7wqj+7j/TLicrw2nU+A=
Message-ID: <cae33494-0494-466f-b19d-aacfb8d0e8d3@163.com>
Date: Thu, 10 Dec 2026 10:18:26 +0800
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
Subject: Re: [PATCH 1/2] PCI: cadence: Add ECAM support for HPA controllers
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org
References: <20261209124140.1766075-1-18255117159@163.com>
 <20261209124140.1766075-2-18255117159@163.com>
 <sashiko-outbox-258765@kernel.org>
Content-Language: en-US
From: Hans Zhang <18255117159@163.com>
In-Reply-To: <sashiko-outbox-258765@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wDX_5PyCxpr4FOHNw--.22725S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtrW8GF45GFyxuFWUAw4rAFb_yoW7AF13pa
	ykXF4rCF4xtw4j9FWkAa48X3Z8AFZYqa9rKw1kKr18ZFn5Ar1xCF1Ig3WDGa9xKF9rXws7
	Xws0kr9rXrs0g37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pNfOFwUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7BJgBGsaC-LKBAAA3c

Hi,

Will send v2 and fix it.


Best regards,
Hans

On 12/9/26 21:00, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] PCI: cadence: cdns_pcie_hpa_create_region_for_ecam()
>    miscomputes ATU nbits
> - [Medium] PCI: cadence: cdns_pcie_hpa_create_region_for_ecam()
>    mismatches tag config
> - [Low] PCI: cadence: wrong ECAM comment in
>    cdns_pcie_hpa_create_region_for_ecam()
> --
> 
> commit 3dc96e087339f88f4c56b38300781bff83777f6a
> Author: Hans Zhang <18255117159@163.com>
> 
> PCI: cadence: Add ECAM support for HPA controllers
> 
> This commit adds cdns_pcie_hpa_create_region_for_ecam() to configure
> SBSA/ECAM mode and outbound ATU region 0 on Cadence HPA host
> controllers, and invokes it from
> cdns_pcie_hpa_host_init_address_translation() when rc->ecam_supported is
> set.
> 
>> diff --git a/drivers/pci/controller/cadence/pcie-cadence-host-hpa.c b/drivers/pci/controller/cadence/pcie-cadence-host-hpa.c
>> index 54d7221f775e7..741af2558ba4f 100644
>> --- a/drivers/pci/controller/cadence/pcie-cadence-host-hpa.c
>> +++ b/drivers/pci/controller/cadence/pcie-cadence-host-hpa.c
>> @@ -187,6 +187,95 @@ static int cdns_pcie_hpa_host_init_root_port(struct cdns_pcie_rc *rc)
>>   	return 0;
>>   }
>>   
>> +static void cdns_pcie_hpa_create_region_for_ecam(struct cdns_pcie_rc *rc)
>> +{
> 
> [ ... ]
> 
>> +	size = resource_size(cfg_res);
>> +	nbits = fls64(size - 1);
>> +	if (nbits < 8)
>> +		nbits = 8;
>> +
>> +	rp_bdf = (busnr & 0xff) << 8;
>> +	rc_bus_nr = ((subbus & 0xff) << 16) | ((secbus & 0xff) << 8) |
>> +		    (busnr & 0xff);
>> +
>> +	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
>> +			     CDNS_PCIE_HPA_TAG_MANAGEMENT, 0x200000);
> 
> [Severity: Medium]
> Why does the ECAM path write 0x200000 to CDNS_PCIE_HPA_TAG_MANAGEMENT
> when cdns_pcie_hpa_create_region_for_cfg() writes 0x01000000?
> 
> Previously cdns_pcie_hpa_host_init_address_translation() left this
> register untouched when rc->ecam_supported was set.  Neither
> pcie-cadence-hpa-regs.h nor the commit message documents this register,
> and if bits [24:16] set the outbound tag depth (32 vs 256), programming
> 0x200000 in shared HPA code could cut concurrent outbound non-posted
> transactions by 8x on controllers capable of 256 tags.
> 
> [ ... ]
> 
>> +	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
>> +			     CDNS_PCIE_HPA_AT_OB_REGION_CPU_ADDR0(0),
>> +			     (lower_32_bits(cfg_res->start) & GENMASK(31, 20)) |
>> +			     (nbits - 1));
> 
> [Severity: High]
> Can computing nbits from resource_size(cfg_res) alone leave upper buses
> outside outbound region 0 when the ECAM window crosses a 2^nbits
> boundary?
> 
> The outbound ATU matches AXI addresses by comparing bits [63:nbits], so
> the matched window is always naturally aligned to 2^nbits.  On CIX Sky1,
> pcie_x1_1_rc has cfg [0x23000000, 0x25ffffff] (buses 0x30..0x5f), where
> nbits = 26 only matches [0x20000000, 0x23ffffff].
> 
> Config accesses to buses 0x40..0x5f then miss region 0 and break
> downstream enumeration.  Computing nbits = fls64(cfg_res->start ^
> cfg_res->end), as in rockchip_pcie_ep_ob_atu_num_bits(), covers the full
> ECAM window.
> 
> Also, (nbits - 1) open-codes
> CDNS_PCIE_HPA_AT_OB_REGION_CPU_ADDR0_NBITS(nbits), and clamping nbits to
> 8 is inconsistent with masking cfg_res->start by GENMASK(31, 20), which
> would drop bits [19:nbits] for nbits < 20.
> 
>> +	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
>> +			     CDNS_PCIE_HPA_AT_OB_REGION_CPU_ADDR1(0),
>> +			     upper_32_bits(cfg_res->start));
>> +
>> +	/* Type 1 configuration request to the downstream bus range */
>> +	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
>> +			     CDNS_PCIE_HPA_AT_OB_REGION_DESC0(0),
>> +			     CDNS_PCIE_HPA_AT_OB_REGION_DESC0_TYPE_CONF_TYPE1);
>> +	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
>> +			     CDNS_PCIE_HPA_AT_OB_REGION_DESC1(0),
>> +			     CDNS_PCIE_HPA_AT_OB_REGION_DESC1_BUS(busnr));
>> +
>> +	/*
>> +	 * The PCIe-side address of the region is 0 because the target bus,
>> +	 * device and function of a configuration access are carried in the
>> +	 * descriptor.  The region size must still cover the full 256 MiB ECAM
>> +	 * space (2^28), one MiB per possible bus, so that all 256 buses can
>> +	 * be addressed.
>> +	 */
>> +	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
>> +			     CDNS_PCIE_HPA_AT_OB_REGION_PCI_ADDR0(0),
>> +			     CDNS_PCIE_HPA_AT_OB_REGION_PCI_ADDR0_NBITS(28));
>> +	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
>> +			     CDNS_PCIE_HPA_AT_OB_REGION_PCI_ADDR1(0), 0x0);
>> +	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
>> +			     CDNS_PCIE_HPA_AT_OB_REGION_CTRL0(0),
>> +			     CDNS_PCIE_HPA_AT_OB_REGION_CTRL0_SUPPLY_BUS |
>> +			     CDNS_PCIE_HPA_AT_OB_REGION_CTRL0_SUPPLY_DEV_FN);
> 
> [Severity: Low]
> Is this comment accurate about where the target bus, device, and function
> come from?
> 
> DESC0(0) and DESC1(0) are programmed once here with the Type 1 config TLP
> type and the root port primary bus number as the requester ID (together
> with CTRL0_SUPPLY_BUS | CTRL0_SUPPLY_DEV_FN).  In ECAM mode the target
> bus, device, function, and register offset come from the lower 28 AXI
> address bits passed through by PCI_ADDR0_NBITS(28), not the descriptor.
> 

