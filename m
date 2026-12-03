Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332114;
	b=ku1pSpHledWQlx5+5ypYsKwEK4lcOKUvx+GVnFLcbp4TeKQdcfPPO03o3Z3HNO7oicEY
	 VvJajDHjCNewkR5nXqoNGzy78P0xxC6xEN1YSeT1uCriqcfxK6rzFa4nYRr8+/baCm17v
	 iE68iU2j0ym4zMKaxVmhVS1Jdl3juPS4QRYU0UVhb/tMX/whVVYoP0xSv343OnzedW19e
	 5htRb2mPkAf3kopPlF25D33SQE08E0lyZ/6U64+3C5vfEGN0AR8G77sxLH291kqaPIK41
	 ZcDDZxIVHK8JzjNEN6B6y7wxDZaFpFtOsnCeLU+4/JTzPVXJ2LKeb1pCLg3kOMbTwwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332114;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wkifPWR86srbMx3qopeEfcJ5RZR6DAXlkrL/6b1M3g8=;
	b=HbrTCpBIFhxDhz6M+FcgJiKgyyUvBUUsn9d0/eQZWIoaLckofJxCAQDYmrW0Z/wfMP/l
	 s4l2lE57bOvU6lxihiGSJ5pGqFpIchg8RJofPdjFauFYyxka2oBhe9RoBboRQ/o1qMX9B
	 av/sqjxq+GAXh6HY39J4DVYLphPRVoMlZ3J91C670Q+pgGFulfVZnakjExD/VeACs48Lm
	 Af2i3Y12MtMiac1ZV3eOz+IZtdrz3MnghRa7PgrUec+oW47E9SwuQvwoZ7asbHCMzjoPx
	 F0Fkl0ftzfZdzu994BFCgncRUtqwHFe89335rBmugLVmMLNwfVSTRYthpeqKKxPSQIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="LO+/Lr2Z";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947CA606A322
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 21:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 947CA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LO+/Lr2Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796332113; x=1827868113;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=wkifPWR86srbMx3qopeEfcJ5RZR6DAXlkrL/6b1M3g8=;
  b=LO+/Lr2ZEJ4fD6oP0iYOSt1tnsNeE1jJpBzL33H9G89l3LAyiuwnCqrF
   afQqfWcBBb/01JwtqevMtoq/g+086oa8fgymY0HGQukOKXKDyWZzgNWaz
   2RDAr0PAQgwjIpjG1mUTRa7Mc7/9DZzmdwhVreoiD6M7i5gZh7ydmIU0i
   EHBEc/2JZnn9tlmIOmJCkOOMaoRtLUGRtN6Wl9YtH44eJURQ3JEhGRwU2
   9qFejtiPchzvi4nodpKpuDBsMnOKXBQ1hXp0htsJvhI27Gz3jcgv2UNkg
   BQYxgMyUbNzIGsgFFs8GnidHu83zy63VRGXid4yZHNssFwVMIcbwwXjeH
   w==;
X-CSE-ConnectionGUID: XgESPtoRQ8q9xxx5KoIOTQ==
X-CSE-MsgGUID: q5iqrP4ZSUijGruwiHv31Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5205624"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5205624"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:08:33 -0800
X-CSE-ConnectionGUID: ghw4q4utR2mR7N70DuIFoQ==
X-CSE-MsgGUID: 10RC2BEwSx2fCCsPejetzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14288646"
Received: from skuppusw-desk1.jf.intel.com (HELO [10.24.80.125]) ([10.24.80.125])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:08:33 -0800
Message-ID: <b95d6b58-f705-4a3f-a010-05c96f390a7c@linux.intel.com>
Date: Thu, 3 Dec 2026 13:08:32 -0800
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
Subject: Re: [PATCH] PCI/DPC: Use DPC if platform grants DPC control but not
 AER control
To: Mario Limonciello <mario.limonciello@amd.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>,
 Oliver O'Halloran <oohall@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>
Cc: linuxppc-dev@lists.ozlabs.org, linux-pci@vger.kernel.org
References: <20261203-superm1-pci-dpc-v1-1-6e5dcd5b5fe9@amd.com>
 <baa5733f-ceaf-4478-ae28-41b78ff93f34@linux.intel.com>
 <d8814e4b-6a85-4b7b-9b53-736103234e80@amd.com>
