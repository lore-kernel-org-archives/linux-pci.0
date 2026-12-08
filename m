Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727518;
	b=ObHuXVhjNR9yO4oBlhAayxHNl/XPerk5GQmytF9n8RBXbYJh4ZdnX8ipY+9wUZ//FNZH
	 /P8TSFLQYWJedVVqSQAJOq1OkWvL+TWgLnRbgSwkYOJ2FN40bEHKOywLvqeoLME3Q/5Pe
	 IepHwg4xJic6ry/c7tdSsAXVLhA1pE7oCEfT9rrFsY39auh7J1pZ4YwtOvrJfPmZKpNuJ
	 HuMowINNUG8nRplUlWZaW4fZ3IpFA+uCkZZ1E8mVIiTeQJsivesXb583RZEDRMP1DKfJv
	 9HrF2zOE/Zu9Qn/+X0x+oEnTY281fUK5WgELI0WJd12QP+F82HFNpw4VfEavlI/SoZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727518;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BINqbohSRmvFXw9R10STpPZXSHqh6gaeq7V1idW8bnk=;
	b=LvTjy9wVs1IB5BdJ5jKZJMXHuHPYuHsh7UoVjnf7hhFQXrb9KpGaPZvfz7TfBaY0EVK5
	 RoVURi8v4ji7iM+M8WneYlmTLpGDa7t8Y/Eq8TE3tXEzV2Y+kvMT3dPbA2rvgnzvzATne
	 Rc8spxA5uqjr9yKvETBejadmjQhhVGD2RWoY0QK9/ioqaER2JH3qNE3qG3+HxSGlKhjUz
	 87yHnXevwMLxAyaAM/bRHTl3UNz1KARWiMoskqSIFJKUb7Y3mFNcX5eNzDexXvJzUT9ZT
	 ABn3tqZcv0xfkqU4YLucIY924Qslvo9pTSIV2UIVCgq3Q29J0cCUX8hfT+HqddAjBNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.95.204
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B6D606A32F;
	Tue,  8 Dec 2026 10:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B6D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id 65E76F4F;
	Tue, 08 Dec 2026 11:58:29 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 5A38E606F4D1; Tue,  8 Dec 2026 11:58:29 +0100 (CET)
Date: Tue, 8 Dec 2026 11:58:29 +0100
From: Lukas Wunner <lukas@wunner.de>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	Alexander Graf <graf@amazon.com>,
	Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>,
	Josh Hilke <jrhilke@google.com>,
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>,
	Mike Rapoport <rppt@kernel.org>,
	Oliver O'Halloran <oohall@gmail.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 01/17] PCI/DPC: Allocate the DPC save buffer during
 device setup
Message-ID: <axfi1ZbP0jth4yl9@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-2-dmatlack@google.com>
 <axKnTqO7TXbMx43H@wunner.de>
 <DNCBFUE7MLMO.3UIPJ2Q4IDPXT@google.com>
 <axPPWzneNOTaBbiA@wunner.de>
 <DNEPYWARLRC9.UNUN3Z0Y9OQD@google.com>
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
In-Reply-To: <DNEPYWARLRC9.UNUN3Z0Y9OQD@google.com>

On Mon, Dec 07, 2026 at 10:41:35AM -0800, David Matlack wrote:
> On Sat Dec 5, 2026 at 12:46 AM PST, Lukas Wunner wrote:
> > On Fri, Dec 04, 2026 at 02:53:07PM -0800, David Matlack wrote:
> >> My plan is to keep reserving DPC Control in pci_dpc_init()
> >
> > I'd be fine with that.  An alternative approach would be to allow
> > multiple calls to pci_saved_caps_finalize() and have it reallocate
> > the buffer if necessary.
> 
> I'd prefer to keep a single finalize.

Fair enough.

> Eventually I'd like to fail
> creating the pci_dev if allocating the saved state fails, so that no
> code has to handle the saved state sometimes not being there.

Hm, I'm skeptical about that.  Limping on with no saved state
(as we do now) is probably better than not having a pci_dev at all.

> >> The one difference is that pci_save_state() would read DPC Control on
> >> every port with a DPC capability, since saving reads every reserved
> >> register. My understanding is that a read doesn't count as modifying the
> >> capability, but I could gate the save on the same flag if you'd prefer.
> >
> > Either way is fine, but perhaps checking the flag is more consistent
> > since you have to check it in pci_restore_state() as well.
> 
> At the end of the series, the saving becomes dead simple: one pass that
> reads every reserved DWORD. I'd prefer to keep it that way without any
> per-capability logic if possible.

That's fair.

> But since native_dpc is set when the host bridge is created, before any
> devices below it are enumerated, I think I can get the consistency you
> want by applying the check at reservation time instead. pci_dpc_init()
> would reserve DPC Control only if the host bridge has native_dpc set.
> Then the register is neither saved nor restored on ports where firmware
> kept control of DPC, and save and restore need no DPC-specific checks at
> all.

Perfect!

Thanks,

Lukas
