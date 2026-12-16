Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420949;
	b=dD0m5A/zc4fOPcb7SFiCSeg1K194ppFZ007Vyi6Hz2BFStXQ0i21YNtzpBOWXmz0lnrT
	 np7hirfizG7b5pbZPUjMfe1no/giJJp/F70BP1xzN3t+efMuexUtZJZOIM/ms6QiWygAc
	 zm87DqHnH5vIo1a4QfEewvc1SqR9eYu2HLN5UbRpYGec9MNQj34olI0GxNtTznb43y/oa
	 t3E9DToFjdG7bear6Pp3YaTZsDGYb2jcm8Rr3yrQNLisKMYXDJ7oC39Gh99vc68NMevXJ
	 8G8PoSlyDyv4p2j/ePbJY2U38RhjC733arIxO09kQbulJdCOzbdG2LkoeM97rriwHbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420949;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=fZfbpIybE+pbyhUteNDeb3DmyPy32QxrqZguNV3mB9M=;
	b=Z+WBe2T+Uzam3Dsd5raIj/NQmQcd5pEqt0ipHYilQol/OWEEACjs1S2FPJS5QIJgvBEc
	 uIvU25mCBc7ab49aovS3F0+6Xsl5fWJSzcyBhKxP2ZZFdbbOTi+zC02QUac7XZ+41Si0I
	 gcK6EIHCpZjaAuA28ExdOpJwuJWPwefyGOjW4wmL9DQtTnqFR1nEfWI8QCjUD5QILn2EM
	 4eQs+sR3jI2sgbqM+W1sTZEPAQ+GQYfG/Kz2W8oLIkr1a63kaPaciGiNkJsqcSYADas4H
	 mP4APKFUyXjYR/9k5Q1RikMluT+BtoDmVv4eckoTw5kp9zhKAKiG7FkO9hlXq1lCImQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DgoKZhhe;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA112606A31D;
	Wed, 16 Dec 2026 11:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA112606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DgoKZhhe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797420949; x=1828956949;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=fZfbpIybE+pbyhUteNDeb3DmyPy32QxrqZguNV3mB9M=;
  b=DgoKZhheV5XXEP3IXjgbd7Ukf94MfunqUpMZVvkE/nCVzOfOWEZm8ftF
   eDNQhFWpaLpt/DXCCiHnUOmm7CYY/McfdIA9focZ2otDr4VmlLQ5fch7b
   wDuOyPAidFf1quHxUWRdb5Iw2jl1DEBctG3CyKLccOIwUeelIDq4p142S
   FNYfGzlsVv236uQ4S++mQsffCRMWSs5ixdFqwDABe2mx7sp4LdVBWjtxM
   ewpVqfsvA9T+uP94a67pBVwHdsql53Uh+aE9cUJA7VzqqDy0H5kmWsofB
   WVLH1Nwq9TMhBL8M/TysKOqDF8qs8ptQmVOWfGqKnkD1ewTZG6x2Av4Fr
   Q==;
X-CSE-ConnectionGUID: oSBQ/LzgSuCTgAi3DPajtQ==
X-CSE-MsgGUID: 070wYCLUSiOQ9sZh4hiuGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6526778"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6526778"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 03:35:49 -0800
X-CSE-ConnectionGUID: sAD9Ix/LTHK/seI7PfK0Vg==
X-CSE-MsgGUID: 14U1CGRqT+WH1b28ua/RSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17816696"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 03:35:46 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 16 Dec 2026 13:35:42 +0200 (EET)
To: Lukas Wunner <lukas@wunner.de>
cc: Priyank Rathod <rathodpriyank@google.com>, 
    Bjorn Helgaas <bhelgaas@google.com>, 
    Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
    linux-pci@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] PCI/DPC: Avoid NULL pointer dereference if Root Port
 has no subordinate bus
In-Reply-To: <ayJtUyhQTkdEKJKw@wunner.de>
Message-ID: <f7a5807c-a63c-595c-7454-88a11b11253f@linux.intel.com>
References: <20261216040921.1060098-2-rathodpriyank@google.com> <ayJtUyhQTkdEKJKw@wunner.de>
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

On Wed, 16 Dec 2026, Lukas Wunner wrote:

> On Wed, Dec 16, 2026 at 04:09:22AM +0000, Priyank Rathod wrote:
> > dpc_process_rp_pio_error() dereferences pdev->subordinate to determine
> > whether the TLP log was captured in Flit mode.  A Root Port may have no
> > subordinate bus, e.g. when bus number allocation failed during
> > enumeration, in which case an RP PIO error dereferences a NULL pointer.
> > 
> > - Treat the TLP log as non-Flit if there is no subordinate bus.
> 
> This means that an incorrect TLP Log may be dumped if allocation of
> struct pci_bus failed.  I guess that's better than crashing, but I'm
> wondering if it should be dumped at all in such situations?  Is a
> TLP Log useful if its correctness isn't guaranteed?  (Honest question.)

I was actually wondering the same thing, when I saw this patch.

-- 
 i.

