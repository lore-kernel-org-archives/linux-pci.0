Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547085;
	b=QK3qDgpCIHlFfTzxy3+CjH6ArnCYDTjcCh13W0LqiUR0Z5CJ9MDLyb5uuniGSzyo6pC8
	 eEmSDmocXvCC8tR0dslZF5rmIx5URLriOCv+bEVavE2S2UYVKloERuf68VoDQa5NksT35
	 ROe3PaJ06+r6VGS7cSOgDtimrSjX4Bp5W2cJwrrc1bpOWO00Vkp0jQrkqz7nhcP9l3pwv
	 L6BB8KOHj41pfJdHR0EwqlmTivH4G47NtJ7JOn/QjPWWfoddygwUhyVHheWCitZ00C6qq
	 wIkl/UxJC/1L/G+J9FemHSaTVCnc3q+WZarSQH5RPxe69Dk+5PAF9ufwgsAYXLoKL2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547085;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=iyy3d471Qot9DVPj0ioReQaoskR9/OBloeZnGe0q+n4=;
	b=z7tY4hQ/sKl2BKE5f2HTeiHsvZQDv12oq5trx6rHQBGo/gc5jsIf73dTykT9fWkwsNFm
	 6lis6BRygPxDHtuyeX4pmPJThdoPp14WKRFG8iZvUSd8M7p3PEMGWDAC66TqFdHBCyRWY
	 r4J7PGXvzj+cBJ9Rc2TUHe/Nfd6eR1f0YmX0TCTeoTf7cNqIEz0bCHzZvpmSxnRonDFjQ
	 rd2/U9hGF8Da5wuG2zYwxTxTqOV4OpmffB8E4Qhz1y9NTdm7Nf1emRZzH1wK3/Paq5H5M
	 6MenjhTKZgTDhEOcMeULNPBvKWLYGXj5hw2wna3FYUHalmyAmMroMXvY91sPNX+aHeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsW6CkHp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881E6606A331;
	Thu, 17 Dec 2026 22:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsW6CkHp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8128F1F000E8;
	Thu, 17 Dec 2026 22:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547085;
	bh=iyy3d471Qot9DVPj0ioReQaoskR9/OBloeZnGe0q+n4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=TsW6CkHp4KEw2HbOBRl6noPMJ7JidTJ2XcIYb3jbGIH1AHHI9162kj6NNikbyOasd
	 /4pX9IluPQ+gZwYewgDd+YO421smBU8hfAOuLPL7eBkoKzj/abxDKX6UEN6NyHEWJ9
	 Fa9a+rv9hyFuzFnlzPrm3guoG+FWcftq0QrUDryKXO/VwuQrXvzZXkViVnMGzl9COJ
	 CwntwEC89L9L8sFA11id7Hrpt+qYyT2lQxnQoYei7jnwZUQx0zcjLSeH2GyBX2XSRf
	 QopwLS5Hoehvxqd+fva30gIWi7PKFStBGHf0Qmm1AKDDc6995aGv71pFDNMA+t0/B0
	 LxeGM5Rgx1x6A==
Message-ID: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
Date: Thu, 17 Dec 2026 16:38:03 -0600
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
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Content-Language: en-US
To: Philipp Plocke <philipp.plocke@delta4.net>,
 Michal Pecio <michal.pecio@gmail.com>
Cc: "Neronin, Niklas" <niklas.neronin@linux.intel.com>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Mathias Nyman <mathias.nyman@linux.intel.com>,
 Augusto Caringi <acaringi@redhat.com>, linux-usb@vger.kernel.org,
 rishabh.jain1198@gmail.com, gregkh@linuxfoundation.org,
 "open list:PCI SUBSYSTEM" <linux-pci@vger.kernel.org>
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
 <e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
 <4e8058ec-8e92-416a-a253-22b1835f79ae@delta4.net>
 <01d8b575-51d8-4783-b5bb-27a5e40422c8@kernel.org>
 <32b7eebd-df52-42d3-9edd-c01ced6ad5ea@delta4.net>
 <45971b55-6e2f-4f9c-9abd-d3911777fa76@kernel.org>
 <b423eeb5-c8c4-4c48-806f-29b5a2a5a76d@delta4.net>
 <83d130ff-0bdb-4961-821d-5c70cf126282@linux.intel.com>
 <c915206b-8c5d-4059-9191-5e4dfc9f4c5d@delta4.net>
 <5163ddbe-9578-410f-b187-a2a4e8ee8ff2@linux.intel.com>
 <eabf6d9b-4c77-4562-909a-86bba1cc41a3@delta4.net>
 <cb2bc04d-0536-4569-86d9-7b985e87c64b@linux.intel.com>
 <20261217122801.636af6bb.michal.pecio@gmail.com>
 <600c561f-74e9-45b6-a085-4a5e372b8fb0@kernel.org>
 <62c4fc91-c104-4e30-9342-18ae4f9b916e@delta4.net>
 <20261217181101.62faeb4e.michal.pecio@gmail.com>
 <f117610d-b06b-4973-884e-2d63798a3470@delta4.net>
 <fe4aee42-9251-4c74-9687-c215f38fe10b@kernel.org>
 <19e4468b-2a54-42f4-be26-b32d0120d6ab@delta4.net>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <19e4468b-2a54-42f4-be26-b32d0120d6ab@delta4.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 14:41, Philipp Plocke wrote:
> Hi Mario,
> 
>  > Does this work?
> 
> No, 2 of 2 warm reboots on top of v7.4-rc6, back after about 30 s,
> same as without it.
> 
> As far as I can see the call can't take effect at that point:
> device_shutdown() does pm_runtime_get_noresume(dev) ("Don't allow any
> more runtime suspends") before it calls the bus shutdown callback, so
> pm_runtime_suspend() returns -EAGAIN. I added a print after the call,
> the output was the same in both runs:
> 
> xhci_hcd 0000:06:00.4: pm_runtime_suspend() = -11, usage_count 1, D0
> xhci_hcd 0000:06:00.3: pm_runtime_suspend() = -11, usage_count 1, D0
> ccp 0000:06:00.2: pm_runtime_suspend() = -11, usage_count 2, D0
> amdgpu 0000:06:00.0: pm_runtime_suspend() = -11, usage_count 2, D0
> 
> The line for 01:00.0 didn't reach netconsole, as in the earlier
> tests.
> 
> One earlier result that may matter here: xhci_hcd.quirks=0x40000
> (XHCI_SPURIOUS_WAKEUP), which makes xhci_pci_shutdown() end with
> pci_set_power_state(pdev, PCI_D3hot), also gave 2 of 2 warm reboots
> on v7.4-rc6.
> 
> If you want to try a version that drops the usage count first, I can
> test that.
> 
> Thanks,
> Philipp

OK so we still have a refcounting problem then.  But this is basically 
the direction I think we need to be looking to take this patch back in.

We need devices in D3 at shutdown *somehow*.

I think the revert is correct for now as this is not the squeeze in last 
minute type of solution.