Content-Language: en-US
From: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
In-Reply-To: <d8814e4b-6a85-4b7b-9b53-736103234e80@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/3/26 12:22, Mario Limonciello wrote:
> 
> 
> On 12/3/26 13:01, Kuppuswamy Sathyanarayanan wrote:
>> Hi,
>>
>> On 12/3/26 10:49, Mario Limonciello wrote:
>>> PCIe r7.0, sec 6.2.11, "Implementation Note: Determination of DPC Control",
>>> recommends that operating systems link control of DPC to control of AER.
>>> Accordingly, since commit eed85ff4c0da ("PCI/DPC: Enable DPC only if AER
>>> is available"), the DPC driver only binds to a Port if the OS controls AER
>>> or the user specified "pcie_ports=dpc-native".
>>>
>>> At the time, Linux did not negotiate DPC control with the platform at all.
>>> Commit ac1c8e35a326 ("PCI/DPC: Add Error Disconnect Recover (EDR)
>>> support") added a request for DPC control via _OSC, independent of AER
>>> control, and recorded the result in host->native_dpc.  But it didn't
>>> update portdrv or the DPC driver to use host->native_dpc, so if the
>>> platform grants DPC control while retaining AER control, we own DPC but
>>> never use it.  Nobody enables DPC, and errors below the Port are not
>>> contained.
>>>
>>> Some platforms grant DPC control without AER control and have no HEST or
>>> other firmware-first error handling, e.g.:
>>>
>>>    acpi PNP0A08:00: _OSC: platform does not support [SHPCHotplug AER]
>>>    acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug PME PCIeCapability LTR DPC]
>>>    acpi PNP0A08:00: OS native features: SHPCHotplug- PCIeHotplug+ PME+ AER- DPC+ LTR+
>>>
>>> Treat a platform grant of DPC control like "pcie_ports=dpc-native" and use
>>> DPC if host->native_dpc is set, even if the OS doesn't control AER.
>>
>>
>> pci/next already does this with two commits from this series:
>>
>>    https://lore.kernel.org/r/20261118181718.3907441-1-sathyanarayanan.kuppuswamy@linux.intel.com/
>>
>>    db6bf75c52c3 ("PCI/DPC: Reinstate support for AER-incapable ports")
>>    removes the pcie_aer_is_native() check from dpc_probe().
>>
>>    b7e91bf93854 ("PCI/portdrv: Bind DPC service based on
>>    host_bridge->native_dpc") binds the DPC service based only on
>>    host->native_dpc. "pcie_ports=native" and "pcie_ports=dpc-native"
>>    are already folded into the _OSC mask, so they are reflected in
>>    native_dpc.
>>
>> So on pci/next, a platform that reports "AER- DPC+" should already get
>> the DPC service.
>>
>> Can you test your use case it with pci/next kernel?
>>
> It sure does work, thanks!
> 
> [    1.599468] acpi PNP0A08:00: _OSC: platform does not support [SHPCHotplug AER]
> [    1.600933] acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug PME PCIeCapability LTR DPC]
> [    1.605760] acpi PNP0A08:00: OS native features: SHPCHotplug- PCIeHotplug+ PME+ AER- DPC+ LTR+
> [    2.315295] pcieport 0000:00:01.1: DPC: enabled with IRQ 35
> [    2.315297] pcieport 0000:00:01.1: DPC: error containment capabilities: Int Msg #0, RPExt+ PoisonedTLP+ SwTrigger+ RP PIO Log 6, DL_ActiveErr+
> [    2.317497] pcieport 0000:00:01.2: DPC: enabled with IRQ 36
> [    2.317499] pcieport 0000:00:01.2: DPC: error containment capabilities: Int Msg #0, RPExt+ PoisonedTLP+ SwTrigger+ RP PIO Log 6, DL_ActiveErr+

Great! Thanks for checking.

-- 
Sathyanarayanan Kuppuswamy
Linux Kernel Developer

