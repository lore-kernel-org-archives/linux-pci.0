Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278734;
	b=A9YkQ+EiS2+5vEeZqCDmLwYjAjt0H4Hz+/r0sFjPF+0ewJ2BpM1xsl8/Rv+3KpLlXy5/
	 kldpo6egiGO6gwYGdkdHRJ4eTTCZE484GPUFLVNuM3tCnrtvEsfOwKjw2QvX+vwEQYKlT
	 MHIjnWB3b3rU8WA98jFyv+VrYMRmh14FSNWdRCU7skjcN9TUY8MGukvPvMJYEt41f6MsH
	 0CBIklzg7fKn4GWZ7Cb6N1c/z4K+NQVa2OQLaae5e0uY7G9yFSc7vMeLHtFJq2RXB+Otv
	 UlKDhWO/0+VMvajj3LVE7PAW1Enm5zqZCAePBFADTtJddb/raRcMa5io4Dw9h9sIo1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278734;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=75sLLlsZFL3cCqqjssQgzP+uReW7NJTL3vquTNmde7A=;
	b=dx7T5y6X2h8DEXuFchUi22wKZuaZRAv0hnqZqCrwk8elXdqOkGLz7U8Mz21iCvNkDXtL
	 IncXX4Dcp/1F1XgIYlkeW488aqOOoCXmIhUjPd1UnhCR9CkeV3X8d6eZvG+ed4uykJyGt
	 wR2t8xGwPa1SQ7MJjWnEqtqlnQcJ68TJDlU94HeTYJJaxOYuAGEbQNXSiJzTF99HifbvT
	 GBlH5mOvbIlD4BPB8oJTqh3e69hnFxEB+gyrZ6Hx+j+1rj1ZtP0rT99yfeHOv3o87Deix
	 jdB76uMS2FDy/o0f0mtyKYxaESHuP+niUyAdOCLfQUT55VkgK3bcVaNh4XCtyiwOXlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QuJpkRqH;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCBF606A31F
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 20:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECCBF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QuJpkRqH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797278734; x=1828814734;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=75sLLlsZFL3cCqqjssQgzP+uReW7NJTL3vquTNmde7A=;
  b=QuJpkRqHn4+FM5wbB2OPa8vl8RFvC+khuTy+l1u1AiRR4StgaV+jccrp
   aQPvJDhOBjrF5G1A64GATHHXhxcYeIWLBNOHbZNwD+fG8SB1Z8nL7UPgn
   bBSZqOzA9s+3WlThwswjRBXv9t03qEBgC16+AUS3JC1y1c4z2lU+RKCTr
   DJNe6UMzp8WzSSZXNKTUTU1QElQG+zKg8ZkLlvQNkYTsrU+d2813FzwaT
   qDgj0febWZ/RJteEUlHR0DwwQINZRzj45inQ/MAFJOb+lpttTswvcvCT2
   7zq/BziGGqslBJdrDfvBerEqf3ZZ6ciFwSfOKoS+vfoWsBqxefn1BqY1G
   Q==;
X-CSE-ConnectionGUID: Cv1ZF5UlTJa5IYnnSnApRg==
X-CSE-MsgGUID: 6fF8NMOATtWSXN2S39PogQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6237882"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6237882"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 12:05:33 -0800
X-CSE-ConnectionGUID: tc6nCGokR/OkaNHekdpO5w==
X-CSE-MsgGUID: B2TvC3TiS8uip8gRXg/Ntw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16675426"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 12:05:29 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 22:05:26 +0200 (EET)
To: sashiko-reviews@lists.linux.dev
cc: linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org, 
    amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
    intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v3 15/16] PCI: Keep the range of fixed resources when
 releasing them
In-Reply-To: <sashiko-outbox-269389@kernel.org>
Message-ID: <a7aa9c61-e81c-6a9b-5966-2993d29e752b@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com> <20261214193310.1954-16-ilpo.jarvinen@linux.intel.com> <sashiko-outbox-269389@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-665571494-1797278726=:44090"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-665571494-1797278726=:44090
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Mon, 14 Dec 2026, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] PCI: released fixed BARs omit IORESOURCE_UNSET, bypassing
>   mapping guards
> - [Low] PCI: preserved start on fixed BAR release can wrap in
>   pci_resize_resource()
> --
>=20
> commit 45b5b55b9ed7f1aaa22e4f07420455740a24b3c0
> Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
>=20
> PCI: Keep the range of fixed resources when releasing them
>=20
> This commit changes pci_resource_post_release() to return early for
> IORESOURCE_PCI_FIXED resources, preserving their start/end range and
> flags instead of zeroing the range and setting IORESOURCE_UNSET.
>=20
> > diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
> > index 17b0ecf44826f..effddf7ca252b 100644
> > --- a/drivers/pci/setup-res.c
> > +++ b/drivers/pci/setup-res.c
> > @@ -492,6 +492,10 @@ static void pci_resource_post_release(struct pci_d=
ev *dev, int resno)
> > =20
> >  =09pci_info(dev, "%s %pR: released\n", res_name, res);
> > =20
> > +=09/* Keep the range so that the fixed resource can be claimed again *=
/
> > +=09if (res->flags & IORESOURCE_PCI_FIXED)
> > +=09=09return;
> > +
> >  =09res->end =3D resource_size(res) - 1;
> >  =09res->start =3D 0;
> >  =09res->flags |=3D IORESOURCE_UNSET;
>=20
> [Severity: Medium]
> Can omitting IORESOURCE_UNSET and keeping res->start non-zero here let
> callers map a detached fixed resource?

This is plain wrong.

UNSET would invalidate res->start (make it a pseudo address), and nothing=
=20
would clear that flag either (which would make sashiko complain about that=
=20
problem).

> __pci_do_resource_release_and_resize() releases sibling fixed BARs or ROM=
s
> sharing the bridge window with a resized BAR.

This is not a realistic case.

> When reclaiming a fixed
> resource fails in pdev_assign_fixed_resources(), pci_resize_resource()
> still returns 0 with res->parent left NULL.
>=20
> Mapping helpers such as __pci_ioremap_resource() and pci_iomap_range()
> check IORESOURCE_UNSET or !start instead of res->parent, so callers can
> map a physical range that now belongs to another BAR or device.  For a
> detached fixed ROM, pci_map_rom() similarly maps the unclaimed range.

It must be pre-existing problem, PCI_FIXED resources never should have=20
UNSET but in practice this is just among bogus corner cases sashiko comes=
=20
up.

> [Severity: Low]
> Does preserving a non-zero res->start break pci_resize_resource() when th=
e
> target BAR itself has IORESOURCE_PCI_FIXED set?

Yeah, right. ...I actually knew it's gonna suggest this one. :-D

> Neither pci_resize_resource() nor __pci_do_resource_release_and_resize()
> rejects a fixed BAR.  After releasing resno, pci_resize_resource_set_size=
()
> calls resource_set_size(res, res_size), which computes res->start +
> res_size - 1 assuming res->start was zeroed.
>=20
> With res->start kept non-zero, this mutates the fixed BAR's end address a=
nd
> can wrap resource_size_t so res->end < res->start, leaving a detached,
> corrupted resource after pci_resize_resource() returns 0.  Should
> pci_resize_resource() reject IORESOURCE_PCI_FIXED resources up front?
>=20
>=20

--=20
 i.

--8323328-665571494-1797278726=:44090--
