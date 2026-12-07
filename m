Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622060;
	b=HXRQirv+uM8MxVjq8Vlt7sNAhAye8d8xZ+BmMt5xicoDZq+8BOrM0Hz59FwmJWFcEpE7
	 O9oLcQzBGNSJqF5sR50D5GxQ2+oHgb3w87sYyKy9sUV18A4W35HhixOsK2mu6a5SuCiJL
	 UEvNd4Xt+1GTL6lf6uQ+AFTf2K5mgG947NyRDB3TaSlIzyj2PN1Nbk54T0Nlkm2PVgZhK
	 LZfMDyQFGKl6OVaQisvYwcO/rVsS0ndJwGwd8eFWb+8avcYsMEB7W3bnmF0VuKTkxuNgS
	 zay0PI4ZRhOVelH6jPq+xlOkGvRullU2PZ93ViknLVEursHLjiKcRcd/p+yxGpk5DTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622060;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cGgVSqP2hkXJA49bCgXSXHMhgMlp2mWZASIfJeGFbjY=;
	b=pjQ/Q59tRHgyBxB2KqnHOxpTgtQvGEONaXcOE13LFT/T5YpoCeV7fRB8vUrgmeFI+c36
	 jdsaky7FB6V9uw8lHQjP6e9OrTBhe+lRIpuDieh93hpuLw30/oSi4tM2V5GMxONCMnL9k
	 hZix4CxC70CzaEokPLhoUzgT8jcX/Tl9sIwufHoVe6fBQ+Hw1SAUm7Jl+eIIK23vLbJBM
	 PHcazc3w3enofaiRet+Qn8LRrEcGcjpkyRAk/kgkOCsVCcD0a0Yq6utAHi6zyijQiq3qs
	 MNlw0LfdQlStBTVPhkhCH1Z5j/hZwVluWOJslmRixaNk0Ll7ag2d6H/lC4+ZTS/nQvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L8O0uuLV;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7283C606A31D;
	Mon,  7 Dec 2026 05:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7283C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L8O0uuLV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796622060; x=1828158060;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=cGgVSqP2hkXJA49bCgXSXHMhgMlp2mWZASIfJeGFbjY=;
  b=L8O0uuLVOV7DuH0yBN1+h6ylWAM7N+t0b+beO+1/kX724QQx5sQIJO2u
   Ggezkvbv4Sp9frxU0bVNYtM2rtZK3YJrVlXfR000f0oGoZNqlx7RwHHkf
   0NAsaWLs8C5fPJK/yQUYxjPn3SlXehg5cCFbzp/SCcFMx8yrUpEsY4vJa
   qTQR8SqA+O9CuQO7H82852UXO9e/y5U6nZvKrxIxIJRHQuIqeDRQzmDRt
   HrFIlbg6Rh1RfkDibsTQF9mZD7nMDK02gZ5a6Mm+7pdj6BBrFmwX8WEej
   TBYTjyYhmdou6b3kC25eNHGEfxSaV7rbOpzdNMRSX82+90lNDKWhUEPpt
   A==;
X-CSE-ConnectionGUID: 8GSDIN1+SjWytqAydyXyrA==
X-CSE-MsgGUID: 8yAxUi2MTkSWnz12CWjyHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5440144"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5440144"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 21:40:59 -0800
X-CSE-ConnectionGUID: /oKcnM+yRIGub8Ap7V7t0A==
X-CSE-MsgGUID: 9V0LEjUvS9O30xwudtS2zQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14723039"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa008.fm.intel.com with ESMTP; 06 Dec 2026 21:40:57 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 521A498; Mon, 07 Dec 2026 06:40:56 +0100 (CET)
Date: Mon, 7 Dec 2026 06:40:56 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Ufuk Kazan <ufuk@kairaprime.com>
Cc: Mika Westerberg <westeri@kernel.org>,
	Andreas Noever <andreas.noever@gmail.com>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>, linux-usb@vger.kernel.org,
	linux-pci@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [BUG] thunderbolt: Titan Ridge (8086:15ea) hard platform hang
 under thunderbolt_net RX load; BIOS-enabled ASPM L1 + LTR survive
 pcie_aspm=off
Message-ID: <20261207054056.GG953667@black.igk.intel.com>
References: <179646396933.3956466.15961095004833114090@kairaprime.com>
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
In-Reply-To: <179646396933.3956466.15961095004833114090@kairaprime.com>

Hi,

On Sat, Dec 05, 2026 at 10:46:09AM +0100, Ufuk Kazan wrote:
> Hi,
> 
> I am reporting a reproducible hard hang on HP ZBook Fury 15 G7 laptops
> with the Intel JHL7540 Titan Ridge controller when receiving bulk traffic
> over thunderbolt_net, together with a workaround that fixes it completely.
> 
> Hardware / software
> - 2x HP ZBook Fury 15 G7 (BIOS S92 01.25.00), JHL7540 Titan Ridge 4C
>   (8086:15ea/15eb/15ec), NVM 62.0.1.2.1 (latest available from HP).
>   Both units behave the same.
> - Peer: Dell XPS 15 9520 (integrated TB4). Topology:
>   ZBook-A <-> XPS <-> ZBook-B, point-to-point thunderbolt_net links.
> - Cables: certified USB4 40 Gbps, 0.5 m (also swapped, no change).
> - Kernels: 7.0.14 (Proxmox VE) and 7.0.0 (Ubuntu); thunderbolt_net with
>   MTU 1500 and 65520.
> - Command line on the ZBooks: pcie_aspm=off pcie_port_pm=off

Please drop all these from the command line first and then try again.
pcie_aspm=off effectively disables your hosts native PCIe support
completely.

You can keep thunderbolt.dyndbg=+p, drop the rest.
