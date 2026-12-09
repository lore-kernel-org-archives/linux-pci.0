Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857585;
	b=jzif3F63AyKiwvV9L1lCO2PHLdBoJYDvNLbynkcx38GExNQvZNyim2wPMSr3GBQV/FSY
	 +RMBr18g4PgK4/ui8P3PCW/s5OTreu/spLlhIbumqoewx2mhcYcAeg4Ex7Ax1oCOqs6rI
	 /InRj1QgUj0SGhJY/4XaqC7sLd9Zevw/lbLwqrBk5+f2ApLiO8+fJLuZCHYVJ+65Xs0Bx
	 Jc9JXSGgxF98a/XBvS412bo5rGwtB3y0BVkN+RpLNXr3qGAy1KNrmIOVgekr/wGXumwyt
	 R4X+JOB4IqbxIjEfwGnEFDtnwlTnxsEvmf7heYyNcRt5zhEjF1MQGFJSdQXZl4Yv+PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857585;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6KitrvN/td0vgAP+lAvwCu4KZ/xC6lvlWeBTa1Oo2ss=;
	b=EeMrpQ4kZU1i5eHJG4yaMqB06TKgnKdMHqd1JDSAIoRDr/mCcTvVFRQhTopuk6LH3C6M
	 LVzhk/T9gM9fbu74gy9lOA9spLyc89UFrcs4tsj4Yq41ONxmFHN2TzZ2erthHxDpVlXFL
	 SReEqLVP6es/vhOHBpsXLN8YUY16g27uXUYbKN6QA+1y56q/Zcq6TswALwrczl8NOJqu+
	 OZbZX4vKiCiLb+3Cvh+BcwHOKC5n7m7bjMKicRA+zkCKpeoOWW1NfJpSio+Uz8WHPIM/E
	 K2UppqjTD6WtJ7c7ueX3sQ3VXbNBJ4tUa7atSujyZqyrLTrnsO6dmodeqxmBlLm22KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UnG66L8Q;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128B9606A31A;
	Wed,  9 Dec 2026 23:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 128B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UnG66L8Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796857584; x=1828393584;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=6KitrvN/td0vgAP+lAvwCu4KZ/xC6lvlWeBTa1Oo2ss=;
  b=UnG66L8QlGa7AO7I/d82cJalQT5Hcamo6oA1LZ/+XBQLcLT6w9L8tPNX
   5hkOHfhHdxZh87OVZBq6DVVrr9wtWEDA1rtAt427l6on71ndQhuqdGnAR
   TQmrJ8+1xEIXywerSiMAnOxPBOX4CEPoLTnhqH4DwGkjO/OWvyf1QD1mI
   0UBffkwft6+Z992wo/n4r6InXckqdvgdIGyJbJz4FayjeFywlKu/w5g0x
   yysbhNrgce+nmPVKfbByd/M68lRIiB/6kQAsX+CJAUr5sB/eMOgygm3CS
   xteavZjsdB4Gzd7x17Y6Il+y5g08ZazpY9+Ut5z1/oohy+cAmuWoZxwkG
   g==;
X-CSE-ConnectionGUID: w07hYhq0SsSYzH8cEdUJvg==
X-CSE-MsgGUID: h4zr7aJRR4CMdhV0rFcPfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5695557"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5695557"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 15:06:23 -0800
X-CSE-ConnectionGUID: kXEDFAcaRa2dQYmzMxEh/Q==
X-CSE-MsgGUID: oiVhIu5VRXmrf8VHmZH7YQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15839243"
Received: from bradocaj-mobl.ger.corp.intel.com (HELO [10.125.109.15]) ([10.125.109.15])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 15:06:20 -0800
Message-ID: <118db768-2bbb-4644-813d-7213e063a46f@intel.com>
Date: Wed, 9 Dec 2026 16:06:19 -0700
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
Subject: Re: [PATCH v18 00/19] PCI/CXL: Add CXL reset support for Type 2
 devices
