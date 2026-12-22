Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934748;
	b=KkIVNxzE5x6C0F8YpowxYCZRBdkKwcLymzXNRPPIIAQ6rOaTXhnXKwatULz02t5pzETh
	 3So5D9hdutg0JOcGXu3tdS0GZG29Q7rd8WitUKkBAjfnm6cHPb75IuUYSpKoZUzBf28o/
	 ep9w5hwiRKVO23l767ECJoKc1JS0IbUtIVOfr7Irqa+6oEQ7uyFvCVhkCG/RQ4WFt3RAK
	 /OTpio5nSaVKTHHWA92RXZsCazHwwgQIWblrba7GFV8mmGkVhHX65LI2e2k5U4lqhAMnY
	 giFLqfq90ouW38uVYxAWbWJjRDsYbcCYxzSFG+Om4Zj4FTz53jPtMmTDTIquHjfetEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934748;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Uzn3e7De/Natuw/ZeTb+LhVSRhzsMYrT01wiVKUQxM0=;
	b=NyF4OVxd4vnwJG0wAoJW1hm29OMqWe/QPAqABmvls9kq1hgYKImyD9E2tlMhexzM7saB
	 Yw+kSo77iZ/LxilISWKWzn46WdFurTHb8lCmFQVC4sOJgEc+zguab/7AMvEL86RoZhGuk
	 Uiiy1zAUwXtqUHB/AwxrhFo2JUZLK3nM9Wqn65MnEmGHkVzWTwVtNdp7CbaVM4FbNmCpY
	 LFV7RtIqvRJiujL0wnrXEU7aPOi8gYuZKjg5bw8avZLd9wuZiiJ8G2ddx9IHHN9aDwEtq
	 /n4TlQtphc6MPajtPBQvHBKWQ+Py65jwuqAWnbzciNnCGU4J1K8xmHS8WY5c4+STEKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQcxBCeO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED22606A33B;
	Tue, 22 Dec 2026 10:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQcxBCeO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E36261F000DC;
	Tue, 22 Dec 2026 10:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934748;
	bh=Uzn3e7De/Natuw/ZeTb+LhVSRhzsMYrT01wiVKUQxM0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SQcxBCeOREtp09oP2pwHlv9T1pYY/ycliEnA04aDC/6AZPnCe6ziuguRZ963Gy2Hh
	 VtAWa9BfccykjSH89XVfP68c0z5bJgNNJixMgRBER0XTJ5TlgQWsxkBnM3EQongPVQ
	 TavqAdx5Sl6LQwUdFVKANCktfmgPj8IBEmZC9IH06oZVwvyS/kMP+rmEoe7f+B91/t
	 INQv3veem4TU6h/VWUgcgtoygQrdkP54KleGBUHjdO/USgobCfHtHpjT21pYVC7T3v
	 v2fI8IgBEtVW8F94fWHYPm3Upuo58zoTwrRdR24zhM/TYoLQ+MDZzl2Gb7y3xkJU6k
	 CwvzkiLBcm/Qg==
Date: Tue, 22 Dec 2026 11:19:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: Kevin Hilman <khilman@baylibre.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, linux-clk@vger.kernel.org, Igor Velkov <iav@iav.lv>, 
	linux-amlogic@lists.infradead.org, Brian Masney <bmasney+clk@redhat.com>, 
	Rob Herring <robh@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Yue Wang <yue.wang@amlogic.com>, linux-phy@lists.infradead.org, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Vinod Koul <vkoul@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Conor Dooley <conor+dt@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, 
	Jian Hu <jian.hu@amlogic.com>, linux-pci@vger.kernel.org
Subject: Re: [PATCH 2/7] dt-bindings: phy: amlogic,meson-axg-pcie: add T7
Message-ID: <20261222-funky-impala-of-love-d4e0e4@quoll>
References: <20261215230037.460215-1-tanure@linux.com>
 <20261215230037.460215-3-tanure@linux.com>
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
In-Reply-To: <20261215230037.460215-3-tanure@linux.com>


On Tue, 15 Dec 2026 23:00:32 +0000, Lucas Tanure wrote:
> The T7 PCIe PHY has the same registers as the AXG one, but T7 has no
> separate analog PHY in front of it, so it has nothing to put in phys.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  .../bindings/phy/amlogic,meson-axg-pcie.yaml  | 21 ++++++++++++++++---
>  1 file changed, 18 insertions(+), 3 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




