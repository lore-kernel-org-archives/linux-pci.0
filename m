Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798058852;
	b=nGJVqVr8gf2/jlRyvREHoExBj4la/xpXzVG1tavzd2LvjiBKVrN/A0I8aSKJtaQXlqyf
	 9A0/pCk8519K6KwlyGTUwkrQcAJpdG0H8pCHSXsS7zEYwjWO/F3ANVcnVG8dWxoFZKjwJ
	 2Cg9vE6L2exA3X+XzFNwiwcnY8/seCQGHhtQotSnvMNwYbA4cU+CEQ0wKQTtHjnqIxnB4
	 YXVQ+k2JiiJyiHoTiaa4zCwR/XcQCq378mrE2EZ5x5IG1mfGzgAqOeVmc3kLvvGTSaP2o
	 ubwGzq90ZQmPp6cVrYkQe4R77Jv0jmpaX78DA1ZuL178YfME/j49TPsBWnMXno4e71A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058852;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=9BBug2b0q8Z0FYXNuhsv5GT3yZSnCZZpHC6qGsw2ep0=;
	b=1jv4Ogael0wDO3qvDVDOifbr9PO59Cb8MMaS1EWuvGrZ6CGjEjfS4MCzjliYk4nI/YmO
	 QVVvkOEFOGeZrElO6LsBpYHHcsyCm5QOosksJGCHgtokeRlYe5mnGIAPHx0apSGlw9LdO
	 aNI0tboALwT7RAHKXcven7K+Qx2+7d5uySfNYQffK0JSKH1adcTpfClwIZnPLpryrwIBI
	 rEtg+jGrMgRGSBvQcJd2prcr1N3poCf+haU/MmA0dVZyjFiSZAGpFkk/iuIMS3gUR+sjr
	 CUu6DvlUlvEY68JR9y0ZX+5pWJeZOUF98IfFCUNjkwY5o0r9zTr01UodXCBYmQX3EbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oD1UUvTl;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BFA606A31A;
	Wed, 23 Dec 2026 20:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02BFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oD1UUvTl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798058852; x=1829594852;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=9BBug2b0q8Z0FYXNuhsv5GT3yZSnCZZpHC6qGsw2ep0=;
  b=oD1UUvTl2r9q9SAn/DH7ElE9zMPiFBUaERp9+ib9N9LxvXidjJNX0gAe
   iIbJXzoxoum3f4PRpSVb1XrjKfnXyb0/tuj5rvS/+nRtcvXncqOAZJF9Z
   yoV4yUr4dxQLXwNqIauN3+aYF4YJ1BuH9Tm7T1yIJBIibP/Nh4OwN9cLv
   WdiKwkXG0g3LEi4riQIUhlVV9XvhBB9WRX39DOEFTn4RO9igURSZlXNdz
   i4GUDPPFS1WdgetiMkc9qjZlutNOSYoklHeKdC5O6LgEaa5N/+KF/4RDT
   87bMhTnqQKUIWTOS5FT7wnZ5Y3IRgcH6GDoQbMFsP4feXldTZ2pyAclH2
   Q==;
X-CSE-ConnectionGUID: p9eaHH6YTOufMWm8t6qWJA==
X-CSE-MsgGUID: dWkeGmYNSSWit/ekTTyIFw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7117810"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7117810"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 12:47:31 -0800
X-CSE-ConnectionGUID: R9obAzEJSBm4wnRdVJIP3w==
X-CSE-MsgGUID: V97dUKCMSpWvwSeUv/AZJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="16536791"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.194])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 12:47:30 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 23 Dec 2026 22:47:26 +0200 (EET)
To: Priyank Rathod <rathodpriyank@google.com>
cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] PCI: Keep first-pass assignments when only optional
 resources fail
In-Reply-To: <20261223195744.2722427-1-rathodpriyank@google.com>
Message-ID: <4ace4090-4cde-5651-d85e-98f374aaf93c@linux.intel.com>
References: <20261217221320.2220719-1-rathodpriyank@google.com> <b59395c4-855c-8527-91b1-547d1e790334@linux.intel.com> <20261223195744.2722427-1-rathodpriyank@google.com>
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