To: Srirangan Madhavan <smadhavan@nvidia.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Ira Weiny <iweiny@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 Vishal Verma <vishal.l.verma@intel.com>, linux-cxl@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: Li Ming <ming.li@zohomail.com>, Joshua Machauer <machaujo@amazon.de>,
 Alex Williamson <alex.williamson@redhat.com>, vsethi@nvidia.com,
 alwilliamson@nvidia.com,
 Sai Yashwanth Reddy Kancherla <skancherla@nvidia.com>,
 Vishal Aslot <vaslot@nvidia.com>, Manish Honap <mhonap@nvidia.com>,
 Jiandi An <jan@nvidia.com>, Richard Cheng <icheng@nvidia.com>,
 linux-tegra@vger.kernel.org,
 Alejandro Lucero Palau <alejandro.lucero-palau@amd.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261205041453.3946529-1-smadhavan@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/4/26 9:14 PM, Srirangan Madhavan wrote:
> Hi folks,
> 
> This series adds CXL Reset for Type 2 devices through the existing PCI
> reset_method and reset sysfs attributes. It disables CXL.cache, performs
> supported cache writeback, initiates CXL Reset with Memory Clear, and
> restores cached HDM decoder and CXL Device DVSEC state before PCI use
> resumes. Active HDM ranges are reserved and CPU caches invalidated
> before and after reset. The method remains limited to eligible
> single-function devices with both CXL.cache and CXL.mem enabled. CXL bus
> reset restores the same cached state and flushes the host and device
> caches around the reset.
> 
> The reset sequence follows the CXL 4.0 specification [5], including
> CXL.cache disable, optional cache writeback, CXL Reset Memory Clear,
> ResetComplete polling, and ResetError reporting. Sections 9.7.2 and
> 9.7.3 define the completion timeout encodings and reset access
> restrictions.
> 
> The userspace ABI is the existing PCI reset interface:
> 
>     /sys/bus/pci/devices/.../reset_method
>     /sys/bus/pci/devices/.../reset
> 
> Userspace selects "cxl_reset" in reset_method and triggers the reset
> through reset. Following Dan's v6 feedback, this uses the PCI interface
> instead of adding a memdev-specific sysfs ABI.
> 
> For sysfs reset, the generic PCI path invokes the driver's
> reset_prepare() callback when provided and disables PCI I/O, memory
> decoding, and bus mastering. The CXL path reserves affected HDM ranges
> exclusively and blocks IOMMU translations where applicable. It does not
> offline memory or revoke mappings: userspace is expected to offline
> CXL.mem users before reset. The reservation enforces this for claimed
> ranges by failing the reset while a conflicting resource is claimed.
> 
> Locking changed in v18. The global region lock is no longer held across
> the reset. Both reset paths take cxl_rwsem.region only for four short
> windows:
> 
>     prepare:  snapshot the cache, validate and reserve the HPA ranges,
>               set reset_pending
>     (no region lock) host cache flush, device cache writeback
>     offline:  set regs_offline
>     (no region lock) reset, Memory Clear wait for cxl_reset
>     restore:  re-read the cached decoders, restore the state,
>               clear regs_offline
>     (no region lock) host cache flush
>     unmark:   clear reset_pending
> 
> While reset_pending is set, cxl_decoder_commit() returns -EBUSY for that
> device, so no region using it can commit in the middle of a reset. While
> regs_offline is set, a region teardown only updates the software state
> and the cache and leaves the registers alone; the restore then programs
> the decoders from the updated cache. Dave's lockdep reproducer [6] (a
> region read, a device remove and a slot power-off during the reset) no
> longer hangs.

Thanks for reworking the locking. Clang 23 context analysis is clean now
for drivers/pci/cxl.c and drivers/cxl/, and lockdep stayed quiet through
the tests below.

With test-only delays and a forced abort in QEMU I can hit three
problems. Please take a look. Everything needed to reproduce them is at
[1].

I think reset_pending and regs_offline cover region commit and teardown,
but not cxl_mem and cxl_port bind and unbind. Those don't take the PCI
device lock, so the reset doesn't keep them out. The first two problems
come from that. The third is about when regs_offline gets set.

