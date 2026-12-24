Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139934;
	b=ju46B5pLcO9tB2ie1ONugbcaYXz/oc5KE39HW1gNoiPUVrt1idkuy5CPchcN/IM+DXVm
	 O3lYmqdEYek56TL6GAedFVbvT2vSab5QAyrAdHUBuQQBRo+Xj2yc/vEo1ozC6LMfRnYbX
	 jEdJ1Fwvw3JxFWTaT3KLKIC9//Q8p5sFmnDjTEj4TY+d8YgRr9qQWWPbvUvmv4gufY9RJ
	 wt9vkHSjvNXWMzSp7tXNpWXa8cL9QYby2Fsdu44+SLMZjMbq5G8rerQ6utIkEKMB+Jr8r
	 kq7JyMjuvMauK+g/5zW6WkY4MO7hkHQ4bqyBf+D8RG5R4rV8QgZiIByXOoc8sCQaNzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139934;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0aUQvbOOSM7isKzUc/Z29JVxlswEqY25BOHFd2wiTqY=;
	b=zQZCewN/le02YAoQ5LTgaV6sLhD31WDdjhu/w7nzKfio9Vl/rDZt/X7gwdC9Elf1Rz4N
	 8xP+UfxupMYu41FQ/j5gHi7Qka8mWY6l4IkZ3ridNiwwoXCBXW/1CoNasrLiMTHxsrxjk
	 sxgw+aLOkgkvczG2wQyZNidzvdmG4eIEFbBeW+hA7gwsdrRJRADmruu0m3gUnR2tec0WC
	 T3ssIlP1L/0YFVJ/lQORrt5m8mfOb1KDYWTgAYzFfPR6RodnreRlIS+egfFXinV9nepb7
	 Vxy1t9hRE0KHmVeQ6IRawuUcQZm3AJtI9klzNXhIa7m1u6N/GuLficuCV5MPHrI7t3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqW+FvtT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6A1606A31A;
	Thu, 24 Dec 2026 19:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqW+FvtT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A93471F000D9;
	Thu, 24 Dec 2026 19:18:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798139933;
	bh=0aUQvbOOSM7isKzUc/Z29JVxlswEqY25BOHFd2wiTqY=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=cqW+FvtTyC3/KzI06pkMCroE8SiabBxSCRCZW5cK0lpYpzDuJmUZsu2j5WX1syUJW
	 xaafEYbJHWcBaZJ9JFnU3KSeFeMXH+Cr5+wdTSqyhKQ2Kc6AZE1yiVEjGHi4/FkLy8
	 zg5muCEg97D970OZfTa3TkExYuGpzm5OalDvGZWjGZdrBLEZBKmxm9tYuy+PAzMSej
	 utFjtuLZTkQwoORIKQ/WVFcfNluPe5ULN720ZyYFlADqWzPwhsa/zNQ8JUs0DxYpDv
	 vu+uZBhL/1teH82q4+E5569ICtq2xajvuBMJcyyBkGnEDKrR3qrryN4gQnQ7E62bHA
	 YMz0/oPoZCvmQ==
Date: Thu, 24 Dec 2026 13:18:52 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	David Matlack <dmatlack@google.com>,
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>, Niklas Cassel <cassel@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Xianhu Tan <xianhutan@asrmicro.com>
Subject: Re: [GIT PULL] PCI changes for v7.5
Message-ID: <20261224191852.GA4140361@bhelgaas>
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
In-Reply-To: <CAHk-=wiFuSMO_+JfW6ZwNLambKxfLjfcA6cwkKDG+YRdey-TZg@mail.gmail.com>

[+cc Xianhu]

On Thu, Dec 24, 2026 at 09:08:08AM -0800, Linus Torvalds wrote:
> On Wed, 23 Dec 2026 at 13:04, Bjorn Helgaas <helgaas@kernel.org> wrote:
> >
> > Xianhu Tan (1):
> >       PCI/PME: Reject invalid PMCSR when checking PME status
> 
> So I did an emergency revert of this commit, because it *seems* to be
> the cause of problems on my workstation.
> 
> Normally I'd do a full bisect and verify and do more testing, but it's
> the morning of Christmas Eve, and I really need this machine to work
> and do some last small things before shutting things down, and that
> means that I did this revert on a strong suspicion rather than any
> truly solid proof.
> 
> The revert commit gives a bit more details, but the gist of it is this:
> 
>     What seems to happen is that the PME comes from a device behind a
>     suspended bridge, so reading PMCSR returns all ones.  That used to look
>     like PME_STATUS and PME_ENABLE both being set, so by pure luck
>     pci_check_pme_status() returned true and the caller resumed the device,
>     which then clears the PME.
> 
>     Now it returns false, nothing resumes the device, and it just keeps
>     resending the PME.
> 
> apologies if I jumped the gun here. Not great timing.

Sorry for the breakage and thanks for the analysis and the revert.
We'll sort it out.
