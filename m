Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134626;
	b=xGBmRbyqr2SwAv4gIb8mRF6awRtXiVqGGUs4xDt792dwsvwxON7tAAu80pJ04hPHMeV6
	 yOdTMhBAblmfFw4OsetMBMShmWY1hjxb/QPYZgZOV9W72K/4CzDAA92XAjsMUgyXw39Ih
	 jkVHVobHmVtBcbc6viu6DA4R6tPqMebcnZuISYRcFxMRb8Ir1j2b1l3rsv695HMs1vVVf
	 oqA7UjT/LRB2j0ADAyq5AzL/6WE2AOUzJY1St7IzBMseFqP7BilPTC8jwU3Dx19YnxDUB
	 T/llk9Rf8A4eALcz26pJiTBvyonn575jDVzozR2aGb3xHnsofhFWR3xdjH23NG0j4kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134626;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=DQWIa8ldpeHgfiOMC7eDRSmDHnNPCq9rZCXX3TOD964=;
	b=nK6ryAKl4S6agKVPQGtwQPyNMeK3BsCY3+Jb8ouAknY9pG0e78MaGJpQ+sGmUVaFkiFf
	 A0Nz2PWjGZl7GaUstwTqlStW22TS3n4oACukDW7csR8vmkI34B3oI9OTW/nVS492jsdlL
	 6jpQgfcyBgkcjzSU7FPOGgAlh6aL9PXJIEgrRbpHwtHrLkZMj20Z3BA6zZF93yHxAAKql
	 2vrNduzpi3YMmWlD8i1lGwCOY5ERz432N07OHj6pdySOvLwy47mKAPf8jMiqLJNOc3xS1
	 W2rLsvsjn6Y8gtD2DkE10OLCBGyG/lMvpNDGoy6CBGuGvVY1QlqSOh6837A6i0+66ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=yIqlzjyS;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F2C606A31A;
	Tue,  1 Dec 2026 14:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=yIqlzjyS
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796134621; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=DQWIa8ldpeHgfiOMC7eDRSmDHnNPCq9rZCXX3TOD964=;
	b=yIqlzjySsV9wE76kDhYP2fRGEXz9dCXDGLAl35XuEXhibLyOFrT8R8ZKArTCLUByxZZdzM/s7zAMkQUVm1RAYlfS76JlNhopXop/l11aY5MayKMhBe14qe6z4z8ha0SvmkFxef2SEvX4PEX9nBrAzt2xFTx3VVt62az6o9VJWRY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045133197;MF=feng.tang@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XG0xryY_1796134620;
Received: from localhost(mailfrom:feng.tang@linux.alibaba.com fp:SMTPD_---0XG0xryY_1796134620 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 22:17:01 +0800
Date: Tue, 1 Dec 2026 22:17:00 +0800
From: Feng Tang <feng.tang@linux.alibaba.com>
To: Niklas Cassel <cassel@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Anju Zheng <zaj01616726@alibaba-inc.com>
Subject: Re: [PATCH RFC] PCI: Add warning about possible danger for
 pcie_bus_perf mode
Message-ID: <aw7W3MxJ1UKdSI6v@U-2FWC9VHC-2323.local>
References: <20261125155829.77269-1-feng.tang@linux.alibaba.com>
 <awfwUC5vomjlih2U@ryzen>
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
In-Reply-To: <awfwUC5vomjlih2U@ryzen>

On Thu, Nov 26, 2026 at 09:39:44AM +0100, Niklas Cassel wrote:
> On Wed, Nov 25, 2026 at 11:58:29PM +0800, Feng Tang wrote:
> > During stability test, there was a bug that running 'mount' on a type
> > of commercial NVME disk failed on an arm64 server and raised PCIe RAS
> > error and panic the kernel later, when using "pci=pcie_bus_perf" kernel
> > cmdline parameter.
> > 
> > The NVME device has MPS(Max Payload Size) capability of 256 bytes while
> > its corresponding root port is capable of 512 bytes. When enabling
> > PCIE_BUS_PERFORMANCE mode, its MPS and MRRS(Max Read Request Size) are
> > both set to 256, while the root port's are both set to 512. But the
> > NVME device doesn't comply with PCIe spec (v6.3), Section 7.5.3.4:
> 
> I assume that you are using pcie_bus_perf rather than the default strategy,
> because with the default strategy never raises the Root Port above what
> firmware programmed, which may be only 128 bytes.
> 
> pcie_bus_perf gives a Root Port its own maximum MPS without looking at
> the devices below it, and relies on MRRS to keep Completions within the
> endpoint's MPS, so a device that ignores its MRRS gets Completions
> larger than its MPS.
> 
> My series [1] avoids this without pcie_bus_perf: with the default strategy,
> it sets each Root Port hierarchy to the largest MPS that all of its devices
> support, i.e. 256 bytes for both your Root Port and the NVMe. Since a
> Function must not generate TLPs larger than its own Max_Payload_Size, the
> Root Port then returns Completions of at most 256 bytes, even for the
> 512-byte reads your NVMe issues. The NVMe also gets the same 256-byte
> payloads as with pcie_bus_perf, so nothing is lost by dropping it: the Root
> Port's 512 bytes don't help a link whose only device supports 256.
> 
> Would you be able to test the series on that server, without
> pci=pcie_bus_perf?
> 
> [1] https://lore.kernel.org/linux-pci/20261020122854.1500883-5-cassel@kernel.org/

Hi Niklas,

I tested your series with this NVMe device, it worked fine without
'pci=pcie_bus_perf', and also triggered the "Malformed TLP" error
with the parameter, same as the mainline kernel. 

You asked about why we use 'pcie_bus_perf'. Our test engineers run
stress test for PCI subsystems, with many kinds of PCIe devices (NVMe,
NICs), and many PCI configurations, like 'pci=nomsi',
'pci=pcie_bus_perf', etc. That's how they found the issue.

Thanks,
Feng
