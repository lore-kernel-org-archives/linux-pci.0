Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.26.158.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522167;
	b=P8pSGtjNrDEc6aRrzH8y8aBAhOA+ym5PtjeEoQ6geOxrckABmO9RE0L1L6RSsLZK1KxD
	 2sXcfPVvzgzBTaGYPvtEyXQfk8Wg3BGOECd6fLAEJ1mfU0bkBjQm8+NWD1TyImyAOfaoB
	 ghA+MSmtIyyu8XqCgtvNoDGrzov2TDy62ljejl90YdLgo8TOjzFfNSAXRqAFlR4l4uBNb
	 E7MWoBQTP865ZOpBKAvaQu1/rncCDrKvmgGi6Xhyg+cgg6vpdtdCGSKxpnOx/BpHhXOVq
	 Ymv9Bta4rI5lquZPJB6+nyLF4nysnhsY0Tea7AXrxZpzYcPwpUCNsEK+vg5xkYkePDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522167;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=5yIaB84AY52rNZltPMuAG2XMoTLxXbdZrPuNpiAix0k=;
	b=Whg8c9uxo1r4PBMXa4aWWHQ6hOaeZvZiKItMyj6qodDqn0P+ICWWYthHZXqc2CNmUj6k
	 9GDr3Mypa1o4J+xzD7H024AlB3ML6/9lyVlKtqk/DlYujOcps3juMhoSvLs2Qb5n+GmW9
	 UA+OH+EW2wCsU/y3Sxn07wI/Yi/A6U+5+v3N13uy7iQ0FRUAPP/MaEX1tDC6AQIeIsF6s
	 c31PjtUpsQfcm0/zl8OROjv8TQ3223SjKT0zhaaFYloI0bESs+ElY+9uUqGB2Gq2NOoAA
	 VM+wDp3yQJsrQzF3U3L7ee6IrYVC1N1IdVofrDDW5PL2nuMFw10F/aOkSdjjIif3PQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=delta4.net;
	spf=pass smtp.mailfrom=delta4.net;
	dkim=pass header.d=delta4.net header.i=@delta4.net header.a=rsa-sha256 header.s=dkim header.b=jDRDtcAo;
	arc=none smtp.remote-ip=193.26.158.167
Received: from mail.delta4.net (mail.delta4.net [193.26.158.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676DB606A31D;
	Thu, 17 Dec 2026 15:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 676DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=delta4.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=delta4.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=delta4.net header.i=@delta4.net header.a=rsa-sha256 header.s=dkim header.b=jDRDtcAo
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CFB2A60E2F;
	Thu, 17 Dec 2026 16:42:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=delta4.net; s=dkim;
	t=1797522162; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references:autocrypt;
	bh=5yIaB84AY52rNZltPMuAG2XMoTLxXbdZrPuNpiAix0k=;
	b=jDRDtcAoiBtdvisIWdKjXNUUXBmRZJVm4JTVhJQzf5PdrjoYIsdviu3zamd/x3EaCF4U4C
	7EFW4SxZtp5QgstxorUVkLI5SODE7cVEL86heWZojXAnm3hntjyR+W+y1dzXxZxh3Wwyed
	a9R8v63Mcaw/W/WsNigQ2sphm+6Irmqdsgub0lIbHe/tj6DZBxc4zRSAuErnWQEt8xA6Ex
	KRiEGeVEuLkv6we4uEsH6YTdyKD2OZ2s/vpo4sFyXjtBw2tKWrwLwVg8VKjHEpiojKY6L+
	Pf2PCXYwFJeqTpFX2DSg4M4O6IsRZMthzX7tr7stZwtR0XUMKd90PnAeIBpokw==
Message-ID: <62c4fc91-c104-4e30-9342-18ae4f9b916e@delta4.net>
Date: Thu, 17 Dec 2026 16:42:38 +0100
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
To: Mario Limonciello <superm1@kernel.org>,
 Michal Pecio <michal.pecio@gmail.com>,
 "Neronin, Niklas" <niklas.neronin@linux.intel.com>,
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Mathias Nyman <mathias.nyman@linux.intel.com>,
 Augusto Caringi <acaringi@redhat.com>, linux-usb@vger.kernel.org,
 rishabh.jain1198@gmail.com, gregkh@linuxfoundation.org,
 "open list:PCI SUBSYSTEM" <linux-pci@vger.kernel.org>
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
 <20261211194613.1558106-1-acaringi@redhat.com>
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
Content-Language: en-US
From: Philipp Plocke <philipp.plocke@delta4.net>
Autocrypt: addr=philipp.plocke@delta4.net; keydata=
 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
 u3N7n07B
In-Reply-To: <600c561f-74e9-45b6-a085-4a5e372b8fb0@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Mario, Niklas, Michal,

On 12/17/26 16:04, Mario Limonciello wrote:
 > With patch in place can you apply this series?
 >
 > 
https://lore.kernel.org/linux-pm/20261102-superm1-s4-at-s5-v1-0-313e0012dd39@kernel.org/

Yes. I'll apply it on top of v7.4-rc6 with the OS owned commit still
in place, once on its own and once together with Niklas' patch, and
report back.

Results of today's tests on top of plain v7.4-rc6 (OS owned gets set
at boot), two poweroff runs each, checked against the boot journal:

- Niklas' patch (release OS owned in xhci_pci_shutdown()): 2 of 2
   warm reboots. Reboot is normal.
- Michal's idea (set OS owned in the handoff, then immediately write
   the original USBLEGSUP byte 3 back): 2 of 2 clean power-offs, the
   machine stayed off until woken via WOL. Reboot is normal.
- Debian 6.12.122, unbind 01:00.0 from xhci_hcd, rebind after 10 s,
   wait more than 10 minutes, then poweroff: 2 of 2 warm reboots.

Niklas' patch, shutdown output for 06:00.4 and 06:00.3, the same in
every run:

   Before: USBLEGSUP 01000401 USBLEGCTLSTS c0000000
   After:  USBLEGSUP 00000401 USBLEGCTLSTS 00000000

The lines for 01:00.0 never reached netconsole, the network
interface was already shut down by then. I'll try to capture them
from the screen in the next round.

Michal's variant, boot output, identical on every boot:

   01:00.0 before: USBLEGSUP 01000801 USBLEGCTLSTS e0000000
           after:  USBLEGSUP 00000801 USBLEGCTLSTS e0000000
   06:00.x before: USBLEGSUP 01000401 USBLEGCTLSTS e0000000
           after:  USBLEGSUP 00000401 USBLEGCTLSTS e0000000

On the unbind question: in an earlier single run, unbinding only
01:00.0 before poweroff was enough to avoid the warm reboot,
unbinding only the two APU controllers was not. Unbinding and
rebinding long before shutdown does not help, so the controller has
to be unbound at poweroff. I have not tried unbinding early and
leaving it unbound.

Thanks,
Philipp
