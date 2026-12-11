Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033039;
	b=BGfZBrb7sJ4UYLkb2Iwpu8USnqQhw6/FM7+Bdann4NLTi51a6xXP78LfeF+M9jgmXotj
	 tJpP7mfNqGtgCzX4awHzS79qoquoXk/k3wQRf1jduGQQj50mmGF23VsqcvJYfPv4+uwwY
	 3QmUzQvESX5tsLrAmwXdXNU95PePaLZ56qechJTcxFUqnbbiVk9NRX+ZhX+GgWMTd+Ahk
	 TSJ+MPZpVgorU4pa8bCne0melysbo/kXaYekvtxU7zv6PIXxe1ZATBi4pZXsp92+/Wdfr
	 7fif5n7BvUmSCZEks74mtLuQf+2w6MIXQgY4oezgFgIjLVvgaWAZ5xE2T5aSglmamlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033039;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ihLErRSUz2zVIL23QIkhvzR5YEOuMTv9wbbFgJH0hAs=;
	b=ArfrW1byyqgGXG2LGZHFQGI89V48JE+d/aP4H+EGn82xmMVoubjopCfO14C9N4ziLPWG
	 RTZwjg9pqHODF6nwW9WhlxsS9JIEfmhrej7qPps+nQo/egcVGGh+IGMIJ1C533XBE1by3
	 pZUKMXOX2peWGM8P3hbGvGXKZTjyVp1uVM482I6bPIUNP3RhsYUAa1RzmUsB1Xf00VCTF
	 BdsoZ70/MEUF+KdJcqAm8CGqCeEuQ8kbei4OQhLEAL4U15WUi4kGbaATX7V5lh44UC+no
	 F+dOH6FC2SR/Y+VHJU78tDJ8C9/GKWbEVFSn2eD1NIwvvzjfMgiH8jcKtB24UWczXSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZDSJxq+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819CA606A31A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 23:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZDSJxq+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C59A1F01563;
	Fri, 11 Dec 2026 23:50:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797033039;
	bh=ihLErRSUz2zVIL23QIkhvzR5YEOuMTv9wbbFgJH0hAs=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=lZDSJxq+Q9FIUTV/2CT216gFYWwmyqw3B+o54DxBw8TwqzcjduXfd6CFWaWUcyeqv
	 LFhGfWRfHOEKk4orJLq8p1b3BlG4CTcsKiRQNt4jIiu6rnHGVSVslGlBjNqhQvXbvS
	 oA+7CzqeyaxdW1j5pvBXXt2vvJs8VSjnJMvvBcUl7qV1PRG/ePQJnM01XngeULqj1J
	 Ze/RKwBYE2bYww0acCNFCb85MDD5yrS0dE8KUHkqQkxC0swEF5RiX4uKiwxYIW0+QO
	 zDZ6kFCV2SP9yEY9AlqW+sG/npCLAQJ66xtDJcepXP3CKaz5o5Xhedrf4Bf0cJQEns
	 uN4e6MHg7V97w==
Date: Fri, 11 Dec 2026 17:50:38 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Mark Brown <broonie@kernel.org>,
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>, Imre Kaloz <kaloz@kernel.org>,
	Florian Fainelli <f.fainelli@gmail.com>
Cc: linux-pci@vger.kernel.org
Subject: silent linux-next pci_bus_assign_resources() merge conflict
Message-ID: <20261211235038.GA2137682@bhelgaas>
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
In-Reply-To: <20261211212713.kErTrPVT-lkp@intel.com>

On Fri, Dec 11, 2026 at 09:36:17PM +0100, kernel test robot wrote:
[see https://lore.kernel.org/all/20261211212713.kErTrPVT-lkp@intel.com]
...

> All errors (new ones prefixed by >>):
> 
>    arch/mips/pci/pci-xtalk-bridge.c: In function 'bridge_setup_ppb':
> >> arch/mips/pci/pci-xtalk-bridge.c:820:9: error: implicit declaration of function 'pci_bus_assign_resources'; did you mean 'pci_bus_claim_resources'? [-Wimplicit-function-declaration]
>      820 |         pci_bus_assign_resources(ppb->subordinate);
>          |         ^~~~~~~~~~~~~~~~~~~~~~~~
>          |         pci_bus_claim_resources

This is a silent conflict with the PCI tree that affects both mips and
arm.

The PCI tree, which linux-next got via [1], removes
pci_bus_assign_resources() after converting all the current callers to
use pci_assign_unassigned_bus_resources() instead.

But mips added a new pci_bus_assign_resources() use in
arch/mips/pci/pci-xtalk-bridge.c via [2].

And arm added a new pci_bus_assign_resources() use in
arch/arm/mach-orion5x/pci.c via [3].

pci_assign_unassigned_bus_resources() already exists upstream:
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/drivers/pci/setup-bus.c?id=v7.3#n2481,
and I *think* it should be safe to amend all callers like this:

  -       pci_bus_assign_resources(bus);
  +       pci_assign_unassigned_bus_resources(bus);

If that's not feasible, we can keep pci_bus_assign_resources() around
for this cycle and deal with it later.  Opinions?

Bjorn

[1] c57bfa51cadc Merge branch 'next' (403f34154288) of ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/pci/pci.git
[2] 78ee0932693e Merge branch 'mips-next' (4429d5a164f6) of ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/mips/linux.git
[3] 5f8a93cc8ef5 Merge branch 'for-next' (9ae086517753) of ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/soc/soc.git
