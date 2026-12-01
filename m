Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145512;
	b=SXSzv5VsNz33NTdng0yGOje/uhcrFh5es02djJCYnLi0nptuwD16bktRZ4PfUsT6dliq
	 4wBmefQt7k8JvyQV94lvLinVcvCxViiu6azBghaq3gzUrrUuqE7MQsnIB1Fk2hmhMJt8W
	 i+Km38BwhekQ6hDZymPEAKDveG0qth5zhnY2/04W0VBJZnxKTU5PFVBUNCaqph6ASJh+S
	 i733cllYJrIKdgsd2h1ycusIiLHVkxwKGzuol38f724h9Sr4RFyFSgg0UnEvZJVqjsXM1
	 pdZwLSWEPc+m1cmcrrDbu2vVfOqrhcXXai3HMhtp8hYqK7xyxBy04guuAUWJBVOQ29g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145512;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=P2WKSPTaqtiC/BMm4whn2Nx3WAt1JUZbf2oByp5Lh4Y=;
	b=HbyNpMdBaI5kNt9CvYPLML4/UV5X96CE9QhhwYmm6gIDbcaLnIY0O5M0RdqkK3p2o2Kw
	 6rfFZj0tLQ/3l4qcw/Rcn6ldur2ht827PbV93iaDi9oQS3Arotv64eZmK11moXcn/We4u
	 QWVA4CqMBTgYuB73mI4BuyOIGZtG3tDGZJuNOZz0JEt6qTY1zg9DsQdpjneZd4Rd9Brr0
	 KSnZTAawwjl5Pbcoe1XbyM4a+wA3OSJ301ssTGQ6acgQI4PO4Kjpq1JM8xv2hHt9hlbbY
	 GT6oZkLxBA4KUEHHM5JMylHcOP0RLI0BHnCHCvso/8zGD6f+VfYGzQhb/WUWc/FGafg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JIkAvuzC;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD47606A32A;
	Tue,  1 Dec 2026 17:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD47606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JIkAvuzC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796145512; x=1827681512;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=P2WKSPTaqtiC/BMm4whn2Nx3WAt1JUZbf2oByp5Lh4Y=;
  b=JIkAvuzCjbGL1UUPxxpNMOmpn+qqxaXgSR3p/3NFJZxdwXtCfZNXrw24
   z4lKR9Qjw00UiRymK872PkL51nl5laadbfyd7scf+JbU0rcFqhLymQ7eM
   WE0az7Um5eLeHhYMuKq8nl3iEunHZIQZtMpMxLLa4T8YiR+tA75n4LMiL
   H22p3Ifd1g8IfVd3gGxfZAS1dO+s9Qj5MDPWlt+/KOtBIKy3V1TppUIPS
   L6Ai5LVuwS5bdseOgf+3bwtjD/35XG9FEvb2f4hjIwUs5K9E7kgslpMWo
   9GG4JOGzM4exQ0fxV9pATf5KqY8bd0t7TRFid+f1MUOT0c2VJNWyQouCA
   g==;
X-CSE-ConnectionGUID: Mk1FUFmHQyyOneLx+FDfow==
X-CSE-MsgGUID: 4FEQCMjDTEW0S7e94+009A==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5045947"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5045947"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 09:18:31 -0800
X-CSE-ConnectionGUID: KcIUFOe9RCSD9kWpS95uuA==
X-CSE-MsgGUID: 1mO5KqpxSIKUkW2JHNPMaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="14917734"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 09:18:28 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Tue, 1 Dec 2026 19:18:24 +0200 (EET)
To: Bjorn Helgaas <bhelgaas@google.com>
cc: linux-pci@vger.kernel.org, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
    LKML <linux-kernel@vger.kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 02/11] PCI: Use Header Type in
 __pci_bridge_assign_resources()
In-Reply-To: <20261109210714.3862-3-ilpo.jarvinen@linux.intel.com>
Message-ID: <24067d40-cb42-5f86-e878-0c1e56988dc2@linux.intel.com>
References: <20261109210714.3862-1-ilpo.jarvinen@linux.intel.com> <20261109210714.3862-3-ilpo.jarvinen@linux.intel.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-470676214-1796145504=:1168"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-470676214-1796145504=:1168
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Mon, 9 Nov 2026, Ilpo J=C3=A4rvinen wrote:

> Commit b2fb5cc57469 ("PCI: Rely on config space header type, not class
> code") converted bridge window sizing and assignment to use the Header
> Type but __pci_bridge_assign_resources() still uses the Class Code to
> decide how to program the bridge windows. A Type 1 bridge whose Class
> Code is not PCI_CLASS_BRIDGE_PCI gets its windows sized and assigned but
> they are never programmed into the bridge.
>=20
> Use the Header Type also in __pci_bridge_assign_resources().
>=20
> Signed-off-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
> Cc: stable@vger.kernel.org

This patch has been superceded by:

  https://lore.kernel.org/all/20261201155844.2278-5-ilpo.jarvinen@linux.int=
el.com/

--=20
 i.

--8323328-470676214-1796145504=:1168--
