Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325771;
	b=GqhP5DVmY9MJJJ2gOb9HHRvctsSqdYh0z7nNEv2FR9FfI0dGGXVtgEG7kgaUcTi3DRUW
	 pG11RlyyHCVQV/ocwm2Sq88EHzmtEbnD/1kJCGM0fGK8GYKSeYmDxQoV9Mln5EOMkvCN/
	 a5P92g7Y+nzQq8JSA+TjBknUqkWsQyqnpuMfTO5RhUyRrOYTXAiUnqx64ZbqEBUV2qIpU
	 YgLJfm+jsGh0cvSzAKQrKTV/4gnA2n9E5bhXms2SFohMYKpW1npwIh4X+nFw8GBFOJvjV
	 IOkNrxP2IKIAaUTPON2TkhLB5SQxwria/vmMwVtl8CtheP/xG84qPm/q9kvQ5PJ78Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325771;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=sD/Lw4Z/PD0UKwNgRnsFoRk+16kZ8D9UFGd54LfTlpo=;
	b=SpKfk+qKw/0bbb2cKEtxFs2illZO2tgZyKHGyp6yVCQlDEzMGL/InApww02WLT5or0i2
	 N6YE+th2fVjGha5J2N/MZWN/kzBnHgins0pvZyA/nSEKg1dziXIHXnCR17mit7yBIr/Xf
	 O/8d2tF75D1k/4POCAKpJowo4RMfbmaWI4eK6unLVvnRX5ctMZET5FV0rI0i7BI23jN3s
	 6QiL32vtY6xTQN/HZugv5Sc5wIgcRh/Pi4mjSWTc/+/BprKlIZYm8pX3uBjAR7N/CeG+S
	 BRsOOMZC6U4biCDzBF8Rtj4gsPCkbxWJWpF78heZ6PE3gEGLaIBk9lSR3ndYp4oGlKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuopX2pZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A559D606A33A;
	Thu,  3 Dec 2026 19:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuopX2pZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DADC01F00933;
	Thu,  3 Dec 2026 19:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325771;
	bh=sD/Lw4Z/PD0UKwNgRnsFoRk+16kZ8D9UFGd54LfTlpo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=PuopX2pZqw0mSxS/y9JjH/ss4O6Q/VL+JodBASr46Cc2ZCL+Ve5Kn2mUmpBLSJOPt
	 5lEaGHwHOjfIoP/idakmvOV4iKbKjLxEHYYrpx8mqhVU73l3FuiU5JlWgutL3t8x+4
	 LHM3NE3gD295mFvmHhG41472faeDz46GEPq+ILYSvPLosjFNjC1cGzEOqy7i6Azhli
	 EsFrBxa6Qe4BXOj43hjsfXwfK3tCkH2DWgZE8KgxrmjfTxamwHnLZ1DetLIA/5XPGy
	 s0TClFrqh/F5NDoa+5NBLA1DIBO5vINBcA197DRtCuUbS3LUFSDRIAQdare+6vbcNx
	 y5Y3bsujCgzPQ==
Message-ID: <0ec60b70-1140-4028-82fa-664463efa6d8@kernel.org>
Date: Thu, 3 Dec 2026 13:22:50 -0600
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
To: Kameron Markham <kameron.markham@gmail.com>, regressions@leemhuis.info
Cc: Linux PCI <linux-pci@vger.kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 regressions@lists.linux.dev,
 Mika Westerberg <mika.westerberg@linux.intel.com>, bjorn@helgaas.com
References: <bug-222253-41252@https.bugzilla.kernel.org/>
 <CABhMZUVJjeNUwp_yT3kkyk1U+0MNw0_qF=RU39keKnypd9T2YQ@mail.gmail.com>
 <CACpBZmVWnoRCRmvLBTQ2T94NG5Vbyw6wkg5g3crbg1MgpSS6dA@mail.gmail.com>
 <CACpBZmXvVzT+9xS72akJm1vxHVO33z0E5f+FRpuvW1qovH9ktQ@mail.gmail.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <CACpBZmXvVzT+9xS72akJm1vxHVO33z0E5f+FRpuvW1qovH9ktQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 13:11, Kameron Markham wrote:
> Hi Thorsten,
> 
> I'm following up on Bug 222253, the Dell R730 boot regression
> between v6.14 and v6.15. Reserving the conflicting 4 KiB range
> let stock v6.17 boot on my R730, but the address varies with
> the firmware layout. I withdrew my original ROM BAR patch.
> 
> There are similar boot-reset reports on two other Dell 13G
> models: an XC730xd that resets when igb probes the I350 [1],
> and an R630 that logs a machine check on 6.17 [2]. I haven't
> verified the same underlying conflict on those machines.
> 
> Could you confirm whether this is still being tracked and
> point me to whoever should review a platform-specific fix
> for the suspected hidden thermal BAR conflict?
> 
> https://bugzilla.kernel.org/show_bug.cgi?id=222253
> 
> [1] https://forum.proxmox.com/threads/186063/
> [2] https://forum.proxmox.com/threads/177201/
> 
> Thanks,
> Kameron

Can you please test this branch?

https://git.kernel.org/pub/scm/linux/kernel/git/superm1/linux.git/log/?h=superm1/genoa-mess

Background is here:

https://lore.kernel.org/linux-pci/20261110-superm1-genoa-mess-v1-0-bdcb3a6f2463@kernel.org/


Thanks,
