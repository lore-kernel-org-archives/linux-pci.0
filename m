Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311906;
	b=N1rieSAI9jaltau4kw97DrXFYCZOw2gnDVVVzona7yj2Ex3RndFOs3YluckVP1ibm6KF
	 RB5m5KAMhrR4vYC37ql4gDyg6HATXWE4ZhANrARtxNeHMTI9hZZUfXQHOpvFTrI+6wtGo
	 QFkYVwG1k8v2kn6MQJgZ9NFn7x+ntLCvk41Eqj51AC+YfVf/fyJydiUj/GPchgPqienaN
	 Stgw90d631rc27gDp8PLWzAWH3FRV9QRtFzyjE/2umQZHwlBJOeXSuTMReHS7jJN32JFL
	 JDWrgy7AnwnbIDFZaftCZFiqezlGiS/qeZHaanVjMG3uh+xiZEGnERQ2QS8oqtDEUvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311906;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Od7PbU4jNghAM5arDJ35YNIsz6d8gFCM87Ny9PNVUF0=;
	b=yscIiRcITsHH0CS7fv7vlwDviagJE3JkgFlGg6Kii6fgCeLHlgTQFgXxVj48wO0N0XAi
	 UG0FqNn/S8y20XviQB7PA7ZTUqKR1/2WYsohjkv3biXTnRBWCK0RWI9OtstJp5duKZymW
	 1yndcGIjY2mUl3ic8IR5RJSVjFsn6C92qOQ/7ZAXfPslqtZy5U3I+IBzswpZXZoO1cEst
	 ViEYiYr97zOPLilF4HQxGdj3X0+ZpZm3fv+AWgEic4QBUZg7Y8A+vetkjTK5k3A0+r/gP
	 pfTtg1p4EKSaKVbWxrEYKhevJRUGvYO/DzWeN8qHnvR4u3j1mwx5JdQrX6LiiTW82ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ck6jtQRk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CE4606A31A;
	Sat, 26 Dec 2026 19:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ck6jtQRk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD6711F000D9;
	Sat, 26 Dec 2026 19:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798311906;
	bh=Od7PbU4jNghAM5arDJ35YNIsz6d8gFCM87Ny9PNVUF0=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=ck6jtQRkGUsgfTy+TN95BqDUfklP9iBk3iy1XeorxqDeJ8aqvGVGomvF6EPu1gZQ/
	 P0xpSA6NN9fR47T0kEMC6ecAQKPoFLakjfvNWa5bW9tAdznZAbhrWwrkZ7Ox8T8U+M
	 gie5rtMRb+i5aVjkXZYnxOA7GgCaaRwylDbnPPyMcuUIEsiodAFgC0YuLyLHJBkyeY
	 BqRZssGJabqIsj9OZNeWpnsWMjOZdflj87/VIi69zGeWPh6VAWPBNOQbtKFoadMkdC
	 x+L+dvwGQhtO9aqmydvzuEZyK7+l7zChyoSboubjS1Gnlnr24AyHauoZy0yhA6N8JE
	 1TMGcdsrf5iIA==
Message-ID: <8e435f5e-401a-4b4b-a548-e66e8b6b5a1b@kernel.org>
Date: Sat, 26 Dec 2026 13:05:01 -0600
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
Subject: Re: [PATCH 0/2] PCI: Disable PME IRQ in D3 on AMD USB4 tunneled Root
 Ports
From: Mario Limonciello <superm1@kernel.org>
To: Borislav Petkov <bp@alien8.de>,
 Linus Torvalds <torvalds@linux-foundation.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>, westeri@kernel.org,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 Freeman Z <SHD-ISAC@outlook.com>, Aico <igotmysoul@gmail.com>,
 Marco Sousa <marcomsousa@gmail.com>, Joe Curzone <jcurzone@gmail.com>
References: <20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org>
 <20261226041024.GAay8-MLATerLh-2CV@fat_crate.local>
 <eed4323f-1b5b-41a3-9978-0c8cb1293e82@kernel.org>