On Wed, 23 Dec 2026, Priyank Rathod wrote:

> On Fri, Dec 18, 2026 at 11:54:54PM +0200, ilpo.jarvinen@linux.intel.com wrote:
> > What "unrelated" even means here? The point of this algorithm is to
> > return failures so that we can make room for those BARs by releasing
> > upstreaming windows.
> 
> Hi Ilpo,
> 
> Fair point -- I was trying to keep the commit message brief and trimmed
> out too much context.
> 
> By "unrelated" I meant a disabled 32-bit Expansion ROM failing to fit in
> the downstream port's 32-bit window, which then causes already-assigned
> 64-bit prefetchable VF BARs to be released.  Because the ROM carries
> IORESOURCE_MEM | IORESOURCE_PREFETCH, pci_fail_res_type_mask() sets
> IORESOURCE_PREFETCH and pci_need_to_release() matches the 64-bit
> prefetchable VF BARs too.

I think I even have a fix for this case where ROM falsely aliases to 
64-bit pref window's resources. But that's even further down the long
line of pending patches (IIRC).

> In the case I hit, the VF BARs already fit in pass 1 and only failed
> inside the same round when repacked.  There was also no outer retry
> round afterward: pci_rescan_bus() calls
> pci_assign_unassigned_bus_resources() ->
> pci_assign_unassigned_slot_resources(), which runs a single pass with
> fail_head == NULL.  Similarly, pci_assign_unassigned_root_bus_resources()
> only supplies add_list on the final try (tried_times + 1 == pci_try_num).
> 
> > Hmm, for some reason I though add_list/realloc_head was alignment ordered
> > [...]
> > but it isn't?
> 
> Right, it isn't.  pci_dev_res_add_to_list() inserts with list_add()
> (LIFO order), and realloc_head is never sorted afterward (the
> list_move_tail() in __assign_resources_sorted() only reorders head).
> When pass 1 falls through, the VF BARs that succeeded in descending
> alignment order from head are released, skipped in the optional=false
> pass, and then retried in LIFO order by reassign_resources_sorted().
>
> > I've another series which should fix fully optional window failure
> > detection:
> >
> > https://lore.kernel.org/linux-pci/20261209221011.2413-1-ilpo.jarvinen@linux.intel.com/
> >
> > Does that help?
> > [...]
> > My series linked above avoids touching the resources in step 1 so you can
> > probably keep using list_empty() as before.
> 
> I read through your 6-patch series (by inspection; I haven't booted it
> yet):
> 
> - It completely removes the need for my save_head restore-to-0 loop.
>   Patch 4/6 applies add_size only inside pci_assign_reassign_one() and
>   restores the required size right away on failure, which is much
>   cleaner.  It also passes realloc_head into pass 1 even if building
>   save_head fails, so the realloc_applied flag wouldn't be needed on top
>   of it.
> - It doesn't avoid the list_empty(realloc_head) fallthrough or LIFO
>   repacking, though. Even without modifying resources in step 1,
>   pbus_size_mem_optional() still puts SR-IOV VF BARs and disabled ROMs
>   onto realloc_head via list_add(), and realloc_head can also still hold
>   entries for subordinate buses not visited yet during top-down
>   assignment.  Patch 4/6 leaves those entries on realloc_head when pass 1
>   fails for the ROM, and patch 5/6 re-sorts head rather than
>   realloc_head, so list_empty(realloc_head) is still false and execution
>   still falls through to release and reassign_resources_sorted().

I suspect some of my work will close also this gap.

But since it the first step already worked, all you need is sorting the 
add_list/realloc_head by alignment while adding entries there should 
help (with this series)? That might be enough to cover your case and 
hopefully it won't trigger some regression (hard to predict if changing 
order of allocations is enough to get some setup to break).

