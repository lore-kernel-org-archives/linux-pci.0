Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864779;
	b=0nWhRZ7ovJSS213F4Xq8fr1dRd07WEFHgs5o9vtvrZnOIqbjC8u5mbLT3RZe51/1+kR7
	 0b20yG5gRlU0SJ75P8BXoc2btCsU6uvEbYekFkuLY993NipJ6XkPKT+urZpsTNgkmqa7P
	 jvwDf2TseGbJju2TyfZYhppT8rtnHpxMXrC6phF54UQHBnWlLU8GBVP7pV3Dqq3kL2TF9
	 /U98pThkEMxJ6zt3/4kgBNkL71zS0Uixoq1jWN2VARU4h9lP/xvyiBimR2sxwtinzEsTh
	 PPqgMxdGUrYlNf9Zf8KDAImCT14mKs4n5nli9IIFuyXeTV3C8jStHzXR3PTpKQi+l3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864779;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hfMC7zZjUg+pYn/Zgw3RVO39ma3RLLoPGwlmjLnp+Eg=;
	b=qKnCaaX83rKZrWpN3LLLtjw1hv5gEzwbnmfqUeETbfYPcLg+N1Nho2l5mSMXPPxDGjV3
	 BO2giFM9ydu+uIpWAWcyEO+CdRX+EDNfQ70bSaxWN0llUcfS6m0MN5YhENhrriWr7F5k+
	 TPvFPixb5UizJNwoHV2SHCRrFK2P37lAxtIaOCojhfbGiS9+CtubtX+ZFJAKrmZszdob+
	 FlnPJJoCcaVRtPFT7g0SRiiY5iokS12DAKrEWWAdqWIF5LbGRJMftOjxS19HVAJ5jNhrl
	 Rct2ptAdzTus+uv5DJFlrC8lXehkmCu3GE9KVaMz5YqMgKW3vdWIu79faAVh5VLaV4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R8ezL8pW;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7232E606A31A;
	Thu, 10 Dec 2026 01:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7232E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R8ezL8pW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796864779; x=1828400779;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=hfMC7zZjUg+pYn/Zgw3RVO39ma3RLLoPGwlmjLnp+Eg=;
  b=R8ezL8pWxvN1WXF8qYgMjNosb3x0sLcNsfuvcWdlrKzkdnFX3XLG7vdj
   13ijYdW0lwfPip1l5ak6oFMwntS93Ihyj5LZA6pCsLK5aQroUiaTFUGLQ
   UJiIKhxvWCWU69z/pHOuOD4P78E6QjY7pOnslBSEL/fRn9UDJ/za7mVM3
   F/cE/0021WlF9sG9srIHxc10lKGPDSP7z5bSDRDwLGziWosyx73/iavP6
   XxSYqVA494+Gm59I6x6B7r/jpCgE+v6aZNEpe/LOlB9wripOFjGf00Pzf
   j3ILtlw6mZ+VACYetCXqgrV41zfecMSWh7S1kvV7QF1LOwkM1jmuzPESz
   A==;
X-CSE-ConnectionGUID: N8fz1/uySlyC0PU++VRRXA==
X-CSE-MsgGUID: LHpsAyyvTOeQCSkXGGe3Zg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5839208"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5839208"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 17:06:18 -0800
X-CSE-ConnectionGUID: dSzKA8ZQRQWH/iNlIeAE6A==
X-CSE-MsgGUID: RaZWrE0RS3KzXN6FzGmV4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17078994"
Received: from xpardee-mobl.amr.corp.intel.com (HELO [10.246.169.130]) ([10.246.169.130])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 17:06:18 -0800
Message-ID: <2c5da8cc-c468-4728-8de2-e3af03e1f194@linux.intel.com>
Date: Wed, 9 Dec 2026 17:06:17 -0800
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
Subject: Re: [PATCH 0/5] platform/x86/intel/pmc: Put devices in D3 during
 suspend
To: Mario Limonciello <mario.limonciello@amd.com>,
 Yogesh Gaur <yogesh.gaur@intel.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 platform-driver-x86@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
 Thomas Koch <linrunner@gmx.net>