> 
> Changes from v17 [1]:
> - Rebased onto cxl/for-7.5/cxl-kunit (Alison)
> - Reworked the locking as described above, for both cxl_reset and
>   cxl_bus (Dave, Alison) [6][7]. disable_hdm() now also updates the
>   cached global control, and the restore re-reads the decoders from the
>   cache (Dave)

The restore doesn't read global control from the cache, though.
cxl_hdm_cache_copy_decoders() copies only settings[], and
cxl_hdm_restore_state() still writes global_ctrl from the prepare
snapshot. cxl_restore_dvsec_ctrl() does the same with dvsec_ctrl.

So a cxl_mem unbind after the reset itself, but before the restore, gets
undone. Afterwards HDM Global Control has enable=1 and CXLCtl shows
Mem+, with cxl_mem unbound. The same unbind before a cxl_bus reset
leaves both off. cxl_bus and cxl_reset both do this. To get the
disable_hdm() and clear_mem_enable() actions registered, I cleared HDM
enable and Mem_Enable before loading the driver.

Can the restore take global_ctrl and dvsec_ctrl from the cache too,
under the lock? The comment on cxl_hdm_cache_copy_decoders() worries
that a refresh during the reset read all ones. But the refresh skips the
global control read while regs_offline is set, and the writers already
drop all ones.

There's one more catch. disable_hdm() reads HDM Global Control while
Memory Space is off. On real hardware I'd expect all ones there, and
then it doesn't update the cache either.

Second, an endpoint probe during the reset rewrites the cache.
devm_cxl_enumerate_decoders() doesn't hold the region lock or the PCI
device lock across the decoder read and the cache update. It reads the
decoders from the device, and cxl_hdm_refresh_decoder() stores them. The
regs_offline check there only skips the global control read. Sashiko
flagged this on 13/19 too.

On a device with a locked firmware decoder, I unbound cxl_mem before a
cxl_bus reset and bound it again after the bus reset, before the
restore. The reset returned 0, but decoder 0 was no longer committed
afterwards. Binding before the reset keeps it committed and locked.

QEMU returns 0 for MMIO reads with Memory Space off. A real device
usually reads as all ones, so there the probe may fail instead.

Third, for a sysfs reset Memory Space is already off when prepare drops
the lock, but regs_offline is set only right before the reset. A region
decommit in that gap writes registers that the device ignores, then
marks the decoder disabled in the cache.

The comment above cxl_reset_regs_offline() says a teardown before that
point still writes the registers. With Memory Space off, those writes
don't reach the decoder. Sashiko flagged this one on 13/19 as well.

That's fine if the reset goes ahead, since the restore uncommits from
the cache. If the reset is abandoned, nothing writes the decoders back.
With a forced abort of a cxl_reset after a decommit in the gap, decoder
0 stayed committed while the region showed commit=0. A decommit before
the reset leaves it uncommitted.

Outside of the test knob, the abort can come from, for example, a WBI
timeout, a failed host flush, a pending transaction timeout or an IOMMU
prepare failure.

[1] has a test-only kernel patch on v18 with the delays and a forced
abort as pci_cxl_test.* parameters, a QEMU patch on top of Manish's RFC
[4], the small Type 2 test driver, the guest scripts and my outputs. The
README has the steps for each case.

The QEMU patch runs the firmware decoder setup only once. As posted, the
RFC redoes it on every reset, so QEMU itself recommits the decoder after
a bus reset and the restore is not what puts it back.

[2] is your v18 as posted, with only the test patch on top. [3] is the
RFC with the QEMU patch on top.

[1]: https://github.com/davejiang/cxl-testing/tree/cxl-reset-v18-kit
[2]: https://git.kernel.org/pub/scm/linux/kernel/git/djiang/linux.git/log/?h=cxl-reset-v18-repro
[3]: https://github.com/davejiang/qemu/tree/cxl-type2-reset-repro
[4]: https://lore.kernel.org/all/20261106035911.1280066-1-mhonap@nvidia.com/

DJ
