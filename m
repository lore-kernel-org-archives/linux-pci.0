Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552797;
	b=40JhmJT/y2PctnfuisPJ8wRn5417gthrW+VOpMl8BJBthGXk7be9PFI/Vc2iZla6cLHq
	 PNtilZq+ogPBKXbJotE/CnAv9dzDqVjeCrTnRqGXNH+SOynlDPIEoNQqBWgCAHKP/CqFN
	 g5nbQYoTfZBgPlh+WzKvOMPxII4zRyCQ5N47qiIEAc9mgd5CVVgrlQHQhOZksIRRWN0Mp
	 zU/VnHRZ/3JBPXb3Z2cVzNXwWTcB7l1JH7leYEfarctYIW9v9tTfhDchOC6YKBvlmNEYE
	 k6bDXJ8pciz1COBrVXt5lK7sj3ycyFAd9tub9PA3QrgLldL79/gkFiwFBbhO1ONaY1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552797;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=CqTz8RQPyNpEvKTxlMrbh8L4XZ8nAe7BkK9bmsSb21U=;
	b=NlXtPpi5RDMlTe5qKWWIoJS8/OPQ728fS67Ou12y7t3ED93r4WPxkU/h1K6F/VN06diJ
	 SlPEMMp3Rd0+df6ZhFqBoHk1cvQHd9/6oYoZtr35xlYXz9o08YoCPSkgqdLoqdQmH7bA8
	 XEPF0uYjEYAnyjOxLNUEWLurAVNObMVk5gtkzO7OxNfD6pKQ6k5KjvCLXnjdIzbMOWuyR
	 mqjI5WTIPObz8JeGNq/kfpdgC5i2vU8jB2Jl5RFM0N3UQsh5x3l1HMHpZqbL5QDSBL3dl
	 /kNOUhx8orLEuNrSOtjhQ1OZhTV+mw9WeDyqfbHJzSvVaEYmWdLAigLiW7h//15cJeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhZN05Pq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A71606A31F;
	Tue, 29 Dec 2026 13:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhZN05Pq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 337911F000E7;
	Tue, 29 Dec 2026 13:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798552797;
	bh=CqTz8RQPyNpEvKTxlMrbh8L4XZ8nAe7BkK9bmsSb21U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GhZN05PqbV5lCs7tPY77lu8as0KMSZHfBMk3i4w0b6ABVARPnBhozEadzNezPcNnc
	 l371UCf7Lf9iI7V573YHV5Ir8jinus96ujL4VjSO85WnDUc1VBHkCujR8LwkSa69i7
	 bZTTRfT6rQ7/DxLKf9qrtiUhIf0FdalcSCPicby2NYRwQZIGD8XMGbPxR1E5eRjcKt
	 f29II1sdUm6El5JOQKZSKGRVo8kLcO7OfaJYIJ3cqPYuyU9Wp/blZbW0gSsXDBNUpj
	 Gy0KvfFzYW7n4oDlnfKwQG0Fu3sc7ARhmDGcC4MNndZ/MZf2ZyvmRyMJa3ndk3vJEq
	 MJi1a1nXQbI+g==
Message-ID: <7edc28af-9788-46f7-9753-a9e08b229c1c@kernel.org>
Date: Tue, 29 Dec 2026 07:59:55 -0600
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
Subject: Re: [PATCH v3 2/3] PCI/PME: Allow quirks to disable PME interrupts
 while suspended
To: Lukas Wunner <lukas@wunner.de>
Cc: Bjorn Helgaas <bhelgaas@google.com>, westeri@kernel.org,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
 <20261228-amd-usb4-rp-no-msi-v3-2-d97ed5239f2a@kernel.org>
 <azOW5OYA3l3Qord1@wunner.de>
Content-Language: en-US
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <azOW5OYA3l3Qord1@wunner.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/29/26 5:17 AM, Lukas Wunner wrote:
> On Mon, Dec 28, 2026 at 03:44:34PM -0600, Mario Limonciello (AMD) wrote:
>> Add a per-device no_d3_pme_irq flag to struct pci_dev and runtime PM
>> callbacks to pcie_pme_driver so PCI quirks can keep native PCIe PME
>> enabled while a Root Port is in D0 (preserving in-band PM_PME handling
>> from downstream devices) while disabling PMEIE and clearing
>> PCI_EXP_RTSTA_PME across runtime suspend and system suspend.
> [...]
>>   drivers/pci/pci-driver.c   |   8 +-
>>   drivers/pci/pci.c          |   2 +-
>>   drivers/pci/pci.h          |   1 +
>>   drivers/pci/pcie/pme.c     | 198 ++++++++++++++++++++++++++++++++++++++++-----
>>   drivers/pci/pcie/portdrv.c |   9 +++
>>   drivers/pci/pcie/portdrv.h |   3 +
>>   include/linux/pci.h        |   1 +
>>   7 files changed, 202 insertions(+), 20 deletions(-)
> 
> 192 additional LoC?  This looks extremely intrusive for a quirk.
> If you have the need to change registers on suspend and resume,
> you can always use a suspend_late / resume_early fixup.  Have you
> considered that as an alternative to adding another flag to struct
> pci_dev?
> 
> Thanks,
> 
> Lukas

It's all the extra suspend_noirq / d3_abort / pci_target_state machinery 
that was reacting to the request to make PME still work in D0.

To the potential other areas for quirks:

pci_fixup_suspend_late -> Not called on runtime suspend
pci_pm_suspend_noirq -> Called after pci_prepare_to_sleep (so port is 
already in D3)

pci_fixup_suspend + pci_fixup_resume_early -> both runtime PM and system 
PM in D0, but modifying PCI_EXP_RTCTL_PMEIE state machine ends up being 
wrong.  It could race with pcie_pm_work_fn.

If we drop the flag on the pci_dev it's going to have an ACPI lookup 
(for the fwnode) on the hot path.
