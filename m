Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031080;
	b=N0ZXHtkKo6hsVLLo8XnN66qjkC5v69FDauuYR1u1BVSHaNt0gbLdI0mGMY0LYGWDEkt5
	 q9QEHyF9d4ifbiDqcyR3LOdnTtnLDwvfJ/04LblhjHhAh0HpbzqdlkYTkui84LtoNuHZJ
	 CugyMUXozMNJJXwL+PRh3YMP/e++56jR8C+MdcDxM+iP3BDiJaseNlfbBNj7rjFSyrG7S
	 8DvJcs3zWi9mHyiUo6/8vqQm9CEdJSDlSqVnil1/0Z6Q+EPFcN9WPwDIUIe95TPk8DD4W
	 4V9xx9SMxf7HuHYnHaBW99t+vPr4R+BzE5F0QKShOQ+EC1gIou/MtnYgip88DEf9uhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031080;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=6Zk8Qf+1K4paCUy+0wchUrTjm/rGHadIVN6nqf9yW3M=;
	b=PJu/x//Rf0XThY3U/krqrwtyFHOTgWgIe1CDHbhRo+lNfRLJGHrMWN18uILwb4UMcoxF
	 F30TVbY9tecfaHKSfcCvpeKDz6Xzc3XVYi0Z3yFdeRtyBAfCNkGHHsv8akG+p8Hb14LDp
	 MOvZgbdMWVxP0lSwL7H7YGMOAeS7mwPXOcH0JjD9jxzaA7pqoWBBB9T/FlY+EMjVbds3a
	 TVWbAIKbqDiSqDBK1LiKxLGTo0Xv/SeKm0RwyJJApnJnci40yx3OvnkK98cqWVm4+nHf4
	 ILrL1aLu7n0nRioN6eecqbqRJfKamE4j62QzwVqCP4J86r2jUFbzJgKka+rt6Wkb+og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtc6BXK4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3945606A31A;
	Wed, 23 Dec 2026 13:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtc6BXK4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F44C1F000D9;
	Wed, 23 Dec 2026 13:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798031079;
	bh=6Zk8Qf+1K4paCUy+0wchUrTjm/rGHadIVN6nqf9yW3M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jtc6BXK4JheijxtCHWHTGAsgSlfjeQdk1MCdTcqaU/0gQT2FYVsek1EPAfofjBRcU
	 cuo0akKcJQDs47ZwhVTsmjcEdf6iI1NpAMuHdNkTL+YVnm+Xjxuf9ltBfyuvDz2DSk
	 TjKQhUrraJrrFLmAtqodNzCnqKlNQzOW1w0sgzRNPvb93p3F9z7L6zTTD+rf+SsA/V
	 lfyLJkhbwk5SwfgoQZngAqBSuiQPSWBE/brxBrjE0OvMnk2a1Pgz5LEagFCth7Q1oh
	 c+YvDz0rC03KwsVdlePlGq9Mo6QX3Ua8YJDXwRdJp29CuvgfpjyZ70wKXyGNzA4+ps
	 juM4xjaF7yDgA==
Message-ID: <c8c5fbd0-f049-4259-84c0-b96360f19ff4@kernel.org>
Date: Wed, 23 Dec 2026 07:04:37 -0600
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
Subject: Re: [PATCH 2/3] PCI/portdrv: Allow quirks to disable native PME per
 device
To: Priyank Rathod <rathodpriyank@google.com>,
 Mario Limonciello <mario.limonciello@amd.com>
Cc: Mika Westerberg <westeri@kernel.org>, Bjorn Helgaas
 <bhelgaas@google.com>, Andreas Noever <andreas.noever@gmail.com>,
 Yehezkel Bernat <YehezkelShB@gmail.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, linux-usb@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
 "S, Sanath" <Sanath.S@amd.com>,
 "Natikar, Basavaraj" <Basavaraj.Natikar@amd.com>
References: <20261222-amd-usb4-rp-no-msi-v1-0-2edac94e0a1d@amd.com>
 <20261222-amd-usb4-rp-no-msi-v1-2-2edac94e0a1d@amd.com>
 <20261222201910.464524-1-rathodpriyank@google.com>
Content-Language: en-US
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261222201910.464524-1-rathodpriyank@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/22/26 2:19 PM, Priyank Rathod wrote:
> Hey Mario,
> 
> Since the UR/DPC issue happens while the Root Port is in D3hot,
> disabling native PME permanently also drops in-band PM_PME from
> downstream tunneled devices whenever the Root Port stays in D0.
> 
> Also, get_port_device_capability() clears PMEIE without clearing
> PCI_EXP_RTSTA_PME, and neither runtime resume nor pci_acpi_wake_dev()
> clears it either, which can break ACPI runtime wakeup. Clearing pme_poll
> would also avoid 1s polling in D3hot before the first ACPI wake.
> 
> Thanks,
> Priyank

Thanks for the feedback, I'll spin to take this into account.