Cc: Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
 "David E . Box" <david.e.box@linux.intel.com>,
 "open list:PCI SUBSYSTEM" <linux-pci@vger.kernel.org>
References: <20261209053109.981058-1-yogesh.gaur@intel.com>
 <0d1d7925-419b-4c7c-8e07-657085b16e5b@amd.com>
 <ab61d621-8e32-4e31-b18b-6ccbc7c3537d@amd.com>
Content-Language: en-US
From: Xi Pardee <xi.pardee@linux.intel.com>
In-Reply-To: <ab61d621-8e32-4e31-b18b-6ccbc7c3537d@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Mario,
Thanks for trying the PCI core approach. Since that doesn't work out, 
I'd take this series as is. These drivers already put the driverless 
devices in D3hot at init and on resume, so doing it on suspend is 
consistent, and it covers any tool that forces "on" in power/control, 
not only TLP.
Yogesh, for v2 please add the reproduction steps to the cover letter, 
reconsider Cc: stable on patches 3-5, and use the documented Assisted-by 
format.

Reviewed-by: Xi Pardee xi.pardee@linux.intel.com

Xi

On 12/9/2026 12:33 PM, Mario Limonciello wrote:
>
>
> On 12/9/26 08:36, Mario Limonciello wrote:
>> ++ linux-pci and Bjorn (PCI) and Thomas Kock (TLP)
>>
>> On 12/8/26 23:31, Yogesh Gaur wrote:
>>> The MTL, ARL, LNL, NVL and WCL PMC drivers put driverless devices
>>> (GNA, IPU, NPU/VPU) in D3hot only at init and on resume. A runtime
>>> resume, for example writing "on" to power/control as TLP does on AC
>>> power, brings them back to D0, and the PCI core does not lower the 
>>> power
>>> state of unbound devices on suspend. The next s2idle cycle then misses
>>> PC10 and S0ix (Ubuntu LP 2173730 on MTL).
>>>
>>> Each patch calls the platform's D3 fixup from the suspend callback too.
>>>
>>> Yogesh Gaur (5):
>>>    platform/x86/intel/pmc/mtl: Put devices in D3 during suspend
>>>    platform/x86/intel/pmc/arl: Put devices in D3 during suspend
>>>    platform/x86/intel/pmc/lnl: Put devices in D3 during suspend
>>>    platform/x86/intel/pmc/nvl: Put the NPU in D3 during suspend
>>>    platform/x86/intel/pmc/wcl: Put the NPU in D3 during suspend
>>>
>>>   drivers/platform/x86/intel/pmc/arl.c | 24 ++++++++++++++++++++++--
>>>   drivers/platform/x86/intel/pmc/lnl.c | 12 +++++++++++-
>>>   drivers/platform/x86/intel/pmc/mtl.c | 12 +++++++++++-
>>>   drivers/platform/x86/intel/pmc/nvl.c | 14 ++++++++++++--
>>>   drivers/platform/x86/intel/pmc/wcl.c | 12 +++++++++++-
>>>   5 files changed, 67 insertions(+), 7 deletions(-)
>>>
>>>
>>> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
>>
>> Isn't this a workaround for userspace making a bad decision?  If 
>> userspace sets sets to D0 that's basically "user intent" of device 
>> being in D0.  I genuinely don't understand why userspace would change 
>> an unbound device to D0 on AC.  It's just going to raise power 
>> consumption of the hardware and furthermore "lead" to problems like 
>> this.
>>
>> ---
>>
>> But ignore that for a moment, why doesn't PCI core clean this up?  I 
>> would think it makese sense even for unbound devices in D0 to go to 
>> D3 during the suspend sequence.
>>
>> I don't think it should be the responsibility of individual drivers 
>> to do it.
>
> I did go and post a patch [1] that would let PCI core do it, but 
> Sashiko found some pretty big problems with the design that now that I 
> think about really are real.
>
> Link: 
> https://lore.kernel.org/linux-pci/20261209-pci-suspend-unbound-d3-v1-1-8a868d59765f@amd.com/ 
> [1]
>
> So I'd say this is back at either take this series as is or fix 
> userspace not to put devices into D0 willy-nilly.
