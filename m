Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354626;
	b=imjtrmzNHKb/6WjLQP8XZFfDIwdNHKX4C6wOWoqusebrZSYrUhKk210KtlVT4q00lsGC
	 F+oY4/dVs11t1cKvBIu7VL2riQ4YMO+XFB2juybLDvNEbBIoHKfeluJytY040eD69KsF4
	 Oc2sotJ18pHI74qzZS/CklYnbH6Gu75RorBbIYaTiZlcrM/ExWNLHqRcHFeeTR5EMHyw0
	 n7ZZ4rNXux2rOTQzvy0BVQRCQU0YdFkdxVgjNa+dfgF4vMNFKyMwlKs1qh5sGAaXzwEDU
	 VMlCZJuc9NuBOydbYexDxhML9JSua/J7ufig+b5iiwn++rjJ1+HqK7Bcc4d74BXM73g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354626;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=W8jMt0zrbpjt7OvAkNhUvrXldhS6bQfmvvVlKIXediU=;
	b=jLO1B2QR1REAaNSt8SXxDF0mXaMLzMSoPnK2K9YvdpDUHP+WeUQddBBgkegQOik3SqBx
	 Xx0PdP90zYukTXMruth++AjgbaSbSkNHAhVqmu5eeL5F+qlZNQsaYac4feHhgIP4w4eWA
	 Hdv5WlRj5FmNchAThoRfBs3o1UC6HVyr/kRBbz5UC2aSsFjUkBCdcHzCXrEPm6neSCF+v
	 AFewH7UIPVif+yZR5rHG/eyH3iGBmMTh7fkPSBjgOhDqwpKefqGiXs+u+fH4jQWseQUQ0
	 ibTZh4j1uhH5gawyXeoc3nQfc7ch53d2Toyb8ea0VNrqp/rGrFJZ9AeSs9NDPAgCYBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E12h11Of;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B603F606A336;
	Fri,  4 Dec 2026 03:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E12h11Of
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 778A81F00934;
	Fri,  4 Dec 2026 03:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796354626;
	bh=W8jMt0zrbpjt7OvAkNhUvrXldhS6bQfmvvVlKIXediU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E12h11OfzI19jqs+NG4Ra+OtbnoeZ19kGeXavz/R0TboSH29kKozPq2Q8L8cZbi+a
	 nzM4KNYSQXqq28YMf4UFeMw6o+xem+EMOFJBM3uIWqNZYwxsh4SMbJ/WxPV4wNGbi9
	 BoLe26GnS8knI+r83ihyOuoXBfn6hnAsLw219oBA=
Date: Thu, 3 Dec 2026 18:56:57 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: rafael@kernel.org, johan@kernel.org, david.m.ertman@intel.com,
	iweiny@kernel.org, leon@kernel.org, ojeda@kernel.org,
	boqun@kernel.org, gary@garyguo.net, bjorn3_gh@protonmail.com,
	lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com,
	tmgross@umich.edu, daniel.almeida@collabora.com, tamird@kernel.org,
	acourbot@nvidia.com, work@onurozkan.dev, igor.korotin@linux.dev,
	bhelgaas@google.com, kwilczynski@kernel.org,
	markus.probst@posteo.de, driver-core@lists.linux.dev,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-serial@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH 6/7] rust: usb: remove the disconnect() callback
Message-ID: <2026120344-mongoose-preset-ee7b@gregkh>
References: <20261112005455.1224352-1-dakr@kernel.org>
 <20261112005455.1224352-7-dakr@kernel.org>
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
In-Reply-To: <20261112005455.1224352-7-dakr@kernel.org>

On Thu, Nov 12, 2026 at 01:53:00AM +0100, Danilo Krummrich wrote:
> The driver model uses native Rust lifetimes to let driver data retain
> device resources and an Interface<Bound> reference for the duration of
> the binding. Both remain accessible from the destructor, so a separate
> disconnect() callback is no longer needed.
> 
> Remove usb::Driver::disconnect() and document that device teardown
> belongs in Drop or PinnedDrop.
> 
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Acked-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
