Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596579;
	b=RyL140hOBzgHmGGdPQMMrakmJgBY7SoLzUAlorx8TPxPWHtwZt5ks7ff01kM8ZHm5wrj
	 3N5dz4Nba1hxDS1HWR8TLzzGGTBki4sXb79c3m0gzrJAqt1NuVT0iT9gSpsWkCAN6Umb3
	 2Hy4uQ6lPCTjmG4xDlgtKquMo/FCa7TzUw2ahD/T4Au4Ma7Z3xdSQDDiitp0vlilzSXJX
	 RJ7OZuoTDF2hNWPg8DQdECVnDDCdr7Nd3gnzUO5YiU5oQl+kBDdtN06yQcJcr0lFHgyaO
	 IsF9qIihjxxFNAgF+dIt3MCyySdxtwGDEQyJ2oqxack7T6+hi2oCUtCWxH+I8AjY+eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596579;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FGFE/YohC863fafislrbhnFI/GBCaWX5bOiPHm5ogpI=;
	b=PM8nMVKOtowNleJEqvpmIsh6ocgRmcxcG/D2fo+UbuPxgxHMV9ArHgeYws0t/HjmgoDs
	 a8IzSwdbucZrbnE9UVbDDPCRE4mdLUoqw5AfDTvvdrpary8bfYZKOeglCWPfVhryEXuTq
	 PYtmws10PszH8kzKZd+X3n/JBsL3zGt4I7cNypPq1hH9V6X8WI41uXiZq+/fQyrRxvH7g
	 GyUUcDCKtHugtHJG66J+laxQM/0UJ+W47csJfucCtpNcR17OXGhHC+8vYoWvIf4936eoG
	 HKfb1Gc8r3AHURQKP8QJ9IYxrhtPc3DU9jMLeNy/TkY44jck/mH9Bv8Q2T3sqtROGzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTloPzDM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719F3606A330;
	Sun,  6 Dec 2026 22:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTloPzDM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7C8E1F00A10;
	Sun,  6 Dec 2026 22:36:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596579;
	bh=FGFE/YohC863fafislrbhnFI/GBCaWX5bOiPHm5ogpI=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=fTloPzDM52xOtse+JR0sxNFJ3YfrI7Wtw0oDz2ioTLDoTvkb0Qt8paxp+M9vifb4h
	 A7PVLwz2DBnbGaN3MLV5507OKiC7zv21mMvmLT38izn9JlpgboXuDKdCyIeCEWLVjF
	 /ZRuwbSLaWT3T4iEaPINkpKfjoDVgKfGJcE8n4+zAA/Voz+WH07fn5+rS0UoGHJhvC
	 NSlfX4Qe6gNcLsSloCMNdnEbLLwouVnnikja2z+a12s3VFcJXBZct7ffSbjPwZWofv
	 EgMP8Pf2WTE1IkHuwrWbE0Xz2J/yZkK7HsMMrAqs4YqSOsWzwXPryh1YLQTO7S8qaw
	 D3wnkFPNT5v5Q==
Date: Sun, 6 Dec 2026 16:36:17 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Mario Limonciello <superm1@kernel.org>
Cc: Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	Maciej Grochowski <Maciej.Grochowski@sony.com>,
	Geramy Loveless <gloveless@jqluv.com>,
	Eric Auger <eauger@redhat.com>,
	Alexey Fomenko <alexey.fomenko@intel.com>,
	Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
	Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kw@linux.com>,
	Mesih Kilinc <Mesih.Kilinc@sony.com>,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v5 00/14] PCI: Resource placement algorithm fixes
Message-ID: <20261206223617.GA1279306@bhelgaas>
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
In-Reply-To: <47e6cb2d-f84c-4aef-b658-7dac5e046434@kernel.org>

On Tue, Nov 10, 2026 at 02:06:30PM -0600, Mario Limonciello wrote:
> > 
> > The regression is the same genoa iomem blackhole we discussed in the v3
> > thread:
> > 
> > https://lore.kernel.org/linux-pci/20261013130948.6231-9-ilpo.jarvinen@linux.intel.com

I don't think the genoa_iomem_black_hole() approach in that patch is
viable because the problem of hidden non-PCI enumerable devices that
consume PCI address space is generic and machines will have different
devices there that BIOS knows about but doesn't want the OS to use.

> > There were multiple possible possible ways to quirk this and it comes down
> > to which one you (Bjorn) prefer. I just left my quirk patch out of these
> > v4 and v5 series because it seemed the least likely to be the one taken.
> > 
> > If you want me to test a specific quirk approach on the affected system,
> > just let me know. I already did test reverting your change that freed the
> > e820 reserved regions for iomem use and that did prevent the regression.
> 
> Yeah with any luck our best bet for everyone is reverting commit
> 07eab0901ede ("efi/x86: Remove EfiMemoryMappedIO from E820 map").

If we can revert 07eab0901ede (while solving that issue in some other
way), I would love it.  07eab0901ede was always a gross hack because I
couldn't think of a better way to solve it in a semi-generic way.

Bjorn
