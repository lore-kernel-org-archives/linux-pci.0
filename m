Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674223;
	b=5oTTW53y3NkRMOXCoBCICu2sez0CqEmx7gCknYpOYz8lWmEwhOPHq7GUIrWg10gMBf3+
	 bmLasnCuo+0Kuh/d5WFQAXfpnV/dNB4msrUu4LaGFiocGmEP3ArcIpR+N97Pbmcp8D/FE
	 P4GCH1rBill/aJ80LBm2clDH1fkko/Ww87boBgDSTTT+p41qz2qOihJcpqN6yiT+Hgtzh
	 4GH/llRivjTQbsUfCdeJh+Y8TbThvgiQ6pYkEh58r4z7MMyyz1g6BKKNFI5zqFrzKvXg2
	 Vzt0eVrBJjh4Rqg9A8P/eulB6zkQaZT4g5xZgI8aJHbfydNWTSXL44IoGR8tgeU9UpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674223;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4BoTE9KNtS+o/azJCXXXPL3aim7eqDWChsf6ztM3zso=;
	b=JTwN8BuRGLhkRD3ZPxsWsgaarlyzTWrC8IXIzojmezuaA55vTPiEUSd7pYYUA3rN26wV
	 32v5tyn/Dh+cjuLy1bICFgnB25bLkkVZp/ISbhmmmgJPyRbRC0svPHCELknC3BgqwvmfR
	 PLxyUQf9KFt49nGF7Ip7SPafYDBydv+mVdWIopGcyeRwxtRbPXUSRTkGBeeXiOPwebD4M
	 BZgnQMhKZX12sch2javMG0neU91Pwkhxqp8KOUSdvm40hYhgVWeoGAic+pRzsnqbxkVtN
	 rXL0It7xltgPx4TPoekNQKsVaX3435cgiu0eR/cy4owZSfARjPFA3n/JIed2i+aJ6wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6NHWIWU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41EB9606A31C;
	Mon,  7 Dec 2026 20:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6NHWIWU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D49141F00936;
	Mon,  7 Dec 2026 20:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674223;
	bh=4BoTE9KNtS+o/azJCXXXPL3aim7eqDWChsf6ztM3zso=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=g6NHWIWUnprPBHlYqWHOTCX1/mQpdCEKqAjSM+4+MtxSADVEfsm4EoUmDe2ASIw5u
	 lY1OoxDw6Pu6pcP3uqWTQo9AM5WSKY/BWgUk7LEgfy4TnR+2NLnaEFUrhajG73k/tJ
	 jIu92EBe/Ta7g/KH1OCKvcmYwmTwuYoWZnraOthXOh03hSZ4wC2ruDqup9iae/I5Ly
	 yzV68O7suID+sgOa7tgbi4fHXvFnMHKyHVwvVNPAOx8g+bzhr6tDuXl5Aq4/Fyn1yR
	 eg2M42AC9MR/8nH/OGoYPu9VGkcKPb46HW25DepSrAOY3Rf6vv4ntGI/z/5rDpEDJQ
	 1L9al+UflU4qQ==
Date: Mon, 7 Dec 2026 14:10:21 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	kernel test robot <lkp@intel.com>, oe-kbuild-all@lists.linux.dev,
	linux-pci@vger.kernel.org
Subject: Re: [pci:resource 23/31] drivers/edac/i82875p_edac.c:293:17: error:
 implicit declaration of function 'pci_bus_assign_resources'; did you mean
 'pci_bus_claim_resources'?
Message-ID: <20261207201021.GA1356995@bhelgaas>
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
In-Reply-To: <20261207200228.GFaxcQ1N7j8ZvUXf_a@fat_crate.local>

On Mon, Dec 07, 2026 at 12:02:28PM -0800, Borislav Petkov wrote:
> On Mon, Dec 07, 2026 at 01:29:50PM -0600, Bjorn Helgaas wrote:
> > I didn't want to ask in case your tree is immutable, but if you do
> > drop it, I can include it and the pci_bus_assign_resources() removal
> > and we could be done with it.  Let me know if/when you do drop it.
> 
> Yeah, I have separate topic branches like tip and rebasing one branch with
> 3 patches in it is not such a big deal.
> 
> Anyway, patch is gone.

Thanks, I added these two back to pci/resource:

  EDAC/i82875p: Convert to pci_assign_unassigned_bus_resources()
  PCI: Remove pci_bus_assign_resources()
