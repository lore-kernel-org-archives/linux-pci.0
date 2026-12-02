Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195915;
	b=r0Bl54o0dUlkc49yUas3dmIW+lZx0oeZGlcI/94wQGCxa6aZZ+h33Ec+GwrkwcdDPYXo
	 Ep4a/953ca0HQVwj0sL0ZpFyX8m+Wuf+KjGjXj3w4jTQ2Q3T5ePZ8HVbFg/ZuGv3RyZiU
	 z/FPUYPWYfA6dTkfLmus6A4RQz7cYgKthFh0f07ZIvMGwUBaqnozoDMpMBxYlayPXqo9d
	 MwjWhGXjuPc+DFggrznxW35gXUQw003WdEWvMM6xfVB9aP8++zNcab8WxDO9DNoK9Ihpb
	 vlArW5nlAtSFB2PhuusWBeodhKTv3v+9CW0+09+Cj14Fyy1F8d35nft4kSytSs3sSnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195915;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=h/DoV2WMD+/Yhg1FZAAVdxOJqAToSrEePHCeGyztyQw=;
	b=TPsl/umYu1lnshynzqGsrmnS2QwJu4IFlFtOWB+jFwqkU9mU2YTd5VElux38h1U20HaK
	 vd6EClurb5SGqnADM8Nc83uGLRhcJE5F0OwLlAEtyRx0A5cqwX8wQR5eXEctENkBcwcOM
	 HeQ44PGCFWqULzWMvfx20ypudT2UC/rlEfPgeU/TeBFXLrAwharB1RTOGpRUhWnGFgkAu
	 LVYr2YBOdc/F12b0UTbNWGzfn7+1pkLo9I1XUAKsgrpMR0vQ/Ti1HLy6Kp/ftwQc0Yf6a
	 clhncIJGnHdbDVA2zGQb2EXY7gNzw/Q8w0jb1J5ZYBWqV4+6Kn/mUeVDV4j0XPNOfYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fBDd5yeh;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB4DD606A322;
	Wed,  2 Dec 2026 07:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB4DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fBDd5yeh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=h/DoV2WMD+/Yhg1FZAAVdxOJqAToSrEePHCeGyztyQw=; b=fBDd5yeh44XSKV6rWSdyi1tmC+
	rOao5QU3jCOYOLYKJgaSrc1uyCtHhQyrbvg0NLkb1ZFmOWcxHsj31xTnSWDDT6OCOQS3CQ2U0VRmN
	TQoUtHkEWzS1gRK7X8o3YeCPCrH5he2ixVt7kI4P9jv+Kpcpp5uq4FxjGQwfc0Q7p54k5KBjzcuxS
	JIV3FibKLJkxpIL8slQxkvzBM9COkDqs4RgmiEFhiBeqEcqEVCKfui2M56BSsDB7A0TLLTTaLJ1K0
	Uy+LNAXk3cwoVPHBq2Y4hY8X2Wz1qG2dq4lswipxqVu+bpx/eu0uQNU13C/bA9OSHe9J0ax2VuoUJ
	CJLfwB/Q==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYebl-0000000AUlF-0B7Y;
	Wed, 02 Dec 2026 07:18:29 +0000
Date: Tue, 1 Dec 2026 23:18:29 -0800
From: Christoph Hellwig <hch@infradead.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-riscv@lists.infradead.org, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>, Josh Hilke <jrhilke@google.com>,
	Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Paul Walmsley <pjw@kernel.org>,
	Pranjal Shrivastava <praan@google.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
Message-ID: <aw_GRSQ9qoLhShG4@infradead.org>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-2-dmatlack@google.com>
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
In-Reply-To: <20261202003955.3607156-2-dmatlack@google.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Wed, Dec 02, 2026 at 12:39:38AM +0000, David Matlack wrote:
> From: Vipin Sharma <vipinsh@google.com>
> 
> Export liveupdate_register_file_handler() and
> liveupdate_unregister_file_handler() so that drivers built as modules
> can register Live Update file handlers.

I don't see any such driver in this series.  And the diea of allowing
reandom drivers to register this information feels wrong.

