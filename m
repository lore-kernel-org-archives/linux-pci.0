Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105547;
	b=GzmwHFnkUknePn+/SlFRV9RgTAZ+tx8eYc65NCU2AAJZhk1igHULRnZc0kmUq65Us1P5
	 EYCffJOzm1DwFVJOH1m0Jfl0a/KVVVZW9WmL8ddW/gWFeSMT1jEuCNVPM0Z8isAFYjmlu
	 mUOAbP77ulDGHWajIq6cY240qq3ckAaZDYYMmX7HmQ7JKfbIxepM2HR+pvk+BWqpGHCN8
	 jhz0b0fL7GU2/epMXupD3ymjlCd6109+hUszQlCqyPTtahEOVq6adACA04S2rWCUPJTVK
	 9AGCXNE4WCzmE5GXTXajPVCSZDE3aiY1EGbfn2CPPCVm6m5rTqlrY0RLbLpGIjcnZmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105547;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=1/GqYoqZfP5w/xXoa6sHdvIoo33sfryyWnaYJcojWIM=;
	b=oJaOH8cVSnfQMfkraSW9pY+dYuKL84Ml0da6gtPqzX4+1BuErGHfFkjUX/hoT1gu1uXD
	 wuv0SnURa+pQugfIR6ELeCPX5l9oYvhGVBnJBQ3sHyCuUZ48XVQgpWAsSja4Fphgo7fmU
	 V8KXe86Qu3EvWHT867GHUI4FB+vTPxfYhqH8kzUjHQzpeBXXH/N4TsBIO73fsPhEz9Udl
	 yCsIbiZGTAO9rTVBvUVVYkZ1H6oh9Eq/ytxWs+F6FcGfQgO4qPsrgvZi1LXArGXvf2+h9
	 mZiDsF7HA8hE/OwW97jlsxNSggTUqfQ7mayyTeYnAAp/mQPIPkUeDkk9+IscnNsTGRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=pr8fSjAJ;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EF5606A31A
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 06:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84EF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=pr8fSjAJ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796105543; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=1/GqYoqZfP5w/xXoa6sHdvIoo33sfryyWnaYJcojWIM=;
	b=pr8fSjAJGYUAQjEax8zgo1pcTRaiNBLuMHkg3Utg1hzYwSkjtJ6UiAmyIv1vPWVOUHYHxAZin4CXq9jlfZYlIKV169i9aQUC/13Zdt6ME2PqryZLBLGKmwTd56cwcmcZZo+G2Eq3JKNlduqTeZ8gOjXuPrMcapBeb9MegrU6i4g=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=feng.tang@linux.alibaba.com;NM=1;PH=DS;RN=3;SR=0;TI=SMTPD_---0XFugVtY_1796105542;
Received: from localhost(mailfrom:feng.tang@linux.alibaba.com fp:SMTPD_---0XFugVtY_1796105542 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 14:12:23 +0800
Date: Tue, 1 Dec 2026 14:12:22 +0800
From: Feng Tang <feng.tang@linux.alibaba.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org
Subject: Re: [PATCH v2] PCI: Quirk devices with broken MRRS function under
 PCIE_BUS_PERFORMANCE mode
Message-ID: <aw5lRmuYWe_7Lqvd@U-2FWC9VHC-2323.local>
References: <20261130154317.69012-1-feng.tang@linux.alibaba.com>
 <sashiko-outbox-241520@kernel.org>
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
In-Reply-To: <sashiko-outbox-241520@kernel.org>

On Mon, Nov 30, 2026 at 03:54:40PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] PCI: pcie_find_sbmps() ignores smaller MPSS on intermediate
>   bridges
> --
> 
> commit 71fbc43c3b824c6971cd3594dc63449905c21a34
> Author: Feng Tang <feng.tang@linux.alibaba.com>
> 
> PCI: Quirk devices with broken MRRS function under PCIE_BUS_PERFORMANCE mode
> 
> This commit adds a quirk flag for PCIe devices that issue read requests
> exceeding their configured MRRS, and clamps the upstream Root Port's MPS
> and MRRS to the smallest MPSS among broken devices under it when running
> in PCIE_BUS_PERFORMANCE mode.
[...]
> > @@ -3065,13 +3083,39 @@ void pcie_bus_configure_settings(struct pci_bus *bus)
> >  		smpss = 0;
> >  
> >  	if (pcie_bus_config == PCIE_BUS_SAFE) {
> > -		smpss = bus->self->pcie_mpss;
> > +		smpss = bridge->pcie_mpss;
> >  
> > -		pcie_find_smpss(bus->self, &smpss);
> > +		pcie_find_smpss(bridge, &smpss);
> >  		pci_walk_bus(bus, pcie_find_smpss, &smpss);
> >  	}
> >  
> > -	pcie_bus_configure_set(bus->self, &smpss);
> > +	if (pcie_bus_config == PCIE_BUS_PERFORMANCE &&
> > +	    pci_pcie_type(bridge) == PCI_EXP_TYPE_ROOT_PORT) {
> > +		u8 sbmps = bridge->pcie_mpss;
> > +
> > +		/*
> > +		 * There are devices with broken MRRS function, that they issue
> > +		 * Memory Read Requests with length larger than their MRRS, and
> > +		 * the corresponding Root Port may return CplD packet with
> > +		 * length larger than device's MPS, triggering "Malformed TLP"
> > +		 * AER error.
> > +		 *
> > +		 * Limit Root Port's MPS/MRRS down to the smallest mps of all
> > +		 * broken devices under it to avoid such issue.
> > +		 */
> > +		pci_walk_bus(bus, pcie_find_sbmps, &sbmps);
> 
> [Severity: Medium]
> Does pcie_find_sbmps() leave the Root Port's MPS larger than the
> endpoint's effective MPS when a broken_mrrs device sits behind an
> intermediate switch or bridge with a smaller pcie_mpss?
> 
> pcie_find_sbmps() only checks dev->pcie_mpss on the broken_mrrs endpoint
> itself, whereas the subsequent top-down walk in pcie_write_mps() clamps
> each device's MPS to min(mps, pcie_get_mps(dev->bus->self)).  If a Root
> Port supports 512B, an intermediate switch supports 128B, and the
> broken_mrrs endpoint supports 256B, the Root Port is set to 256B while
> the switch and endpoint are clamped to 128B, so the Root Port can still
> return 256B CplD packets that trigger Malformed TLP errors.

Thanks for the review, I think its possible, but it's fine. In the case
you mentioned, the device with broken MRRS does have the capability to
handle 256B CplD packet, and it may not trigger error, as it is capable
to handle 256B packet, and it already doesn't follow PCIe MPS/MRRS
strictly.

During the rework I thought about turning the whole Root Port's hierarchy
into SAFE mode once it finds a child with broken MRRS, which will
use the smallest mps under it. The shortcoming is if there is one 128B
mps device, the whole hierarchy will be set to 128B, causing unnecessary
performance decrease. It kinds of turns the pci_bus_config into a per-RP
settings. Is SAFE mode a good option here?

> Also, gating this block on pci_pcie_type(bridge) == PCI_EXP_TYPE_ROOT_PORT
> skips the clamp completely when pcie_bus_configure_settings() is called
> during hotplug below a switch downstream port.

As for high speed PCIe device like NVMe, there may be some PCIe switch
with minimum 128B mps, but it surely will hurt the system performance,
given this quirk only affects 'performance' mode, so practically this
is only a rare corner case?

Thanks,
Feng

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261130154317.69012-1-feng.tang@linux.alibaba.com?part=1
