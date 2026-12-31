Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702693;
	b=pktRRf5dd5NwVLinVMqS8d/KLbMe2Qtj86Ey1OUg3PZezfaftM8PiuA9bgK+BejQkdb/
	 biuXM6uTWDzdtASiy34LCMqjB+kIPfjLpdVskueOvKIAUYwYse3seGBUh9GN+OMlpXLAw
	 3fy2CaBvgi03ENr5psmQOWoIRvUQMtkKrAN4qtRVqlmeTcE+i7zzedEvYfIlN1nW2lgjg
	 7sPzByAiHw2U5Jq1SnqPKe9XfC4VEAqQ2T8ayHmTiFRLw+AhhiU+cb/8Pg3hw59FXePWf
	 e/EFEIYUGzc+CppVcI3ta3XuQhZEE8BSPGx9AgMzWmHazg9Jeb9ZRZ0pJg5M1XTbc3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702693;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=27YbXfgnHDSVF+tTGMYNR6HE4BTlW6pN4nNxA4jWuuw=;
	b=XNqqPv3lIAfpsTUZJI7HaaRoG4Jm/nnDU1jBY1vX6abNdDTLZwXu+kTY6KiD7LDkQJHh
	 vzWDYnVKpVpiPpKrx2x7jwSZAh2OlpdboZdZG9yZURmcdPpWNLKfCfZpe2BKB/krrl4Th
	 j52rul2fehls4OjPZhVUj+Mz/tHE5fDq/7G0AeimlcxEbeK6LUgbm2mmIV8VDknS69aBm
	 66HFQCcN2gg8tMj3PDXqkvUrJL3J83InUo1FWeYQeTU+gMBEl3nHilzED8xiRCzTrXT2B
	 g75zRSDv75IVgMNk+Dm9mcvhRx18FKTttldNkdWWwZPp8KcFJIefWVTkwh2Wn6feMMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RHz9QEMr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCEA606A31F;
	Thu, 31 Dec 2026 07:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RHz9QEMr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E24DF1F000E4;
	Thu, 31 Dec 2026 07:38:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798702692;
	bh=27YbXfgnHDSVF+tTGMYNR6HE4BTlW6pN4nNxA4jWuuw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RHz9QEMr690b7mNkCj/PrQMFyEscXYqoKU+5K0Mx5Y8es2+JUeE2A0ExUi8bJwsVd
	 qSJ2e+kzGmVVJgHxTbARchepj+adVMhPLAyk8G+vZwsrjemIJxoEHGfapfNSA2RhRO
	 6NvUr3Y0F1/5eNbPUunIVLNpkVfffxMnZDp8JtPDpXZclxxTGaYGM1bVqgfLEVJ19V
	 6FHyEZWSFnFAlItqDDJRW6TZJ1dubnwd8XMwJwk9/oI2QNZVDHG0f3h4ADUkPuFk9B
	 HsLR/OdP2c4hbEM1zAPWtLxa8MQWTeI1BQo3wEU7I2yLaXnlLeHFenR9oD/gRU6LhH
	 rItNPu3WHElMg==
Date: Thu, 31 Dec 2026 08:38:09 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Cui Chao <cuichao1753@phytium.com.cn>
Cc: Will Deacon <will@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Bjorn Andersson <andersson@kernel.org>, linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, Wang Yinfeng <wangyinfeng@phytium.com.cn>
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Phytium
Message-ID: <20261231-tireless-immortal-lemming-16dcb1@quoll>
References: <cover.1798627369.git.cuichao1753@phytium.com.cn>
 <a04b8b2e3af9e31938e092936472d2bc49fed11f.1798627369.git.cuichao1753@phytium.com.cn>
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
In-Reply-To: <a04b8b2e3af9e31938e092936472d2bc49fed11f.1798627369.git.cuichao1753@phytium.com.cn>

On Wed, Dec 30, 2026 at 06:57:40PM +0800, Cui Chao wrote:
> Add the vendor prefix for Phytium Technology Co., Ltd.
> 
> Signed-off-by: Cui Chao <cuichao1753@phytium.com.cn>

It's already being sent:
https://lore.kernel.org/linux-devicetree/20261219155405.37268-2-idleassetsd@gmail.com/

Don't duplicate, please.

Best regards,
Krzysztof

