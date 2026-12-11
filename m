Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992550;
	b=mRLdSsbcgsPZNRHe5sOJcLI8mGJ4kVo/CLHSqvmRVaGbeLEenxuSfb0h+IGrIzYNkquV
	 DJc8/ucfHyZO9IfFpsfwrTP8A4YbyfK7oP4vy4njhCleWqh9HllnUxRBmzQgZ/X6l69wv
	 1EOYpRCMMs210I6ifefpczasiS35rUdkdtVGIGiGCqcH2X8dFzq0UIsHnvVldaRw/00vr
	 iEamyBkyodWI1K4Otjy63ClQD9WxVa8BsS0AiQyrrDVv0dXCJ29+aNanEbe+cFec5MZfa
	 tmZF0YfQawNmWITxaY1S0oCTPd8ttyXHhlcISLftA0nUD8790wJbJKoMKTyhZqkKemg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992550;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ahi5ge7zGWM8pqXr65VBFZcB3Fu9mGStY8bwqB2wL9c=;
	b=WMwKv5lkjEfCnofIfQb02Gt1DoV46HRlqZlBeNWsqdYyE2wY8ubMQW6AJhctnFpihNab
	 dm2UJmyrTSXzL843lxOaQpeDpcTh/5AnFbR6H42W1bTOG96yWZ3swsUiHbE5ADjurmfvs
	 VEn8jUJpV0A7RgI4Cfs8f9DYitRig9dBel+NlpBgg4Ds53zIZ2CKMJ6/d5DL3eyx3fDq7
	 Y5oEGbu1ooD+HkbymOgQQuHqnm48HhY1d3t170a/9bFBvOilfWaOO3masDNB6/z3zWjVC
	 NDNNvGeIQbsaEZFT2Um7lO9np0eS7RozcfRb5UcGM6u8e3eHhgX0/6XBYx44fg0Ml9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75BA2606A6AF;
	Fri, 11 Dec 2026 12:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75BA2606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 12A5F10045D; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id EA4DFC1162; Fri, 11 Dec 2026 12:55:41 +0100 (CET)
Date: Fri, 11 Dec 2026 12:55:41 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Subject: Re: [PATCH v3 14/30] MIPS: SGI-IP27: pick the bridge DMA address
 form by mask
Message-ID: <axvkvROyt2m6TW4g@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <0382ee824325dddf051cdd3b7e413903f3ebd37b.1796598827.git.kaloz@kernel.org>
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
In-Reply-To: <0382ee824325dddf051cdd3b7e413903f3ebd37b.1796598827.git.kaloz@kernel.org>

On Mon, Dec 07, 2026 at 12:39:28PM +0100, Imre Kaloz wrote:
> A device with a 64-bit mask gets the 64-bit direct-mapped DMA form,
> which on XBridge and PIC needs bit 55; without it DMA buffers keep
> stale data. Only ip27-xtalk.c flags XBridge and PIC. Outside PCI-X
> mode, narrower devices behind any bridge use the 2GB 32-bit window,
> with SWIOTLB bouncing buffers above it and ZONE_DMA32 serving coherent
> ones.
> 
> The 64MB bounce pool comes from node 0 whenever DRAM passes 2GB. A
> later patch flags PIC.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/Kconfig                          |  3 +
>  arch/mips/include/asm/pci/bridge.h         |  7 ++
>  arch/mips/pci/pci-xtalk-bridge.c           | 96 +++++++++++++++++++++-
>  arch/mips/sgi-ip27/ip27-memory.c           | 18 ++++
>  arch/mips/sgi-ip27/ip27-xtalk.c            | 15 +++-
>  include/linux/pci_ids.h                    |  1 +
>  include/linux/platform_data/xtalk-bridge.h |  2 +
>  7 files changed, 137 insertions(+), 5 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
