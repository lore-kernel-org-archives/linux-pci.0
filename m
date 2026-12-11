Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952788;
	b=wEMZaZb3Tj/7KFIick2ieAi3ef5ZLz0Nnge7KWJ2s5tnS7riAsc1EWVtc0LW557Flv51
	 N3a3UKQD4JA/hjXlMMOOhzKau7G2wcnUPQy53+Y8pI601812E/r+rVlPevuyeSrzap7lG
	 hlmkdSCWJR54cnzenULJfLHD+TT8eI9Z3ix4WEh/FkPDEWX5KrADi5G/MVqB9WZ7rg//G
	 eCf2xEKCja3xovc6TFjRFpfwb+eKWVsk5/AQZoVfG2oVixSWIAIUhNFTfxCn9ebe/v2hP
	 Dlwus3v2+bsRWwtoxwaOmXDJltY3UWiNeia7zWOfGNIw0lnAnA0M9BOX7ZZ84yJ9s1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952788;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=nrQeS44SBWQHT8hahWD5HhXdOiX5NCqv8znSzS+JcWc=;
	b=aRnnqhKANxFzGaCbQLI1OcLaZtl0Kynh/WUh64pVD7RfW8jjdFBawOcnzVEQuN/QXqF2
	 dfs9wRLfbmhc4uvFwPyKghtIhN2rMbP3KHjslgf9V1emD2AkOY/Pvhg82hhAj853rMYTM
	 5YJBfcE/WGvrCPSxN/iBIh0iM3OR5KwVgEUZomud652Tj83paEss5kY9z7RR/o6W142Bg
	 LNeT8rNYwnO6oaa6k27AzQjoZlHvbnp+JFhnczPgSKT5Oo6P/Yf4wJDVkt60rjAQhlPbc
	 dEKyzX7u58iGP3lQzVoAwKFEU7aiwaA18hgf81+vhkr+D+WuEn48WDh7HIwjwbhagnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kSVrBgQq;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDF8606A31A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 01:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DDF8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kSVrBgQq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=nrQeS44SBWQHT8hahWD5HhXdOiX5NCqv8znSzS+JcWc=;
	b=kSVrBgQqVjmy/+k9gFkripcfl+vHKnbemFfrV/ECAa3daXs/4gJvLEOaefgnF5
	ZrYczGE7u+9VxjicrELErhIuiW6k0QWpQ+Tzi6BpvQIIZURLvDY32CfKtdTh43Aa
	rOppBC+I7wyb6WTbVhGedcMh9Eh5byZ5PoA2+utc907Lk=
Message-ID: <f395fb80-f1bd-4bb5-8eb5-9e9183e09df6@163.com>
Date: Fri, 11 Dec 2026 09:32:40 +0800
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
Subject: Re: [PATCH 1/2] PCI: meson: Remove dangerous MPS configuration
To: Niklas Cassel <cassel@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, linux-pci@vger.kernel.org
References: <20261210021300.1804221-1-18255117159@163.com>
 <20261210021300.1804221-2-18255117159@163.com>
 <sashiko-outbox-259987@kernel.org>
 <40c2b193-ad93-4a45-952b-7fca8e2cd3c1@163.com> <axq_zfAGb2nrKQ-4@ryzen>
Content-Language: en-US
From: Hans Zhang <18255117159@163.com>
In-Reply-To: <axq_zfAGb2nrKQ-4@ryzen>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wCX3zm4UhtrcIFkOA--.60097S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFy8Xr45ZryruF1kXr4fXwb_yoW8Cr4rpr
	Waya18tFsrWF1ftF4kAw1FgFyrt3sxCFWYqw15GryUZ3W5Ar1xJr4S9w4fW34DWa92ka42
	qFZ8Cw1Fgr1vvFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zK9a9hUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6xpkCGsbUrp24AAA3T



On 12/10/26 23:05, Niklas Cassel wrote:
> Hello Hans,
> 
> On Thu, Dec 10, 2026 at 10:31:16AM +0800, Hans Zhang wrote:
>> Hi,
>>
>> This is a false positive.  The Root Port MPS increase referenced by the
>> commit message is provided by the prerequisite commit:
>>
>> 07558df913a0 ("PCI: Configure Root Port MPS after scanning its hierarchy")
>>
>> That commit (already in pci/mps) adds pcie_bus_configure_default_mps()
>> and calls it from pcie_bus_configure_settings() for PCIE_BUS_DEFAULT.
>> pcie_bus_configure_default_mps() walks the hierarchy with
>> pcie_find_smpss() to find the largest MPS supported by all devices, then
>> pcie_set_hierarchy_mps() raises the Root Port and every device below it
>> to that value.  So removing meson_set_max_payload() does not leave the
>> Root Port at its 128-byte reset default.
>>
>> pcie_bus_configure_set() returning early for PCIE_BUS_DEFAULT is
>> irrelevant: with the above commit, PCIE_BUS_DEFAULT is handled by
>> pcie_bus_configure_default_mps() before pcie_bus_configure_set() is ever
>> reached.
> 
> Just some friendly advice on how you can avoid this in the future.
> 
> Sashiko will by default apply your series based on the base-commit in your
> cover letter.
> 
> In your case we can see that:
> base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
> 
> This seems to be a recent commit in Linus's tree.
> 
> So, if you had simply based your series on the pci/mps branch rather
> than Linus's tree, then I'm quite sure that you would not have seen
> this (false positive) warning from Sashiko.

Hello Niklas,


I have already replied, and Bjorn has seen it and applied it to the 
enumeration branch. Thank you.

https://lore.kernel.org/linux-pci/40c2b193-ad93-4a45-952b-7fca8e2cd3c1@163.com/


Best regards,
Hans


> 
> 
> Kind regards,
> Niklas

