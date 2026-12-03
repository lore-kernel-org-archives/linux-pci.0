Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796337014;
	b=jMvZ7HdfOfeGpWRZaEvvZNYjpLrr07UlCBErH+En7kSZUJF5WbQNmP3nVQsyo747fLMn
	 xXaHIwjTYC/lLGrqyLh3XKuLyUuTzVvNGcQpmsiJeU2k0WTuy1xI/5SL11esY4BWmFSEh
	 Pp6NkreGIF+II1bMsT4wbVc8owJHIDpn2KbzfYuSvU1pxUyDDeM8QPVi47nQ4JkIT5ZB1
	 4Z42D2x3inCaxNj1XYI3xepbg8X7QRk7w8I4DZo92yMp9wbxob/MfCWqxER9zM6/pn1hu
	 vxke/wZ3HQRcl3kYMun89KqZ39SCUcEK99Pr/jzaskzvAaObEKc0s4isQYq6FjIBEeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337014;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=S45EXVRDl/BWHP5XBRc8qs51eWBN9sssHjaNKQMWrxE=;
	b=EolZeYYe2O/WmmOq+6bq0tBCSSN2JuFXO+RC0qMYcJXRCncyUCbkUbeai1RuMNc+GTXP
	 l0trIkmsqAayoKu7p5OIrZC2vOxv4JOX91rpILqiTAtvwnstdcmA8B8NHZl8vd/wV4IvV
	 fj8PyfhWVz/umBk1RLk0bhFDLS/SGbGvhj9iEi9KtTFkvNDVB63PkXbUBnD2Lxop9zd7g
	 qcAEE/NDtlCzC+dHXfmF543cotdaedZ9xi7kPunACOwUltZJ2pdWj0Pm5cnA6eyHprzPO
	 f5JoIucKRAPukUUPFI8Ye8Kjqhvo86GpNuuoeWQALGAy2ndjMs5bXLoFX5Zd1qApf3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G/I5Rwai";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FED606A322;
	Thu,  3 Dec 2026 22:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/I5Rwai
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B1EF1F000C2;
	Thu,  3 Dec 2026 22:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796337013;
	bh=S45EXVRDl/BWHP5XBRc8qs51eWBN9sssHjaNKQMWrxE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=G/I5Rwaia55ftK1bNOjIj40uwNgRGtfr0AmLv8Be2U/L/2rP5qnDLTBMBsEtp0oy1
	 vp65BAA39t2XnKbyavcng0aKnFbFxpbVIisez9FzFHDsGu2GcZ6cRDTlBsfxeoW2S4
	 HIIg4C5VODPo4WjvrSckAba0OwnpKsLA7A78l/5XeK4TIIAi745LbgVIA6XgKIbsKV
	 q3b35uhz7lIf44JKEMVSzISbLZxNuSb6OFOjdIpvkI6fX2aifKbhVF9gxZ6oTst3oZ
	 aGbecZx6xCamJSMFDH0JQmMRlrPKpXvh7BLGzSTvFSPEvRJUt5qzEJJvSFe7Uwh7Di
	 JXgTUSX5ODejA==
Message-ID: <db94e266-467e-41a9-bad7-1b541641ac1d@kernel.org>
Date: Thu, 3 Dec 2026 16:30:12 -0600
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
Subject: Re: [Bug 222253] New: Dell PowerEdge R730 resets at boot since v6.15:
 failed disabled ROM BARs trigger PCI realloc, I350 moved
Content-Language: en-US
To: Kameron Markham <kameron.markham@gmail.com>
Cc: regressions@leemhuis.info, Linux PCI <linux-pci@vger.kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 regressions@lists.linux.dev,
 Mika Westerberg <mika.westerberg@linux.intel.com>, bjorn@helgaas.com
References: <bug-222253-41252@https.bugzilla.kernel.org/>
 <CABhMZUVJjeNUwp_yT3kkyk1U+0MNw0_qF=RU39keKnypd9T2YQ@mail.gmail.com>
 <CACpBZmVWnoRCRmvLBTQ2T94NG5Vbyw6wkg5g3crbg1MgpSS6dA@mail.gmail.com>
 <CACpBZmXvVzT+9xS72akJm1vxHVO33z0E5f+FRpuvW1qovH9ktQ@mail.gmail.com>
 <0ec60b70-1140-4028-82fa-664463efa6d8@kernel.org>
 <CACpBZmVZOZ8aP8GXTGbk2mNqPaL37wgviUHQ9n8WX5RRiGRasg@mail.gmail.com>
 <723687f0-969a-45b0-83fc-fbfceca4e451@kernel.org>
 <CACpBZmUnb_ZV0WxnwwWhfkkv+JcSfNuz8=OGcrcANHPkA4cOng@mail.gmail.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <CACpBZmUnb_ZV0WxnwwWhfkkv+JcSfNuz8=OGcrcANHPkA4cOng@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 16:28, Kameron Markham wrote:
