Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770722;
	b=YuzRlUSZ0KFgclQ4t5y5zgQo8BDGpjmqgDs9qCy9bfYLLSFsZKDw22y3M49mRMUUfn/d
	 CFG0+KzPg1bQQgQspFqs5AvzfijHCuHncr8mhv88xHVb1260zavWarkq/GSlxQHRg9Wt1
	 2xd9EHndEDlM00TuNLl7pyFsFtjP7856bL8Lo61PosiQT8N1XeBLDZRKvbElBqFrPVEFV
	 Ak26YGxUVlm08NlurVynkIx/KNGO3Pb1iIAMBd1GfYB54W+QhMJ8Tx6xtqHVthBLgFOEe
	 MfO6gy0ySTDB0DKG4YMb8+5+po1NnCA5HoTO03JVSavsncx6yfSzceGSC9G8Itx+Z1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770722;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yJVaCiPtePMJuIW/I/CM48Xk6CYoWKnS/6tA/Mv5i/c=;
	b=4Nu5zpz4gz609CCVByvazuTxmo+p1m3T6+F9OIo/CCqCUiFpEJ1fMDKFNFMqlTJMDjYz
	 67QfY0g1RMM8GdE1SqyPIxrrXyD1samEA42WmTiGz5Ocv0/rgatZrcUT80jmdRpWEarjY
	 5HZqv0yzbCWPoEjmuh1BUexq4UzWGY74BYqTK0xZ+ODM83i8Pc1oSxzglG8NA29JDPn7c
	 NPEY2BaRUSX0aox2SrvVHI0CiufdU9lZfc4sLEpHCuKIylMij4oQrtN8KY4a/3U22N7H6
	 6fEuccFZ0EkhcIJGYkafNCtLGs3CuEB+PAz722+DGYpxDSfB45+AnbxYpBatrv8sMFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPoW0+2H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB1E8606A31D;
	Tue,  8 Dec 2026 22:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPoW0+2H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2386E1F0092B;
	Tue,  8 Dec 2026 22:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770722;
	bh=yJVaCiPtePMJuIW/I/CM48Xk6CYoWKnS/6tA/Mv5i/c=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=hPoW0+2HFOl7EMdV8UdGT7cz54nsqAeMSgOCn1K2uAiShsPcYHgOTZ/6gupEKz/q2
	 7SLmOyg0w4ueuuz4QQ0jHJ5DeqQQsazVGEoRPzRPK03hVW/5WOloazkIksTkGuMRB9
	 2SIUbep5cLf7lHxZQNEHxwbybxXjm9SbvkuiSlcVv9+16Ss6PvsU5W3ee2N7gYc1Rl
	 WZo9Z95cTDHYMZvsNZC/LmQ+hH2QArN8XrRsbk+dtXDMFfIaFBdLJI/35v9PIGIExw
	 Z350+n/+wY6OBhyAr63vLti4qKDcWUJqXEXr6bmbxJmSLiMiPPfnFWtRyZjjCD3405
	 zUYFdwN4eHCTQ==
Date: Tue, 8 Dec 2026 16:58:41 -0600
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
Message-ID: <20261208225841.GA1607227@bhelgaas>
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
In-Reply-To: <axiC3mGLlW1q0Toh@ryzen>

On Tue, Dec 08, 2026 at 11:21:18PM +0100, Niklas Cassel wrote:
> On Tue, Dec 08, 2026 at 03:22:55PM -0600, Bjorn Helgaas wrote:
> > On Tue, Oct 20, 2026 at 02:28:56PM +0200, Niklas Cassel wrote:
> > > With the default MPS strategy (PCIE_BUS_DEFAULT), pci_configure_mps()
> > > only matches each device's Maximum Payload Size (MPS) to its upstream
> > > bridge.  Root Ports have no upstream bridge, so their MPS stays at
> > > whatever firmware or the hardware default (128 bytes) left there, and the
> > > hierarchy below them inherits that value even if the Root Port and all
> > > devices below it support more.
> > > 
> > > Once the hierarchy below a Root Port has been scanned, and before drivers
> > > are bound, set the Root Port and every device below it to the largest MPS
> > > they all support, even if that is more than firmware programmed.  Do this
> > > from pcie_bus_configure_settings(), which the host bridge, ACPI and
> > > hotplug paths call after scanning, and from pci_rescan_bus() and
> > > pci_rescan_bus_bridge_resize(), which don't.
> > 
> > I can't parse that last sentence.  Which don't what?  Maybe this needs
> > to be split into two sentences, one for
> > pcie_bus_configure_default_mps() and another for
> > pcie_rescan_configure_default_mps()?
> 
> pci_rescan_bus() and pci_rescan_bus_bridge_resize() don't call
> pcie_bus_configure_settings().
> 
> 
> If splitting the sentence:
> 
> Once the hierarchy below a Root Port has been scanned, and before drivers
> are bound, set the Root Port and every device below it to the largest MPS
> they all support, even if that is more than firmware programmed.
> 
> The host bridge, ACPI and hotplug paths call pcie_bus_configure_settings()
> after scanning, so do this there, in pcie_bus_configure_default_mps().
> 
> pci_rescan_bus() and pci_rescan_bus_bridge_resize() don't call
> pcie_bus_configure_settings(), so make them call
> pcie_rescan_configure_default_mps(), which does the same for every Root
> Port hierarchy a rescan may have added devices to.

Thanks, I think that reads better.  I amended the commit log for this.