The isn't very nice in general case, I'd want to eventually prioritize 
non-ROM resources above ROM eventually (no code for that exists yet but 
it will be easier once all release and fallback decisions have been 
consolidated into a single place).

> > This will break the multi round feedback so the upstream windows won't
> > get enlarged to accomodate the optional resources?
> 
> It shouldn't, because multi-round feedback goes through fail_head rather
> than realloc_head.  Both __pci_bus_assign_resources() and
> __pci_bridge_assign_resources() already expect add_list to be empty at
> the end of a pass (calling WARN_ON_ONCE() and freeing any leftovers),
> and reassign_resources_sorted() deletes and frees each head entry from
> realloc_head anyway.
> 
> Both the early-exit path and that else-if branch leave unassigned
> optional resources on head, so the out: path still adds them to
> fail_head before resetting them.  In multi-round callers such as
> pci_bridge_size_and_assign_resources(), pci_prepare_next_assign_round()
> then uses fail_head to release upstream windows and the next round
> rebuilds add_list from scratch via __pci_bus_size_bridges().  That
> else-if only avoids retrying an already-failed optional resource from an
> unaffected address space in reassign_resources_sorted() during the same
> round.
> 
> > Also, I somehow feel you're putting more than one logical change into one
> > here.
> 
> Agreed -- v1 bundled three separate changes: restoring save_head before
> checking failures, keeping pass-1 assignments when only optional
> resources fail, and limiting pci_fail_res_type_mask() to required
> failures when an unrelated required resource (such as I/O) also fails.
> 
> I'm happy to rebase onto your Dec 9 series, drop the save_head restore
> part, split the remaining changes cleanly, and clarify the commit
> message in v2.

Definitely put them on top of my series because my approach has much 
cleaner restore. I'm not entirely sure what remains because the patch was 
a mixture of things so I had to trouble in distangling what belongs to 
which part of the change so I cannot say for sure how the other changes 
turn out.

> Would you prefer a v2 updating the early-exit path once
> your series lands, or would you rather keep this aligned with your
> pending realloc_head sorting or __assign_resources_sorted() cleanup?

I was thinking of putting the pending work into my private git.kernel.org 
so it would be easier to test if the problems people report are already 
solved (won't happen before January, I suspect).

This is roughly where we're headed with the assign part (no releases nor 
other funny business done here at all but centralized to refactored rounds 
logic):

static void __assign_resources_sorted(struct pci_setup_data *data, bool full)
{
        struct list_head *head, *pos;
 
        /* full_list is sorted by the alignment with the optional sizes */
        head = full ? &data->full_list : &data->res_list;
 
        list_for_each(pos, head) {
                struct pci_setup_res *s_res;
                struct resource *res;
 
                if (full)
                        s_res = list_entry(pos, struct pci_setup_res, full);
                else
                        s_res = list_entry(pos, struct pci_setup_res, list);
                res = s_res->res;
 
                if (!full) {
                        if (s_res->optional)
                                continue;
                } else if (data->required_first) {
                        /* The required size already failed */
                        if (!resource_assigned(res) && resource_size(res) &&
                            !s_res->optional)
                                continue;
                }
 
                pci_assign_reassign_one(data, s_res, full);
        }
}
 
/*
 * Assign the resources in res_list. Whether the failures are acceptable and
 * what to release before trying again is decided for the round as a whole.
 */
static void assign_resources_sorted(struct pci_setup_data *data)
{
        struct pci_setup_res *s_res, *tmp;
 
        /*
         * When asked to, assign the required sizes first and only then try
         * to add the optional sizes.
         */
        if (data->required_first)
                __assign_resources_sorted(data, false);
        __assign_resources_sorted(data, true);
 
        list_for_each_entry_safe(s_res, tmp, &data->full_list, full)
                setup_res_unlink(s_res, full);
        list_splice_tail_init(&data->res_list, &data->round_list);
}

...It's way more tractable than what doing releasing in multiple places 
could ever be.

The quote above doesn't yet have the realloc=xx rework which only comes 
after that series.

-- 
 i.

