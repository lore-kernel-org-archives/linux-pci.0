Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685555;
	b=4j8OWeWGnM1P+Eh8ytG9SCZ60j+MEz4D7WPI0KyuRUyOeV9QATIsCAmJzZbmlzUiMF2P
	 hxQI61GYrBIqY1o3AEv2UJjVvTilI2JlSNj2CGLHjWZQod6ZphNfN+T95oOYI5pJ8Sd9c
	 wR1mxVG1wo7+A4uKTAEOkD+3IXlhmQ+QGHaXs4aoEWAQUq36G2SBsfkQj2m+LqYBZDlb8
	 Otc0pEG8K3BCweBQC8s2w0GNaXiVNLKgI2oKgURn4nbB40gehqSWSo2DDY8yWv787sgs9
	 Tc1jy3tmiCDCU0C0JgSf5cjQPCalLbqSrCwEkXPNYu5J43dL7jsaWm1K1sisgquSWBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685555;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=upiJRY48a3cyAN9rxbjOnbAZuGEMZoKJson4onLKSy0=;
	b=K2w34Ap4BlJS+MGzK132d8C+dFPAffqloPZmGXlrkEEwUah3JhbaKH8nmbJBgxRiWDnT
	 rDtTrp5CO5iTPl9sgI+YtZI43/B1owhybwqSjmqa5HeUTspyTdxMa9ztQWdPb+o8ZpBO8
	 /gEX054tgDMxTvtm13b7OtNEHc98bqP7Low0qiBMM4R/B1cIQ2WX35V3Ru6r4LEQ8sTl7
	 KYpTmiO4dapHYbuYQBQM4phujqHAABPiGUgIs1/8EElctQXCWzloFx+5PC3VBd0RFy6/h
	 CR2vysRP0LXxVj/TIOj574zHaK1nClvjdJKZzeLz9EJErTGmaL6Fj/kABxWmkG31DSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQ6quY4B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE19E606A69A;
	Mon,  7 Dec 2026 23:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQ6quY4B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C20101F00A15;
	Mon,  7 Dec 2026 23:19:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685555;
	bh=upiJRY48a3cyAN9rxbjOnbAZuGEMZoKJson4onLKSy0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gQ6quY4B+zGAO3DY76k8RxAhf0oFLUXdtIsYjhCnMc1YIJjPA8zXzNhMTXrSWPJlO
	 4iMk8qp7M8gForAe3CTsAM0FwWdqKdxTCAXKWbebJTNwdbfIiCzuoNdQ51x+aEqc2s
	 blg4kEQ8S7yuSLMXfnO18iHcj4KdCKKdo3yIMROStxQZNSQdWHprl8TczwBa9HAX5m
	 7Q9tiDQ77QJGHhixS2rY87WQDp+KOJVMUEMjvs3oLW23/j0mg1PsbrJFR/fhOHzt+h
	 ZH0S6L1l6SPVaI+D6xAvEG4m7+6NsBFvTnifHUpIfO9wse/ny0fMniuET6NCDkAuhy
	 BhkApFx0+zQiQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Alex Elder <elder@riscstar.com>,
	Daniel Thompson <daniel@riscstar.com>,
	Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v5 5/5] arm64: dts: qcom: qcs6490-rb3gen2: Enable TC9563 embedded GPIO controller
Date: Mon,  7 Dec 2026 17:18:48 -0600
Message-ID: <179668553318.339392.18134961002999108951.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260909-pci-tc9563-aux-v5-5-c9b33f56c8d3@oss.qualcomm.com>
References: <20260909-pci-tc9563-aux-v5-5-c9b33f56c8d3@oss.qualcomm.com>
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


On Wed, 09 Sep 2026 16:55:57 +0200, Lorenzo Bianconi wrote:
> The Toshiba TC9563 PCIe switch embeds a GPIO controller providing 37 GPIO
> lines. The controller is registered as an auxiliary device by the TC9563
> power controller driver and accessed through the same i2c device.
> 
> Describe the switch node itself as the embedded GPIO controller and us
> it to drive the PERST# reset lines of the two external downstream port
> (pcie@1,0 and pcie@2,0), as expected by the TC9563 power controller after
> switching to the GPIO descriptor API for per-port resets.
> 
> [...]

Applied, thanks!

[5/5] arm64: dts: qcom: qcs6490-rb3gen2: Enable TC9563 embedded GPIO controller
      commit: be6040f6be8a9a770185248746c2e1b5a111b716

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
