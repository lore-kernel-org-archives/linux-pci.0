Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671792;
	b=frl+shmer7GC2evWQBaqlIAq3+tNhvN21TiGaxKCfh1ZCR4jg9vdIwJMf3AjOi4T2ktb
	 a4XpE0abG1/N6YujXV3AHOGBGsdGP2oShsbOZic36mi+fl9VtX5jeTzEHnWMZP9KRZQCU
	 IYAWSpgoUsp9hbm7XhnTyCEhr6CFkqIxqh91n+k3/9dIDTd64a5uVgvZ7E18FcLwemuYz
	 vgib2/RXMBO4+uTuCYpRUqougtjAtvcAyPq/lY9orEcqTPnFhAfJ2z+nElaCAq0XlCnnE
	 zRPthzYEHjxVJClM9t0+VEQwK2+KAstIfSrMmgZvGMKWJNjccqU5BnBGby0PVDq9zyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671792;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Qs3DDm2QcJV1fXpyLUepEZ+5H1NOiO/RBcdV7r2Yk44=;
	b=ioNRXlFrY0e39ekkpGuJQgjpZEEcHNGA7AQFJpGB3nvEQ7jOP1Tnwjwh+2c2/RqUYVYF
	 N6MsTvBLd46ZU56UHklvnV3fzhtiDj+BCxm7q0U4qMN38Yelhy/vECvEk3EzKQO1Tmk8B
	 xDUt2BweUbcFO/4IVmD12ZnUqif63AmKuB5DQdG2U0Q6i581fagBWMX/zkDcnFSB1Ijb4
	 PtxCM/h1ROspQ0cOwcaAnYXE0sa2M+8NbLYFTNXhEp3s30IEOcTm7Pex73My4eAzQ8egC
	 yTDB1mOMYE2Fo6N5GOYt2gopzD87vYqj0o4hwciuoTRSFlHw+TYraRPtX1qQBgBzZiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OxobSr8F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FFAA606A31D;
	Mon,  7 Dec 2026 19:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OxobSr8F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 979AC1F0093B;
	Mon,  7 Dec 2026 19:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671791;
	bh=Qs3DDm2QcJV1fXpyLUepEZ+5H1NOiO/RBcdV7r2Yk44=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=OxobSr8F1p9rdJHgWVdTO5gApk1YQtaSKbyTKKmoK7fsqjTw3u9SpPLyqjJUGzOXw
	 Cod8MmK6BvJO6arqL4txxhnYdRZjJEzdRpftpBMRSIDtv7KbbVYTlkZKNJjD8NXEbN
	 ok6s+XJ43tt2HY66IL32QuIOBbgJVtk3+eo46J00Vs2fQN0oXTuX5CNvxYoysAP1OA
	 KyJq114ekKCzx0YhbqyOu2diVfBHdoQ1GfwL+kMKqGf+A2SiHIFqoiZCgld4qA41Gi
	 u8DMM0t5dt1IYrZ3xzIYSLUl3QWmO3XHuh+ppxfYl7b5DRckfyYnROialIYF5/mPII
	 n/x6iTXgihTXA==
Date: Mon, 7 Dec 2026 13:29:50 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	kernel test robot <lkp@intel.com>, oe-kbuild-all@lists.linux.dev,
	linux-pci@vger.kernel.org
Subject: Re: [pci:resource 23/31] drivers/edac/i82875p_edac.c:293:17: error:
 implicit declaration of function 'pci_bus_assign_resources'; did you mean
 'pci_bus_claim_resources'?
Message-ID: <20261207192950.GA1350264@bhelgaas>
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
In-Reply-To: <20261207190412.GEaxcDLNDmZzElB8H8@fat_crate.local>

On Mon, Dec 07, 2026 at 11:04:12AM -0800, Borislav Petkov wrote:
> On Mon, Dec 07, 2026 at 12:44:46PM -0600, Bjorn Helgaas wrote:
> > I dropped the "PCI: Remove pci_bus_assign_resources()" so both
> > branches should build and can be merged in either order, and we can
> > remove pci_bus_assign_resources() in the next cycle.
> 
> If me dropping the EDAC patch simplifies handling, lemme know.

I didn't want to ask in case your tree is immutable, but if you do
drop it, I can include it and the pci_bus_assign_resources() removal
and we could be done with it.  Let me know if/when you do drop it.

Bjorn
