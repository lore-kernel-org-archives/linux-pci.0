Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558918;
	b=5lfRa1Ia1+GVJ2OKA7Kh3Lub1Dawgeq/l0h4Ko4D2DmwqJNRYS5OBZmVKuyBs2ItD9PA
	 PFSCclmF4VkN5hIbvGM90JFpqhnuqvN5MJsMUug+8TB8D6AEmXLfG362ATzdUTA5M8UVR
	 yR9EdBTXSUA/NvXeI1/iyzhU+emiBpiGgfOpWAVMMMBXMV6caNLLOR2+fsdYPuFj19McE
	 V1ZVPZ06IzEz5/o5K0E8qua/bmtxeKtpasBNvIUaYTVgpL0GnE0VHsGpsNFyJppnRLYOO
	 C49P/WSfUOMarigEwnxan79RJ8vbN1np7Y23ea0xGQgyBXR/Gs9QHshJCCWSs8G9uMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558918;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=2iQ131ANbmCtJEU48K/eoBRFZWrP0W7JuPUtjcQ7ovc=;
	b=06EARsO89n1jNsrBMflUcdyE28IznVt+mE2zW9PuidjOuAXG3cBACBlSctW410NQe6T/
	 fnm0lDA3NMJt4QDQ6R19JfpwKHhM7kpbQjJ+QK7WhC16rEgQGwzFEgYIMRP7yUE8eHBd8
	 lgHq6NGu64xGxbY5RGmDQ3kiZ7v3gyZUAwYj2sIzRYI2a6NaovN+OhJqeD5zCGxwvLe/w
	 BWsXfnN4BNR79aC6PF2j8GVsb2X8slB8M5CO63LmFLNQicUHqyDcq5xaUQTVELIAiwMf4
	 BEnh2ljgydPHMaBjQKs7DS0l4w9Tu+PXKhtQA5hwuaMuMQ16A2oMAOmsO/Tevrt87WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X7wFJHQx;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021E9606A31F;
	Tue, 29 Dec 2026 15:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 021E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X7wFJHQx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798558918; x=1830094918;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=jHLrPzrsO1pg2AfrZ/ATu+TCwv0ybRXBjbX7yf+xpfo=;
  b=X7wFJHQx9OyzCJiEJrr7Ay/Egd/P4jNTqJJi5qAsEY6Xi3ZXNA9GxwKs
   aE2i2hLkiOnYERqOwTUimxDe2Tre+3iOD0QlehIRmDSHPMVYkRN3uZNOn
   Zs4go82HWHkrQ3G3zXl9pkrzgusT3Cx1npyT0H6sxfkElYIo4und4FB6g
   qe8JeldAyC6Ah8h2TNdCu746xEJBLrQngixh8ta9p0kRoNfReET4jA9n/
   zc6s96WeHLbRPzcMi//UquTGq+HSsP/qlHuDs4IbjxEPtZ6m3aAjXFYyb
   JdtQ/Nn0WHElngziu+zK8vt7Pt1zVRY20TvuGQ7jrk6ThJq8wRJtonPxQ
   Q==;
X-CSE-ConnectionGUID: tSb/TcAuSKaIGI/BKfnl+A==
X-CSE-MsgGUID: NrB8R/lJTqmPZjRivP1QDw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="1157800"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="1157800"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 07:41:56 -0800
X-CSE-ConnectionGUID: APfIIZ1ITtCVskdSJlOODw==
X-CSE-MsgGUID: uXfnqOFdRvGyuxNI02E8TQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="22219271"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.252])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 07:41:48 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Tue, 29 Dec 2026 17:41:45 +0200 (EET)
To: Yifan Feng <evanfengff@gmail.com>
cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>, 
    Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>, 
    Rob Herring <robh@kernel.org>, 
    =?ISO-8859-2?Q?Krzysztof_Wilczy=F1ski?= <kw@linux.com>, 
    Alex Deucher <alexander.deucher@amd.com>, 
    =?ISO-8859-15?Q?Christian_K=F6nig?= <christian.koenig@amd.com>, 
    Jani Nikula <jani.nikula@linux.intel.com>, 
    Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
    Rodrigo Vivi <rodrigo.vivi@intel.com>, 
    Tvrtko Ursulin <tursulin@ursulin.net>, 
    Matthew Brost <matthew.brost@intel.com>, 
    =?ISO-8859-15?Q?Thomas_Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>, 
    =?ISO-8859-2?Q?Micha=B3_Winiarski?= <michal.winiarski@intel.com>, 
    =?ISO-8859-15?Q?Ville_Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>, 
    David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
    dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
    intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
    Anthony Pighin <anthony.pighin@nokia.com>, 
    Jesse Barnes <jbarnes@virtuousgeek.org>, Yinghai Lu <yinghai@kernel.org>, 
    Alex Chiang <achiang@hp.com>, LKML <linux-kernel@vger.kernel.org>, 
    Yifan Feng <yifan.feng@bytedance.com>
