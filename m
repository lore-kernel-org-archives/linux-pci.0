Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764976;
	b=31tNcGPYKPGwGo8qkdPiDVIjCmx1HsFcoQHJA66sEJIV6AteoVqAnKW2AkpykOG6LJPs
	 AYfjjo+4EMeOlPpifWEDyh8teVUbo+bGnqLZdhxWt0pXwjVu1Ri/pGfkmSgD05c6lj4Kj
	 efztvj2DObai8b/xr6dRf2Gj5IgIPfhcEqt9TuskxWfe6NjnxjCdnnIIDglgTd1BxAw4j
	 f/nigTcAOD1IHzt1PeJK8/vVc9QggigMEvfWh0Plb5ydCrh1XxGME+berXYLvYyHZOYwp
	 Viha9/WFDulDO9hPclc8TjKxQShNMBH1g3eH6VQahh8XYjmxNjVNqXZw730eC09FY+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764976;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kexmdLajC7dNQzWyVPyWvmbX5uIYrvf7nBmsZe5Of30=;
	b=hRbIzEjVAeeIqdKkVzU8mJu8ecZnKMqFAe8blcUvgxb0pfXM0N/aQIlW2K9mj2bS2oFV
	 Z6IY6CEscWweYkEfgFDFe9XEMisi7tq/yoaTU9Lf0qo7k1yH83aBeeC9xrcjk99UhrNqr
	 5r6M9jYkHB0MxzjTFpzwUPCFKYqZLq+0FT0L5hvuYpsLArnacoIFqdAt55KzqroZyuIHP
	 83aOQefJQVFNhs4s0Sjc/hy/ZAuwr4HMCtwSjErlvmC+bhOUkSWnJU0jlmfuk36h1+0V7
	 8dwoQDgK8+/+tQuLBgkN/FEHmLuMPO85gL5djBQDBV5htBYM/pllblJuXXEQHbWMm7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYkMZyMk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55CA7606A32D;
	Tue,  8 Dec 2026 21:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYkMZyMk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02E101F00A04;
	Tue,  8 Dec 2026 21:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764976;
	bh=kexmdLajC7dNQzWyVPyWvmbX5uIYrvf7nBmsZe5Of30=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=WYkMZyMkTUL3r8zUw96FHbey/DzX62hjhGokz9GyVjBp79n7Uhssmrhf50eni1jg4
	 GBO/xLEEmG4eV5rhBL0gfSdLDl6hn1PXnzF9h9k80ZoIr/TIVxz0iCgMfM72z/f0ru
	 Ef4BQiJTJXwwChTfabO5cpnwAonSuHUPc5lWlTRvoNjJHxZyh2bDMsAjcJ3TN2Ru5O
	 eHEK/acl7KHJsN38qmPRjtl3KeweYqDcW7SlZTVjBJ696EenirMWFXhd8CuvptDYn3
	 ZtQ4xLOsdKdEhDyQaQ4h4AxLvh8X+IntgOZPixwDJxptZ3NEAdat6PxnqZDZ4YxASp
	 Jj4eqaHhWE3fQ==
Date: Tue, 8 Dec 2026 15:22:55 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Niklas Cassel <cassel@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Yue Wang <yue.wang@amlogic.com>,
	Hans Zhang <18255117159@163.com>, Keith Busch <kbusch@kernel.org>,
	mx2pg@pm.me, Lukas Wunner <lukas@wunner.de>,
	Frank Li <Frank.Li@nxp.com>,
	Mahesh Vaidya <mahesh.vaidya@altera.com>,
	Ricardo Pardini <ricardo@pardini.net>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rob Herring <robh@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Myron Stowe <myron.stowe@redhat.com>, Jon Mason <jdmason@kudzu.us>,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2 2/3] PCI: Configure Root Port MPS after scanning its
 hierarchy
Message-ID: <20261208212255.GA1593242@bhelgaas>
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
In-Reply-To: <20261020122854.1500883-7-cassel@kernel.org>

On Tue, Oct 20, 2026 at 02:28:56PM +0200, Niklas Cassel wrote:
> With the default MPS strategy (PCIE_BUS_DEFAULT), pci_configure_mps()
> only matches each device's Maximum Payload Size (MPS) to its upstream
> bridge.  Root Ports have no upstream bridge, so their MPS stays at
> whatever firmware or the hardware default (128 bytes) left there, and the
> hierarchy below them inherits that value even if the Root Port and all
> devices below it support more.
> 
> Once the hierarchy below a Root Port has been scanned, and before drivers
> are bound, set the Root Port and every device below it to the largest MPS
> they all support, even if that is more than firmware programmed.  Do this
> from pcie_bus_configure_settings(), which the host bridge, ACPI and
> hotplug paths call after scanning, and from pci_rescan_bus() and
> pci_rescan_bus_bridge_resize(), which don't.

I can't parse that last sentence.  Which don't what?  Maybe this needs
to be split into two sentences, one for
pcie_bus_configure_default_mps() and another for
pcie_rescan_configure_default_mps()?
