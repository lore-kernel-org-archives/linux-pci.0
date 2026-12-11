Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005374;
	b=WnaUYhN+5EMjhMw95cDiRAxeRsy4wxmcgiKsBYdEHx6z9HR1VIdRYXfLM2VdGR4ExtYb
	 sBAe3a9IKnr8LgP2TWCrTD70rU4DUKAuRH8FOV6DSOV9/9x/dEs593iF601EFOVGIwB27
	 Hzz1jh38Hk8pUv0NBZUCxSpq8KU9rzztrK3n2tNwRRhEX2cd+2cJ6XRxduInMXt+z0lls
	 LbF7fclthuCRP90QoZkVDLLROIlpoqc3IWLjxpPeZJWtRRVV3qvx08hIMEesf6hhvjBai
	 g6HHL/sGDxFMjTG2D63F+qpLz2eR7I+HvxfMZNQJxIFWIQfOFYlJlbPH+/i69yfIdLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005374;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=qqPAspL2Hqf5G7pYHXo74w511G3mLAKY4L6M7/PTDAw=;
	b=wbWYtZ7YARQ+He1pNtm5zHf5ZEfE2lLyanULSVd6iv4UTfkTEzm/MxINlteAzKeLrhLa
	 5/PKa2Hy8hMKlj14p66r+EOcL0GdoDl2oWPTbwmrpi6DiBTW3hK+RLKc5i0DYyWoQpKEu
	 TnYlGvtqzgqQGyKD0MdXyTxUlDwTEL3NXJ1gHxZ7PStxxFtt7xtlcEt6QevsBopnwWeQx
	 BxUNogMUFBHf3z6n+Kfb1zOKI+LcTWNhdREsTtdfwF5wsD01n/9lvrSddJW/2fDG7g+7d
	 UvF1Z6/wcJoi2m9jKcbnx+XABOPxAURzSP24gttwK/glRIS5HIEvlS5WypbFcULBgVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0JhWw32r;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FB6606A32D;
	Fri, 11 Dec 2026 16:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84FB6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0JhWw32r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=qqPAspL2Hqf5G7pYHXo74w511G3mLAKY4L6M7/PTDAw=; b=0JhWw32rjr/H78hNMNhD3rS8J7
	NwD3AWjB9RYVZpboH9afBiyKhiU58Lz46SW1CXEIT6vooErA9p9+KBVMJrsaPUcWFpgWVzK7lTaKD
	EuiUj/VvzAGrLmnXbqjd+MOXKakg+8b0eRZUFL1EXZj5isCKnoNjZ1PNhSmGwpGps3sMwBZFGkFaE
	hiku/7WkyoSQRULsCKMiy5YYqdXK3+oi2xzbE/34xh1BYG0HM4BvR7tKrgYH42OZkTAGX4eoYEqMi
	5MPb8ypIb72TobiZ5bPVuNMDWgxCeus+XtQyLsSx8troq64WY/q70mPomDiovJ32+/TtG/SSFPC6c
	6KURtcJQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Bb-00000001GeC-3nbu;
	Fri, 11 Dec 2026 16:09:31 +0000
Date: Fri, 11 Dec 2026 08:09:31 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>,
	David Matlack <dmatlack@google.com>, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>, Josh Hilke <jrhilke@google.com>,
	Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Paul Walmsley <pjw@kernel.org>,
	Pranjal Shrivastava <praan@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>,
	kexec <kexec-bounces@lists.infradead.org>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
Message-ID: <axwgO_o0CmKt5Tiu@infradead.org>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-2-dmatlack@google.com>
 <aw_GRSQ9qoLhShG4@infradead.org>
 <DNAF5ARP5PDX.U9IPGTUI5XB0@google.com>
 <axEgAvVcYmO606II@infradead.org>
 <2vxzzeumtyul.fsf@kernel.org>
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
In-Reply-To: <2vxzzeumtyul.fsf@kernel.org>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Thu, Dec 03, 2026 at 10:58:26AM +0000, Pratyush Yadav wrote:
> >> it, since that's how drivers like vfio-pci are expected to preserve
> >
> > The main concert is adding it without a real user, which is a complete
> > no-go.  But even with a user like vfio-pci (which should have been part
> > of the series) this looks dangerous enough to not be exported globally.
> 
> Why do you say it is dangerous? What's so bad with modules being able to
> register with live update?

That you can now persist arbitrary state for every piece of loadable
code.  This includes every bit of malware.

