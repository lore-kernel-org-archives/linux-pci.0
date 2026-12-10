Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866246;
	b=qC2lBhsXd6AZcWbwZPJeSuyCL82xX5ctqk3DMUzK/4V6Azk9OmaN125urbo7PIXZpEAH
	 WeIJAjScMNSA7HG4S8Ag2hEGeA/tGX0A9b+z6iod8pzhmk7jxdLV3KpkLWOGBubZ9Nbav
	 oHyUV8qmUV8n5gGKVnSOfxJAiCVqcDpZ0/OXcVQoB9fifxwS4JhekM+E1H8TYbVZBeNde
	 qYO9wXtXmE0MMs18z4DzNXngg2T9WwuiKm5DDvHawjmM7mIfnlDhKkRYk611vmYGY2JMi
	 uzsDCb+ZWd5gnygOdSBZmQor53qssAF/ycafnXFF96RBHkVTz98NyKefJaM0sa/g9DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866246;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=WtSqcQwYRTQsQ2rJqbgtyPG0H3sy3IYTeONOqhsLqxc=;
	b=eVZFC60MW3mIZLjlzfUMyZBmsheo1s/PRTe5zH45lSFt7+93Y5oIxhaltXfHogxk3vDH
	 sfM4TEOV8V29jJGDBFTYaa8ImLdDS8KRDUOnG4aTZ7ylxm4GipAZSjcxRLwXhkMida8ut
	 E3BQfyp1qYEiSOctpxH1Y81f19OCskdcjrCY/Dur6yLxqgEmjRKoN/cckr9SjtNbKBMFJ
	 wc0QwFcBH7sphvIknb3xVTK2Tiw5oBTf6EQDfGDVn7+7pKrWDkDPfXpqNH15PhrCaWciM
	 +Rc5Tbu/x1VlQGlQrrMq1QZxVV+Ie5XIa9OdqHWHLID52hEIR9baDi3dcEgQMW+ECxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=GeTvyRmH;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F815606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 01:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F815606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=GeTvyRmH
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796866242; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=WtSqcQwYRTQsQ2rJqbgtyPG0H3sy3IYTeONOqhsLqxc=;
	b=GeTvyRmHdnzn6Jj3GDaToSZ7236pe8SSTqVVSbOYGi0Hd8O8EI5Ey9vfhqso9Ivio7BK7A5wCuCbkSDRgwt1aDHwsCARLmfMD7krQRbrDDq2o5qRxdlbsE1vg/TNCMOp7rvSNDSBUNVbeEasMHeHAtfalFa/ONcTZ5HTOy2LA/k=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R621e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=feng.tang@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XGuxsWw_1796866241;
Received: from localhost(mailfrom:feng.tang@linux.alibaba.com fp:SMTPD_---0XGuxsWw_1796866241 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 09:30:41 +0800
Date: Thu, 10 Dec 2026 09:30:40 +0800
From: Feng Tang <feng.tang@linux.alibaba.com>
To: sashiko-reviews@lists.linux.dev, Bjorn Helgaas <bhelgaas@google.com>,
	Christoph Hellwig <hch@infradead.org>,
	Niklas Cassel <cassel@kernel.org>
Cc: linux-pci@vger.kernel.org
Subject: Re: [PATCH v2] PCI: Quirk devices with broken MRRS function under
 PCIE_BUS_PERFORMANCE mode
Message-ID: <axoAwETnjH_Lj9vP@U-2FWC9VHC-2323.local>
References: <20261130154317.69012-1-feng.tang@linux.alibaba.com>
 <sashiko-outbox-241520@kernel.org>
 <aw5lRmuYWe_7Lqvd@U-2FWC9VHC-2323.local>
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
In-Reply-To: <aw5lRmuYWe_7Lqvd@U-2FWC9VHC-2323.local>

On Tue, Dec 01, 2026 at 02:12:22PM +0800, Feng Tang wrote:
[...]
> > [Severity: Medium]
> > Does pcie_find_sbmps() leave the Root Port's MPS larger than the
> > endpoint's effective MPS when a broken_mrrs device sits behind an
> > intermediate switch or bridge with a smaller pcie_mpss?
> > 
> > pcie_find_sbmps() only checks dev->pcie_mpss on the broken_mrrs endpoint
> > itself, whereas the subsequent top-down walk in pcie_write_mps() clamps
> > each device's MPS to min(mps, pcie_get_mps(dev->bus->self)).  If a Root
> > Port supports 512B, an intermediate switch supports 128B, and the
> > broken_mrrs endpoint supports 256B, the Root Port is set to 256B while
> > the switch and endpoint are clamped to 128B, so the Root Port can still
> > return 256B CplD packets that trigger Malformed TLP errors.
> 
> Thanks for the review, I think its possible, but it's fine. In the case
> you mentioned, the device with broken MRRS does have the capability to
> handle 256B CplD packet, and it may not trigger error, as it is capable
> to handle 256B packet, and it already doesn't follow PCIe MPS/MRRS
> strictly.

I found a real PCIe switch which supports 2048B MPS. Also by searching on
google, most of the mainstream PCIe switches supports 512B to 2048B or
more MPS.

But Sashiko is right, that it is still possible that a switch's MPS is
smaller than MPS of a device with broken MRRS.

> During the rework I thought about turning the whole Root Port's hierarchy
> into SAFE mode once it finds a child with broken MRRS, which will
> use the smallest mps under it. The shortcoming is if there is one 128B
> mps device, the whole hierarchy will be set to 128B, causing unnecessary
> performance decrease. It kinds of turns the pci_bus_config into a per-RP
> settings. Is SAFE mode a good option here?

I tried a similar approach to pickup the smallest MPS of a Root Port's
hierarchy and set it to all devices (including Root Port itself) of
the hierarchy, and it can also solve the issue.  

Should I go this way and send a v3?

Thanks,
Feng


