Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850621;
	b=mCP6JucLgcsVlatCVQ1wyJhkqJtz9PRRA9BNjb6Odh6qE+m6XdZxiqH5RZVJOVVBK0Rf
	 1a5n+WFdq31Qchy1s/eQFFoEhCVAv1xWWzm+qtWIbr15To7/ul2XZc6kqQUyFIJnLekBX
	 ak9fqW464Ffa0opwqrsUAYv+a5A6MN5mGS77tTZ9vd+S7nk9WTvpQ7TU+YNHWvEOPoJzP
	 LFyTfdz/CvsymqCCQ9dJtxVEB+aPXN4al9tGPL/wksgeDziTFmuw5l1bzpEtlEP8rU3FJ
	 yVwXeqy03EFxobsRTvv4Ck75Wx4xDE6r4EbQviHf4yE2o/K/uBnKxpgh/ovDhop+jfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850621;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jGwxv5lf4bDvzdoajIgdZyXDjWlDgai+DiP+XCgp4WU=;
	b=wo5CcSzWaAAwQA6CrVChbniUjS5/5RTJT9XuPIyJtyo/w2T7lTKqEIgFUC3lIYz9Jpry
	 fFOQD4o59srIBHwsMW2e/SnRmVf+lrMHRijrEOPfiZJ5gvjCoqv4kQRdAKCkoTQLjqsdW
	 Iu9IAxFlP2zK0G1RbIPI5WHHL00ZPF/rNFFTdXrBfL73MiHcv9EImQLCTca/HcPI3J5BN
	 3GesuSdfF3GdMit7uDl4EPAX0zEqZ09YOfXRcKhf+/caKzoIDmq+HCGEKo5bc3IGSV0SX
	 f38g1YWY+qAzZL5esO6t5aRWP6GuPjehd/2hx/GxAJAc/EnyPT4CajzEvWgGpH1uDKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YWXnwv/b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB18606A31A;
	Mon, 21 Dec 2026 10:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWXnwv/b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD44E1F000DA;
	Mon, 21 Dec 2026 10:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850621;
	bh=jGwxv5lf4bDvzdoajIgdZyXDjWlDgai+DiP+XCgp4WU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YWXnwv/bUQv58/KvNHxJxPS7mGrZ8yFI/WSonq5UC49wDZvBDCs8EVORoFKhqKWGe
	 Mubha3WeNdx7Wm/2oksAkeIJR5XN1Z2MF9AOy2J4U/aOpgdciOGu8M7AEu7aPENbsv
	 faJjNA5hjcAfePjl+jONTx3Q5bq+TWzvF09rIYSoRSZd1jG4cKB4JhGduYozd+6QOb
	 A6H/9wiNeINY4lrC7NSedd81TaZ8UdC84B2T6AT7B19lUNI1gXguyjiKnakTiLzYBy
	 8SQkf59bKqtWw9KtjGVIM8XJFM/VrlAiervyU6DFWtW7Gw3yDWB967RegoSyd2cl0R
	 XNvIv2wH6heqg==
Date: Mon, 21 Dec 2026 11:56:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Shailesh Rokade <srokade@marvell.com>
Cc: linux-pci@vger.kernel.org, dingwei@marvell.com, salee@marvell.com, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: PCI: marvell,armada8k-pcie: Add
 marvell,system-controller
Message-ID: <20261221-macho-sociable-velociraptor-1ad5a0@quoll>
References: <20261211060925.1324058-1-srokade@marvell.com>
 <20261211060925.1324058-2-srokade@marvell.com>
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
In-Reply-To: <20261211060925.1324058-2-srokade@marvell.com>

On Fri, Dec 11, 2026 at 06:09:18AM +0000, Shailesh Rokade wrote:
> Document the optional "marvell,system-controller" phandle. The
> pcie-armada8k driver uses it to reset the PCIe MAC through the system
> controller's soft reset register.

Does that mean that "system controller" is a reset provider?

Best regards,
Krzysztof

