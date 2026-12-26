Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312990;
	b=tczifWsHXam+FfW32xSAuoAysBhH+ihIK5evkckUC7y6oeIBlYgPDrNSr6ovarrWMvkq
	 xNfaZAOeAm8oxbIa1A7mWHRe9QYd50gPY9GoOIM0AC2MJRqMCdmBABUNgAFK5tHHhMNba
	 h6k+1tymGHIzJv5LIQGvzDbGDiGw3OsGYVYxxnrBAFnRueNInxG4bEGGTUtx3WFifX+kC
	 ODXUCCUmqgwga59niwEujWf9//ZkL3sKt+AcOa2HGx+J1035lG1bikydDAeu6KVAwARIn
	 z5zqHbvc8bmRU2euuuaqeRT88ISql89dkLM3Oag4+Hgdj0rT0G0xGr0qY8qF9Kq06Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312990;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SNiElWP7lf8af9+EqozuY1A8CJF5ZQH27+8LrrWpoWQ=;
	b=l4Jtwr+lTEUU33HdTgzlapxASo+xnfsOU0onSMsKQ093pA1U9k8TOaZBklgL7LzCsBrE
	 4X1wu6GzS9iazGsi2HvSZKe527gfwUaW3sFRA2sSYl+zT0qGBey9Opl679kiU09OBS7W6
	 yB0WP4YbGEDIiTV60jXohmhT0mUAwtJ7IJoxQiodCy7+FHvl3XfNoIO2wUpqCvj0S3wG1
	 HfAmreiZzCGZ7mHSpgqIFFerREn0Q4BnH+Jb8EzQfrnxpB+cHQr7AnGD1kGqYtNK7U32l
	 ixLsj2pVWlm0fyISsjaAMEBHDnyxhitf55fbz2RShZmisLHy6Yc3B0eKAxiqP5Js9zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAabIW7A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB6D606A31A;
	Sat, 26 Dec 2026 19:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAabIW7A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FB591F000DA;
	Sat, 26 Dec 2026 19:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798312990;
	bh=SNiElWP7lf8af9+EqozuY1A8CJF5ZQH27+8LrrWpoWQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=aAabIW7AtH6QZJF0Ar6FbEMWswDy/VojXJup/Bs/MoeiOYd34cYJ+sejIfL0cn210
	 6cfMlk1CcIwi4vdnepHWFFQu+nIUPnEW27Fq2HIoDP+W/m8oyGYhN696qLzW2nYJC5
	 L1o6PgycSR0EjzvMd+VgvPp0h/j5WRptJUsiHVagyLJAbPbFhqsb4ZRuVt3BHI2Zbv
	 UXyge+pDj5yEnCypbJ0jtn7baFWj2BkErV7lV+nrb0bZ1ID8dVb267byBqiJN8JSOS
	 ixk29NNQnOPQjEnp/QMFckX7bmTTWw53lp9VjcZ1DcCpSPh6FROLBXT9MuUNsSezit
	 truhT+Fo9qGTQ==
Message-ID: <112a154e-413e-4797-ad95-4a924f9f7cd6@kernel.org>
Date: Sat, 26 Dec 2026 13:23:03 -0600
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
To: Lukas Wunner <lukas@wunner.de>
Cc: Bjorn Helgaas <bhelgaas@google.com>, westeri@kernel.org,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 Freeman Z <SHD-ISAC@outlook.com>, Aico <igotmysoul@gmail.com>,
 Marco Sousa <marcomsousa@gmail.com>, Joe Curzone <jcurzone@gmail.com>
References: <20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org>
 <ay-2EMZER3XrMPGh@wunner.de>
Content-Language: en-US
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <ay-2EMZER3XrMPGh@wunner.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/26/26 6:41 AM, Lukas Wunner wrote:
> On Wed, Dec 23, 2026 at 07:53:02AM -0600, Mario Limonciello (AMD) wrote:
>> On some AMD platforms, a runtime-suspended Root Port used for USB4 PCIe
>> tunneling cannot deliver its own PME as an MSI: the platform returns
>> Unsupported Request for the MSI write while the Root Port is in D3hot.  The
>> UR triggers DPC, which disables the tunneled link, so a device hot-plugged
>> in this state never enumerates.
> 
> Huh?  Why does the UR trigger DPC?
> 
> Unsupported Request Error Severity defaults to 0 (Non-Fatal) per PCIe r7.1
> sec 7.8.4.4.  The DPC port service driver configures DPC to trigger only
> on Fatal Errors, see dpc_enable():
> 
> 	pci_read_config_word(pdev, dpc + PCI_EXP_DPC_CTL, &ctl);
> 	ctl &= ~PCI_EXP_DPC_CTL_EN_MASK;
> 	ctl |= PCI_EXP_DPC_CTL_EN_FATAL | PCI_EXP_DPC_CTL_INT_EN;   <---
> 	pci_write_config_word(pdev, dpc + PCI_EXP_DPC_CTL, ctl);
> 
> So the narrative above doesn't look right, DPC should not trigger
> in this situation.
> 
> Thanks,
> 
> Lukas

There is some asymmetry here.

On enable fatal and non-fatal are both cleared and then fatal is set. 
On disable it never sets non-fatal, but it also never clears it - it 
only clears EN_FATAL | INT_EN. So the non-fatal bit is left in whatever 
state it was in before the call.

I don't have evidence to prove it at the moment this is the cause, but a 
guess could be an interplay with pci_save_dpc_state() and 
pci_restore_dpc_state().

Suspend sequence:

pci_save_state() → pci_save_dpc_state() snapshots the entire DPC CTL 
word — including whatever EN_NONFATAL value firmware left behind.
dpc_suspend() → dpc_disable() clears only EN_FATAL | INT_EN.

Resume sequence:

pci_restore_state() → pci_restore_dpc_state() writes the saved word back 
verbatim — re-establishing EN_FATAL, INT_EN, and EN_NONFATAL exactly as 
they were pre-suspend.
dpc_resume() → dpc_enable() clears both EN bits and sets EN_FATAL | INT_EN.

Even if not for this issue it seems weird to me that we need to have 
multiple writes and reads to DPC CTL at suspend and resume.

Would it be sensible to drop pci_save_dpc_state/pci_restore_dpc_state 
and then make dpc_enable/dpc_disable fully symmetrical on their actions?