Content-Language: en-US
In-Reply-To: <eed4323f-1b5b-41a3-9978-0c8cb1293e82@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/26/26 1:00 PM, Mario Limonciello wrote:
> 
> 
> On 12/25/26 10:10 PM, Borislav Petkov wrote:
>> On Wed, Dec 23, 2026 at 07:53:02AM -0600, Mario Limonciello (AMD) wrote:
>>> On some AMD platforms, a runtime-suspended Root Port used for USB4 PCIe
>>> tunneling cannot deliver its own PME as an MSI: the platform returns
>>> Unsupported Request for the MSI write while the Root Port is in 
>>> D3hot.  The
>>> UR triggers DPC, which disables the tunneled link, so a device hot- 
>>> plugged
>>> in this state never enumerates.
>>>
>>> The firmware also signals the same wake as an ACPI GPE that does
>>> Notify(Device Wake) on the Root Port, and that path works.  These Root
>>> Ports have no INTx pin, so MSI can't be turned off without breaking
>>> pciehp, and disabling native PCIe PME permanently would drop in-band
>>> PM_PME from downstream tunneled devices while the Root Port stays in D0.
>>>
>>> Instead, keep native PCIe PME enabled in D0 and disable PME Interrupt
>>> Enable (and clear PCI_EXP_RTSTA_PME) while the Root Port is suspended in
>>> D3, re-enabling it on resume.  Also clear pme_poll on these Root 
>>> Ports to
>>> avoid 1s polling in D3hot before the first ACPI wake.
>>>
>>> Patch 1 adds a per-device no_d3_pme_irq flag and runtime PM callbacks to
>>> pcie_pme so a quirk can disable PME interrupts while suspended while
>>> keeping native PME active in D0.  Patch 2 sets no_d3_pme_irq and clears
>>> pme_poll for AMD Root Ports with a "usb4-host-interface" property.
>>
>> I was looking at Linus' revert in
>>
>>    569b416e5104 ("Revert "PCI/PME: Reject invalid PMCSR when checking 
>> PME status"")
>>
>> and this here sounds very similar to that one.
>>
>> Linus, have a look here, this is talking about a suspended port not 
>> being able
>> to deliver a PME while yours talks about a PME coming from behind a 
>> suspended
>> bridge. And although that doesn't sound exactly the same, I'm still 
>> wondering,
>> though, whether that is two incarnations of the same bug...
>>
> 
> I don't *think* they're the same.
> 
>> As in: maybe those PMEs should be disabled...
> 
> YES.  Reportedly Windows doesn't enable PMEs on these root ports that 
> are used for tunneling.  It relies purely on the ACPI event while in D3.
> 
> I'm not sure logically how that policy decision is reached though.

To add to this, I'm really wondering if we have policy wrong given 
issues shown in

commit 86ac6bb68b57b ("PCI/PME: Resume Catlow Lake Root Ports on PME 
with PME Status clear")

too..

>>
>> Leaving in the rest for reference.
>>
>>> Changes in v2:
>>> - Drop the patch moving PCI_CLASS_SERIAL_USB_USB4 to pci_ids.h; trust 
>>> the
>>>    "usb4-host-interface" ACPI property on AMD Root Ports directly.
>>> - Keep PCIE_PORT_SERVICE_PME enabled in D0 so in-band PM_PME from
>>>    downstream tunneled devices still works; disable PMEIE only while
>>>    suspended (runtime suspend and system suspend) instead of 
>>> permanently.
>>> - Clear PCI_EXP_RTSTA_PME on suspend and resume (including runtime 
>>> PM) so
>>>    ACPI runtime wakeup is not blocked by stale Root PME Status.
>>> - Clear pme_poll on matched AMD USB4 tunneled Root Ports to avoid 1s
>>>    polling in D3hot before the first ACPI wake.
>>>
>>> ---
>>> Mario Limonciello (AMD) (2):
>>>        PCI/PME: Allow quirks to disable PME interrupts while suspended
>>>        x86/PCI: Disable PME IRQ in D3 on AMD USB4 tunneled Root Ports
>>>
>>>   arch/x86/pci/fixup.c   | 27 +++++++++++++++++++++++++++
>>>   drivers/pci/pcie/pme.c | 49 +++++++++++++++++++++++++++++++++++++++ 
>>> +++++++---
>>>   include/linux/pci.h    |  1 +
>>>   3 files changed, 74 insertions(+), 3 deletions(-)
>>> ---
>>> base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
>>> change-id: 20261222-amd-usb4-rp-no-msi-9114b0e53e09
>>>
>>> Best regards,
>>> -- 
>>> Mario Limonciello <superm1@kernel.org>
>>>
>>
> 

