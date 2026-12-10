Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914700;
	b=cZVFHfMrFnTxUmxYFgHBVBBU+GdS5GCIu4E33NJqYfxNsVBhVrqGkD1Ga25Tq14oraMS
	 2mklplLTkVoY1cg2I3m230BHFL3NKJH03C+mkHTAaPHxZrfPmH1hvdxf5kX+nh8OXYqn+
	 4EuXm9Y4MNsV3JkPJg4YN8a0dLccE6eB8bxPqrd8KntcZKe23TMAL3Ns5dtS8B24K3uAk
	 TDTJA8lPJdlsWb5TNBkfJYMFJWrqO9DXM/yS19t7o3T3hJvkR9ncBpXxcEiq7tYFvuG0u
	 J5/qfJG9K2m+6fIHcmrLvB22p4EcoXeQymXRrbtOv7G0ARzIyin6IQCVm+CxbNcTNqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914700;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Wis8kvuML9RgJmq1rMiokRZp38/ILTSGZy9WnVH+aZ4=;
	b=gz4NwUR/phkuNAqCcPKFuI+9WmogmEhLxrVkQQFXyScBCl5UAuQszPlmlaD5B1dFvkdR
	 icp2WNIUtJPmxjqXMcv39qcdXJlMZwOPHF8MrfiO7XPdWu0lQD7gwC8SbPhEj12NhYHwO
	 fSOMj7wL/zq2enY5a7EesTSJNjLTC4fBy4LVtptj8d4FeXkBq7JzZPOmKko2kiNYUe52C
	 JvQPHq0kK5DFWHJuljqYBivOU0r923DWOtl6AIPC5xOjOh9BJZYDhBpBws0+qGtZe7F0D
	 AgTBIDf412QMKtDHFFS9eIm/j1lmNFCiYaWBZbGhJQx20XaWVKiyvgNDtycn0LV4zLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwE+BdYP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5516F606A686;
	Thu, 10 Dec 2026 14:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwE+BdYP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B7A31F00A20;
	Thu, 10 Dec 2026 14:58:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914700;
	bh=Wis8kvuML9RgJmq1rMiokRZp38/ILTSGZy9WnVH+aZ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OwE+BdYPFHFGuysXQqAk+4j29BZwZMM6Q2soIVxG//1Bl8EI9Y9Cij8aaWLqPpUyr
	 IyNTpB8HxZz8NxwLXFnf8tPXUb05ECioIxut8e0Lzkbbjzjeq77il3VlBF7E6u7z9p
	 frVQ8HuynW40zUO2EfN/hOK40XImPhELmVVEIQNfwj3hMx8D9ym29qDL2JAecSkfsy
	 uXS+jwKff9tY8MBEhPqyYKtt3cG85S2tJ4in5u3X8U3Mr9iyzeLfyVnmIw6F+9aU2x
	 1YYdWy0qW06G2InuDJVd08TpsuhUGl1emeCowg6iSHjp3EEp3dXsTW2OPV9c9x62rC
	 xEtIBnqiK+o9A==
Date: Thu, 10 Dec 2026 15:58:14 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Wilfred Mallawa <wilfred.mallawa@wdc.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	James Le Cuirot <chewi@gentoo.org>, stable@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] PCI: dw-rockchip: Clear stale link down interrupt before
 unmasking it
Message-ID: <axq-Bmjwd61Qsbfw@ryzen>
References: <20261123121217.1107902-2-cassel@kernel.org>
 <20261209172221.GA1661827@bhelgaas>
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
In-Reply-To: <20261209172221.GA1661827@bhelgaas>

Hello Bjorn,

On Wed, Dec 09, 2026 at 11:22:21AM -0600, Bjorn Helgaas wrote:
> On Mon, Nov 23, 2026 at 01:12:17PM +0100, Niklas Cassel wrote:

(snip)

> Applied to pci/for-linus for v7.4, thank you!
> 
> b376b3ff9cb0 appeared in v7.3-rc1 on August 30.  I guess there's not
> much testing of this platform.

The problem was reported:
https://lore.kernel.org/linux-pci/08cc96c5171fc969b074371692e6d95d46eba60b.camel@gentoo.org/

on a Quartz64 Model B, which uses the RK3566 SoC with a PCIe 2.0 x1 PHY.

This is different from e.g. the popular ROCK 5B board which uses the
RK3588 SoC with a PCIe 3.0 x4 PHY.

For some reason, the problem was only seen on the Quartz64 Model B.


Kind regards,
Niklas
