Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029520;
	b=f4keMyTkgGA7M4UwXJJfff1Syxi+eEQzPESUIPbYq4z/tGoqsFKBnlblmXnCB5ZZcZ3p
	 syW821QBAKb38eLZYkR/CW3lVUPPQ/P1x+Ls3jULnqT3XjVxJ5w2XRJ/Q3emGiX1XjzeS
	 mYuJ5lTD2XFvqVhnz+NNtw+HP/mvzSojfFr8OS4xm1wjWkOcE+J1AsvRjFXOAF8/TJVJK
	 aj30C1SnoS59x4OUZnHAfst/xvLTQdLQzHekMMoAIAzqwIyWv1JL+75jyLfjdhDeKWzgy
	 iA37Sic/yyXeSk3zfl6brMV4Dsh3eLWv/+PCReSyzlrHgZvYUQsVUuNeyloodr+xS4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029520;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=hGxz17Ogn2/cOltunbTH2D8fsDGMZin8XF2qL6+akvY=;
	b=c4LLwpLzZ4b3fM5OV97TkyTNPMZVcDWU4PpotqSef1kVZDmLOHp0tSxuZkUIOvKKLQx+
	 zI6wCXyd1yhiHQfHTQZKEeEuoA0yC1O7P/Vdl/6JGEk3zGStkMg5wewp6zXVVQ6EFXCAZ
	 7WwPIxegDbtskh2cxqXmrVk4oB8C66E5NSEULJI/LeX0/Rm39SNnjC319tAdAJAOANotJ
	 cWVqzUbeVjdb2oaJRkBob7VXJXK6JDsWmz31MAa2k5XcFkIRu3DyiCJnQxd3sr49pmOuv
	 X2Zal7E5berHi0b8F2ISMcVFQ5s6kUMnUvqhShp0TY5+54stXKkFpdYBS0Kovqh5vFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZMlWsKBu;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 940B8606A31F;
	Wed, 23 Dec 2026 12:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 940B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZMlWsKBu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798029520; x=1829565520;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=hGxz17Ogn2/cOltunbTH2D8fsDGMZin8XF2qL6+akvY=;
  b=ZMlWsKBuNrysg4bn3CRvVZtW+FsYzWDoK4H1/Ixl3yfLW/uau3EFHe12
   7q0autyzzg+kROu9OIjMt6w3p2o30+hOvt/VVH0bCaTDKw0SMC/VPPhkC
   1+HAb0W0xn0U5i1C2K7HPtyCUMvCn+A7KbqjHfS6e4P+HDhZTWMnCNBC/
   6Og3oqYdO60djUbMQSX71/5fBKz0wbx9RUy6Czl952423Ptj5ab7XpN7J
   UNMMD4MWYJJIUOOghAS9x+T9zRvpjUQ/S9gClB7jEqxxTWV4FuW1XqZVN
   BQaw80/5/dTR5WpTpTjuSlZQFt2nZzdyEWTTu1RDtGATh0zV1GFBu743y
   Q==;
X-CSE-ConnectionGUID: o3cdXMVmQcK2p6KZgdK2eQ==
X-CSE-MsgGUID: 5WuAsHNlQ2y0QOPuz+4Fig==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7283069"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7283069"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 04:38:39 -0800
X-CSE-ConnectionGUID: JVF8TpNpRKyXIn+YLa0D/A==
X-CSE-MsgGUID: HYlrCeflQLmk72OTA7oPbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19587384"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.194])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 04:38:36 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 23 Dec 2026 14:38:31 +0200 (EET)
To: Greg KH <gregkh@linuxfoundation.org>
cc: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>, bhelgaas@google.com, 
    skhan@linuxfoundation.org, jkoolstra@xs4all.nl, linux-pci@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] PCI: Fix use-after-free race in pci_find_bus()
In-Reply-To: <2026081203-tradition-coeditor-2048@gregkh>
Message-ID: <f935c2f1-02be-e9f6-0e12-65376567f740@linux.intel.com>
References: <20260812024713.4958-1-raizudeen.kerneldev@gmail.com> <2026081227-sandy-imaginary-fa49@gregkh> <anwgQ4MtqfEOWQCu@kernel> <2026081203-tradition-coeditor-2048@gregkh>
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

On Wed, 12 Aug 2026, Greg KH wrote:

