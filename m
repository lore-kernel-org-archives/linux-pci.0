Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834782;
	b=Cckw3KOCMfq7O+Rnn3kKO3xOUUbkoRG9qC4nSFlK064AWrt8Gb3lzD1WSQfOJ1e/6TCg
	 J+6ANsKI1ZX1eElQri11NNePGBEJPchyEsBsCaB4m291y6fBpuI9VijmFdx/Fu5bca+5W
	 InEf28TL5bQvr1L1T1NK1+73ZEUmdkb2IXOWw/GSVLj4f1S0QhkifrmSx5SFPZ9CCruaq
	 whUAaoOpSlsRNqhHqxYs4+NONOh5BBnso+lpdsGOFkHkcljcMaCiQVWP4IoJcHIQ1QhG3
	 NENkCVrnh5GbvWyTeHyHs61oap/BYEjXZlhDo9S6Xr2igxPNoilAXbdAP3tOKqzXu2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834782;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=cRgNHUYjEJZnsARKgC17CmeUFdkL4+n3etKVwar1EPQ=;
	b=zIcskuQXNH6dcgavtObwUdqSGPNAia83xFdatSbNZkdhH5QTHX0WkDN3iuLpmr18YV8v
	 iJ6m2GpJnegnZjI2JW01lHejO9b0QXTMn8aeCuUCD9gXjPbTKjAGW1y0ADmyPC/HAjA8t
	 EWmuZz1KMcWMdlQJq4EExKx6+imq/dehSig5gf5lEm4pidptP+olnVmBBe3JTeKA8enEz
	 B9aO1vGchvG8MqCHikw4M11SFDtTcQkdS3krBSSsb9x6yT7j6PBCAIFWpUHSXOsMEH+3e
	 oaE/qHKLOWD10XfemB4+ALHwf+Xma1JHetl7i24ygnWuSZcBHH82gmlhrSbAwOuEqEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 687BB606A681;
	Wed,  9 Dec 2026 16:46:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8254E1F00936;
	Wed,  9 Dec 2026 16:46:09 +0000 (UTC)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v8 0/6] riscv: spacemit: Add PCIe RC controller support
 for K3
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Inochi Amaoto <inochiama@gmail.com>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Frank Li <Frank.Li@nxp.com>, Sherry Sun <sherry.sun@nxp.com>, 
 Niklas Cassel <cassel@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 LECOINTRE Philippe <philippe.lecointre@thalesgroup.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Xincheng Zhang <zhangxincheng@ultrarisc.com>, 
 Randolph Lin <randolph@andestech.com>, 
 Senchuan Zhang <zhangsenchuan@eswincomputing.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Vladimir Oltean <vladimir.oltean@nxp.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, 
 Gustavo Pimentel <gustavo.pimentel@synopsys.com>, 
 Alex Elder <elder@riscstar.com>, linux-pci@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 Yixun Lan <dlan@gentoo.org>, Longbin Li <looong.bin@gmail.com>
In-Reply-To: <20261125041523.242588-1-inochiama@gmail.com>
References: <20261125041523.242588-1-inochiama@gmail.com>
Date: Wed, 09 Dec 2026 22:16:05 +0530
Message-Id: <179683476550.82809.2664220943021474413.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=877;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=8DS4kkOxGI49OYMOoQXHVJUqyfWm6+MkmxZzjmERkEw=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGYXQSiWd+LFM0hZe4cLns4R0AtfAKDZBo6i4M
 /fAsdXeElGJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxmF0AAKCRBVnxHm/pHO
 9RaMB/4hDXIWSLFhfpxsaTLsfyoFFX5uPtcexfrxyMwuSrDmnp7dIk9RXyb6QHCxeSEbj6qgFYF
 waI32jEHpi5Db9SZtl7TlXFiPHOPAc4hojNZ/ymh5pmJCMAdunptSkWTS5f4ww4Lhh5WoTS3VlV
 4m/Ld0ZXTrZ73s9jwTACjZdUzeYom3q0fY7P/pMG2/cWqaUnFf0ympe7lb9xnfN+nHulMo/mapN
 o9EV0VhYWIroJ9UhbGMDotGQB7m51fPVabyx9EFq6cuAeg1LZUBVY5LxTDTjL+kGVmeYJ2TJmgF
 nLIp5/GNnKE/362//GqjIr+IqmiM65P8QqwTCPZ9uBEPGPwg
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-25 12:15 +0800, Inochi Amaoto wrote:
> The PCIe controller on Spacemit K3 is almost a standard Synopsys
> Designware PCIe IP with extra control and external MSI controller
> (IMSIC).
> 
> Add binding and driver support for PCIe RC controller support on K3.
> 
> Since v5, multiple vendor fix are included in this series, you can find
> in [1]. And this version required [2] for phy bulk data support.
> 
> [1] https://github.com/spacemit-com/linux-6.18/commits/k3-br-v1.0.y/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> [2] https://lore.kernel.org/linux-phy/20260923023304.78428-1-inochiama@gmail.com/
> 

Series LGTM. But I'm waiting for PHY patches to get merged first to mainline.
Since Bjorn doesn't do immutable branch often, it would be better to get PHY
changes merged first and then we can apply PCI series for the next release.

- Mani


