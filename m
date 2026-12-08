Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.247.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720676;
	b=urY8FHMf88eY3f1n+fT388fbSc9tjZuoxyCq7DvHOc/GvMCk9ea7o25EyddD7PJogeBf
	 OES7g0VgV9+pP5yHvXAw67XXosff77o8+9G3v6jcspCt2nWtjX5teHh+3mpz443+Dqssl
	 XL+UBjIibuFRlry3+xsmkk8ZreOMCHwylHYmHUQPFQ+knk0dAMtigtsPFq93KX86YGMFg
	 Z6DBRulJO/P9We1tPLNQ95cCVEEP901NRTZU3TZNkzLLGwSShiRpnK7a2c+djBaiuYtJ6
	 hiTS7zMhi1jx9nXr+/s5ksr9yNjIIo4Ntm4LMYhk5W8KVXT32MG/P45TKWD4pLvOc8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=y6vhSM6aYYtzjkINAaN6TGd2IvgLKX9mAFpe+GzBqUc=;
	b=S5MJByge8DLyjZg8Ze3b+bEacKrvD8i8LYrlpeYAFT6kW7FL943t3mDJUDVIrvgrNZvx
	 WgImT70hhJ7NNNs4GTo8rkTrT9DN3SlGREdWrguNl7wobMhQ01AT7+EhyKv3R7jZdSt7/
	 ARzdLUlLpZjkLFE1GndD4DwtXoinAtSXpTfCw7yBpPMfhzQKZK3tEWhd50GkLbfByRjoU
	 30sTwuGnMDejl5xDDNeif81spWyopD6XmZiE+MG2VGamFnhUlP0GaqPmrdR4EV35hr32n
	 4pHVgg+DIvAT5QFOuYCdyHymD/D+69KJHD4UBv1b7h2R+8auh7qRRTx+AHQsU96pQCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Su9SpPyh;
	arc=none smtp.remote-ip=46.38.247.119
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [46.38.247.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC629606A32D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 09:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC629606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Su9SpPyh
Received: from mors-relay-8404.netcup.net (localhost [127.0.0.1])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jkChG1k5Lz872Q;
	Tue,  8 Dec 2026 10:04:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796720654;
	bh=B96lET5CyA6T/y+vSgSkPnUxe5ko1xJv8/HfEu+Egho=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Su9SpPyhxiuXUEyGfF1EsOfPPk6pzHmLnbs+mg7mz+5dXgh9T3TZRiMl5JE4wtnuG
	 5wnk3js08I04EB7AaV9H9jCOnP+s81jok3KMIFinvUXQtRD30TR/ZbCHjr7YmWsN6x
	 1NPcRQBB0fIdMc7zwLdZnHSkhsCp5ulgNdW0ohLLZC/0MxTaKZ0fKhAUuOvfyVpk8K
	 8nZaHs9Ds/D6ODBS9GGkPzFcJ5HWW4vQHNGoRsvNYyWpMN1lu3V4vuMeyKmfKhrjjp
	 tqGHy9icXCZc3rLEg2pHOSDNdaHYyTICS9aC2eCsiAQctk3/lo9Llb+vMt0RwNIXB8
	 4HesP+SUGlYgg==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jkChG1120z4yT7;
	Tue,  8 Dec 2026 10:04:14 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jkChF0jkpz8sgW;
	Tue,  8 Dec 2026 10:04:12 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 542A35FA07;
	Tue,  8 Dec 2026 10:04:12 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <5f116c99-8e4d-45dc-bc66-a36b271f9ca5@leemhuis.info>
Date: Tue, 8 Dec 2026 10:03:41 +0100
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
Subject: Re: [REGRESSION] PCI: sibling bridge windows undersized after rescan
 since f909e3ee3ed1 ("Remove old_size limit from bridge window sizing")
To: matt.protacio@pm.me, "linux-pci@vger.kernel.org"
 <linux-pci@vger.kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>
References: 
 <aw593qmbGeozzzeSm1vyhxbK4gXyV-yVyDA8-ZHeKwFbW_VS40s9LwMVMr9NWgJl2uPqVpMegCZPGub7MkswOWo3SfngaHNDj8ayjgHR14o=@pm.me>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: 
 <aw593qmbGeozzzeSm1vyhxbK4gXyV-yVyDA8-ZHeKwFbW_VS40s9LwMVMr9NWgJl2uPqVpMegCZPGub7MkswOWo3SfngaHNDj8ayjgHR14o=@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179672065269.1725670.7685196813906258754@mxe9fb.netcup.net>
X-NC-CID: 5XZWkuR1FVQv6WZ9ZDLVi8PXVkjZoFCFF+8bTHSZ5AiJ+KOypQk=

On 10/25/26 14:51, matt.protacio@pm.me wrote:
> 
> Since v7.0, a remove + rescan of a PCIe switch with four sibling
> downstream ports, each holding a device with a 32G and a 32M 64-bit
> prefetchable BAR, no longer assigns resources to three of the four
> devices. v6.19 and earlier assign all four. I bisected it to:
> 
>   f909e3ee3ed1 ("PCI: Remove old_size limit from bridge window sizing")
> 

Thx for the report. Sorry for the late reply. And note that this is not
my area of expertise, but FWIW:

I wonder if mainline (7.4-rc6) is still affected. And if the following
series from Ilpo (who is slowly working through a bunch of problems in
that area) is fixing things for you, even if none of those patches refer
to the commit you identified as culprit:

PCI: Resource placement algorithm fixes
https://lore.kernel.org/linux-pci/20261106134341.39493-1-ilpo.jarvinen@linux.intel.com/

Ciao, Thorsten

> Hardware
> --------
> - Intel i9-13900K, ASUS PRIME Z790-P WIFI (BIOS 1840)
> - Broadcom PEX88096 switch card (1000:c010) under root port 00:01.1
> - 4x NVIDIA Tesla V100-SXM2-32GB (10de:1db5), one per switch
>   downstream port. Each has BAR0 16M (32-bit non-prefetchable),
>   BAR1 32G (64-bit prefetchable) and BAR3 32M (64-bit prefetchable).
>   No Resizable BAR capability.
> 
> Topology after rescan:
> 
>   00:01.1 root port
>    02:00.0 PEX upstream
>     03:00.0 (pair A)                  03:04.0 (pair B)
>      04:00.0                           08:00.0
>       05:10.0 -> 06:00.0 V100           09:00.0 -> 0a:00.0 V100
>       05:18.0 -> 07:00.0 V100           09:08.0 -> 0b:00.0 V100
> 
> The board firmware hangs at POST if the GPUs are powered at boot, so
> they are powered after boot and hot-added with:
> 
>   echo 1 > /sys/bus/pci/devices/0000:00:01.1/remove
>   echo 1 > /sys/bus/pci/rescan
> 
> Command line: pci=realloc intel_iommu=on iommu=pt. The firmware's
> 64-bit root window is too small and fragmented for this, so the host
> uses an ACPI table override (initrd DSDT upgrade + SSDT) adding a
> second root window, 0x8000000000-0xffffffffff. The problem also
> reproduces in a VM without that override (see "VM reproduction").
> 
> Result on the host
> ------------------
> Prefetchable windows after rescan:
> 
>   bridge     v6.17 (good)                v7.0.14 (bad)
>   00:01.1    6400000000-93ffffffff 192G  6800000000-8807ffffff 128G+128M
>   03:00.0    6400000000-7bffffffff  96G  6800000000-7803ffffff  64G+64M
>   03:04.0    7c00000000-93ffffffff  96G  not assigned
>   05:10.0    6400000000-6fffffffff  48G  6800000000-7001ffffff  32G+32M
>   05:18.0    7000000000-7bffffffff  48G  not assigned
>   09:00.0    7c00000000-87ffffffff  48G  not assigned
>   09:08.0    8800000000-93ffffffff  48G  not assigned
> 
> On v7.0 only 06:00.0 gets BAR1. The other three log:
> 
>   pci 0000:0a:00.0: BAR 1 [mem size 0x800000000 64bit pref]: can't assign; no space
> 
> and the parent ports log:
> 
>   pci 0000:09:00.0: bridge window [mem size 0x802000000 64bit pref]: can't assign; no space
> 
> There is plenty of free root window space when this happens. The
> failure is inside the switch: pair A's window is the plain sum of its
> two children (2 x (32G + 32M)), but after the first child's BAR1 at
> 0x6800000000 and its BAR3 at 0x7000000000, the second child's 32G
> BAR1 needs the next 32G-aligned address, 0x7800000000, which runs
> past the end of the pair window at 0x7803ffffff. Two such siblings
> need about 96G of parent window, not 64G + 64M.
> 
> VM reproduction
> ---------------
> To bisect without rebooting the host, I reproduced it in a QEMU/KVM
> guest (q35, OVMF) with the same shape of topology built from emulated
> switches, and the four V100s passed through with vfio-pci behind it:
> 
>   pcie-root-port -> x3130-upstream -> 2x xio3130-downstream
>     -> each: x3130-upstream -> 2x xio3130-downstream -> V100
> 
> with the guest's 64-bit hole set to 512G (pci-hole64-size). Inside the
> guest, a remove of the root port + rescan gives exactly the host's
> numbers: 48G port windows and 4/4 BAR1 on good kernels; 32G+32M port
> windows, 64G+64M pair windows and 1/4 BAR1 on bad kernels. I can share
> the exact QEMU arguments if that would be a useful test case.
> 
> Release results (Ubuntu mainline builds, plus v7.3 built from stable):
> 
>   v6.17.12  good
>   v6.18     good
>   v6.19     good
>   v7.0      bad
>   v7.0.14   bad
>   v7.1      bad
>   v7.2      bad
>   v7.3-rc3  bad
>   v7.3      bad
> 
> Bisect
> ------
> Between v6.19 and v7.0, limited to drivers/pci, kernel/resource.c,
> include/linux/pci.h and include/linux/ioport.h. 
> The parent of f909e3ee3ed1, 4326ab1806a5, is good; f909e3ee3ed1 is bad.
> 
> # bad: [028ef9c96e96197026887c0f092424679298aae8] Linux 7.0
> # good: [05f7e89ab9731565d8a62e3b5d1ec206485eeb0b] Linux 6.19
>         git bisect start 'v7.0' 'v6.19' '--' 'drivers/pci' 'kernel/resource.c' 'include/linux/pci.h' 'include/linux/ioport.h'
> # bad: [cb3ca564682a0a02a9f95b7b22ad434a7389daaf] Merge branch 'pci/controller/cadence-j721e'
>         git bisect bad cb3ca564682a0a02a9f95b7b22ad434a7389daaf
> # good: [bf37448d9b7793544904ccf21e5844b6ff4af3c0] Merge branch 'pci/pwrctrl'
>         git bisect good bf37448d9b7793544904ccf21e5844b6ff4af3c0
> # bad: [73b4779864b1e6adad015d14047ae63b88ef9c4c] Merge branch 'pci/resource'
>         git bisect bad 73b4779864b1e6adad015d14047ae63b88ef9c4c
> # bad: [9629f71722bb994f4b95088bc37a14f9aeaa5f90] PCI: Log reset and restore of resources
>         git bisect bad 9629f71722bb994f4b95088bc37a14f9aeaa5f90
> # bad: [f909e3ee3ed1a44202f09ac7e637a0f9ec372225] PCI: Remove old_size limit from bridge window sizing
>         git bisect bad f909e3ee3ed1a44202f09ac7e637a0f9ec372225
> # good: [bc75c8e5071120e919beb39e69f0979cccfdf219] PCI: Rewrite bridge window head alignment function
>         git bisect good bc75c8e5071120e919beb39e69f0979cccfdf219
> # good: [4326ab1806a52888d1cd076b9020677703e25545] resource: Increase MAX_IORES_LEVEL to 8
>         git bisect good 4326ab1806a52888d1cd076b9020677703e25545
> # first bad commit: [f909e3ee3ed1a44202f09ac7e637a0f9ec372225] PCI: Remove old_size limit from bridge window sizing
> 
> 
> Notes
> -----
> From the patch discussion, f909e3ee3ed1 fixed Simon Richter's xe BAR
> resize failure (the aligned old size used as a lower bound after
> 3baeae36039a), so I assume a plain revert would bring that back. I
> haven't tested a revert of v7.0 either: it conflicts with later
> changes in setup-bus.c and I didn't want to hand-port it.
> 
> My reading of setup-bus.c, offered as a guess rather than a diagnosis:
> pbus_size_mem() sizes a window as the plain sum of max(r_size, align)
> over its children, while placement in __assign_resources_sorted()
> goes in descending alignment order. When a child window's size is not
> a multiple of its alignment (here 32G + 32M at 32G alignment), the
> next sibling's start has to skip to the next 32G boundary, and the
> plain sum leaves no room for that gap. Before f909e3ee3ed1 the old
> size lower bound seems to have covered it in my case. I couldn't work
> out exactly where the 48G per-port windows on v6.19 come from, so I
> may be missing something.
> 
> I'm happy to test patches, a revert, or debug output on both the host
> and the VM. The VM setup makes it quick to try kernels.
> 
> Thanks,
> 
> Matt

