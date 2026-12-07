Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605595;
	b=xuopCnot6jTUprL6kWsObNalT3bQQTf4xwgzqFKRYH0/kI76hMGdpH8IiV1hvhSU4p/N
	 AF8AVYzZRwaWKw/V68s/PR8wRAUa/gmwtEePjr3IVRa8mINqHZbn87gJProqM/MosImx1
	 tABbLPG76VfMEU8V5k92JiCQNoiTTzQFoIUhEy58JWP4+tDMUZq84bQB+h9LOVMJ/dgRw
	 gSGgArMWfkixgwT+Bwu0+sYXBg/qXH4KnKQN5Vup5GBwg3nmnHV9PohyTg6iNKv0SGsm5
	 EzzF6PK3SGbZ67HxEXG/q1i0JL83URHtVLKaGLFsOVF2TC3XJcBU3bShJnnHUfQncjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605595;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1kJP/bA2kViPAlOChZVHYGcXMLQVykSGhC1GtWJT8s8=;
	b=UGJ+GWjXjquTuEBMSB0MairaPrWG4WmWyMD42AmNMRs8Y0KLQT4bI5ayQ/UGTnKoBotA
	 T9Tejhh2GiUo5etz70/zj8NSu5G0FxjqiLOYcW5LeS14idDV4jKsvOLaVQidX5hsPWf1F
	 pGGngYjovLse0CKSLTybqqP2iYSn0bsGqJSc3gwtGsmZ/0afX/11o+L86sWoG4kDAII66
	 JTqaAz/oWxRqoHZdai3ieQaUvk4HCGcblYO4iK2AuPXnr/7pcB90p18ZDCXLx9g/QIiQL
	 ve3eN1oquL64KhSUEs2+UL+eZdTeEJzyJMhkJK3TlozqgS5eErzhD1Wjuu7sfrrpaaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKNCuDt7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63D7606A322;
	Mon,  7 Dec 2026 01:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKNCuDt7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E17BC1F00A15;
	Mon,  7 Dec 2026 01:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796605594;
	bh=1kJP/bA2kViPAlOChZVHYGcXMLQVykSGhC1GtWJT8s8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HKNCuDt7bIRRf0cCCigYh/vYl2HDp8g/xdG2ADP4t81kDlb3XMxPxQzL7unKIPTu4
	 prdO+TrobLQsyTefAeNKAVcTyLjwxovDU4QQxh3tgBY9IFGHToSctOOCUtsSLmWGU/
	 a0deNud4JrzXk3nuOT0R4oDlPV6RivXzPLMGfMb0eqYs03Fb2f4aV8QL0h7H97zwrx
	 PRodZzKlpId55Ev8JDhpx8CNgHtDvTRifsELtUJCinE6v4XRO/fdzaW3QMSl9fCWK/
	 I4Uo1egU/I+PUg7DrzflBjq1mQRe5P0MpXI1DZeKFIeRuW5L3kGRVxJat5dk4NNmz0
	 bBSTlhPUVin5Q==
From: Thierry Reding <thierry.reding@kernel.org>
To: Mikko Perttunen <mperttunen@nvidia.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	devicetree@vger.kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/5] Tegra264 GB10B boards the bus
Date: Mon,  7 Dec 2026 02:06:20 +0100
Message-ID: <20261207010623.877028-3-thierry.reding@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204-b4-t264-igpu-pci-v2-0-e36cd85f4778@nvidia.com>
References: <20261204-b4-t264-igpu-pci-v2-0-e36cd85f4778@nvidia.com>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Thierry Reding <treding@nvidia.com>

On Fri, 04 Dec 2026 12:05:12 +0900, Mikko Perttunen wrote:
> The integrated GB10B GPU on the Tegra264 SoC is connected to an internal
> PCIe bus. However, it won't enumerate on the bus unless its BPMP-managed
> power domain is enabled.
> 
> This series uses the PCI pwrctrl framework to allow enabling the power
> domain before enumerating the bus, and adds the device tree changes
> necessary to make the GPU appear.
> 
> [...]

Applied, thanks!

[4/5] arm64: tegra: Add node for the GB10B GPU on Tegra264
      commit: e5be1143bc94

[5/5] arm64: tegra: Enable and mark the Tegra264 GPU PCIe controller as ATS supported
      commit: db88ac9ed4ef

Branch: for-7.5/arm64/dt
