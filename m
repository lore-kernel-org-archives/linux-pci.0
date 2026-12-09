Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819466;
	b=5cDIW6WOwGXB3HbCtzerHdh2HdSgA5dP2nP0grQlUo5VJf6Gmp5BxrjOcqQ+KYbQZVQZ
	 5CwaO+AnGcwv18IUNgE4ueeMRe43biLmyweBVX+E1lMthSEVp3elHICTaQ3pdyRQux9sA
	 KlcVFbI31hy6VdVLEe+IQ7dIYq8YSmkm5TXxSpWU4O7bz5e85xprlAPU3I0R6E+JYTMF3
	 FXN5PpRVagg/4BW20uti2SX01IhG6PF2ZURrP+YOccXlCf2AP9M55pbJrmZu2gOYTlX+4
	 r4hQDbxu74iEsshNEOUknrg0EflafnIvvjlOwB4uRfsjd+nOv0Sx3dN4MBvQjjENYzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819466;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qNy3hhTp9df5OcjUqj4RKCmxdy5P2PVeZiOpfcbP8/g=;
	b=C3atQ89pOsHVIyssznPL9hKzgFLQlkVS85Tv9goMGMqNgFCLk3gHoDapWM5/iPv8T9iq
	 FWtjM0Cx3bDgNAhmtQ46mobI24L3WYL1OQVEPw+XqweaNNziqSIKsyWunmfGuReo3eime
	 E8hfrxv4Xk6P6FHpSN2QMHngeCmPFT3ozN+7OF04AMkZdBStt5HauLPMpcBd49+XamzIb
	 sSDM7gwZDeCMGf65yNHzqsRGv+xu6JJw5B9ZzwFC4HK+bf0ja4xePc9D+YhTvAqogjKgu
	 kGpywYzmyP+1dS+Y+r3LWGuBBbMO51rAQPvcL9BqCno+QrXkkk7h8DPlcleZ1M4x+Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gHho1yhN;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685BE606A32D;
	Wed,  9 Dec 2026 12:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 685BE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gHho1yhN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796819466; x=1828355466;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=qNy3hhTp9df5OcjUqj4RKCmxdy5P2PVeZiOpfcbP8/g=;
  b=gHho1yhNXooDReHwo3yuppcjSWwYND4ECxqXXT9a8NqMaSK2Qs4VkAg8
   qXe/qKVFAwlwspgtYOuUa43maIQVVloKyB1buadIYPB+fiQmKf13luVa2
   0gYtOS03qtEAJqPE3XZ1zsue5O9EXtVRJ393RaUpZo22bjR7YtAOyJAyC
   swFMgCZCsVnDRSsYQetPigk0f8skJrU3Y397IHUa1gxO3ZUWJzc+n9Zrj
   od1iobmEZOOmmf8ibpDMKb3EZz4XU8XROOkwMab7EqtcNcdkIJ/0zb05q
   7TDOvNO20aYgNUaggrNnPbuz9edFkUMD8IXdCbGLvzDxOFvLmfSDsirnb
   A==;
X-CSE-ConnectionGUID: Gzn2StgCT9mGzz8mBD0New==
X-CSE-MsgGUID: 2jIZ3LRVTv2DQdNf6DriPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5715859"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5715859"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 04:31:05 -0800
X-CSE-ConnectionGUID: waxHStNqTPKGbGZnEhtAJw==
X-CSE-MsgGUID: b8oTLxxPTrmIHHwwrLIJgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15033280"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO [10.245.245.99]) ([10.245.245.99])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 04:31:03 -0800
Message-ID: <ac1dba6a-c321-43c7-8610-9153ee01a2ff@linux.intel.com>
Date: Wed, 9 Dec 2026 14:31:00 +0200
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] usb: pci-quirks: Reset stubborn xHCI controllers
To: Michal Pecio <michal.pecio@gmail.com>,
 Mathias Nyman <mathias.nyman@intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Paul Menzel <pmenzel@molgen.mpg.de>, Wen Xiong <wenxiong@linux.ibm.com>
Cc: linux-usb@vger.kernel.org, linux-pci@vger.kernel.org
References: <20261203194530.5d382b9e.michal.pecio@gmail.com>
Content-Language: en-US
From: Mathias Nyman <mathias.nyman@linux.intel.com>
In-Reply-To: <20261203194530.5d382b9e.michal.pecio@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 20:45, Michal Pecio wrote:
> TUSB7340 has been reported to get stuck and refuse to halt after
> kexec; at least in one case problems turned out to begin already
> in xhci_shutdown() routine before kexec. Issuing a PCI function
> reset to the chip was reported to restore operation.
> 
> I obtained a PCIe card with TUSB7340 and found that problems are
> not limited to kexec - ordinary reboot also triggers halt error
> (seen over netconsole) if a busy device like keyboard (opened by
> the kernel's VT) or a network interface (brought up) is present.
> Some chips don't seem to appreciate halting mid-operation.
> 
> The issue is also triggered by my BIOS if a keyboard is connected.
> The BIOS doesn't halt xHCI chips used for legacy USB support at
> all (USBSTS shows EINT | PCD), and when the booting kernel tries
> to halt a TUSB7340, the chip locks up as usual.
> 
> All chips also get IOMMU faults on USB port connection if I patch
> quirk_usb_handoff_xhci() not to halt them after the handoff and
> blacklist xhci-hcd, but faulting addresses belong to a reserved
> area so that's OK, at least in my BIOS. Good luck.
> 
> All things considered, it seems that when an xHCI chip is in the
> "running" state (power-on default is "halted") and it refuses to
> stop, it's better to take this seriously and give it a good kick.
> This allows my TUSB7340 to work even after being used by BIOS:

Does a host controller reset (write xHC HCRST bit) work here instead
of pci_reset_function(pdev)?

pci_reset_function() feels like a big sledgehammer. It may undo xHC
firmware loading done by BIOS, or clear out any of the previous xHC
quirks done here in pci-quirks.c

If nothing else helps then I guess pci_reset_function() is the way
to go, but it should be limited to the TUSB7340 host only.

There is already a quirk for PCI_DEVICE_ID_TI_TUSB73X0 in this function
as it has issues with the BIOS->OS handover bits, so something is
off with this host.

Thanks
Mathihas

