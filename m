Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969462;
	b=A7bhVknFFb4VDY8BjHx2kdG39M7nsLcBeFtgFhSYUHemOHhHWKJ4y2ZHjwPI1chIiubx
	 mVl1BdThYYMSZUMzL2OWao+mdCfI4OMWcsWsOxpcd994QU0tVNfAf+P2racfc3Cb85R27
	 IiUkqbBirqAT92D0e0y7byXdYrh2qbMwxekpzHbwZeZCTfeiwUOPeiPvIKQy9+5ctlBU4
	 D5wZPaPevoSYtwnuHwjFaNESXZumFxYv8QtDkiR5kub8WrIMcoAUaekO9ZiLnvsqVV9Hp
	 69801fTS1VPHJcNW7HvIW10sdK7INgEw+UnBcH5LPe7zPHBMNI5mCw5WVjme5AmxT+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969462;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=4S1lCv5Miry143dm7CxmHR+Rp/cAEdlYtbuqjSgciuE=;
	b=mNrt6MoCxt5y/6zvn14h0irNgsxij4Je+z6fuUDbkDRQO5/q5qzY8uf1K9QVRgX5LnTU
	 Z8FNfjVOi0Jf55YzA9HQ5WhyXOBRsM1LdGTHOjdc6OhrbM5CaUDRBp0AflpKvCj4BN58b
	 sR2HUbBUbDZiqxKopsgNPDKaEq9Mmg8yohO2TMPy9Iq4neU8i3m7irX/J2M5Vmh6LdDf8
	 4W0umxRYcbJiXtrM2scDHwNgPPVJ+Mn445IXrhiXo+AohwXSseGnF8zM27woRziUZigXj
	 kMKxXANg1P4loWqn9mCqGrp3UGv6b1yswNqqIsJ5J6uo355BZHdS1bSr6hJgixHe3xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ShF2A1FP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2779606A31C;
	Sun, 29 Nov 2026 16:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ShF2A1FP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CEB71F00896;
	Sun, 29 Nov 2026 16:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795969462;
	bh=4S1lCv5Miry143dm7CxmHR+Rp/cAEdlYtbuqjSgciuE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ShF2A1FPk6vLrdSiThHk//SGsF54KEE4VTe1DrMCRueuSpR/NIk0dKDjq7yTRqbpk
	 4//j39wcWsUfjDjdS7fkG5wcKgsSPuazLZTWHSjMw4Kt1z64kfEFNpgFRW2gjmAIGR
	 gfmxCbkR2I5jpDpeCVuWxFxn4V1+lW7j+7cJLchJe/GVtHUoGc92o6M7qHLeDH5p7D
	 gAdqvwVzqqHqNvSDgB8PJjdMPp0niXaBuDGG2VzhpfrH3LHW6/tzg88t0giuQZip73
	 bOkb+TXbGlSl41vGk1oWXGN5g96ChCtTshbPbeG4c5Dd6VABGB8XB0NhWcUFu81Ln0
	 PTSWalTXFi41g==
From: Manivannan Sadhasivam <mani@kernel.org>
To: lpieralisi@kernel.org, kwilczynski@kernel.org, bhelgaas@google.com, 
 linux-pci@vger.kernel.org, Manikanta Maddireddy <mmaddireddy@nvidia.com>
Cc: robh@kernel.org, thierry.reding@kernel.org, jonathanh@nvidia.com, 
 kishon@kernel.org, Frank.Li@kernel.org, vidyas@nvidia.com, 
 cassel@kernel.org, den@valinux.co.jp, marco.crivellari@suse.com, 
 andriy.shevchenko@linux.intel.com, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261102112719.4022633-1-mmaddireddy@nvidia.com>
References: <20261102112719.4022633-1-mmaddireddy@nvidia.com>
Subject: Re: [PATCH v3 00/10] PCI: tegra194: Fix EP and Root Port corner
 cases
Message-Id: <179596945606.39201.4695903616187823586.b4-ty@b4>
Date: Sun, 29 Nov 2026 21:54:16 +0530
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
X-Mailer: b4 0.16.0


On Mon, 02 Nov 2026 16:57:09 +0530, Manikanta Maddireddy wrote:
> This series fixes a set of independent Tegra194/Tegra234 PCIe controller
> issues found while testing Root Port and Endpoint flows.
> 
> The Root Port fixes tighten probe/remove and suspend/resume error handling:
> propagate optional GPIO failures, check reset deassertion, avoid skipping
> cleanup when no link came up, and enable the optional core monitor clock
> only after link setup and final core clock rate selection.
> 
> [...]

Applied, thanks!

[01/10] PCI: tegra194: Propagate REFCLK select GPIO errors
        commit: 6436065dfdbb839d21733c6cf00cae026ed56c6d
[02/10] PCI: tegra194: Check core reset deassertion
        commit: 1a1d40cf77a33f792976908ba3ff561a115127ef
[03/10] PCI: tegra194: Fix Endpoint PERST# IRQ suspend race
        commit: c7ce437956e5650464d69ea2e730401b3d8b6cde
[04/10] PCI: tegra194: Do not skip no-link Root Port remove cleanup
        commit: a2122dfa15ef05293f901c1d4f2a619dcd26b0f8
[05/10] PCI: tegra194: Check for 16 GT/s capability before programming
        commit: 65bb1f7e35fe2ee53ba33ea7c8f4e0353926d00c
[06/10] PCI: tegra194: Check for L1SS capability before programming
        commit: 13e118878dfee5da5059549e26e0e348efba671d
[07/10] PCI: tegra194: Always disable Tegra234 Endpoint L1.2
        commit: 646722a95cbe093cf57e49bf41a8bb07b2a1ccea
[08/10] PCI: tegra194: Guard Endpoint PLL-off error path
        commit: 199f667352ff8d842adc702a726bf6c01be76794
[09/10] PCI: tegra194: Enable core monitor clock after link setup
        commit: 4593681828e5d53a9357a172baa893f3516648b2
[10/10] PCI: tegra194: Reject zero MSI interrupt number
        commit: 2d34e1bf377dff2cf9ab37fdfb56fa8f27fefcd5

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