> On 12/3/26, Mario Limonciello wrote:
>> Another one to add to the list that Ilpo's patch series fixes. I still
>> do feel that Ilpo's series + the revert is the right direction.
> 
> Hi Mario,
> 
> I don't think the series fixes this one; it moves the window away from
> the hidden range by a tie-break that happens to go the right way on this
> box. With a different alignment the same branch still lands on it and
> the platform resets. Details below, all on the same R730, SR-IOV Global
> Enable disabled, legacy BIOS boot, superm1/genoa-mess (35c9c60ea8c1).
> 
> The free space for the I350 root port window is
> [mem 0x92103000-0xc7fdffff]. Its first 1 MB-aligned address,
> 0x92200000, is the BIOS-hidden PCH thermal BAR (D31:F6 TBARB), which
> nothing reserves. The new placement compares the two edges:
> 
>    pci 0000:00:1c.4: [mem 0x92200000-0x924fffff]: candidate 0 free
> space size=35ae0000 natural_size=20000000 max_align=20000000
> left_align=100000
>    pci 0000:00:1c.4: [mem 0xc7c00000-0xc7efffff]: candidate 2 free
> space size=35afd000 natural_size=20000000 max_align=20000000
> left_align=1000
>    pci 0000:00:1c.4: [mem 0xc7c00000-0xc7efffff]: candidate 2 selected
> (free space [mem 0x92103000-0xc7fdffff]), size: 300000 + 0, align:
> 100000
> 
> The right edge wins only because it wastes 0xe0000 of alignment slack
> against 0xfd000 at the left edge, a 0x1d000 difference. A 2 MB-aligned
> window wastes 0x1e0000 at the right edge, so the left edge should win.
> I tested that with an alignment override that the series explicitly
> honors ("PCI: Honor alignment overrides"):
> 
>    pci=resource_alignment=21@pci:8086:1521
> 
> and the branch puts the window and the I350 BAR on the hidden range:
> 
>    pci 0000:00:1c.4: [mem 0x92200000-0x92dfffff]: candidate 0 selected
> (free space [mem 0x92103000-0xc7fdffff]), size: c00000 + 0, align:
> 200000
>    pci 0000:00:1c.4: bridge window [mem 0x92200000-0x92dfffff]: assigned
>    pci 0000:07:00.0: BAR 0 [mem 0x92200000-0x923fffff]: assigned
> 
> With igb blocked, /proc/iomem shows 0000:07:00.0 at 92200000-923fffff
> on top of the TBAR. With igb enabled, the platform resets when igb
> probes, the same failure as v7.4-rc2.
> 
> The same command line on the branch plus a quirk that reserves the
> hidden TBAR boots normally:
> 
>    pci 0000:00:1f.0: reserved PCH thermal TBARB (BIOS-hidden) [mem
> 0x92200000-0x92200fff]
>    pci 0000:00:1c.4: [mem 0xc7200000-0xc7dfffff]: candidate 2 selected
> (free space [mem 0x92201000-0xc7ffbfff]), size: c00000 + 0, align:
> 200000
>    igb 0000:07:00.0: eth0: (PCIe:5.0Gb/s:Width x2) 24:6e:96:04:04:dc
> 
> Without the override the branch did not land on the TBAR in any of the
> other cases I tried (SR-IOV on and off; plain, pci=realloc,
> pci=hpmemsize=64M; and removing and rescanning the root port and the
> I350 at runtime). But in every one of them the TBAR is the first
> aligned address of the free space, so whether it gets used depends on
> the alignment slack at the two edges, i.e. on the window's alignment
> and on where the firmware's last allocation happens to end.
> 
> So I think the series is fine for what it addresses, but this machine
> also needs the hidden range reserved. The quirk is about 200 lines in
> arch/x86/pci/fixup.c: on the Wellsburg LPC it briefly clears FD.TTD,
> reads TBARB from D31:F6, restores FD and reserves that range. I can
> post it as an RFC on top of the series if you and Ilpo agree that this
> is the right place for it.

Right - but my point was that it fixes the reset you were seeing by 
arranging resources better.

Please draft your proposed quirk for sharing and we can potentially roll 
it into Ilpo's series.
