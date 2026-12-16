Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381319;
	b=vHBIoMIp70BB83EjP6zhIoPH3CspgKjdlFD19qf0aG15hWJyP3wir88mQjl6nalTTojJ
	 5bgAS++qYpKz61xI0VJxZTbuGLbWtO4oWY9cIHpvLY9hf4KZaMSKv+FYtEWf8KaVKwnSc
	 f+qHI0kdR1qLzDNyIGXu6P7mEmC4WZwGfVWDdHnF1ixtnqgbdncxnNGzL3gFxBYL9uqYy
	 +HDiS6tU6FqtlT8cjZVJ1wzhD5n2e2V+zOxLv/h5uMVFpO0PtPjQ9Rs7npq3nMuStFQ21
	 AKNR/nKvoEyUvNolBP8oOyxUrdef28RLl5HlqA5/vzpde9eOHMITHfOWt2Iev0eDjGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381319;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=57gB3Js/Byh3ZLM4UEYi/W4ELLwN1cVYOJc5BR/LRpo=;
	b=Y+MHKVgw4n7qvzQM69FclBueS+EwFxRdcXLdidb4R4+ANu0mXpfy0t50+6PY4nlsmhnx
	 TQe2zTGhjDT74I7fCu8EJFJTcetFVtTuXUL9n2JWmOUOQ8eHrMc/nLKudA8eeyMmE6pQa
	 f8OSV7dpVZoM7RJnYNXVgSYOX4ATunCBtTKcPl6u4hCK92jcNfWkxEinX498HpIiB5Po5
	 URuXRW4NWPJWdFJYFq5/1B+bRFhonAXrD+Y/LO//GUlVuAgekpEGIEBEwD0FJ24tZPuoB
	 D+TG79LNNjfx1OJKOEQDWTfzpvbHQTiHN+Eg7Hy9UrO49fk7/keNjv+GT6DV3hzmUaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7mF2uo0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F43606A31D;
	Wed, 16 Dec 2026 00:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7mF2uo0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9372B1F00936;
	Wed, 16 Dec 2026 00:35:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381318;
	bh=57gB3Js/Byh3ZLM4UEYi/W4ELLwN1cVYOJc5BR/LRpo=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=j7mF2uo0mLa6Gq8lKgdRAmY6J3DgN7tmNyw4vZXXoqKA2cV8HatbyQ25h7X6fsyw2
	 BAi+chpQE3rM9fRyuhSzWXWgqe6zR11sqmzslXdvXko6cvVNkt+c7nlUMs4Vbh33ae
	 NyMmIOjtOyDyqTqJhQiOzHndtny6dvg7/kwyMSmag+ITxcqeZ1a+M3tMMBU/UvOjkW
	 HZx2tptHm1KTf3nLazpIQ+cfWfktNTFeUuWwThHS/C4BU2At4FAtR9bfJfeH4Q8HhO
	 vt35908T9YcozghTzYS/BnyI76KmtEFMiF4WdJBX/bsTWSVXNM9WS8nI6c57dS+Fi0
	 Q3mvpPhtPqhMQ==
Date: Tue, 15 Dec 2026 18:35:17 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Mark Brown <broonie@kernel.org>,
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>, Imre Kaloz <kaloz@kernel.org>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>
Subject: Re: [PATCH v1] ARM: orion5x: convert to
 pci_assign_unassigned_bus_resources()
Message-ID: <20261216003517.GA2634852@bhelgaas>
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
In-Reply-To: <20261212162121.2244507-1-sashal@kernel.org>

On Sat, Dec 12, 2026 at 11:21:21AM -0500, Sasha Levin wrote:
> On Fri, Dec 11, 2026 at 06:32:27PM -0600, Bjorn Helgaas wrote:
> > @@ -1013,7 +1013,7 @@ void pci_common_init(struct hw_pci *hw)
> >  			struct pci_bus *child;
> >
> >  			pci_bus_size_bridges(bus);
> > -			pci_bus_assign_resources(bus);
> > +			pci_assign_unassigned_bus_resources(bus);
> 
> This is pci_common_init_dev() from bios32.c. 316c5d0daac1 ("ARM: orion5x: fold
> plat-orion/pcie.c and hw_pci into pci.c") moved it to orion5x, and c72fca32f8d1
> ("PCI: Add pci_bus_size_and_assign_resources()") had already converted it in
> bios32.c:
> 
> -			pci_bus_size_bridges(bus);
> -			pci_bus_assign_resources(bus);
> +			pci_bus_size_and_assign_resources(bus);
> 
> The function is gone from bios32.c after the move, so the merge drops that hunk
> and orion5x needs the same change. With pci_bus_size_bridges() left in, the
> buses below get sized there and then once more in
> pci_assign_unassigned_bus_resources().
> 
> It's the fixup I sent Mark on Tuesday, and next-20261210 had it:
> 
> https://lore.kernel.org/all/20261208182013.3354589-1-sashal@kernel.org/
> 
> The xtalk-bridge one is here, it isn't in mips-next yet:
> 
> https://lore.kernel.org/all/20261208182024.3355014-1-sashal@kernel.org/

pci_assign_unassigned_bus_resources() is a drop-in replacement for
pci_bus_assign_resources() after the preceding patches queued on
pci/resource, but I'm not 100% sure that's true *without* those
patches.

So I'm a little queasy about advising Linus to make that change in
other merge requests if they happen before the PCI merge request.

I think the safest path would be for me to drop this patch:

  2a132cd3f0ca ("PCI: Remove pci_bus_assign_resources()")

from the PCI tree and fix the remaining users in the next cycle.
Any objections to that?

Bjorn
