Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673952;
	b=TXq3qn3lXpKAXcl19FgJ2I4dzwk3U19aW8Wd5YCITBn6yi6uQOyFDw5n8OknzgXDpvEu
	 R8fGpcaX5sKmveZt6oByMJWg5YtmgvtpPd9c3/ta64gmL96OsY6MYOs6nI6Q9wChiPp/m
	 yAk8Mil75HQEgWEAQjwKJsnMiK6n6MxY4GBIL/CUb10dVVuJjAm+guCdUAxKTCm9I0Py1
	 Z3mIO545Fpe0R0gSEqDU6Sb4zUZ81wkkFKh0Sc/x20RpsCUkobFSnvi21EkKpmMnNkw6M
	 6Zv+2v+N5fxj/z+zBiQWbIykAALurv33YXkSOqSvk+172cbN6JVE4quNFD67K0DkF9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673952;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NtvZIZx3koyLGufgC1Jpglkr9KCcc6na+7TzQBx/94s=;
	b=z8oOQHJPLod162hiw11HgVQMU4AgR30DZ3DEltw6OqttRmjoHux6bNNPGpYp6eeQ//gq
	 OtOM5Rxaq4q/Ko6vwvuPaWKYu6Jh7e0eS/11S9ocYiYbyzFtva8Uo0ALhktKlt8iwd+8T
	 Pee0nqb5S+LDpvMbj4pNzyTCoMPpxD/4GfK0MXz3FHdG2JsYUuudsF39SOHC6I7QLM8o3
	 NE/v/d/UH5XwsPmBHS5l+txkfrnzBrEK3FvT4MbOAOtdRBBwgRgx+k37K+jnh6SR/IEE6
	 XYNCVNF4TVixrUCWk8f6gmtksKmZ7YYpC28Y8Yv1HRTK+1H9zcd2T48QIEQLyqwsUuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m5CFkHZq;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E96606A31D;
	Mon,  7 Dec 2026 20:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m5CFkHZq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796673951; x=1828209951;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=NtvZIZx3koyLGufgC1Jpglkr9KCcc6na+7TzQBx/94s=;
  b=m5CFkHZq25kAzMG1MCVCqguR699vaK94BxMc2AaZlPsTeaye7bTxYmNl
   EWS/tK7lH/Yr+sXPo1RuwUJ1M48ysXbyqHaN6aDy0mo05G8KNXqCGOb/U
   bxRiv65Q/hwGAP7sobASVlqoXk+AhhzPXyoC1/yzG5JFCZFzhk4KhW6Ek
   qcpJTVKfhYKpwbE4H9hs3fPaNo/peGhcuKHHs7v+Z+Jx9aIailaetrbPW
   YsxrxfalfPwv9obWmKmodDAq5WsktZQdLGWw+bPD4VJbAphrvLa6LtUw8
   wl28TMmICupkXxthXnbboGsOASYEUAcsxY6wF4JT8tTwUHkgSA7y2M99n
   g==;
X-CSE-ConnectionGUID: m34thcFzSa+NQ+Nq8Cnw5Q==
X-CSE-MsgGUID: Fu7OKAXIQr+AFhagFx3/Uw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5509072"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5509072"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 12:05:50 -0800
X-CSE-ConnectionGUID: yRmeZ7fCQ6S20zc0icQvbw==
X-CSE-MsgGUID: SxbKT/caSnCkk0RZAifjpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15002220"
Received: from skuppusw-desk1.jf.intel.com (HELO [10.24.80.125]) ([10.24.80.125])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 12:05:50 -0800
Message-ID: <37564425-065b-47ce-afb8-f487036a3cfa@linux.intel.com>
Date: Mon, 7 Dec 2026 12:05:50 -0800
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
Subject: Re: [PATCH v3 1/2] x86/PCI: Work around AMD erratum #1146 on Family
 17h root ports
To: Anthony Pighin <anthony.pighin@nokia.com>,
 Bjorn Helgaas <helgaas@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org,
 Mario Limonciello <mario.limonciello@amd.com>,
 Mario Limonciello <superm1@kernel.org>, Yazen Ghannam
 <yazen.ghannam@amd.com>, David Laight <david.laight.linux@gmail.com>,
 stable@vger.kernel.org, Lukas Wunner <lukas@wunner.de>
