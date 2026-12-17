Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507011;
	b=lkkeUAUCy/A7mO3y3Te0GunJo/TzJyeZm2Lu1jql3mhvOV0JVs6pstKXP+fvLnqbDseB
	 4GTIv16IGaldYI7ahz2Nn8YbBe7+IblKcHZ2yOKTOoiUX2ND+flNasrj4lhcuOvD1ZwaS
	 u9j1HcPBkNl2Zof2lybJuowHVp1Qsw4FT4TPB3JDajLA8vRdCcHSYn2nbbBxKwAWTOw29
	 P+NMew1Oe0k8rhyc+f/oflEt1XRdmDk2Hz1oP7F/6q9/R7MeabMGf7NjCzTXynRI5LiT+
	 ofE1wtOL4XPN1e97s1QoxFtDQ68imnq/RCcziSGNcUdlUiqNdd42gAEBoC71W7kBlaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507011;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zLz8dKpmYOrv429lokxYiGEvdr4ejXMTa21lfjZ/kGA=;
	b=iRJs2cOibtWOu+atGTp5UUGlz27mBAQfnbhub54z9dgefIRmAnCkrgPqaqc8Ks/j3BfN
	 TkYm3pfSkGmN8XavCvl0CU5zRIhO5860bG8da1elznfnsjvVWWR5mS/l38XTf0LgUuEa7
	 +XbHSa92wRn66l2FV6886e6HkDLUuLcFjtptUIK3dnowVF/6pGomeuRUoDiISUDf/KKnb
	 y1SJjZyXriN4pHxTJQirukw9t+gc4s+W9k1GfdlbFf7jpghBcowsftb6KgYNQMr2/Nbla
	 61zz+eJMIucJotDT0j9ZlA7zWad0WzFBDERdTXqYJkxWs+kWj13uiFo7L+VgkmGpdrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k6tkItqy;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26802606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 11:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26802606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k6tkItqy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797507011; x=1829043011;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=zLz8dKpmYOrv429lokxYiGEvdr4ejXMTa21lfjZ/kGA=;
  b=k6tkItqy2LcvaFFuDwB6v8QgUWb+mp2wk6ZSeeYk2yWWbsTgqQNiGuzH
   RNq8vYJ9GQUOKhoanL8zYBp/fcK1RVFLfU7s/gR/bYGXC0fftJM9gnyul
   Unyb5p3acOmxEgm+U0hpeg0NWxeRTXxLeRuuUo4DoX2+WZdMFEqBYsszF
   hyREtHscPBn1XyQV00Ac83jEUS+phi7GBlDqoDkaEu5cNXDQ7ri2nWuiC
   Xa0xqogP+8WMrZ2ocxMMsuuuEgXTr1J26bMd/BBh8BgvNImQ9vry9N5wa
   ziKaBl/bMmxKoX2Fxigx4cYTiFfKkKBCnfg4h8mwUm8V0hofRu6PwQhod
   w==;
X-CSE-ConnectionGUID: a2Bp0DL/SZuMAouSfZ7z4w==
X-CSE-MsgGUID: qi/qz81WQ+OadwXa57Enlw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6634905"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6634905"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 03:30:10 -0800
X-CSE-ConnectionGUID: tVQCtI+RThu+3bYIQ6QM6g==
X-CSE-MsgGUID: v7DvT0syRHSw/jhqzaO59w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17396041"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa004.jf.intel.com with ESMTP; 17 Dec 2026 03:30:10 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 96AD199; Thu, 17 Dec 2026 12:30:08 +0100 (CET)
Date: Thu, 17 Dec 2026 12:30:08 +0100
From: "mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>
To: Bob DeLima <bob.delima@live.com>
Cc: "helgaas@kernel.org" <helgaas@kernel.org>,
	"rodrigo.vivi@intel.com" <rodrigo.vivi@intel.com>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>
Subject: Re: PCI/ASPM: Intel DG2 audio function (8086:4f92) keeps L1 off on
 an Arc A380's upstream link
Message-ID: <20261217113008.GO210128@black.igk.intel.com>
References: <QR3PR80MB997958F90BD24347D61D719B99EA5D2@QR3PR80MB997958.lamprd80.prod.outlook.com>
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
In-Reply-To: <QR3PR80MB997958F90BD24347D61D719B99EA5D2@QR3PR80MB997958.lamprd80.prod.outlook.com>

Hi,

On Thu, Dec 17, 2026 at 04:05:36AM +0000, Bob DeLima wrote:
> Hi,
> 
> The "Make Intel DG2 L1 acceptable latency unlimited" quirk covers the
> graphics function of my Arc A380 (8086:56a5) but not its HDMI audio
> function (8086:4f92) behind the same on-card switch. On my system that
> appears to keep ASPM L1 disabled on the link between the CPU root port
> and the card, and the card idles at about 18 W instead of about 0.6 W.
> 
> System: Debian 13, kernel 7.3.4+deb13-amd64, Core i7-9700 on an ASUS ROG
> Maximus XI Hero, Arc A380, CONFIG_PCIEASPM_DEFAULT=y, pcie_aspm policy
> set to powersave at runtime.
> 
> Topology (L1 exit latency from LnkCap):
> 00:01.0 Root Port [8086:1901]          L1 <8us   ASPM Disabled
>  01:00.0 Switch Upstream [8086:4fa1]   L1 <64us  ASPM Disabled
>   02:01.0 Switch Downstream [8086:4fa4] -> 03:00.0 DG2 [Arc A380] [8086:56a5]   L1 Enabled
>   02:04.0 Switch Downstream [8086:4fa4] -> 04:00.0 DG2 Audio [8086:4f92]        L1 Enabled
> 
> Boot log has the quirk firing for the GPU function only:
>   pci 0000:03:00.0: ASPM: overriding L1 acceptable latency from 0x0 to 0x7
> 04:00.0 reports DevCap "Latency L0s <4us, L1 <64us". As I read
> pcie_aspm_check_latency(), the root-port link then needs
> 64us (01:00.0 exit latency) + 1us (switch hop) > 64us, so L1 is cleared
> on that link. This is an inference from reading the code; I have not
> traced it on a debug kernel.
> 
> Workaround: setting Link Control ASPM L1 by hand with setpci on 00:01.0
> and 01:00.0 drops idle power from 18.05 W to 0.57 W (card power sensor,
> read via qmassa). Under a video encode (video engine ~75% busy) power is
> about 27 W and returns to about 0.6 W within ~10 s after the job ends.
> No AER or driver messages, and the AER status on 01:00.0 stayed clear.
> 
> Not tested: whether the audio function actually tolerates the longer wake
> latency (no display is attached, so HDMI audio is unused here).
> 
> Would you accept adding the DG2 audio device IDs (4f92 is the one I can
> see; I have not checked the others) to the same quirk, or is there a
> better way to handle this? Happy to test patches. I can send full
> lspci -vvv output if useful.

I would expect it tolerates that just fine but let's see if the graphics
folks have any comments.