Subject: Re: [PATCH v3 16/16] PCI: Release only PCI resources when releasing
 a resource tree
In-Reply-To: <20261228024453.89861-1-evanfengff@gmail.com>
Message-ID: <622e02fa-6cea-e0b7-282e-f1e922e4f0d1@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com> <20261214193310.1954-17-ilpo.jarvinen@linux.intel.com> <20261228024453.89861-1-evanfengff@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-2024359840-1798558905=:1145"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-2024359840-1798558905=:1145
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Sun, 27 Dec 2026, Yifan Feng wrote:

> On Mon, 14 Dec 2026, Ilpo J=C3=A4rvinen wrote:
>=20
> > pci_bridge_release_resources() and the BAR resize rollback release
> > everything underneath a bridge window using release_child_resources().
> > Releasing children does not differentiate between PCI resources and
> > other resources, such as regions requested by a driver, so resources
> > that are in use can be ripped out.
>=20
> I ran into this with a failed SHPC hot-add in QEMU and tested the
> series on that case.
>=20
> Setup: QEMU 7.2, q35, x86-64 with KVM. pcie-root-port ->
> pcie-pci-bridge -> pci-bridge with shpc=3Don (02:01.0) -> bus 03 with one
> edu device at boot (BAR 0 is 1 MiB, no driver). The memory window of
> 02:01.0 is [mem 0xfe200000-0xfe3fffff] and has no room to grow, because
> BAR 0 of 02:01.0 itself is at 0xfe400000. Then two hot-adds on bus 03:
> an e1000e (fits, the driver binds, link up) and a second edu device
> (does not fit).
>=20
> On pci/next (82b2a2eebcde) the second hot-add gives:
>=20
>   release child resource [mem 0xfe200000-0xfe2fffff]
>   release child resource [mem 0xfe300000-0xfe31ffff]
>   release child resource [mem 0xfe300000-0xfe31ffff]
>   release child resource [mem 0xfe320000-0xfe33ffff]
>   release child resource [mem 0xfe320000-0xfe33ffff]
>   release child resource [mem 0xfe340000-0xfe343fff]
>   release child resource [mem 0xfe340000-0xfe343fff]
>   shpchp 0000:02:01.0: bridge window [mem 0xfe200000-0xfe3fffff]: releasi=
ng
>   shpchp 0000:02:01.0: bridge window [mem size 0x00300000]: can't assign;=
 no space
>   e1000e 0000:03:02.0: BAR 0 [mem size 0x00020000]: can't assign; no spac=
e
>=20
> The BARs of the e1000e and the regions of its driver are gone from
> /proc/iomem and 02:01.0 is left without a memory window. Setting eth0
> down and up after that gives "eth0: Hardware Error" and no carrier.
>=20
> With v3 of this series (applied on ad6a20c6f7bd and merged into the
> same pci/next, with one conflict in the #include lines of
> drivers/pci/pci.h):
>=20
>   e1000e 0000:03:02.0: BAR 0 [mem 0xfe300000-0xfe31ffff]: can't release; =
contains resources in use
>=20
> The window and the BARs under it stay as they were, and eth0 still
> comes up with carrier. Only the new edu device is left without BAR 0.
>=20
> A second topology where the window can grow (one more pci-bridge with
> mem-reserve=3D8M above the SHPC bridge, three edu devices) behaves as
> before: the window grows from 2 to 3 MiB and all three BARs are
> assigned.
>=20
> Each case ran twice with the same result. A build of the series with
> KASAN and lockdep reported nothing in these cases. The BAR resize
> paths were not tested.
>=20
> Tested-by: Yifan Feng <yifan.feng@bytedance.com>

Hi,

Thanks for testing.

> One case is the same with and without the series, in case it is of
> interest. With a second edu device in place of the e1000e, so that no
> driver is bound on bus 03, the hot-add that does not fit still releases
> the window and both assigned BARs, and nothing is assigned afterwards:
>=20
>   pci 0000:03:01.0: BAR 0 [mem 0xfe200000-0xfe2fffff]: released
>   pci 0000:03:02.0: BAR 0 [mem 0xfe300000-0xfe3fffff]: released
>   shpchp 0000:02:01.0: bridge window [mem 0xfe200000-0xfe3fffff]: release=
d
>   shpchp 0000:02:01.0: bridge window [mem size 0x00300000]: can't assign;=
 no space
>=20
> Is that covered by your pending changes? I can test them with this
> setup too.

I'm not sure, but maybe the pending parts of the PCI resource placement=20
generalization series would address it. It usually does for the cases=20
where something was first assigned and fails later (but it's not clear=20
if it helps when HP actually ends up consuming some space for real).

https://lore.kernel.org/linux-pci/7c095dfa-a29d-b1ba-2858-e549390e0eca@linu=
x.intel.com/

(Note that some of those patches hare already been applied into what is=20
currently in pci/main and Linus' tree.)

If not, I can take a look if you have more complete information about the=
=20
setup and/or logs.


--=20
 i.

--8323328-2024359840-1798558905=:1145--