References: <20261203145647.707695-1-anthony.pighin@nokia.com>
 <20261203145647.707695-2-anthony.pighin@nokia.com>
 <20261205232144.GA1152559@bhelgaas>
 <20261207033633.330924-1-anthony.pighin@nokia.com>
Content-Language: en-US
From: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
In-Reply-To: <20261207033633.330924-1-anthony.pighin@nokia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/6/26 19:36, Anthony Pighin wrote:
> On Sat, Dec 05, 2026 at 05:21:44PM -0600, Bjorn Helgaas wrote:
>> On Thu, Dec 03, 2026 at 09:56:46AM -0500, Anthony Pighin wrote:
>>> SysError register in the DPC Extended Capability has inverted enable
>>> bits, so its zero reset value enables System Error reporting of RP PIO
>>> errors on every root port, and the processor may mishandle such a System
>>> Error.
>>
>> By "processor may mishandle", I guess you mean Linux doesn't have the
>> code required to recover from it?  Or is there another erratum in how
>> the CPU itself executes whatever the SysError causes?
> 
> Sorry, I wasn't clear. It is the processor. The erratum says:
> 
>   The DPC Extended Capability RP PIO SysError [...] register incorrectly
>   inverts the sense of its enable bits, so that a bit value of 0b
>   enables the function and a bit value of 1b disables the function. In
>   addition, when enabled an RP PIO System Error may not be handled
>   correctly by the processor resulting in unpredictable system behavior.
> 
> My system hard hangs until the hardware watchdog resets it. A BERT
> record is left for the next boot, and the I/O hub controller's sticky
> SYNCFLOOD_STATUS register is left set.
> 
>> I guess this config read would be to a device *below* the root port?
>> It should be perfectly fine to do config accesses to a root port even
>> if the link is down.
> 
> Yes. I'll fix the wording.
> 
>> Maybe this is a clue that the DPC state saved across suspend *should*
>> include this register?  And also the mask and severity registers, as
>> pci_save_aer_state() does?
> 
> That's an interesting idea. I hadn't considered it, but it does seem to
> make for a clearer approach (as you mention below).
> 
>> We never write PCI_EXP_DPC_RP_PIO_SYSERROR anywhere else, so I guess
>> we currently run with the default value or whatever firmware put
>> there?
> 
> Yes. On my system, all root ports read back zero, so firmware does not
> apply the workaround. I can't guarantee that other firmware doesn't, but
> even then the quirk would simply reapply it. I suppose I could skip the
> quirk if the bits are already set, and that would also remove the
> misleading log.
> 
>> This quirk will disable SysError generation on RP PIO errors
>> regardless of whether CONFIG_PCIE_DPC is set, and regardless of
>> whether firmware has granted DPC ownership to the OS.
>>
>> Is that what we want?  If not, I think checking dev->dpc_cap would do
>> this only if CONFIG_PCIE_DPC is set and the OS owns DPC.
> 
> Good question. I think we should respect ownership. I'll look at how
> dev->dpc_cap gets set, since I haven't looked at that in detail before.

dev->dpc_cap won't work here, for two reasons.

It is set by pci_dpc_init(), which pci_init_capabilities() calls after
the HEADER fixups have run. So in this quirk it is always 0.

It also does not indicate ownership. It is set whenever the capability
exists and CONFIG_PCIE_DPC is enabled. In pci/next, ownership is
decided by host->native_dpc. _OSC sets it before the root bus is
scanned, so the quirk can check
pci_find_host_bridge(dev->bus)->native_dpc.

> 
>> I think sashiko is right that we should read/modify/write to preserve
>> the RsvdP bits in the register.
> 
> Will do.
> 
>> It would also be nice to complain only once at boot-time instead of
>> every resume.  If we save/restore the register across suspend, that
>> should take care of that part and remove the need for the
>> DECLARE_PCI_FIXUP_RESUME_EARLY(), right?
> 
> Correct. I'll wait for consensus on the DPC save/restore before changing
> that.
> 
> Anthony

-- 
Sathyanarayanan Kuppuswamy
Linux Kernel Developer

