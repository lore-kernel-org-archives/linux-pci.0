Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798258257;
	b=e3dgURvafS7dSgC6LqAzFuz7WgHvhdpBeZxiILfx3y7rurXKUw3BtcqJPDuSyQH+UYcE
	 LnbbF9PbfXZl19GX7rJf4MQXYkLXcxVlE9Vyr0v3ZdHpIvVFLoIIvc+zCsAkz56NJJu1h
	 N3hKtq189FrFDj3LO5BC7ruQVFiz6mrur1TbWT/gekahIanjeYnX2hID2QF09I5IiOJyx
	 OuR6RlGX/vUhRd4qTj5BCS6yvi8IvhsHgXyQQSta/C8sVV/vO5pjZU9Rp9D/k1cZyKSMm
	 i06ZDlNYkeLc6CEVtmpwB7mFQjVhuofMxESqwvyhYF7PZLiPiDwU5z7csMP8h/yvKPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798258257;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9XhEIqu+oX3TL/2kEdP6buz+4mVoSFPUCBBjKiTI1X8=;
	b=GDFiuuGtg+INvLOsfJODqsvj2RZBa0SvH78SOv39lSoqq7c+jtSnxR8iL2wtLxyrGM4R
	 /x7aWt7uGdNlDet89YdFcskFm3sXVPCIVY4xTccz1ZbX5eVvU54mdyuyn21XrBcxK/icR
	 ut62yHYecE4wKVReq7Puf+CaEGE/hQE0qKw8alo9xiqlzSohpnHZESt8EWLZQzE6hc0ZW
	 tVwRMFcdMq3/Nj5PWAGVoLdx/hPjCdTUou/bh9YAwI0STLJpKnbOwx9swJvmPfi/emwup
	 B0CexeEVbDqaKvWdauZPJckyiRUR6bb4gls/5EGrem8fKDQNagM+7gsMEX4ctro8tAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=coA0LoJe;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A306606A31A;
	Sat, 26 Dec 2026 04:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A306606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=coA0LoJe
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 9D89E40E01B4;
	Sat, 26 Dec 2026 04:10:47 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id kI6sNVkQPtSb; Sat, 26 Dec 2026 04:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1798258244; bh=9XhEIqu+oX3TL/2kEdP6buz+4mVoSFPUCBBjKiTI1X8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=coA0LoJeMQdUPzS/1E87wzSjBPoOZ67pBPT78/zsqTWxIEeE7H2DskNMws9+E8vmK
	 cL39VJ8XI3VVNkKbA49fDwjawp4BRhpLFggahhGUkNjACSzGj8op5VMo9AOsgEg11U
	 HMwASwiycEpA5zwBH5eYOncm9Q8ObkuLLcfGWYNlUXMEN5+bYvCArZhT892iJDY6Ah
	 jJ6a9lPmx38wjcuBd6sUu/HFEfwSV9eNakog6qP9FJ18kBYoMwhGp+fp1/SEPuBr8B
	 vjL9TnAdk5Gkrw/EBeDUo4UZ9+sGoc4K+MLlIPsI+dknZ0sGjRsYI0xQcke0vWrOd1
	 ezW+o2tkFT95ZezeTBNXP8Uwfh1AGlnxYjzNk4Y8t5LIWB3YuOYesxzn3ye0fYwkiB
	 FjGjIJ9UBO4ix34vNqXoRIcZnmNc3AcmSou2gGGEo+3bIlmQYzEm0K1IbdxnWcGvDB
	 dGyMMdJIKIIXzNebRv1XYnDU6KILaIgSod8ciTruSrD8KoLgMCzgh/NQnBkMg26byz
	 kHBs1foIQiCPOynV1PlGVR5eJ4a9G7l6nVA/03iqNDsiGQYmK2mYCSFHulYFQzU6Ix
	 lKvuOfAZqahk/u5vWIf8Sj4er8gRr/XDAvi3NHYTbYlJXl4y3Db01lzNmW8PqBP5O8
	 c6fhiispyIXFmpzLEhre9iSc=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 91C9340E01E1;
	Sat, 26 Dec 2026 04:10:27 +0000 (UTC)
