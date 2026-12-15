Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363020;
	b=a3pO1hKblSco2UDCW1jLfPlZyA7u/K90yMw5REpikEi4xNpu1ffaqzF+juwnfSP9ulBa
	 c6DDp2dIoI9j1gyJmcxqYmLOSvig5n6941OIRdjoyNRq+70E8+eNkTTrhK+vXX3pRcZgv
	 5jUtO8tlb8pvZZ7sB00yOcvMxRkADTaLoVEjt3PlGKolAow8KBlosiMsMp4oSpbAooMlF
	 LpOV2y0rkah46/2LdYsJU68mR/Or7hnwDK4xPMkiwwneAryJeCFiMGwLBltfGxR7ARHLX
	 EdVW05ciZRwc/MI2oVNxPiHk22ifp9qyHzVyBwMGTLNHnJ2Wc4LsW1XRv4dw76XYR4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363020;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A7uA35qgcX/AlmKnHn1kepZ+WYsIzAN2Jgkexv6kURA=;
	b=Ln2uwRgVgMZUeW9MOqGGEU0sDA49unW9YcaB16tvqDynfzgRo86DQI8WWz8un3bNgugs
	 +odXgZu0OAh8agQW4c4BqU0fj5qIXztjD7vZ9F6rzcdArooY0dCKmJh/ua48CEhd2lC3V
	 6BT+ymD/uNiK2uYrgBC0NVFTUgSn1A1w+bonLfa6ZHKjxyKudN7kWwXXKGayqxflslLcK
	 4Fo+rwNxjSv9OONSVjKYbpOfjcqqtA/d6rkIaHTlNaRToeIoPBBjSoFxbGBoW7nDtStL6
	 sRAHFJK8kFwtr8BRbHMMwMVJjirZAe1DtezqpAxjEWQx/uxV5T2wnyZ0yteSS8WGujQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n573zPLs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFD1606A326;
	Tue, 15 Dec 2026 19:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n573zPLs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23DD11F00936;
	Tue, 15 Dec 2026 19:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363020;
	bh=A7uA35qgcX/AlmKnHn1kepZ+WYsIzAN2Jgkexv6kURA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n573zPLsxLd90yOtjup5tT4Q8fgmFwuz19bV08sJvvQMhCSTWDAkbo7ayQF2Ke72g
	 SAcEdWXsEjEEIhevGho4fJYOVoPEB+iy+b4fr18Q49zfN6E0DVwxWrhjIfL8TmRRe4
	 Vu4uA0g2WSJx1zAQRW2HAb39S2xrLE2crNKF0w5LDtJLB9PTcgyFmt1o7lTg12Kuv9
	 EJuCfD3C7d6Y2gWvaY0VCt8ZQQE3ye/AIODy+b3Nj2dNuv1t5l+XR5cB3425JSU5Cl
	 vL7MS7PQHpw2AI5Lj6jZ8t7nfz9pJGUAixrQzftjoTEUTc4GgS7zl3OFY4yf+FSX4V
	 CEgDxjP6Ssu6Q==
Date: Tue, 15 Dec 2026 13:30:18 -0600
From: Rob Herring <robh@kernel.org>
To: Mikko Perttunen <mperttunen@nvidia.com>
Cc: Will Deacon <will@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: PCI: host-generic-pci: Drop ats-supported
 definition
Message-ID: <20261215193018.GA112499-robh@kernel.org>
References: <20261204-b4-pci-ats-schema-cleanup-v1-1-027430617314@nvidia.com>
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
In-Reply-To: <20261204-b4-pci-ats-schema-cleanup-v1-1-027430617314@nvidia.com>

On Fri, Dec 04, 2026 at 12:11:46PM +0900, Mikko Perttunen wrote:
> The ats-supported property is now defined in pci-host-bridge.yaml in
> dt-schema. Drop the duplicate definition.
> 
> Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
> ---
>  Documentation/devicetree/bindings/pci/host-generic-pci.yaml | 6 ------
>  1 file changed, 6 deletions(-)

This needs to wait at least for a release. Unfortunately I just tagged a 
release without it, but I do another one soon.

Rob
