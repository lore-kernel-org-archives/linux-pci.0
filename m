Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598394;
	b=bGd137rw4h/4RvwJCiuq6eQsRa7zRtesi9xaDg2Nm+sg8DqxgkcrhjNFZ6HJrxT4MZmg
	 0DVPp5mMYBI/507YIbuUn1FjQaZI09T6UpVTg7P0NoOZEOVwWD4FuYhuUF9dUoqHCIbdO
	 R7vpNuUCA4xyGNP3wl7e7ct89GOEQJRGqAWDW9bQvoC+88FgAXAO8BYLwAHPhSZmoco1P
	 ZQe50zyrYmUj3A3nrniorpddIFqRrfSV5wKHJ0oMKRu5WmyDsjxjgYYyhCkom+0e9ZN/g
	 aCbuaWCcf9WEP2ydICIl9FvNUcVIy44MnaNADA8vuYY6wfqtFPhl/C1vAS4dHlb9tow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598394;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=x7rbBlQ51lghfbrQ7THMpzNs3pJJjgjrjILxiuNgS+w=;
	b=f5F5TJBvmdZLv9AXX9PYcL4/AAX2wWTyO4F+dPYbVrqjGxIQDjmoRp+oYBSUbHinuUCw
	 7ovTps1BiocSuiaJJajTRaVR0HpLPlHi2fFjPe2YoO9CG3JHWVYP57OiEoPf9mrv/bnsa
	 gIMsGEPOkHz0IMhN36M5xMLHNqnYX5OXJzxCm3NHilS4GtgfQ5xbNX0TH+vnHpgGdcFjk
	 FdKNH6A7gs1ete001cyrePveyVgCvw54GI/ZPUL5Br0fCvndNj/prGADEvVnmbjdjeP7F
	 rhHs2rod5cHUc2f7LLSDmuc8/H5CRW/eL6a2YsSi4C7b/nlo4LdJVr7fdWoLzx4Vf/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="kDMDdxH/";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DF8606A324;
	Sun,  6 Dec 2026 23:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64DF8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kDMDdxH/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796598391; x=1828134391;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=x7rbBlQ51lghfbrQ7THMpzNs3pJJjgjrjILxiuNgS+w=;
  b=kDMDdxH/dPsAjPY7ek2OPMWhfFF775oKRp8dVQrTUo7U5sMB1KYxd/yT
   F2dfOo0LuED3snxFom0RqzOQAG4Pj0c18PJB85kPvl1croKKhBKUX1n/z
   uGqIuwIzdWAEOdOGI53fqW5OoiEXu/LT4rJEmbbloUPG/nqyKMBXVuXux
   KlimtvLUNEKpk3YFA16k+Ik0witeD6KDKNILGhJqwE4Bxy64nJdVoCUPJ
   HSinrAD6pgEjak9OdQ1BysgAq7XdUSfbLjiraBMz7sX/pqWWCd+0AUpSr
   9BKasnXBnSR23kPHrCsyjW/TnRob+9DTm789gX030Z++EILEne8DufAl4
   g==;
X-CSE-ConnectionGUID: gHO3ZFdCQ4y2GKTX6rB6Wg==
X-CSE-MsgGUID: ecOE7fmpS4OtYTKdor3z8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5509531"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5509531"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 15:06:28 -0800
X-CSE-ConnectionGUID: qkLWo/tXS/6DNXiw06ydnw==
X-CSE-MsgGUID: 3orpdpFlQpS3N67IOohGlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14468236"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.192])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 15:06:24 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 7 Dec 2026 01:06:21 +0200 (EET)
To: Bjorn Helgaas <helgaas@kernel.org>
cc: Maciej Grochowski <Maciej.Grochowski@sony.com>, 
    Geramy Loveless <gloveless@jqluv.com>, Eric Auger <eauger@redhat.com>, 
    Alexey Fomenko <alexey.fomenko@intel.com>, 
    Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
    Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>, 
    Rob Herring <robh@kernel.org>, 
    =?ISO-8859-2?Q?Krzysztof_Wilczy=F1ski?= <kw@linux.com>, 
    Mesih Kilinc <Mesih.Kilinc@sony.com>, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v5 00/14] PCI: Resource placement algorithm fixes
In-Reply-To: <20261206224841.GA1280746@bhelgaas>
Message-ID: <b36b37f7-7255-bfc8-8fbb-c45e508c3933@linux.intel.com>
References: <20261206224841.GA1280746@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-192868809-1796598381=:1188"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-192868809-1796598381=:1188
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Sun, 6 Dec 2026, Bjorn Helgaas wrote:

