Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474991;
	b=r304t7rCgr9QZhkXfzCr9UAUoFinjyQqLHcePbxWwGaj555ZRh+n+THlrXR12fsGYSbt
	 pZl/R1xlIhkS9PrT3B+/XsJ/qNMXcoscxVILtdwYn2CD1s2TTPLQkWB9Cp39s7Q1B1aJl
	 ImSNjmUeWVIRDVQbkMCM5x11VPDXAHQ08M2XEXek4+ZfVIrkerm8ZruZwjyMene55gZBg
	 Qj8Eh4JowvmiSXyXxZOcICR/ZpCLSrOY0sviBaY12OJ5adrDB462HIo2PpVGhk4dJIPPy
	 0UkkCctgcagE29QxL12WOJl2TQOWDYwsDd/3mM5QeUKbEv1/Jd+sVPpYqLDBsk6neBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474991;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=F6/nG0+7iwYaSoaHB8kbbuXyE4LQbpd9fjcV8SE2e7I=;
	b=kAvhNBvWkMnu9+MzY0g1YVOrZYQdlYaPJcoASkW5Sg9caJMw9GBomc/b65V13AoQxi1N
	 fA+P36vEew4u46Ju4H5CO0zi3yysl/2ovZr17zKULbN4nLnBXEtnxASS/TFgJzeW0Jzod
	 d1P4TPLvEfZIDAidMXNfU6jtYIUHEg9NuBSAQGsubItDAil9GfdYem/1HAwR6huvMcPKj
	 BbOnxm1TgG8gmzgUTgba37cWn/uKE2Qe/7jjSGtGdTQXjNEY3ttBoO3YbKAbigoPVinhm
	 +R3QFxf7E4O54eS3CIL0ivea/m6X7iI9sJ9vEnHcGsibXP9f5Qt9N/Z6ecRI6ExFJ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3pZH5HS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE1D606A31F;
	Mon, 28 Dec 2026 16:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3pZH5HS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26EB51F000D9;
	Mon, 28 Dec 2026 16:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798474990;
	bh=F6/nG0+7iwYaSoaHB8kbbuXyE4LQbpd9fjcV8SE2e7I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N3pZH5HSa0+qVVLVfjl01x87JgMxrYr0nlqcEO6FPFGwZXf0IaNTugnEyDoFdcSFW
	 W1Ehby55wI+VIG+2w4T6Tfc/Fsceu5B34tVxolyJW7DKOxp2XgppuuAVt+YYOkwzNm
	 jDAvfucHe4KbgWkyNZTUcDej8nAcj66Qc0GWGTAYnP9NiVDe3XWhmimZbH4XulurX7
	 FzDA41oJmEDOh6mWS3oy94wgeztQxodYRUEQ/gHvD9uPin9+wTCS7n4Js57aHdSNsS
	 1LvK5rjcGIDRBRkqDCxnWTN3DGaPa3zaKgyg+4z+eDbOT+OagKpZF12Z7QvlLukgp0
	 /aW0adGNPYKuA==
Date: Mon, 28 Dec 2026 21:52:59 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Xianhu Tan <xianhutan@asrmicro.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
	Bjorn Helgaas <helgaas@kernel.org>, linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>, 
	kwilczynski@kernel.org, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, David Matlack <dmatlack@google.com>, 
	ilpo.jarvinen@linux.intel.com, Arnd Bergmann <arnd@arndb.de>, Niklas Cassel <cassel@kernel.org>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: Re: [GIT PULL] PCI changes for v7.5
Message-ID: <azKJd2PYxgyil5Rd@debian>
References: <ay1laqjLLcimnjYA@debian>
 <20261228073342.4137418-1-xianhutan@asrmicro.com>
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
In-Reply-To: <20261228073342.4137418-1-xianhutan@asrmicro.com>

On Mon, Dec 28, 2026 at 03:33:42PM +0800, Xianhu Tan wrote:
> Hi Mani,
> 
> Thanks a lot for digging into this and for the quick fix, and sorry for the
> trouble 85658db5ce93 caused.
> 
> On our ASR platform there is no PCIe Switch in the hierarchy: the endpoint
> sits directly under the Root Port, so there is no intermediate bridge that
> can be runtime-suspended. We can't reproduce the "device behind a suspended
> bridge" case here, so I can't help with the validation either.
> 

Well, a Root Port is a PCI bridge. So it can runtime suspend. And we recently
allowed Root Ports on non-x86 platforms to runtime suspend as well (commit
d4c79b63d82d).

Your commit 85658db5ce93 claimed that the PMCSR reads returned 0xffff on your
platform, but the cause was not mentioned clearly. If that was due to Root Port
being runtime suspended, then my fix will avoid that i.e.,
'pci_read_config_word(dev, pmcsr_pos, &pmcsr)' will return the valid PMCSR
status, not 0xffff.

But if the issue was due to the Endpoint being unavailable, then it won't help
much. Even in that case, printing the bridge state (bridge->current_state) in
pci_check_pme_status() would help us to isolate the issue to Endpoint or
something else.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
