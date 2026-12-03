Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331918;
	b=dPUGrvzMgG7gy59TDX9I3xbhVNJFehKXtfTOVZt7ld+USGMV00W1nd+00esYFS/xIBvN
	 oWe+j82iPzBnj2tNY7M09F9ptpbUk7pDRuzyZYsKtMC6UBjcTiBnQEkrGpDHgAE+HwWlF
	 EqWj3fHs+Jz8NIx8hd28V9sYQkPzwMaR8B/prJjOAMNBR3xGwFo0bl5cSZt89Z4nwRKyJ
	 gV6WLgekDbSVa2cltrcYUL0/QI14r6puRLJhbEwASNKtduSSHf2Bc82WNqp0QVRNyReQC
	 xeR7WvYr779WKA8c85Lrn6Nv2L9aQMU+qLP5kxVEimgCFI+0P0/zuCCNAw0iOgBRc/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331918;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=TFpi35vIIzVwGy+WTMnF4ENs5lXaVxUHOZ8EhCiHBes=;
	b=DUFuPAITKwdOGr7IquzucRRWfJTyjAvIxxa0caRcYu4pKM1ww++IIs3nU9Vlj/wg5/gD
	 KLW1WzLyf8r4cLJN+8aB4nVrFyEfYXokC/8ljzFXfijh+ov+F43X/QsXkdlpSROzM7eMP
	 g4ckDPpUYbSNgPeZSZe6y0IfAxnf6kh/EdQ4PLhEcu8odOjnDgy2i0fogEOTmj4cCnSO7
	 GwNugNN6tlGmjSlg576I40OiEASZdni3wzy8yp84QfmTtv9g6sXJBt7J2qNqic8NWM8K8
	 FoBBIuQnt4rKR/DQecgT09Lst/8Od28mKkj5BR4rYwhNZXx1EAHFLwXjFPoGha0LufQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I94RFnIf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE611606A322;
	Thu,  3 Dec 2026 21:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I94RFnIf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8D661F0092B;
	Thu,  3 Dec 2026 21:05:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331918;
	bh=TFpi35vIIzVwGy+WTMnF4ENs5lXaVxUHOZ8EhCiHBes=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=I94RFnIfO5q/3mEWwt77ZjAL63nDKp5Yg+YzdD8nDEfXW3gqxj1WKKBm+dKMSYSQ8
	 l9obhLzBgQ8lH4CMpJ3XwlxFPSn8ggUkTHTA1rGbOI/jnfswku/CIrKa1ROAo/hF7u
	 TrZc2GMlWMLZY2Memys3GkfV8sLNxSqt5BMOqsEDLIAsmbd7guY9Fs6+vNYXoM4k4O
	 I6rpA+pZYn/b7ZXRfcQBYArG15kJoHNPHN6wjTATjLwfC3sdbvoK2ONwbDS/G3R+U6
	 oJEieN5sbLZ7sxSQ0rakjc8gxgh+I9WpfS3aLCIqaii5zq4UzKL1wXQ6Eu4/GjF5MI
	 pANPVbvxO6AzQ==
Message-ID: <723687f0-969a-45b0-83fc-fbfceca4e451@kernel.org>
Date: Thu, 3 Dec 2026 15:05:17 -0600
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
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <CACpBZmVZOZ8aP8GXTGbk2mNqPaL37wgviUHQ9n8WX5RRiGRasg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 14:54, Kameron Markham wrote:
> On 12/3/26 11:22, Mario Limonciello wrote:
>> Can you please test this branch?
>>
>> https://git.kernel.org/pub/scm/linux/kernel/git/superm1/linux.git/log/?h=superm1/genoa-mess
> 
> Hi Mario,
> 
> Thanks. I tested it on the Dell R730 from bug 222253, with SR-IOV Global
> Enable disabled in BIOS (the failing configuration). The machine boots in
> legacy BIOS mode, so the E820/EFI part of the branch does not apply here.
> All kernels were built from the same config and booted from PXE with the
> serial console captured.
> 
> 1. v7.4-rc2: the original issue exists. The second assignment pass moves
>     the I350's root port window onto the hidden PCH thermal BAR, and the
>     platform resets when igb probes:
> 
>    PCI: No. 2 try to assign unassigned res
>    pci 0000:00:1c.4: bridge window [mem 0x91a00000-0x91bfffff]: releasing
>    pci 0000:00:1c.4: bridge window [mem 0x92200000-0x924fffff]: assigned
>    pci 0000:07:00.0: BAR 0 [mem 0x92200000-0x9227ffff]: assigned
> 
> 2. superm1/genoa-mess (35c9c60ea8c1): it boots, igb comes up and the link
>     is up. The second pass still runs, but the new edge placement puts the
>     window at the other end of the free range:
> 
>    PCI: No. 2 try to assign unassigned res
>    pci 0000:00:1c.4: bridge window [mem 0x91a00000-0x91bfffff]: releasing
>    pci 0000:00:1c.4: bridge window [mem 0xc7c00000-0xc7efffff]: assigned
>    pci 0000:07:00.0: BAR 0 [mem 0xc7e80000-0xc7efffff]: assigned
> 
> 3. Not needed, since the branch boots.
> 
> One caveat: the branch avoids the conflict by placement, not by knowing
> about the hidden range. Its debug output still evaluates 0x92200000 as
> the first candidate for that window:
> 
>    pci 0000:00:1c.4: [mem 0x92200000-0x924fffff]: candidate 0 free
> space size=35ae0000 natural_size=20000000 max_align=20000000
> left_align=100000
> 
> The 4 KiB at 0x92200000 is decoded by the BIOS-hidden PCH thermal
> function (D31:F6, TBARB at config 0x40), and nothing reserves it, so a
> different layout could still put a BAR there. A small early PCI quirk
> that unhides D31:F6 on Wellsburg, reads TBARB, hides it again and
> reserves that range also boots on top of this branch:
> 
>    pci 0000:00:1f.0: reserved PCH thermal TBARB (BIOS-hidden) [mem
> 0x92200000-0x92200fff]
> 
> I can post it as an RFC if that would be useful.
> 
> Tested-by: Kameron Markham <kameron.markham@gmail.com>
> 
> Thanks,
> Kameron
> 
> ---
> Note on tools: I used an AI assistant to help build the kernels, run the
> boots and summarize the serial logs. I reviewed the logs quoted above
> myself. Full logs are available on request or can be attached to bug 222253.

Thanks.

Ilpo, Bjorn,

Another one to add to the list that Ilpo's patch series fixes.  I still 
do feel that Ilpo's series + the revert is the right direction.
