Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232825;
	b=wQBMW52w4eEVSiVwYiaMadp0qS0925jVKza1BmsB7eUknEQHBgLbMpQiNK8msr7IygMv
	 Fz4ZZD6cohgvcuo1MiKnaTswLBLZRqSB1fNt/C5YbfHYKDZg3TWC9npA6ciV5dG3uidpv
	 oT7CA4Awbis7y6/6VhIhy5/bEgakAEtzEf/U3XFQmULK9CRmWceXpE6/GoMaFT05amQNT
	 b4js0MyE0YsbFBjN2gw2eYEQnugBzBeA4gwN2jlWQTDePq1ukr4uXi3dDeauFi7Qyg/2g
	 DfhFgA09/M+AbICHIQzkhSMsAaAT2BOlwQALCt558kHNWpbDabUdxqmf6SElzgPOocQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232825;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LjNY05qQXwiw1+ACqDpVTC/Q+nM+Bsd9cmrvLGeywzU=;
	b=J7GxSn+cCAqoQBagNSWKwddlSWSa1csGlOYBEdiPkpXhRAkS4eGfQ3OeFh24T9K7Rq+g
	 FyL2WuNKuX2Bd/0EUVGKJWZVs7k6QjPm39jR9j8W3kI9Ujho6IjRYBtR77RRUWkeDqF47
	 juP8n5E7mMz9Y1CEpB+nY8KO28U4wpXD6LP1gOTfbk9gt+So9KnVBbDGl44x0LkfKgIFA
	 ShA6fLFEI+Vdjf/07vh2nwhP1GalKnSRE1V/PokSo/fX2HnO6PvNiv4dvPh9R7QyowsFB
	 NGRLwoWruyL9eaHODqYMDymeNe4oCKWuw8cR/0M+NQPBM+wI9+O3S7Md3LzrOCCGpwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=knfPwZzw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6730A606A31D;
	Mon, 14 Dec 2026 07:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=knfPwZzw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E0831F00936;
	Mon, 14 Dec 2026 07:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797232825;
	bh=LjNY05qQXwiw1+ACqDpVTC/Q+nM+Bsd9cmrvLGeywzU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=knfPwZzwrGRijUfsC8oIKtQJhbNqJSpbpCmUrUil0ByA5wWJSaLb6+5Q2kkXcUVen
	 nmmvBfkgK7Ho/V0qmWDCPapy+j6LlMnvfuANmbYbwlJOSqAvSZRDhwgFP0Q17VploZ
	 CZB+gaDtzGwLL4U8pdDHyODUDa7eXsOvpFXIblJU=
Date: Mon, 14 Dec 2026 08:19:11 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: "Gali, Devendar" <devegali@amd.com>
Cc: arnd@arndb.de, linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org
Subject: Re: [RFC] misc: PCIe driver applying a DT overlay for AMD FPGA PCIe
 endpoints
Message-ID: <2026121448-overfull-singing-38ba@gregkh>
References: <543323c8-a9cd-4fc1-a714-c99a9c3899d5@amd.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <543323c8-a9cd-4fc1-a714-c99a9c3899d5@amd.com>

On Mon, Dec 14, 2026 at 12:03:22PM +0530, Gali, Devendar wrote:
> Hi all,
> 
> I would like early feedback on the design of a new PCIe driver before I send
> patches. The code is ready, but I would rather settle the architecture first
> than iterate on a patch set built on a model you may not accept.

For kernel code, we want to see stuff that works first, as that way you
have created something that actually solves your problem, without
wasting all of our time debating design.

If you really want to debate design before sending code, then work with
your coworkers at your company, as that's all of your job to do this
thing, not us, right?  Why trust us, who don't care if you have a driver
for your hardware at all, to take the time out of reviewing the 2000+
patches we get a day to work on design for a device we will never
actually use on our own?

Not trying to be snide here at all, but really, do a first pass of what
you think will work here, get your coworkers to review and test it, and
then send it for review by the community.  This is nothing new, you all
have been doing this for decades.

One tiny comment though:

> a. Allocates MSI-X vectors (up to 32) and exposes them as a
>      linear IRQ domain, so overlay children can use it as interrupt- parent.
> b. Gets a device tree overlay (DTBO) and applies it with
>      of_overlay_fdt_apply() to the endpoint's PCIe OF node. In order of
>      preference, it comes from:
>        - an xz-compressed DTBO in BAR1 (a BRAM in the FPGA),
>        - an uncompressed DTBO in BAR1,
>        - a reference DTBO embedded in the module (fallback only).

Why in the world does a PCI device need a device tree?  That's not how
PCI works.  Yes, you are a fpga device that can be "anything", but
really, this is odd.

> d. Calls of_platform_default_populate() so the children bind to their
>      existing drivers.

platform devices can not be on dynamic busses.  Full-stop.  Please do
this right by using the aux-bus.

thanks,

greg k-h
