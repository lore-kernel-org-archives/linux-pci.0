Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461213;
	b=h/KGq+XAUcMEcU5+wPYApJC0ZwqQ8mMxTZIn0z8vQ4wKeOERhPD5i30ArTHjPaF6kRnz
	 p+Lxx28vnI1+OZz+Jqjp+5ieEPM8waYMlQLu3K+c6pxj6IT5toialRUOJW6U/Kb573UAN
	 Ryk7ckhXJ5RsdpkHVwogm2BgVK+xC/yqmUh7ukA44pBhIW1UoQKdi0YeJHne4rf2uT9Vc
	 KcVoArDn4vyXbodn50o7qxx1iDujBFQXvTUiEj4spCLnLd0VQ+eE0JBmbso/2Ykdn9sU4
	 vLLTaN1jVZAaDrJB+N55orj+6eOaYsFtw0aPjJiGRN52eTmuZ1AAt1+ipUbPlziRS/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461213;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=mZntg9UCwPA0ykOr6g3B2T9YpyKZeXczCqqeKTAjtTk=;
	b=vqlMTSSD7cIWJSNGlKMycWYHjW9UihzdIOhOVGp/Be26WqW+8j5lKFO3oDpMxr8cPAie
	 b0nr1CF4suBbei4apw0aosJlypJrtEzcUCEJwoJC1xajCINxUPChysKTfEWZfUz/+6GYG
	 LehWgN6lrB+c3YYXMlAzXcPpW6m8r6CT7NHV/AqMN6puFQ5hqhFl+5GYtE7qbxv8Nk0hq
	 oYjAx2OJOX4qx0ny2d+yE2kQoFxR7BOIi/sYygNXn8zm7JxI4m7VjusxJY3rdyZQspstY
	 DAsVTFH7n/vMMcVL8kiRvUGF45WwCxnnyX9NUT1JB0WmcoSXX4R6LKNCiCpEqSy4KEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H2YSPqcu;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFF8606A322;
	Wed, 16 Dec 2026 22:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDFF8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H2YSPqcu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797461213; x=1828997213;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=mZntg9UCwPA0ykOr6g3B2T9YpyKZeXczCqqeKTAjtTk=;
  b=H2YSPqcuXS7F++HYNOuiQs+4GlVf7LrWNtnJOsyKrev0hjqEYMFJE4Ug
   R3RajqBg1nH2TZmbEBJWO+ZutnNCvDXj5am4e8YrODpk6iWPW1xiZfXp0
   J2YzM1Qlf7bgxeDGWpW9CrR3ZeNYGGBFj/3qmAPI5AVpNBKokpyfithy9
   L09AWOTB8vKKcoEkEsKyQ9aN8gybNwyH9b1IfOTo+i0sSjjODzTszKBS8
   Mxo2AhHQ/kwlB95GhIv2RBYWzsitqyZThwo+BPOAeSBTYuqqKTDxRn+Sf
   A8KFP6+zShU7iIJajt/EegvimWuP+YflVNNsD+jyzp+C85NNcSkx2px6/
   g==;
X-CSE-ConnectionGUID: wGPHoAftQv2266WWe46VrQ==
X-CSE-MsgGUID: vmBbMtxPQ1KYcLFmoDrWxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6703402"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6703402"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:46:52 -0800
X-CSE-ConnectionGUID: 2ix041v7S16d1oPunLczgw==
X-CSE-MsgGUID: R378VxLRSwOyHyeRcb6LOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17356421"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:46:48 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Thu, 17 Dec 2026 00:46:45 +0200 (EET)
To: Bjorn Helgaas <helgaas@kernel.org>
cc: Sasha Levin <sashal@kernel.org>, Mark Brown <broonie@kernel.org>, 
    Arnd Bergmann <arnd@arndb.de>, Imre Kaloz <kaloz@kernel.org>, 
    Florian Fainelli <f.fainelli@gmail.com>, 
    Thomas Bogendoerfer <tsbogend@alpha.franken.de>, linux-pci@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Subject: Re: [PATCH v1] ARM: orion5x: convert to
 pci_assign_unassigned_bus_resources()
In-Reply-To: <20261216003517.GA2634852@bhelgaas>
Message-ID: <cd0c1cf0-1852-95e1-68a7-9b4cb317cb55@linux.intel.com>
References: <20261216003517.GA2634852@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Tue, 15 Dec 2026, Bjorn Helgaas wrote:

> On Sat, Dec 12, 2026 at 11:21:21AM -0500, Sasha Levin wrote:
> > On Fri, Dec 11, 2026 at 06:32:27PM -0600, Bjorn Helgaas wrote:
> > > @@ -1013,7 +1013,7 @@ void pci_common_init(struct hw_pci *hw)
> > >  			struct pci_bus *child;
> > >
> > >  			pci_bus_size_bridges(bus);
> > > -			pci_bus_assign_resources(bus);
> > > +			pci_assign_unassigned_bus_resources(bus);
> > 
> > This is pci_common_init_dev() from bios32.c. 316c5d0daac1 ("ARM: orion5x: fold
> > plat-orion/pcie.c and hw_pci into pci.c") moved it to orion5x, and c72fca32f8d1
> > ("PCI: Add pci_bus_size_and_assign_resources()") had already converted it in
> > bios32.c:
> > 
> > -			pci_bus_size_bridges(bus);
> > -			pci_bus_assign_resources(bus);
> > +			pci_bus_size_and_assign_resources(bus);
> > 
> > The function is gone from bios32.c after the move, so the merge drops that hunk
> > and orion5x needs the same change. With pci_bus_size_bridges() left in, the
> > buses below get sized there and then once more in
> > pci_assign_unassigned_bus_resources().
> > 
> > It's the fixup I sent Mark on Tuesday, and next-20261210 had it:
> > 
> > https://lore.kernel.org/all/20261208182013.3354589-1-sashal@kernel.org/
> > 
> > The xtalk-bridge one is here, it isn't in mips-next yet:
> > 
> > https://lore.kernel.org/all/20261208182024.3355014-1-sashal@kernel.org/
> 
> pci_assign_unassigned_bus_resources() is a drop-in replacement for
> pci_bus_assign_resources() after the preceding patches queued on
> pci/resource,

Yes and no. pci_bus_size_and_assign_resources() is 1:1 replacement for 
the combination of those two calls.

> but I'm not 100% sure that's true *without* those patches.

These are not the same:

void pci_assign_unassigned_slot_resources(struct pci_bus *bus, u16 slot)
	...
        __pci_bus_assign_resources(bus, &add_list, NULL);

void pci_bus_size_and_assign_resources(struct pci_bus *bus)
	...
        __pci_bus_assign_resources(bus, NULL, NULL);

(Also, pci_bus_size_and_assign_resources() sizes the bus itself.)


That add_list difference is half-dead already though.

Once all its deps have been accepted first (a few more series to send 
still besides the already inflight ones ;-)), my pending work already has 
a nice little 35 patch (currently) series that rewrites the fitting and 
assignment passes (finally making it somewhat tractable for mere mortals).

In that process also the NULL add_list is eliminated entirely.

> So I'm a little queasy about advising Linus to make that change in
> other merge requests if they happen before the PCI merge request.
> 
> I think the safest path would be for me to drop this patch:
> 
>   2a132cd3f0ca ("PCI: Remove pci_bus_assign_resources()")
> 
> from the PCI tree and fix the remaining users in the next cycle.
> Any objections to that?
> 
> Bjorn
> 

-- 
 i.

