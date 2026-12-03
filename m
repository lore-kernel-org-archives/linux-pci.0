Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332712;
	b=MZoVlqW0XUqxbnGp5l+YoFU00StMYEMlwh9gK/UvYnx6shwwIdu3NP6FplEWNUUy2u8b
	 trrAvR8oH8v34zzYw2lmxOcvUG9QtwRPzH4ySTEx0xzW08aZhva2kZdvy7HyyceUyMnb9
	 jEAlmV2S8r0oqw97pFfybHhHJnw2MFruJYJ90QQyZZ6y5Rf+6xxx3cBWdn+Tmkljrov5G
	 rr4bC1TV71qYy0/UZu5L7ATtT5RNUvGypvPxeCY0s2qYddEICLgxddf3PQl3CTeyvUoZq
	 1CNy5XrFFzN38enBTwYcetZjtnJTnfe+zwejLpVMXv2SyVv8ovSDgFjZqIjOXZmdihg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332712;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/b0a+wC8q+godyDvSgLvIUyne1uSdS/SrKoSuHEq2CM=;
	b=y6FsPxZFDjG0LSRdU5gIrIiNriBlbpy/31eBRB135Y47vigCmz12d1ilIfnG3bAqezdz
	 Xt4AQKWj+rbPoRWkebamnvDwmoDI2OMr1cLuu1bTZ30FyO5+sFk4tfOWgvzIRxHPtxtjn
	 WnhdWX1Ji8H0YY2DSastYMwumZifSkxvgeIjSR6hcDnJRO1xds0HdCXWLTg07Rg75IkID
	 zUG136gXkg4tmu7Zw1RFT5rlaBUXEe0WfxhxUTBcOYFkW+hs7psPLqQiQgV43aKD7ARge
	 ZLWuncT2mL2WLmLGH9uuuTWuuvZGBZio3/4pub3lfNfy97n9yueeCq9LIiFU5dmPoLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+qqpCYL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B950B606A322;
	Thu,  3 Dec 2026 21:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+qqpCYL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32A8A1F000C2;
	Thu,  3 Dec 2026 21:18:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796332712;
	bh=/b0a+wC8q+godyDvSgLvIUyne1uSdS/SrKoSuHEq2CM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n+qqpCYL/o5dRG3yc7/3rvKKEP26tD4Rgt6Pg7nuUGdyIh7ysXSSpKvvYS+Tt64p9
	 xRC7tKYbf2/dC2avWkAImR258LK+FQQ6O7IMksNQEminlNFjLtgdh3gRsA+Mtbp3u7
	 AZp5Wdy5Q3xjTd89zcy2o/1iM1TF59p2lG8XIU5FZZnJguoli9felyRrN5h83svAeX
	 DXU5Kj4zt0PHyv8Kozwi+1SCc32Gq9ImSFAPDFwfRqVgv+GSnexxIWeAdhr7lGSDz9
	 0Of0/xav/njntO0Vjoyf3Y5Wzx+F9YtN4NYUCmJ2REsRoSsj6ZavYyCPNwS+EXZcnR
	 H3W80O0INQWQg==
From: Sven Peter <sven@kernel.org>
To: Neal Gompa <neal@gompa.dev>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Mark Kettenis <kettenis@openbsd.org>,
	Joshua Peisach <jpeisach@ubuntu.com>,
	Michael Reeves <michael.reeves077@gmail.com>,
	Janne Grunau <j@jannau.net>
Cc: Sven Peter <sven@kernel.org>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yureka Lilian <yureka@cyberchaos.dev>,
	Alyssa Milburn <amilburn@zall.org>
Subject: Re: [PATCH v2 0/7] Apple M3, M3 Pro/Max/Ultra PCIe device trees
Date: Thu,  3 Dec 2026 22:18:16 +0100
Message-ID: <179633266302.37676.15809465977473533459.b4-ty@b4>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261108-apple-m3-pcie-v2-0-0e5ffec71da4@jannau.net>
References: <20261108-apple-m3-pcie-v2-0-0e5ffec71da4@jannau.net>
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
Content-Transfer-Encoding: 8bit

On Sun, 08 Nov 2026 15:22:34 +0100, Janne Grunau wrote:
> Hej,
> 
> this series contains the device tree changes for PCIe support on all
> M3, M3 Pro, M3 Max and M3 Ultra devices.
> The PCIe controller on these SoCs is compatible to the M2 Pro/Max one.
> So add the new per SoC compatibles to the dt-bindings and add PCIe
> device nodes for all M3, M3 Pro, M3 Max and M3 Ultra devices.
> The series contains a fix for the M3 (t8122) power-state devices tree
> nodes. A power-state required for the PCIe controller and the NVMe was
> not correctly represented. MacOS keeps this power-state always on and so
> does the device tree for M2 Pro/Max. Do the same on M3.
> 
> [...]

Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks!

[1/7] arm64: dts: apple: t8122: Keep ps_apcie_phy_sw always-on
      https://github.com/AsahiLinux/linux/commit/5cb176a19ebd
[2/7] dt-bindings: PCI: apple,pcie: Add M3 generation compatibles
      https://github.com/AsahiLinux/linux/commit/00fdfef7c08b
[3/7] arm64: dts: apple: t6030: Add PCIe nodes
      https://github.com/AsahiLinux/linux/commit/f21e184f6800
[4/7] arm64: dts: apple: t6031: Add PCIe nodes
      https://github.com/AsahiLinux/linux/commit/e7853274b254
[5/7] arm64: dts: apple: t8122: Add PCIe device nodes
      https://github.com/AsahiLinux/linux/commit/0d2fbb192c9c
[6/7] arm64: dts: apple: t603x-j514-j516: Add PCIe device nodes
      https://github.com/AsahiLinux/linux/commit/b6435b30e43a
[7/7] arm64: dts: apple: t6032-j575d: Add PCIe device nodes
      https://github.com/AsahiLinux/linux/commit/d86d0dd52a9d

Best regards,
-- 
Sven Peter <sven@kernel.org>