Date: Fri, 25 Dec 2026 20:10:24 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Mario Limonciello (AMD)" <superm1@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>, westeri@kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	Freeman Z <SHD-ISAC@outlook.com>, Aico <igotmysoul@gmail.com>,
	Marco Sousa <marcomsousa@gmail.com>,
	Joe Curzone <jcurzone@gmail.com>
Subject: Re: [PATCH 0/2] PCI: Disable PME IRQ in D3 on AMD USB4 tunneled Root
 Ports
Message-ID: <20261226041024.GAay8-MLATerLh-2CV@fat_crate.local>
References: <20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org>

On Wed, Dec 23, 2026 at 07:53:02AM -0600, Mario Limonciello (AMD) wrote:
> On some AMD platforms, a runtime-suspended Root Port used for USB4 PCIe
> tunneling cannot deliver its own PME as an MSI: the platform returns
> Unsupported Request for the MSI write while the Root Port is in D3hot.  The
> UR triggers DPC, which disables the tunneled link, so a device hot-plugged
> in this state never enumerates.
> 
> The firmware also signals the same wake as an ACPI GPE that does
> Notify(Device Wake) on the Root Port, and that path works.  These Root
> Ports have no INTx pin, so MSI can't be turned off without breaking
> pciehp, and disabling native PCIe PME permanently would drop in-band
> PM_PME from downstream tunneled devices while the Root Port stays in D0.
> 
> Instead, keep native PCIe PME enabled in D0 and disable PME Interrupt
> Enable (and clear PCI_EXP_RTSTA_PME) while the Root Port is suspended in
> D3, re-enabling it on resume.  Also clear pme_poll on these Root Ports to
> avoid 1s polling in D3hot before the first ACPI wake.
> 
> Patch 1 adds a per-device no_d3_pme_irq flag and runtime PM callbacks to
> pcie_pme so a quirk can disable PME interrupts while suspended while
> keeping native PME active in D0.  Patch 2 sets no_d3_pme_irq and clears
> pme_poll for AMD Root Ports with a "usb4-host-interface" property.

I was looking at Linus' revert in

  569b416e5104 ("Revert "PCI/PME: Reject invalid PMCSR when checking PME status"")

and this here sounds very similar to that one.

Linus, have a look here, this is talking about a suspended port not being able
to deliver a PME while yours talks about a PME coming from behind a suspended
bridge. And although that doesn't sound exactly the same, I'm still wondering,
though, whether that is two incarnations of the same bug...

As in: maybe those PMEs should be disabled...

Leaving in the rest for reference.

> Changes in v2:
> - Drop the patch moving PCI_CLASS_SERIAL_USB_USB4 to pci_ids.h; trust the
>   "usb4-host-interface" ACPI property on AMD Root Ports directly.
> - Keep PCIE_PORT_SERVICE_PME enabled in D0 so in-band PM_PME from
>   downstream tunneled devices still works; disable PMEIE only while
>   suspended (runtime suspend and system suspend) instead of permanently.
> - Clear PCI_EXP_RTSTA_PME on suspend and resume (including runtime PM) so
>   ACPI runtime wakeup is not blocked by stale Root PME Status.
> - Clear pme_poll on matched AMD USB4 tunneled Root Ports to avoid 1s
>   polling in D3hot before the first ACPI wake.
> 
> ---
> Mario Limonciello (AMD) (2):
>       PCI/PME: Allow quirks to disable PME interrupts while suspended
>       x86/PCI: Disable PME IRQ in D3 on AMD USB4 tunneled Root Ports
> 
>  arch/x86/pci/fixup.c   | 27 +++++++++++++++++++++++++++
>  drivers/pci/pcie/pme.c | 49 ++++++++++++++++++++++++++++++++++++++++++++++---
>  include/linux/pci.h    |  1 +
>  3 files changed, 74 insertions(+), 3 deletions(-)
> ---
> base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
> change-id: 20261222-amd-usb4-rp-no-msi-9114b0e53e09
> 
> Best regards,
> --  
> Mario Limonciello <superm1@kernel.org>
> 

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
