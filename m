Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830128;
	b=jFf+ik/D4EzbEhOIz5xHB476qYRGaKwcaGpuG3H7yZIlPQG8bsqrYOWFX7iPU1FpbbXb
	 W6cOTVhv464pRYFlCDoDULdQ7cGPJngtr3yCw9ULocv1tbPQnpph6JYOcBzhYLlg7U+NU
	 kR4g0XoH9EoOzbVhbJnqJZvuolpFx1jgM11ljxhmmUWaNP8qTIPrOE66QtBDMT72XZS48
	 hHWvPexOmChhqkmmEDFNf04wE7ro3TeL+x571V0IbN8/vwk3ZaAdzQdMYwXV2QcnBp1J1
	 5knDvvL/wlOfugqgs9wZkqezUxunyQfy2zRZ9zyhUDwOXfVwHk0RIzG05N3WpyB++LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830128;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=w3NIuYlEQbmCdEcDuvAa6XmHuOHVNJMe+JHzMx9fhyA=;
	b=cIrxpffcd7XeI1pK/537//oINRbh8YK0RwQlwq9ycJeLAaIEcNPDUnc2mnM/dWLbRzBr
	 RbQyg66+shr8zpIWmAIysxsf3vi260YGAsYhNuu0aojlbwx65ScU9v59Vptb/EfmrIM2e
	 P07vCQushF+zQcsDNsrCoMxkr/lVxsn/A6RZu4TfqUB7FKIxH6Nve97OP04OtsPGaYXlI
	 iFTF3LCOZEOLpOMoWfonxROdoPjtLnnfYRoadhsLgdFdp6re+/H8357NOs+wK1C7UZTGH
	 L5VtMyGQlbkm0Utex3cfgl56s8ZUni0sLFQ3H1lHioENep7oEaf+yOzWs6Ke6fWMo4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ANti4SXE;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EDC606A685;
	Wed,  9 Dec 2026 15:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3EDC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ANti4SXE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796830128; x=1828366128;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=w3NIuYlEQbmCdEcDuvAa6XmHuOHVNJMe+JHzMx9fhyA=;
  b=ANti4SXEWogh3N2K2t9NC0BvdPwyhY1D/5nda2U+C2MaxjXJFhUa3ZgX
   Exw0804E9lzjFbk/c0YgDll93Lf7EdpqzHkbjLzhJimFyBVV21qUcCo1e
   jN51Hbk5tL+DVeUok9bYExlJDFLwOT4ef5fs9tNQKf0aBWkgL4/OzlWl5
   xCWTjT/bsH11roIh8C969JGxKLnCjqR1gXpPWuq/taQs49f/XuS9mHnUi
   /0cHRFkbI28Cx6NAr4rH5pGzoQOC22ilHOkGviS30NdmhJ3f0zOmnNqKZ
   fMsCFgl+GaDNYzFzIfH8CwVw1SCbArIZN++pYBg3jKU/ZAhQvqYebYVgY
   g==;
X-CSE-ConnectionGUID: 6EdX+N7lSfqxswYaWmI/Ew==
X-CSE-MsgGUID: NeycPbIHQSawnXsQDEsEFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5827439"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5827439"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:28:47 -0800
X-CSE-ConnectionGUID: Yru5t26sR4yqtu5emhNNTg==
X-CSE-MsgGUID: /fRa6YnQSQiwfG/BoNBE2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15258400"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 09 Dec 2026 07:28:45 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 11FC299; Wed, 09 Dec 2026 16:28:44 +0100 (CET)
Date: Wed, 9 Dec 2026 16:28:44 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: =?utf-8?B?SsOpcsOpbXk=?= Carrat <jeremy.carrat@icloud.com>
Cc: Mika Westerberg <westeri@kernel.org>,
	Andreas Noever <andreas.noever@gmail.com>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>, linux-usb@vger.kernel.org,
	linux-pci@vger.kernel.org, Lukas Wunner <lukas@wunner.de>
Subject: Re: thunderbolt/pciehp: Apple Thunderbolt Gigabit Ethernet adapter
 often fails to come up on MacBookPro10,1
Message-ID: <20261209152844.GM210128@black.igk.intel.com>
References: <179681523443.3740.1614337563862219452@icloud.com>
 <20261209115659.GL210128@black.igk.intel.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209115659.GL210128@black.igk.intel.com>

On Wed, Dec 09, 2026 at 12:56:59PM +0100, Mika Westerberg wrote:
> Hi,
> 
> On Wed, Dec 09, 2026 at 12:20:34PM +0100, Jérémy Carrat wrote:
> > Hi,
> > 
> > The Apple Thunderbolt to Gigabit Ethernet adapter (Port Ridge 8086:1549 +
> > BCM57762 14e4:1682) often fails to come up, or drops shortly after, on a
> > MacBookPro10,1 (Cactus Ridge 4C, 8086:1547, software connection manager).
> > The same adapter and cable work fine on a MacBook Pro (mid 2015,
> > Thunderbolt 2) running macOS, so I don't think the adapter is at fault.
> 
> It used to work well. This was the system I used to develop the full SW CM
> support so it was tested quite much at the time. I still have CR based mac
> here, if it still boots I will try it on my side.

To my surprise it booted fine and tried several times the Port Ridge
ethernet dongle (tg3), and I did not see any issues. I'm running a tiny
buildroot so not a real distro but I don't think that matters.
