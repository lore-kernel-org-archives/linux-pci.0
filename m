Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768486;
	b=zW74jo/Nuz0cpfhv+mK7YB7wT9OXlKpnUdo4rzeJHS2C64W8jbfgtdjDBvb0J2XJOTGA
	 0ideMs09c89HFrLqUWMF9m1vLLF+auxmUfpDHwOsNc8EHscWh9YgCXJ0BoNoOe6wodws7
	 9WDMb8CJcvfOZSE4yk24QUA02+NMdxgQVg5TcGisOm5ezNGk/GjohZY65BX1I3iiuQunc
	 xkcZ0tkC+hbo1ugB5XvvcwwVNG8kcYQoYps7qR3CHOGfIpbk78NadGnv4E6PDdIwYdRDQ
	 IUTb2NMBk1IFQJNtYyqB0ESsAV244iUFxh5m2WESspPF/oKevoE3Sxnsbj1S4264+Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768486;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=efkQeEnxg4VQbTB8bVufARbUWUHvFT0T2JhIQFRTOXQ=;
	b=yfTyzNLbeLVqKK+95NgdPlCyvlOEkPK6YoGrwsrbq7FgXP+NDHAFUaug0OUhlPi0ltSD
	 3MQjEcIntMCuKZVbSnni1LuPbwu3cNkwhS2EG33wGJ4TUOqi+BbNiHuClAntgIEMQs4lX
	 l103N3yFMByxABfUqMY5l28VqXCcHwXkrjeC+HpNlhVcX5n1GImk/kXFqKomrKG2ZL2Gg
	 W6O5pDl3MyrdSp3MMoUPk53V5SdzCttsNslFe9X8LL+klgKbi7j3V0/LvVMH/jr5yU//1
	 ZtjK20cdrilc+OI13VT5VSFrIu4Xv9v3P0MRg/OAcuZret222g6birtN4TaEngyw99g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NcMuwDCj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF27606A31D;
	Tue,  8 Dec 2026 22:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NcMuwDCj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61E951F0092B;
	Tue,  8 Dec 2026 22:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768486;
	bh=efkQeEnxg4VQbTB8bVufARbUWUHvFT0T2JhIQFRTOXQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NcMuwDCjdprsKmrTReuN8zI16CRN0gTkfoSFodhXgA1ZjHJoZXgmxHIW7trwKAZze
	 dXTW7JTcd9xDrctB7C0bVQxVhVuu9mukh+e5cnjSuQjSpdNZ+63iM0C80D7m/Fb72k
	 f9AiaZ50/NeU1RxhZZAsl2DhV6VVwsb4WGAywHJGzz6xRqMKcwFGOWgOUZ4cT1xkGB
	 OEzyRKm20X3OiHWZp9IZM4G70J5bcBkXpQqkn03Fcx6jkjNgsIVslGKB/gMSMTc9L+
	 lGxqDcnNJSVlSJG/ru9ZB39ewmLAwkpmjyLE9rmePY6wQDGfGjjek1w5Em11Qo0Y7L
	 oVCvkW5VGwgUQ==
Date: Tue, 8 Dec 2026 23:21:18 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Bjorn Helgaas <helgaas@kernel.org>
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
Message-ID: <axiC3mGLlW1q0Toh@ryzen>
References: <20261020122854.1500883-7-cassel@kernel.org>
 <20261208212255.GA1593242@bhelgaas>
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
In-Reply-To: <20261208212255.GA1593242@bhelgaas>

On Tue, Dec 08, 2026 at 03:22:55PM -0600, Bjorn Helgaas wrote:
> On Tue, Oct 20, 2026 at 02:28:56PM +0200, Niklas Cassel wrote:
> > With the default MPS strategy (PCIE_BUS_DEFAULT), pci_configure_mps()
> > only matches each device's Maximum Payload Size (MPS) to its upstream
> > bridge.  Root Ports have no upstream bridge, so their MPS stays at
> > whatever firmware or the hardware default (128 bytes) left there, and the
> > hierarchy below them inherits that value even if the Root Port and all
> > devices below it support more.
> > 
> > Once the hierarchy below a Root Port has been scanned, and before drivers
> > are bound, set the Root Port and every device below it to the largest MPS
> > they all support, even if that is more than firmware programmed.  Do this
> > from pcie_bus_configure_settings(), which the host bridge, ACPI and
> > hotplug paths call after scanning, and from pci_rescan_bus() and
> > pci_rescan_bus_bridge_resize(), which don't.
> 
> I can't parse that last sentence.  Which don't what?  Maybe this needs
> to be split into two sentences, one for
> pcie_bus_configure_default_mps() and another for
> pcie_rescan_configure_default_mps()?

pci_rescan_bus() and pci_rescan_bus_bridge_resize() don't call
pcie_bus_configure_settings().


If splitting the sentence:

Once the hierarchy below a Root Port has been scanned, and before drivers
are bound, set the Root Port and every device below it to the largest MPS
they all support, even if that is more than firmware programmed.

The host bridge, ACPI and hotplug paths call pcie_bus_configure_settings()
after scanning, so do this there, in pcie_bus_configure_default_mps().

pci_rescan_bus() and pci_rescan_bus_bridge_resize() don't call
pcie_bus_configure_settings(), so make them call
pcie_rescan_configure_default_mps(), which does the same for every Root
Port hierarchy a rescan may have added devices to.

Tell me if you want me to respin.


Kind regards,
Niklas
