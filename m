Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646131;
	b=RjVZX3e6yjLZ9JZOIHbdJB4/S9Cf4Fb2AQajgY4NeTxygI2YXSwyxMxeZAuPDVtJ+ezd
	 a1/rgoBNqI7bty473htTSIxTYUQg1BfRZ4RCjdwptoHSPsFQkETS65KsvNOgi/2y1wuuG
	 zgB+g8dlEZgAgwStbtMWY2Ji7RhtBm/lkteCJz5qILMYTIG97fEqvoMlgVww8gIyyrS9S
	 1sUWWRzSnDeHqxOe5U6rqXopClIOQ7ObU6Ml+QZD6IiU1AW7G1tz65xte234M4V51a9Tm
	 nXM2bQJNjloL7B3VSyUQYnqal498u3prvjEjeX0VldVvKPt4GGx0c9wzJZK5ddVyrLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646131;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=WtpiQDRKF6u2sBv88x1Of45wnucR5H1FWNRB8i/gN3Y=;
	b=zc9Sn9dvzB0mOvoI1Q3kKah9RAmXYAR8O0cvJHVctJ6wxwIK8QPbo0E3XOM1LdMDEyrU
	 VoTAFYxQGxW8pFc5RPJnQyQvB2L1d9+Mi6BLLJw4hyULyfnAyYvXKQ/p4MiiqrwI6ULvu
	 bjLYpW11QbZQY6LdyOcNM76WHM3IpVZpLLLITzHzp/7xnumWmbmQ/03DppxC9bm56n7uK
	 tQTreT6Dr5QihLXhcUEr2YBNXqjGJw2GINYtq3J3skC6ES5mXtXQwWRBUuu/2omNmURvJ
	 9aX/15wm8LlALFazVuNHdaEPfPfHuNyzpWM0zDxNC3aWz0EpnQh65DZbnbju2rS+sxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFLD1726;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB44606A31D;
	Mon,  7 Dec 2026 12:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFLD1726
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DD531F0093B;
	Mon,  7 Dec 2026 12:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646130;
	bh=WtpiQDRKF6u2sBv88x1Of45wnucR5H1FWNRB8i/gN3Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EFLD1726UwC/eVPXXXM9RCWYzSvvM0VandYlrkk9W2qlGFMFSKiOYbNizwtSj5OHg
	 ZyaZ/SOW9zZrNmB3CpKlFt1mwWdaRjpBDNrSzIH6Ml5zD2RgmnuddKtXRAy/WIwmiZ
	 wIwLCi6x/pU4/AjcCbxl2AUPx2RauzO/T0VyKnUVDQS17I3ryq+VgcEneH876DM7wb
	 N98h+g8hc4WFnsCQLK4fMmAuJHBDPjT0mbFIuHNHFIY8S0vpgRDEF54O0B5BPsw8+j
	 LjcealvhRo4pD9VcTE0R9wfHpa4kvsifPgl+93iSpLh0zhU4toWQ52+gA0SKgVnq7X
	 0weviMMlWBjMQ==
Date: Mon, 7 Dec 2026 17:51:58 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>, 
	Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Niklas Cassel <cassel@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, mhi@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-phy@lists.infradead.org, Anvita T <anvita.t@oss.qualcomm.com>
Subject: Re: [PATCH 00/11] PCI: qcom-ep: Add Nord PCIe Endpoint controller
 support
Message-ID: <axakxQG3x94R_V6F@debian>
References: <20261122-nord_ep-v1-0-6d8839ffa9aa@oss.qualcomm.com>
 <axaiLjFR6a3bMrTo@debian>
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
In-Reply-To: <axaiLjFR6a3bMrTo@debian>

On Mon, Dec 07, 2026 at 05:42:22PM +0530, Manivannan Sadhasivam wrote:
> On Sun, Nov 22, 2026 at 08:26:13AM +0530, Krishna Chaitanya Chundru wrote:
> > The Qualcomm Nord platform has four PCIe controllers (A/B/C/D) that can
> > operate either as root complex or as endpoint. The root-complex support
> > was added earlier; this series enables endpoint mode on top of it.
> > 
> > Bringing up endpoint mode touches several subsystems, so the series is
> > arranged as a set of generic, independently-useful changes followed by
> > the Nord-specific enablement:
> > 
> > Generic (useful to any platform, can be reviewed/applied on their own):
> > - PCI: epf-mhi: Pass the actual number of MSI vectors to pci_epc_set_msi()
> >      Fix a pre-existing double-encoding of the MSI count; a prerequisite
> >      for the MSI-X patch below to request the correct vector count.
> > - PCI: qcom-ep: Add MSI-X support
> >      Advertise an MSI-X-capable epc_features variant and route
> >      PCI_IRQ_MSIX in ->raise_irq(). No change for existing SoCs.
> > - PCI: dwc: Preserve glue-provided eDMA HDMA channel separation
> >      dw_pcie_edma_init_data() hardcoded the HDMA channel register
> >      separation (ch_space_sz) to 256 bytes, overwriting anything a glue
> >      driver programmed. Only apply the default when it is unset, so a
> >      glue driver can describe hardware that spaces the per-channel
> >      register blocks further apart. Builds on the recently merged
> >      Channel Separation support.
> > - PCI: epf-mhi: Add MSI-X support
> >      Let the MHI endpoint function raise MSI-X when the controller
> >      supports it, using a dedicated MSI-X BAR from an optional "msix"
> >      region. Falls back to MSI otherwise.
> > - phy: qcom: qmp-pcie: Add PCIe endpoint mode support
> >      Add a .set_mode() hook and an optional per-config EP-mode table
> >      delta, applied as a second pass over the PLL/TXRXZ/PCS blocks when
> >      the PHY is put into endpoint mode before power-on.
> > 
> > Nord-specific enablement:
> >   - dt-bindings: PCI: qcom-ep: Add Nord PCIe Endpoint
> >   - PCI: qcom-ep: Add Nord PCIe Endpoint controller support
> >     (HDMA, NO_SNOOP override, MHI RAM parity-check disable, MSI-X, and
> >      the 4K HDMA channel separation via edma.ch_space_sz)
> >   - PCI: epf-mhi: Add Nord endpoint support
> >   - bus: mhi: host: pci_generic: Add support for Qualcomm Nord
> >     (lets a Linux host enumerate and drive the Nord endpoint over MHI)
> >   - phy: qcom: qmp-pcie: Add Nord endpoint mode init sequences
> >   - arm64: dts: qcom: nord: Add PCIe endpoint nodes (disabled by default)
> > 
> > Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> 
> This series is clearly not v1. Please revision the changes properly and add
> changelogs.
> 

Apologies. This is still v1 and v2 is not sent yet. Ignore above comment.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