> On Wed, Aug 12, 2026 at 12:56:59PM +0530, Mohamad Raizudeen wrote:
> > On Wed, Aug 12, 2026 at 12:00:33PM +0900, Greg KH wrote:
> > > On Wed, Aug 12, 2026 at 08:17:13AM +0530, Mohamad Raizudeen wrote:
> > > > pci_find_bus() iterates over the list of PCI root buses using
> > > > pci_find_next_bus(). This helper acquires pci_bus_sem, retrieves the
> > > > next bus and drops the lock before returning the pointer to the caller.
> > > > 
> > > > pci_find_bus() then uses this pointer to check the domain and traverses
> > > > the child buses via pci_do_find_bus() without holding the pci_bus_sem
> > > > lock.
> > > > 
> > > > If a PCI bus is concurrently removed for example via hotplug between
> > > > loop iterations, the from pointer passed back into pci_find_next_bus()
> > > > becomes stale, leading to a user-after-free when dereferencing
> > > > from->node.next. Additionally, traversing the bus tree without holding
> > > > the lock is a race condition.
> > > 
> > > Did you find this actually happens?  How did you find this at all?
> > 
> > I found this purely through by reading and reviewing the code, while
> > analyzing the locking patterns in the PCI subsystem. I have not seen it
> > crash in production, but the race condition is statically clear from
> > reading the code.
> > >
> > > > 
> > > > Fix this by iterating pci_root_buses list directly using
> > > > list_for_each_entry() inside pci_find_bus() while holding the
> > > > pci_bus_sem read lock for the entire duration of the search. This
> > > > ensures the list and tree structures cannot change while being
> > > > traversed, eliminating the use-after-free.
> > > 
> > > Why do two changes here, and not just make a patch series?
> > I did both in one patch because they are connected. Since
> > pci_find_next_bus() drops the lock early, I couldn't use it to hold the
> > lock for the whole search. I had to change the loop to fix the locking.
> > > 
> > > > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > > > Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
> > > > ---
> > > >  drivers/pci/search.c | 20 +++++++++++---------
> > > >  1 file changed, 11 insertions(+), 9 deletions(-)
> > > > 
> > > > diff --git a/drivers/pci/search.c b/drivers/pci/search.c
> > > > index e3d3177fce54..f50e83061b76 100644
> > > > --- a/drivers/pci/search.c
> > > > +++ b/drivers/pci/search.c
> > > > @@ -142,17 +142,19 @@ static struct pci_bus *pci_do_find_bus(struct pci_bus *bus, unsigned char busnr)
> > > >   */
> > > >  struct pci_bus *pci_find_bus(int domain, int busnr)
> > > >  {
> > > > -	struct pci_bus *bus = NULL;
> > > > -	struct pci_bus *tmp_bus;
> > > > +	struct pci_bus *bus;
> > > > +	struct pci_bus *tmp_bus = NULL;
> > > >  
> > > > -	while ((bus = pci_find_next_bus(bus)) != NULL)  {
> > > > -		if (pci_domain_nr(bus) != domain)
> > > > -			continue;
> > > > -		tmp_bus = pci_do_find_bus(bus, busnr);
> > > > -		if (tmp_bus)
> > > > -			return tmp_bus;
> > > > +	down_read(&pci_bus_sem);
> > > > +	list_for_each_entry(bus, &pci_root_buses, node) {
> > > > +		if (pci_domain_nr(bus) == domain) {
> > > > +			tmp_bus = pci_do_find_bus(bus, busnr);
> > > > +			if (tmp_bus)
> > > > +				break;
> > > > +		}
> > > 
> > > Are you sure this logic is the same as the original?
> > Yes, I used list_for_each_entry() that does the exact same thing as the
> > old while loop, but it let me keep the lock saefely for the whole
> > search.
> > 
> > > pci_find_next_bus() does grab the needed lock here, so why do you think
> > > this is racy?
> > You are right, it grabs the lock. But it drops the lock before returning
> > the bus pointer. So the caller then uses that pointer without a lock and
> > passes it back for the next loop. If a bus is removed in that moment,
> > the next call reads freed memory.
> > > 
> > > And pci_bus_sem is just for root busses, not the individual busses,
> > > right?
> > It protects the root bus list, but it also protects the child buses.
> > Since pci_do_find_bus() walks through the child buses, needed to hold
> > the lock to make that safe too.
> > > 
> > > How was this tested?
> > I compiled ir and booted it in x86_64 qemu vm. It booted fine without
> > any PCI crashes. I will run the same test on v2 patch before sending it.
> 
> Booting in a vm is very simple as a vm does not have many PCI devices.
> Try it on a real system with a big topology as well as a pci hotplug
> system please.
> 
> Also note that this function should only be called when pci devices are
> being added to the system, so odds are it can't race with a device being
> removed due to the pci bus lock in the first place, right?

Hi,

I don't know why you assumed this function is only called when adding 
devices?? There are unlocked callers that are unrelated to add (e.g. 
pcie_pme_handle_request()) but the race window is somewhat small.

The port itself is well protected in PME's case but not nested buses 
underneath it (beyond the direct subordinate bus) nor its siblings.

Another caveat: once this function drops pci_bus_sem, something should 
keep the bus alive which in PME's case is also lacking. Thus, this should 
also take reference before returning the bus (and the callers need to 
adapt to that changes). (Needs a patch series to do those conversions.)


The change should use guard() though so it becomes a two-liner instead of 
all that goto/label play.

-- 
 i.

