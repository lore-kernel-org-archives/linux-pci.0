Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678903;
	b=G1yv4ZturFcruNZhsLVQT649ivSeg3y+FI5q5hPYTcxVb/GKdktAkh9RndQLQeyw1zlG
	 PAwZtjYeI1NYVjneinFQL+6Kvf+FsgHCEUm7r3aimR2WVpxlGunzeDhNDjo+TZa4Vh/dT
	 7NReG39+7ch2H47/O8ojD1Pkl5A3HSfly9QAD+z80JMQyUQwMO6R2WFpav1XM54uqWD80
	 2px3E74j6gwO+POO22i8+++LpIiqdhD3qg29pwfApL2HigeVl4DI0027Mws0adj/83unJ
	 K2dqI6EIp9K4WEGlSzimtkNZDDS1rD/XTcu2LjMXSQQR7li0Wc7qQWjldT/X3KXcvfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678903;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=i5xtZX29XNfmANOMuDKjRc/kAPu1jARkZ1zoAolzUaQ=;
	b=o0ts2sdLcBe34xqJEug+e4aN74xO/AWUAfyGXf1BClmTY72euaLxQfcOSiTNkX4gCBsm
	 XPepiGthdm3nBhp/nR3h8qiViRoU0lx60NRIfno0tslkGGcxGTzQ714PGCvBXkftwoeXX
	 k0yqBDn5BZfAQxG4b8okQn60YMlOA/j71n9kJnPTvsrir48BLe++3bnWyBoR56B5/0c3F
	 jBsKNHtH0NGbvCaS+ktbn3tucdsm8HrcTs0coVdXI5cOthMHLApilAOpaHI2RJeXRxgLt
	 3jivd+4O8oPhRMBK5NPXWE8gGZ3zTuSaArzScW2Auo+9RbGwZOsI5FDZWCImmBbtnvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ri8cpwYd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03275606A31C;
	Mon,  7 Dec 2026 21:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ri8cpwYd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ED741F00936;
	Mon,  7 Dec 2026 21:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678902;
	bh=i5xtZX29XNfmANOMuDKjRc/kAPu1jARkZ1zoAolzUaQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ri8cpwYdu2jsJFxxQd3Ls4fnOzgzjfXH8cvxwzjxry4LuVUvVZwYHLa44a9JGl5wt
	 GLdykyJbr1CQFajLaN9FJCmGOhjZyMOoW/TdcylgCdOmg74hJ2G7YuuDOBhXHh+jJQ
	 AEe68zF8q9f2T8rLQQDcAbTH16fuwKRhTXxY0A8nVZgKwYRV5F49cWHkkNMT1v6Nx/
	 WmjGRACxpkAuxSXZuwV5qdOYSgRR8RJf/LvpfQ2l9bYGdf5McpW93itKaIalccY3zc
	 SpUrAwu77VM7N6k8cnXSsEHc+ggD1TQDWSAKMec2rV5GqpH2ZbyZqpTaER8TjxQcNJ
	 EIeskHOx05rZQ==
Date: Mon, 7 Dec 2026 15:28:20 -0600
From: Rob Herring <robh@kernel.org>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Alastair D'Silva <alastair@d-silva.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Vinod Koul <vkoul@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Lee Jones <lee@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/9] dt-bindings: PCI: allwinner,sun60i-a733-pcie: Add
 binding
Message-ID: <20261207212820.GA3369152-robh@kernel.org>
References: <20261130052450.177136-4-alastair@d-silva.org>
 <20261130201816.GA347006@bhelgaas>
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
In-Reply-To: <20261130201816.GA347006@bhelgaas>

On Mon, Nov 30, 2026 at 02:18:16PM -0600, Bjorn Helgaas wrote:
> On Mon, Nov 30, 2026 at 04:24:44PM +1100, Alastair D'Silva wrote:
> > Add Devicetree binding for the Allwinner A733 (sun60i) DesignWare PCIe
> > Root Complex controller.
> 
> Please structure in a way that allows multiple Root Ports per
> controller.  Even if no current devices will have multiple RPs, future
> ones might, and it's helpful to use a similar structure across
> drivers.  See
> https://lore.kernel.org/linux-pci/20250625221653.GA1590146@bhelgaas/
> for examples.

I agree, but the only thing I see in this that should be moved is 
'vpcie3v3-supply' being a somewhat standard PCI slot signal. 'phys' 
might be, but really we don't know for controller specific things 
what could be per RP until we have more than one RP. If there is more 
than 1 in the future, then that's going to be a new compatible and 
binding anyways.

Rob
