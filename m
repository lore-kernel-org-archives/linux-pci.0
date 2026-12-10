Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883484;
	b=kn+Xum1GFHY6oIX9nT5Hm/o6qGqDsNZVRXzYovMemqDCeFnXgybXQsXkNjuYpmzP/wV+
	 cmYj4WR8cY58JmxXp7B8UufmLMKbc5AsVYC0qV91qVxOyirc85eD9QIL6TBWb1XClVG1J
	 QqJ78ARQMArkYuPPGXa7cHJCpKCRDvIEmn4QXDRkEBzeSqXLMGzrkrGBov+iAXz+T9MtA
	 jm9Lp+gLFupHr7/s168PpLkxEmvK15Xlf+ro6crjfXZzNibaR0AeDJA8VnaOO3CQ6cPQB
	 5BI0vFYBFUDU/NYAuHQcPhqB+iXGFhiVcOgz/ZUSU9+W7U6nuh7EN+sD/GoJTdPA4vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883484;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=x29ZKgxVu6x3t4A7dg04yJmGTjn/9/Mu/nBrMAwjiaM=;
	b=Qoiu+NDyTXZKqo5AK7WIRFZZDRQsnO9BTfyrCkmxXMXwlZ9xpnMFd/81wCUFMljCmzzu
	 0yuX0/VX8bIRx94C0tYKvf9PIiG+BH4Lb2sr8U1O3ObzMufLjpvfdGjkJgLaVsp9RJ0sK
	 RO3bO/bQ+ljpnyL+xjtDFQp67WbDM+BFWa9snnDaq+gk0YV5/eV/62ylDrBD38iTJIO0z
	 Yfk+X1nULJ8r8jVvkhmjd+tCO9cW1NEphzbbd6cgopC6Th4nvpIdteSIcvEMOdFqrbDlr
	 oaTchAKliHYubFO2kJhavhrLGFBb4KMTe70OvBcSORwv1L5ZvMtkVkwNFtMU+nBYB2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I7dA+6An;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D95D606A31A;
	Thu, 10 Dec 2026 06:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D95D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I7dA+6An
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796883484; x=1828419484;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=x29ZKgxVu6x3t4A7dg04yJmGTjn/9/Mu/nBrMAwjiaM=;
  b=I7dA+6AnllM8xd4/yRZ0XrHYDIMdTDvDcXmcx4c3ChxCStwZX4d8KNOS
   qi8zVss8Aa7FKT7c52NQ2FqroLKu4Qgwh7miOI1WtjsXfkXKGwWDxhwCK
   Y/dSb2aMSA4E0vuDNe6evPhKeFJExw6mnjKMwePGZQCU9ZYmIH3Gjr/n1
   MoAEbfQ2MRwyJ+xXF3P51ArKPGQjBFw8qkggMr07QyTgCrgvmnnQmwQoH
   FThLKKTKWcpDpQL8ByIrazYOkJ1gofVnpih8vIg7rxCw4JPia0LBt8Hdk
   9FhEt12ZKjV3/UpOykfIiwZtEQRqNsnb9eitA+YFwiuTaMfvBJkYLMXDI
   w==;
X-CSE-ConnectionGUID: tLMA9pO3SwKuzwSbOmjZgw==
X-CSE-MsgGUID: Hj0cYfmCTMSv2BQ7KxW9Bg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5885515"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5885515"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:18:03 -0800
X-CSE-ConnectionGUID: CXV56lieT6GP82tLIKBP7g==
X-CSE-MsgGUID: Z12WzSrASAC8v9ZMkzlCWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15377053"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa003.jf.intel.com with ESMTP; 09 Dec 2026 22:18:00 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 0632A99; Thu, 10 Dec 2026 07:17:59 +0100 (CET)
Date: Thu, 10 Dec 2026 07:17:59 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: =?utf-8?B?SsOpcsOpbXk=?= Carrat <jeremy.carrat@icloud.com>
Cc: Mika Westerberg <westeri@kernel.org>,
	Andreas Noever <andreas.noever@gmail.com>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>, linux-usb@vger.kernel.org,
	linux-pci@vger.kernel.org, Lukas Wunner <lukas@wunner.de>
Subject: Re: thunderbolt/pciehp: Apple Thunderbolt Gigabit Ethernet adapter
 often fails to come up on MacBookPro10,1
Message-ID: <20261210061759.GN210128@black.igk.intel.com>
References: <179681523443.3740.1614337563862219452@icloud.com>
 <20261209115659.GL210128@black.igk.intel.com>
 <20261209152844.GM210128@black.igk.intel.com>
 <179683674951.4058.16813772953909016975@icloud.com>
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
In-Reply-To: <179683674951.4058.16813772953909016975@icloud.com>

Hi,

On Wed, Dec 09, 2026 at 06:19:09PM +0100, Jérémy Carrat wrote:
> On Wed, Dec 09, 2026 at 04:28:44PM +0100, Mika Westerberg wrote:
> > On Wed, Dec 09, 2026 at 12:56:59PM +0100, Mika Westerberg wrote:
> > > Can you add thunderbolt.dyndbg=+p in the command line as well and provide
> > > dmesg?
> >
> > To my surprise it booted fine and tried several times the Port Ridge
> > ethernet dongle (tg3), and I did not see any issues. I'm running a tiny
> > buildroot so not a real distro but I don't think that matters.
> 
> Thanks for trying it. Was that with mainline or with your thunderbolt
> tree?

It was my next branch + something on top (that should not affect PCIe
tunneling on TB1 HW) ;-)

> I caught one failure with dynamic debug enabled (second attachment, at
> 221.6 s). This was on 7.3.8, which is tainted by the wl Wi-Fi module,
> the only Wi-Fi driver for this machine; thunderbolt and pciehp dynamic
> debug were enabled at runtime. The port got stuck in state 1:
> 
>   thunderbolt 0000:07:00.0: acking hot plug event on 0:3
>   thunderbolt 0000:07:00.0: 0:3: hotplug: scanning
>   thunderbolt 0000:07:00.0: 0:3: is connected, link is not up (state: 1), retrying...
>   [10 times, 100 ms apart]
>   thunderbolt 0000:07:00.0: 0:3: failed to reach state TB_PORT_UP. Ignoring port...
>   thunderbolt 0000:07:00.0: 0:3: hotplug: no switch found
> 
> After that nothing happened for the 19 s the adapter stayed plugged in,
> until the unplug ("got unplug event for disconnected port, ignoring"). I
> did not touch the adapter after plugging it. 1 of 6 plugs failed this
> way in that run. This morning the adapter also did not come up at all
> after a cold boot, without anybody touching it.
> 
> The first attachment is 7.4-rc6 booted with thunderbolt.dyndbg=+p. There
> I could not reproduce it: 15 out of 15 plugs came up, with and without
> NetworkManager running, and 5 out of 5 with dynamic debug turned off.
> Earlier today the same kernel without debug failed on 2 of 6 plugs ("No
> link" below the Port Ridge downstream port). So it is intermittent and I
> don't know yet what makes the difference.
> 
> One thing I found today: the adapter loses contact when I move it
> slightly, on both ports, so that is on the adapter side. The unplugs at
> 371 s and 386 s in the first log are that, please ignore them. It does
> not explain the failures above though, as the adapter was left alone.

Right, it is possible that the connectors have been worn out causing some
link stability issues. You said you have other TB2 system if you do the 15
plugs to that one do you see any issues on that side?
