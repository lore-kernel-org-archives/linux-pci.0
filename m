Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614393;
	b=31D0mWiGoApkNIIhqZjKRzYf6izsdQ/iDnlHH5ZngwoR1gtO7SKkeBnPESpuUFq25Jzt
	 g+JNjZ3Vn0OzngYGqj4A7g3I4ZYgRY1WzOSq0HdSfxFRYN08g0Pb6nFfbsix+Ydo+Q3+H
	 9WDaJEOZ0DZ2Ani0iTF2FNQgdmR2uIGczJo/mFsvCij7ulm+AU068Lwk6uAIUbwY5zory
	 ChgDi7SduRjqkg81zBDuZr9RXyj40swJFYEbQXhLkkxchw8v47Z1lfMDAbxVRDHmNA/+l
	 tztYp3CPrFH7FEy4A7+TD9uNixac+km773rV8tGGOeXmoYb8n2yn7s4seIQRXjF/3MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614393;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=klykX07m53FRBbnGiXmUy8IaRMpiqD3lpwp2mFxMLVc=;
	b=T2yoT3Yo0MfBeGNY21JFPKcCZr1ZEDu15txu1GuBbD0D2jkQrpoYQxpHjJ9as4bYshO1
	 xEVz4UtD49MnO70xellSqoVso/RobuMGsZAfJ3Qh6m/JaozTnh+3RYMl80do4tWDw+oAD
	 AGZ/wZ9IrpKWybh1WUUn3lezhLmfHAaXEY0EzL62fLCJqrv2qbbfbce/uyPmL/roulYMq
	 q1T9+59LAuHi4mHi36XUevZdBbdfDZDZx0QS1diCdXhE3jIB1DNUFLUgziWWuT69izDYA
	 X+8teElJ+D9BHTgzF2diQQGqzEHrazuB3vAEaK9M+zy1WmVniI1Nud/+TUCpK8WjL5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItIR5uSw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70739606A31D;
	Mon,  7 Dec 2026 03:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItIR5uSw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F05B81F0093B;
	Mon,  7 Dec 2026 03:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614393;
	bh=klykX07m53FRBbnGiXmUy8IaRMpiqD3lpwp2mFxMLVc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ItIR5uSwVi2avvykJ8HQQHok/HzMMzujwujfdrxrSrfj+CR9PRld+a2lcvH4cQCEu
	 vxNTT2SIfxDtbCYutFc03+0Rc1lpxpwlF4MCeFm8KrO1l3x/PcIk9QYuzO+fifd7KC
	 VbI0hFU0ILx/JdAadxOa7bIFJ9cgG5zJkgi1NcElSDrDWgc9vcN1dX+URcBiHWBs0I
	 /v33fWm3mQsHBXwneI1CRkyNLseS9yaUJ9DZA7gUrFiQpyTLlT/n2fFPKcGGhlydKZ
	 TDnREHMKoC/E4sOhmDRxGFi68f4LWQdA8CJJLsiWtTss93f8sLwp1SmlM5tEpwPMCy
	 dEevOFc48JK3g==
Message-ID: <73330bee-ab1d-4f8e-95ab-13dffb36e633@kernel.org>
Date: Sun, 6 Dec 2026 21:33:09 -0600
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
Subject: Re: [PATCH v5 00/14] PCI: Resource placement algorithm fixes
Content-Language: en-US
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Maciej Grochowski <Maciej.Grochowski@sony.com>,
 Geramy Loveless <gloveless@jqluv.com>, Eric Auger <eauger@redhat.com>,
 Alexey Fomenko <alexey.fomenko@intel.com>,
 Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
 Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>, Rob Herring
 <robh@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kw@linux.com>,
 Mesih Kilinc <Mesih.Kilinc@sony.com>, LKML <linux-kernel@vger.kernel.org>
References: <20261206223617.GA1279306@bhelgaas>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261206223617.GA1279306@bhelgaas>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/6/26 16:36, Bjorn Helgaas wrote:
> On Tue, Nov 10, 2026 at 02:06:30PM -0600, Mario Limonciello wrote:
>>>
>>> The regression is the same genoa iomem blackhole we discussed in the v3
>>> thread:
>>>
>>> https://lore.kernel.org/linux-pci/20261013130948.6231-9-ilpo.jarvinen@linux.intel.com
> 
> I don't think the genoa_iomem_black_hole() approach in that patch is
> viable because the problem of hidden non-PCI enumerable devices that
> consume PCI address space is generic and machines will have different
> devices there that BIOS knows about but doesn't want the OS to use.
> 

I'm in total agreement - we should not be using the genoa black hole 
patch.  I was just pointing out that this was the same thing we already 
discussed.

>>> There were multiple possible possible ways to quirk this and it comes down
>>> to which one you (Bjorn) prefer. I just left my quirk patch out of these
>>> v4 and v5 series because it seemed the least likely to be the one taken.
>>>
>>> If you want me to test a specific quirk approach on the affected system,
>>> just let me know. I already did test reverting your change that freed the
>>> e820 reserved regions for iomem use and that did prevent the regression.
>>
>> Yeah with any luck our best bet for everyone is reverting commit
>> 07eab0901ede ("efi/x86: Remove EfiMemoryMappedIO from E820 map").
> 
> If we can revert 07eab0901ede (while solving that issue in some other
> way), I would love it.  07eab0901ede was always a gross hack because I
> couldn't think of a better way to solve it in a semi-generic way.
> 
> Bjorn

Honestly - I think that's our only sane way forward.  I did send out an 
RFT [1] a month ago asking for testing for everyone I tracked down from 
all the threads and bugs.  It's mostly crickets though.

How about if we do Ilpo's series, the revert of 07eab0901ede and an 
extra quirk [2] for safety?  Then if we have more problems we can 
evaluate quirking more, and if we ever get testing from these we can 
peel back more quirks.

Link: 
https://lore.kernel.org/linux-pci/20261110-superm1-genoa-mess-v1-0-bdcb3a6f2463@kernel.org/ 
[1]

Link: 
https://git.kernel.org/pub/scm/linux/kernel/git/superm1/linux.git/commit/?h=superm1/genoa-mess&id=07454f1614ed29195d0f1b73ca54d68538f98e44 
[2]
