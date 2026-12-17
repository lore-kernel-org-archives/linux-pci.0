Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519857;
	b=R+PfhQzT1n57g2gXtAHtQC+e40O9My0N+ECiUeJjMHntKQRjwe7Rwc1XF5FU9U4izAYp
	 RK4hdgsuOYtMOcBTsFIWx80UXBDNjIQNWsHdluqmebCwuA0PLP8A0NtK1AoNo0UsrLoaq
	 TRuBAd54Y6s0x7rYMPdhJ5CNEzone4cn7SybCcmraecWL72kALIIoiA8H4bnbYKt0nWCp
	 c/lrOQ7H1VxHbWOGEI8525YZlJtV1V9MJw8jsj6+M677HFudjamG3evr8Epeo2yVXLUws
	 3d9j5NmeeiiEPL6HcdyXiODsAnih4A4qyTNwtlJlvYCR3VRzJDwx9B2yKd0H0ALIzAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519857;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=UE9xjIpIW6TsdNH6YlXSRXeTovwxr2MSo4K6fy1NTcE=;
	b=0Q7OoG8LmQEhfLhNv+Lhh1raKfaikuCmX2m8xfZUriGyiy956Teffd0kznDxnylf/aP5
	 nVuaM+k60nBQYHoymQjHoO2nQMTwW692I89ltsw/GAVxKyjx5uqa8Y0HCnuTZOoBiCDjn
	 w5jpj2m080fNvVcUXda3Ev4oZBXz5rxqpIc502d2VlriPFgLixK7dki2giQ+NyO10R7d2
	 L94/SuZVilCMrMMlICV42vHCKbX22lohQOWdqqTATNkAcyKa+t9Tks+OJsO3CAPFad/xC
	 ocK3+5nBU4oj1WVZ/wDEjLMqXmgvG5s6o7TN3FZQMk+DUQ1M2kI5jNxn0xk1gSJpidQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nr+bXNH0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DF4606A323;
	Thu, 17 Dec 2026 15:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nr+bXNH0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FAEA1F00936;
	Thu, 17 Dec 2026 15:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519857;
	bh=UE9xjIpIW6TsdNH6YlXSRXeTovwxr2MSo4K6fy1NTcE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=nr+bXNH0LVgwCqXiVkZ0AVfeYy8A/GNVBvgpDhWxLKTZO9jkycMWPpvvQNpoOfvJg
	 cjOFxBmmtmH+ygoUiV/ckCqiIQYBUF5iase978O4+n0dLqX9/NDZIE4PjAg6Mu77k1
	 1HoT3nZvbMSiQnmjj3RsiksWDx2pxgz11y805AFiKqzDh4jKu5p5VSlpsNRoWS42nq
	 gWv/KvH8VLdJjWGYncc3Y4EJfJxPL3uBVdNBpMK0x6kruz6fhLw8i06BtJD71+N9fn
	 TTkP3LKSCbue0GeWKTLuFkYsSUiX0lFEBUnSu3IXdEj+xq0xI3t7YLTzvAHpR4UO7H
	 dUCR2GtawhYoQ==
Message-ID: <600c561f-74e9-45b6-a085-4a5e372b8fb0@kernel.org>
Date: Thu, 17 Dec 2026 09:04:12 -0600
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
To: Michal Pecio <michal.pecio@gmail.com>,
 "Neronin, Niklas" <niklas.neronin@linux.intel.com>,
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Philipp Plocke <philipp.plocke@delta4.net>,
 Mathias Nyman <mathias.nyman@linux.intel.com>,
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
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261217122801.636af6bb.michal.pecio@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

++

On 12/17/26 05:28, Michal Pecio wrote:
> On Thu, 17 Dec 2026 12:39:46 +0200, Neronin, Niklas wrote:
>> Could you test one more thing? This checks whether firmware reacts
>> to OS Owned already at boot, or only looks at it when entering S5.
> 
> That's not exactly what this patch tests and we have already tried
> clearing OS-Owned in xhci_shutdown(), but without touching USBCTLSTS.
> The patch is still worth trying, even for its side effect of logging
> the state of USBCTLSTS registers at shutdown.
> 
> Another possibly interesting test would be to see what happens if we
> set OS-Owned and then immediately write the original value back and
> thus clear the bit, long time before shutting down. If, by any miracle,
> this turns out to work, maybe we could get away with setting the bit
> on suspend and clearing it on resume.
> 
> And I don't understand how unbinding the driver makes any difference.
> What happens then that doesn't happen during shutdown? Is it just
> a matter of timing (see above)?
> 
> Regards,
> Michal

Maybe this points that the problem is Linux resetting the controllers to 
D0 on shutdown.  This is the major reason that my series for "S4 at S5" 
was being developed.

With patch in place can you apply this series?

https://lore.kernel.org/linux-pm/20261102-superm1-s4-at-s5-v1-0-313e0012dd39@kernel.org/

Does issue still happen?  If not; it's another strong reason we probably 
shouldn't be putting controllers into D0 at shutdown.
