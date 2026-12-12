Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092483;
	b=0riuo9MwFqhN5OFPQIHf1bycCfhvayp8MMFG3aHcQpefrId58e99DMmnU4TdRupBwTV0
	 GsK7aLe4EQv1/jxVlaFIIFZXjFeEoO6sTDsqNRmDg51eB/O8YcsLI89upzFWy5DzVCr+0
	 hz8z+GXlyF6Ym5jBoYO07GOiYTt5YBVPg8JDa14X0ztd4h7MIHKPwlZfJSkmkHYIf7Wwr
	 jlVsCBSUO0RziwqAPpKgnIDpUp70eLX5w5k/40LRNzvfHF8xLaql/7jW1YZN4P0LKAdPp
	 /s/aEg4Ud/3InbX3n9nWFf5FByXNfkD3dQKPeHNg2ROd5XK/4DbQctHIXT2E6NbOcsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092483;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FL7X1g124DhavXa9dmkozTVCS6L8xwdzBcJSlaE6xZ0=;
	b=vgdv5qVjp5r62lFGcTy7gbMr9s+TTZC0Xl3mIyma6RY2yrPB4Tp0cy+s78P+syOfflIZ
	 YCXHAStSjVqzfDoN7lmTw3hwPhR2nn2bATKAC7x4DRwlw/Khj+NLCHPfyvMrS7+CSrukY
	 mzKPaQPL6zmSVatRumW9bhPqPJqIANaqZKp3ME1lFSjwxm3zZoqqvP8q8dYBqya7n2YnJ
	 XVOU3p0+5bOIn66W4YzCfwWKjBO7JrEILpue7J222l1705i6JAyeBkeAVRjDXP3i2dzVV
	 5WUrRvwY948o66vzPeeQEOVh9ZlhMyaGaxBSHsIB5FL0T+zP2IYQLEIcO0ZhOzt9TSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCyGe8MR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE16606A31A;
	Sat, 12 Dec 2026 16:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCyGe8MR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 198E91F01562;
	Sat, 12 Dec 2026 16:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797092483;
	bh=FL7X1g124DhavXa9dmkozTVCS6L8xwdzBcJSlaE6xZ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XCyGe8MRuD93SpMT1fZLdWRj1keFW7Gw2GZk0+uQTFQYHuV4Cy11KYW6xeeQY0zqR
	 N5V9p2TQOLxitXk9ODBO6u6UOp4ztpAcQaPZiqu8LLZHWKHPoXykCI0cOPR7IFolex
	 H2i8riFWPOqcbkn2ZOBuzJWcEehVFLlmCmhhPfdS5geqc8JzNQNK2qIbLInCdcJj5F
	 8hUluTKnXNMMsUWydmWnEx5dtSSwTL4C7XgqV8PCfgF/2UTnakVWrDyORxCIBSJ9hu
	 yfPvJphmBzQx4jdJwe0NjcWOY0RYegvxlLvKl/SCROAgO5CnbPIHISN5n0T7AwaIIE
	 hz1PEI7NG90KQ==
From: Sasha Levin <sashal@kernel.org>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Imre Kaloz <kaloz@kernel.org>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>
Subject: Re: [PATCH v1] ARM: orion5x: convert to pci_assign_unassigned_bus_resources()
Date: Sat, 12 Dec 2026 11:21:21 -0500
Message-ID: <20261212162121.2244507-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212003227.2324216-1-bhelgaas@google.com>
References: <14fb7101-30f7-4791-ad26-4d365e66541f@sirena.org.uk> <20261212003227.2324216-1-bhelgaas@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Dec 11, 2026 at 06:32:27PM -0600, Bjorn Helgaas wrote:
> @@ -1013,7 +1013,7 @@ void pci_common_init(struct hw_pci *hw)
>  			struct pci_bus *child;
>
>  			pci_bus_size_bridges(bus);
> -			pci_bus_assign_resources(bus);
> +			pci_assign_unassigned_bus_resources(bus);

This is pci_common_init_dev() from bios32.c. 316c5d0daac1 ("ARM: orion5x: fold
plat-orion/pcie.c and hw_pci into pci.c") moved it to orion5x, and c72fca32f8d1
("PCI: Add pci_bus_size_and_assign_resources()") had already converted it in
bios32.c:

-			pci_bus_size_bridges(bus);
-			pci_bus_assign_resources(bus);
+			pci_bus_size_and_assign_resources(bus);

The function is gone from bios32.c after the move, so the merge drops that hunk
and orion5x needs the same change. With pci_bus_size_bridges() left in, the
buses below get sized there and then once more in
pci_assign_unassigned_bus_resources().

It's the fixup I sent Mark on Tuesday, and next-20261210 had it:

https://lore.kernel.org/all/20261208182013.3354589-1-sashal@kernel.org/

The xtalk-bridge one is here, it isn't in mips-next yet:

https://lore.kernel.org/all/20261208182024.3355014-1-sashal@kernel.org/

--
Thanks,
Sasha
