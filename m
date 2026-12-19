Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689952;
	b=nYHleWpRVoMf+ScojeCm4bvbZ3mAZPDlQxtiVcpv4mhbilRTLAf+/w/Bjxol43U5oYbl
	 8cTvb/74ArWFFZK4mxaSYoCMdGzG+8ksEVOOX5tyW2mTg7T4jd0szoaqc0p9XadLpgxqC
	 JQKbgA8X22crhz9DQ2ikaRLzMQBTSrKs4+naKQsFuTs2Gq3fjCywRGGLvg5LZ0QVJuXsf
	 htYI3pgKXBFRo/T1kuQH2W9A1vgPakNjbdZCj3fgbu7O5K8SQ0EIWloPh2whGIDhT6k6d
	 Iu/Y1D67k3YY9nYI+oAZIcKuBfMI0/7ctahi1C8gXgwcxLaUPtaxeCDpG6/rSb+nHUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689952;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=k28YD1jKtyQtKoS5u6RjNm7qZMsicjPr9QAa+fKL/hg=;
	b=Zutf5IhW/KcdwUVn1ZsWRypVDMxgttJN5vps0+53CozqIQbAqNzJo21Cn1U8R5jtHYDw
	 BfW5QraXvIXfJyMGPNKUQbDE8zLJcYYUFqqyrKef77J2DZNFNlUTkzmpUW23rNZPG4l6E
	 cCwvdoXyz0M2hZvP8MvNRullb+eUvjVw7sJHr+K7QQDGvxOIp8RtVv3mXL2H8KL7o1nfd
	 5/0ue+1anZNlvrQCYlpYxXQ6OUWVuYbG0GjNp/EQUs94GXGyOQoh7eYnZ5mkVEnTb898S
	 QHTZbDD5feqL+1hzfpw3VKPsGI/GoW4XgxfN90SdLg9xY/EmupBGTbUJbbN7nDmF6Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 514C5606A68E;
	Sat, 19 Dec 2026 14:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 514C5606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 7061A10045A; Sat, 19 Dec 2026 15:19:01 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 369F4C0EA2; Sat, 19 Dec 2026 15:12:49 +0100 (CET)
Date: Sat, 19 Dec 2026 15:12:49 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Sasha Levin <sashal@kernel.org>
Cc: Imre Kaloz <kaloz@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Mark Brown <broonie@kernel.org>, linux-mips@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-next@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MIPS: PCI: xtalk-bridge: use
 pci_assign_unassigned_bus_resources()
Message-ID: <ayaQ4fzGSj83y7L-@alpha.franken.de>
References: <20261208182024.3355014-1-sashal@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208182024.3355014-1-sashal@kernel.org>

On Tue, Dec 08, 2026 at 01:20:24PM -0500, Sasha Levin wrote:
> Commit 2a132cd3f0ca ("PCI: Remove pci_bus_assign_resources()") in the
> pci tree removes pci_bus_assign_resources(), after converting the
> callers that tree has. Commit 258a9415889d ("MIPS: PCI: xtalk-bridge:
> assign slots the PROM leaves unconfigured") added a new caller in the
> mips tree, so the driver no longer builds once the two trees are merged,
> as in linux-next:
> 
>   arch/mips/pci/pci-xtalk-bridge.c:701:2: error: call to undeclared function 'pci_bus_assign_resources'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
> 
> Call pci_assign_unassigned_bus_resources() instead, as the pci tree did
> for ftpci100 and Dino. It also sizes the windows of any bridges on that
> bus first, which does nothing when there are none.
> 
> Fixes: 258a9415889d ("MIPS: PCI: xtalk-bridge: assign slots the PROM leaves unconfigured")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
> Build tested only (ip27_defconfig and ip30_defconfig, clang), I have no
> SGI hardware to boot it on. pci_assign_unassigned_bus_resources() is
> already in mainline, so this can go in through the mips tree by itself.
> 
>  arch/mips/pci/pci-xtalk-bridge.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/mips/pci/pci-xtalk-bridge.c b/arch/mips/pci/pci-xtalk-bridge.c
> index 8270073444933..1c5d7b10ff9db 100644
> --- a/arch/mips/pci/pci-xtalk-bridge.c
> +++ b/arch/mips/pci/pci-xtalk-bridge.c
> @@ -698,7 +698,7 @@ static void bridge_setup_ppb(struct pci_dev *ppb,
>  	pci_write_config_dword(ppb, PCI_PREF_BASE_UPPER32, 0);
>  	pci_write_config_dword(ppb, PCI_PREF_LIMIT_UPPER32, 0);
>  
> -	pci_bus_assign_resources(ppb->subordinate);
> +	pci_assign_unassigned_bus_resources(ppb->subordinate);
>  }
>  
>  /* Map devio window @win, at its own address, in memory or I/O space. */
> 
> base-commit: da9099470a6f50142bdeecec6cd8922e58286fa3
> -- 
> 2.53.0

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