> On Fri, Nov 06, 2026 at 03:43:21PM +0200, Ilpo J=C3=A4rvinen wrote:
> > V4 got quite many comments from sashiko, some of them were a bit
> > sketchy (bogus scenarios such as IOV BARs on a bridge) but there was
> > still good feedback hidden under the clearly flawed facade.
> >=20
> > There have been major changes so any retesting is appreciated (the
> > 4 candidates patch is largely the same so I kept the Tested-by tags but
> > everything around has been changing so even that is on the borderline
> > when it comes to the validity of the existing tags).
> >=20
> > I ended up dropping the nested window fix which I had anyway realized
> > would not be necessary with the current resource code. I had earlier
> > planned to change the resource side code to only try start addresses
> > that qualify to size+align requirements and had thus kept the nested
> > win fix. But it just makes PCI side more complicated requiring extra
> > tweaks and checks. With that patch dropped, pci_align_resource() can
> > alone decide the placement making the code much simpler.
> >=20
> > Second major change is rewriting the gap calculation, which required
> > including pbus_size_mem() refactoring that I was planning on doing
> > anyway.
> >=20
> > As with v4, the quirk is not included and one approach should still
> > be selected to solve the Genoa/Zen4 iomem blackhole but that's not
> > likely the one I proposed within my series so I left it out.
> >=20
> > This series also does not attempt to address cases where user alignment
> > override does not propagate to window size calculations and thus not
> > into the align given to resource placement code (reported by sashiko).
> > These are pre-existing issues and while they should be fixed
> > eventually, I've no plans on increasing the scope and complexity of
> > this series that is focused on solving real regressions caused by the
> > commit 9036bd0efcb6 ("PCI: Align head space better").
> >=20
> > For those who haven't read the previous version intros (no changes
> > from v4 in this):
> >=20
> > This series generalizes the resource placement algorithm. The commit
> > 9036bd0efcb6 ("PCI: Align head space better") special cased one
> > composite resource remainder case to fix a regression (in a long chain
> > of regression fixes). Unfortunately, it introduced another regression
> > (or a few, to be more accurate).
> >=20
> > Instead of building more special tricks, generalize the PCI resource
> > placement algorithm so it returns placement that gives better chances
> > for the greedy assignment algorithm to find suitable space for
> > subsequent assignments.
> >=20
> > In short words, the new approach tries to find a placement for the
> > current resource that blocks as little of the free space range as
> > possible, considering both alignment and continuous free span of the
> > remaining free space.
> >=20
> > In addition, the series corrects composite resource sizing to account
> > for gaps that have to be added due to alignment constraints and
> > remainder space not fully connecting (filling space all the way to
> > the bridge window align).
> >=20
> > More detailed explanations in the patches themselves.
> >=20
> > Unfortunately, this also causes yet another regression due to shuffling
> > resources around. I've left my quirk out of this version as it seems
> > the least likely approach to be used to resolve the issue. Some approac=
h
> > should still be applied but that decision seems largely independent of
> > this series. The main part of the quirk discussion is here:
> >=20
> >   https://lore.kernel.org/linux-pci/20261013130948.6231-9-ilpo.jarvinen=
@linux.intel.com/
> >=20
> > I find it likely that after this series the resources are packed tight
> > enough to solve also
> >   https://bugzilla.kernel.org/show_bug.cgi?id=3D220016
> > from more than a year back but that remains to be seen (if we can still
> > get the reporter to test it).
> >=20
> >=20
> > I planning on making another series to properly honor
> > pci=3Dresource_alignment and improve locking as I realized the current
> > approach allows parameter change to race with the fitting and
> > assignment algorithm.
> >=20
> > v5:
> > - Reordered series, "simple" patches first
> > - Added patch to skip resource with IORESOURCE_DISABLED
> > - Added patches to fix __ffs*() (__ffs64 & zero handling)
> > - Fix 2 more 1UL -> 1ULL, renamed roundup/down funcs to _u64
> > - Rework considering user/arch min align, always take it into
> >   account during placement if present (sashiko)
> > - Rename pci_init_pci_resreq_data() -> pci_init_resreq_data() and make
> >   it non-inline func
> > - Drop nested window fix (unnecessary and w/o complexity is less)
> > - Rename .user_align -> .min_align
> > - Use struct to store candidate selection parameters
> > - Rework candidate selection precedence
> > - Calculate odd-multiple starting "2 blocks resource" using both blocks
> > - Add a tie breaker to candidate selection using alignment of the left
> >   edge
> > - Do not use candidate logic if there's no full block or
> >   rr->min_align > align (the latter is due to pre-existing problems
> >   elsewhere).
> > - If no candidate is possible, return right edge of the empty res
> >   (not strictly necessary because one of the candidates is at res->star=
t
> >    and the caller should use large enough align if user align is presen=
t
> >    but it doesn't hurt either)
> > - Refactor pbus_size_mem() to support the new gap calculation
> > - Reworked gap calculation entirely
> > - Added debug print to sizing function
> > - Fix many grammar errors / typos / consistency improvements
> >=20
> > v4:
> > - Drop my own quirk patch (one approach should still be picked!)
> > - Use 1ULL to not lose bits in 32-bit case (sashiko)
> > - Copy avail flags from full_avail.flags (sashiko)
> > - Always return "resize" from pci_specified_resource_alignment() (sashi=
ko)
> >=20
> > v3:
> > - Add roundup/down_pow_of_two64() (new patch) to avoid problems if
> >   resource_size_t is 64-bit and unsigned long is 32-bit + use __ffs64()
> >   (multiple potential issues mentioned by sashiko)
> > - Do not print res->parent in parisc debug code as the resource is neve=
r
> >   in the resource tree (found by sashiko).
> > - Do not override user-alignment with the remainder moves (sashiko)
> > - Consider optional sizes properly when sizing bridge window gaps (sash=
iko)
> > - Move genoa quirk under arch/x86/
> > - Rename quirk's static resource variable
> >=20
> > v2:
> > - Add patch to cleanup parisc debug print (do dyndbg conversion)
> > - Add patch to prevent remainder tricks when alignment override is used
> >   (found by sashiko)
> > - Do not use PCIBIOS_MIN_IO/MEM but 1U as min align. The former seem
> >   address space lower bounds even if parisc arch code misleadingly
> >   uses them for ALIGN() call.
> > - Fix res->end + 1 overflow case (found by sashiko)
> > - Tweak debug print formatting
> > - Reworked the iomem black hole quirk (now based on the bridge)
> >=20
> >=20
> > Ilpo J=C3=A4rvinen (14):
> >   resource: Mark free space assigned
> >   parisc/PCI: Clean up resource debug print & use dynamic debug
> >   PCI: Don't size or assign disabled BARs
> >   PCI: Use __ffs64() for resource_size_t typed align
> >   PCI: Prevent zero align from reaching __ffs64()
> >   linux/log2.h: Add 64-bit roundup/down_pow_of_two_u64() variants
> >   PCI: Derive aligns[] array size in a define
> >   PCI: Honor alignment overrides
>=20
> I applied everything above to pci/resource for v7.5.

Thanks.

> >   PCI: Place resources to either edge of the window
> >   PCI: Separate align/raw size calculation from pbus_size_mem()
> >   PCI: Calculate bridge window with optional sizes from scratch
> >   PCI: Move size/align calculation fully into __pbus_size_mem()
> >   PCI: Fix composite resource sizing
> >   PCI: Add debug printing to window sizing
>=20
> It looks like the following are basically restructuring and low-risk,
> so if you want, we could probably apply those too?  (They don't apply
> cleanly as is without the others, but probably fixable.)
>=20
>   PCI: Separate align/raw size calculation from pbus_size_mem()
>   PCI: Move size/align calculation fully into __pbus_size_mem()

I think you'd need to take also (in order):

PCI: Calculate bridge window with optional sizes from scratch

While it changes the calculation, to me it feels low risk compared to=20
the main fixes in this series (the placement generalization and gap=20
calculation). There is an intentioanl functional change but it's not=20
intended to cause significant change in the calculation results which are=
=20
the most important thing, not how we ended up with the numbers. There may=
=20
be some rare corner cases where optional alignment is more accurately=20
calculated.

These three do cause me some headache as I've some follow up series (so=20
many that I've lost count by now) stacked above as they conflict with=20
these three somewhere (or one of their deps conflict).

Trying to prioritize the pending work to get the more important ones sent=
=20
first from those which relate to some only half-real corner cases (mostly)=
=20
sashiko comes up that are nice to fix but not that urgent.

Thanks again. I was almost there to send you a ping but got the first=20
applied mail right at the moment I was already writing the ping.

--=20
 i.

>   PCI: Add debug printing to window sizing
=20
> >  arch/alpha/kernel/pci.c          |   3 +-
> >  arch/arm/kernel/bios32.c         |   5 +-
> >  arch/m68k/kernel/pcibios.c       |   4 +-
> >  arch/mips/pci/pci-generic.c      |   5 +-
> >  arch/mips/pci/pci-legacy.c       |   5 +-
> >  arch/parisc/kernel/pci.c         |  20 +--
> >  arch/powerpc/kernel/pci-common.c |   5 +-
> >  arch/sh/drivers/pci/pci.c        |   5 +-
> >  arch/x86/pci/i386.c              |   5 +-
> >  arch/xtensa/kernel/pci.c         |   5 +-
> >  drivers/char/agp/intel-gtt.c     |   5 +-
> >  drivers/gpu/drm/i915/i915_gmch.c |   5 +-
> >  drivers/pci/pci.c                |   4 +-
> >  drivers/pci/pci.h                |   6 +
> >  drivers/pci/setup-bus.c          | 263 ++++++++++++++++++++-----------
> >  drivers/pci/setup-res.c          | 246 ++++++++++++++++++++++++++---
> >  include/linux/log2.h             |  52 ++++++
> >  include/linux/pci.h              |  15 +-
> >  kernel/resource.c                |   3 +-
> >  19 files changed, 510 insertions(+), 151 deletions(-)
> >=20
> >=20
> > base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> > --=20
> > 2.47.3
> >=20
>=20
--8323328-192868809-1796598381=:1188--
