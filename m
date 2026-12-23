Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985441;
	b=qK1JVcWzUEI/KUVdwt5WmmJGgsy/CYnsq4zonG1z9jOlCVdQfx8I4j2V2ucfSVTYy/IF
	 x20N5JF06O4U0iPtjSDopJ13B1E8dJ6Eq/SxqxWF5917Cv1aItiRiHDbdwpwaanJQ/RIy
	 QGsiKm54GYr0xukWBDO9tTtki/gwGgH3QddA8UtMBtr6l9TZiK/VviA+DVft1ogXIbL1r
	 jLwxDu6FVY78lI692taSpcN/Fzui9ppt5+2rOWXHJEgH28+dvJgCT2lsJkvmcn1ruEkcS
	 SrHXFRcIup0N/7LHV+kPbwT6Xkx5j3CYSYqBg5oYlZSgAROZOgn4OLe0uX/CAyHCFzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985441;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=ll6DdEn6XPT3qnfk8lkB6A8gSAuNMOdkSUbR454CLj0=;
	b=A01lu/vyTjB7ER1fHye7gEm7K3vzeUulnydPtz1rLxxmRvmV7ur0+c2MPt0hz+hjwE1h
	 +UVza+ExuyxKq3fwKttgPUxQvPE10fadX/uAnaaeYW1t6wOZZBh+xZ9fmzpvTVf84G+2M
	 0VQ8Vr9lcwtL/WIYAuU7z37FqO8ZQzPS4OBvVmdWfuClXKkynXT797eRFrgVQwGysWXEZ
	 j1Hn9pwrzs1W32M2thSGPIUY+o4YWUGn3OaWvXZb3Utefm0gZe8b5A8j13BNBxYBoq7GS
	 2eb7mggECDvE+9qFxMqzWroXWTLiNbaWd7RkBsREPuatJEwO0kt8G9CrFgb7A5iug2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W3xtena5;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3790D606A31A;
	Wed, 23 Dec 2026 00:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3790D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W3xtena5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797985440; x=1829521440;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=ll6DdEn6XPT3qnfk8lkB6A8gSAuNMOdkSUbR454CLj0=;
  b=W3xtena5dyAfojD1rAPRCynKeLYiNqjqz7TTIht+x/eTwWi26Ss9OUu1
   g9vW61QwBeVa/TSFMA8F5kcejyv4BIcgy+2we3wYEIGr0MozI+dJMuDFJ
   dIDFLwopYCJsH2jfJKS2zsMH8wvjXzk1eZfuW2IO2AqEtiwdLm7VYiM5u
   eYWesSDOB4VNp+s1wugfQHW+kA9bHhxXcjeoHYtdaWoP458Iwcr+jXmtl
   1taRoXtoDjHtxHOxF14fvD23FF8Fs4WkXIl6bkwZVnqB80uBDYbyryJdV
   PmXmH5pR22KPEIBMHL2mLUogmlRazuzVuhfRz/6DxVXit1zXCYuRuHREA
   A==;
X-CSE-ConnectionGUID: w4ZGloVqQSOK6SB2wj+XEQ==
X-CSE-MsgGUID: VOY7QzhfS1O+Dhh0KRecyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7035523"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7035523"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 16:23:59 -0800
X-CSE-ConnectionGUID: VDOFJBWQQi2iD9io2HLKkw==
X-CSE-MsgGUID: lqXvRtxuSuSbTZNEyJwzHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="18931576"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.138])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 16:23:58 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 23 Dec 2026 02:23:54 +0200 (EET)
To: Yifan Feng <evanfengff@gmail.com>
cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] PCI: Keep the size found in a bridge memory window as
 optional size
In-Reply-To: <20261222223934.65512-1-evanfengff@gmail.com>
Message-ID: <95627a3b-b197-324c-41fb-8cbdf7e68157@linux.intel.com>
References: <20261221221534.54405-1-evanfengff@gmail.com> <fda03a07-762a-aa5d-b9cb-de84eb9f67bc@linux.intel.com> <20261222223934.65512-1-evanfengff@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-192843895-1797985434=:1254"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-192843895-1797985434=:1254
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Tue, 22 Dec 2026, Yifan Feng wrote:

> On Tue, 22 Dec 2026, Ilpo J=C3=A4rvinen wrote:
>=20
> > Kernel saw very much correctly that the window is unused. For future
> > hoptplug reserve, we've hpmemsize parameter. If that parameter doesn't
> > work in your case, then it should be fixed.
>=20
> Thanks for the review. You are right, and the parameter does not work
> here. __pci_bus_size_bridges() adds the reserve only when
> is_hotplug_bridge is set, and nothing sets it for this bridge: it is a
> conventional PCI bridge whose slots are handled by acpiphp, and acpiphp
> sets the flag only in enable_slot(), for a bridge it finds in a slot.
> With pci=3Dhpmmiosize=3D64M,hpmmioprefsize=3D256M,hpiosize=3D8K,hpbussize=
=3D8 the
> card fails in the same way.
>=20
> > This proposed change means a window can never shrink, doesn't it? Which=
 in
> > turn means some other cases will break.
>=20
> It does. In my own test a 512 MiB BAR below a rescanned bridge is
> assigned without the patch and fails with it. Please drop this patch.
>
> > Too little information to actually see the root cause. This is just
> > secondary effects and the root cause occurs earlier.
>=20
> The setup is QEMU -M pc with an empty "-device pci-bridge" (00:03.0,
> bus 04). I remove the bridge through sysfs and rescan.

Yeah, it would nice to have remove+rescan cycle always working, because=20
that's the user expectation.

> The kernel then
> prints
>=20
>   pci 0000:00:03.0: disabling bridge window [mem 0xfe200000-0xfe3fffff] t=
o [bus 04] (unused)
>=20
> and an e1000 added to that bus later gets no memory for its BAR 0.

I wonder why this actually occurred. Didn't it try to size it again at all=
=20
or was the upstream window pinned so there wasn't enough space there and=20
it couldn't be enlarged?

> > Don't you specifically ask for this problem to happen with hpmemsize=3D=
0
> > param (that no reserve is left by the kernel)?
>=20
> No, it happens without any pci=3D option. hpmemsize=3D0 was only needed f=
or
> a second setup with PCIe root ports.

Ack.

> > In addition, I actually would want to do realloc=3Doff such that nothin=
g is
> > released or downsized, it would just keeps the sizes as they are
>=20
> Would it be acceptable to set is_hotplug_bridge when acpiphp registers
> slots below a bridge,

I'm not sure, sorry. These things are very delicate but I'd tend to think=
=20
that flag is supposed to be set on for anything that does some kind of=20
hotplug.

Quickly looking through all is_hotplug_bridge use, it doesn't look very=20
dangerous flag to set.

> as quirk_hotplug_bridge() does for one bridge
> model, so that hpmemsize works there? Or is it better to wait for your
> pending changes? I can test them with this setup.

Up to you.

In any case, there won't be much happening until January from my part. I=20
was planning on making the large part of my pending changes available=20
through my own git.kernel.org tree once I get the ReBAR aware stuff tested=
=20
so people could better test them early (they are in multiple stacked=20
series so upstreaming them all is expected to take some time).

--=20
 i.

--8323328-192843895-1797985434=:1254--
