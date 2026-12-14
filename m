Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280747;
	b=M41Hs4cGQfhz8sRQobtf8NKkE4IGVO8rHiujJw4lR32ZVwmzI90x1/1nwolEIhBOf627
	 p3Cjha6WMoJDZikp8U/eQGSWXWo9GeKRqJIoebJqN0ptq0HAYC0qLV0TAcNLyGD2J1aHu
	 phycuW8SUfJTeOHkSMvBcRWM7px6Rdf/5doLWVFipBf9haaOqQeySlbm/j9k59s9pz0Jh
	 YVNEhGCHLd7tdH4YAY/p5CVF05Ukr6w8rZtjXY+jIxeMSkoJoicN2MYEUI3k5PWUaezpC
	 T3gYCJSNve/Zf96NdH5Lcz7NsiZKmMswWBOBdwWMLBUTFWf8DPGIpKnRb1fcV8RQuLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280747;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=41kV/bqJ1TTKUqjNlTcBAQA3DG+GfUaT80WOVqELO/A=;
	b=LIfdZLgXwNU1cpPf9AyIW/KbrR8moG+2aBWdd9Kb3/k/+/LSHw+Jj/cGBnlEXb6JHlRT
	 w8r5vbIwo/qbMJErjD7ww4005rVd0+lbX3snM8Hj6JHdOR46ImgBHn28qbtVhIG6bEB94
	 VOyXXYefmXq79KBI19pxKZ2k8SKYwrcNGXtiSPtVXaECSZJJ9LW0GFyaIQZcEjpJR2Yue
	 YtAt6UWI47Xq39XL+63e3KQZLpjO6hW64PV8kzsRsq4PRHu2e2M2IpNBRWGyeRIw5L0IM
	 nMHTwIWjYEm3YMdTArs9PWLj02mJ3TSTk7SR5TAYsZi4YqwxEz2zKM11urPCeoehX8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BX69hCXQ;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3658F606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 20:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3658F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BX69hCXQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797280746; x=1828816746;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=41kV/bqJ1TTKUqjNlTcBAQA3DG+GfUaT80WOVqELO/A=;
  b=BX69hCXQK/xGcJjsZ4XG+T+sWmpXSMp2v1fezQ7daP/QIRbxf1y43P+H
   hKT1YfvLRmk6qJSVVUxVHPrycu/3GO6rAHyCvahyUS6i3yauJpu5ke9RC
   Jp+DDCiHXd3e6ufDPJjiwLFPpO4lY/Qu6vclmaLfNSCgib/Eitsu5uvpy
   eWwb8DeCinkGX+xL0Hua3rSpZ0dmqrFyVny4i/aXcMFSs5B7vtiqdoXT7
   eWfF7SXFHA24ImPuOVlzKtul59Nv64mtHj1rHhf5JPErHooHU6aQKlN6W
   C5zkPYhs+DidHPTQ0tFMYugbcIQKNrVckjCS1zDsqsPPtQNmiEYsL/XHS
   Q==;
X-CSE-ConnectionGUID: BpKR46jmRz2HyO5ivUwYFQ==
X-CSE-MsgGUID: 0bjQNvOoQDuLg5PMUm8r6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6334583"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6334583"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 12:39:05 -0800
X-CSE-ConnectionGUID: 00qqEevvTNGCjHwYHeNj9Q==
X-CSE-MsgGUID: CJkt3YAtSjWgyv0mevnmvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16951552"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 12:39:03 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 22:38:59 +0200 (EET)
To: sashiko-reviews@lists.linux.dev
cc: linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org, 
    amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
    intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v3 09/16] PCI: Do not release resources with children in
 pci_release_resource()
In-Reply-To: <sashiko-outbox-269384@kernel.org>
Message-ID: <e3592c2f-8d71-4666-d35a-4ea463d43bc5@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com> <20261214193310.1954-10-ilpo.jarvinen@linux.intel.com> <sashiko-outbox-269384@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-1128544652-1797280739=:44090"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-1128544652-1797280739=:44090
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Mon, 14 Dec 2026, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] PCI: missing Fixes trailer for pci_release_resource() bug fix
> --
>=20
> commit eb92f8dc53560eb23b7c0b72bd6243a40db8b374
> Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
>=20
> > PCI: Do not release resources with children in pci_release_resource()
> >
> > pci_release_resource() releases the resource using release_resource()
> > which detaches the resource from the resource tree together with its
> > descendants. The descendants remain attached to the released resource
> > and keep their addresses. Once the resource is assigned elsewhere, the
> > descendants may end up outside of their parent, corrupting the resource
> > tree.
> >
> > None of the callers wants that. pbus_reassign_bridge_resources() only
> > releases bridge windows that have no children. The BAR resize rollback
> > releases the children before releasing the resource itself. The BARs
> > released before BAR resize, however, are released even if they contain
> > regions requested by a driver, and the resize may then move such a BAR
> > from underneath those regions.
> >
> > Use release_leaf_resource() in pci_release_resource() to return -EBUSY
> > if the resource has children. Remove a BAR that cannot be released from
> > the saved resources so that the BAR resize rollback leaves it alone, an=
d
> > fail BAR resize if it is the resized BAR.
> >
> > pbus_reassign_bridge_resources() checks for children without holding
> > resource_lock, so a child may still appear before the release. Remove
> > such a bridge window from the saved resources too so that the rollback
> > does not release the resources underneath it.
> >
> > __assign_resources_sorted() releases the resources it assigned when
> > rolling back an assignment. Nothing can be assigned underneath them yet=
,
> > so the release is not expected to fail. Should it fail anyway, keep the
> > resource assigned like the resources that do not need to be released.
> >
> > As the release can now fail, log both outcomes.
> >
> > Signed-off-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
>=20
> [Severity: Low]
> This fixes pci_release_resource() detaching resources with children and
> the unlocked res->child check in pbus_reassign_bridge_resources(), both
> introduced in commit 8bb705e3e79d ("PCI: Add pci_resize_resource() for
> resizing BARs").  Should this include:
>=20
>   Fixes: 8bb705e3e79d ("PCI: Add pci_resize_resource() for resizing BARs"=
)

I don't know a case with the current code that would trigger this, thus=20
the tag was not included.

This is more preparation for future when lots of things can happen that do=
=20
not today (so this acts as an added sanity check).

--=20
 i.

--8323328-1128544652-1797280739=:44090--
