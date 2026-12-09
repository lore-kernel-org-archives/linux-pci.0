Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837624;
	b=oBfWRzZg3m4xvdp3BKU2xSGHd4CY77xDMC8gN4pOdVL9UoWi1BnglTSw6iPCOifcwWez
	 iaRIQHBRuqDhwJ6zqZj0wAtLFmWdTMrLcn0EkRom/wUdJthD0jX/WdmU1BjWavxJonMFn
	 55OqvODAhxcTra0L8nGnDRHR9Et1UaR8Df/X83PLtheb3m4XYxFEFjzOx3OFyAQSFTqau
	 bhi2sRjuWfIsv9fuCtVmJc59lZsntvpPuHDH85OYSh092LMtrEbPkCo0BSMyN1l1ktHvY
	 zTQ5aW8PFlIgKfzbFT4AU8tA8kOodczqW57KU+pcoMYaSXXXqQgj4mhC86lr3cEt2lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837624;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=7f8bltjYeLTvJf9T6VAw7LvYO4SD8jd9zess93Y7olc=;
	b=XD+3fjlUNtDOHVOg3pHaeJD0uOI30vfhOLGzqGdIQQCGtLygIAXuO72HzeyxJayp83TU
	 JEWA/q8tQMYTc03nzX+6+gVplpk2RTHwFWWcL1t94Qjtk6Ru0MC72KRk0mRYecF7mqyic
	 nTQtY77ne9vwRSqCyLN3tdbfYppe7qrK1yeaJSrp8zo2fz/uLGGaqXvoKa3e1ADb3rbxN
	 jW66wXj7aLGWUSP/4RwsXfrW9p4cQpKs8ICgS7Mm28wAUr0ymP1545skablo0gp/f3puk
	 QK4bV3lY9hn/0AJ6xaYQQRhwDkVF1BryyDO53jDQdUOuLjRkPUT5w6Gi2YQtoZnpwyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlzK9nWk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D48606A688;
	Wed,  9 Dec 2026 17:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlzK9nWk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1FD21F00936;
	Wed,  9 Dec 2026 17:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837623;
	bh=7f8bltjYeLTvJf9T6VAw7LvYO4SD8jd9zess93Y7olc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OlzK9nWkeMfQzBPOPoQ+bXvA1Nnk1G+DyClQknE/yFJsUJlZf7iDXuzO4BHvZBJCE
	 nRnjE9qgCvlDzbWbar4f6EpmU7HDTEELDJflF5n3IW5OUsGACusRwyzRETQOzfRiFT
	 +KE4e7puoYmppuEr/JAdh7ZvxEjJj4vWYnqqKkM3HeuHYcqxcy4NH7v7cLp2N64jFl
	 XrR87EIruGeD3QDy2MMfpgMZPK/3wTNlQauNDK0FJRofm/QsgairoKatJG/7k2Oayx
	 bwS7n2/WAYJ+582kfavqSyUGksJsXc3JXiWp1mfob1O5zrPc0tmKcZ8C7WRGyJxE0O
	 2RB3nam9gaybA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jingoo Han <jingoohan1@gmail.com>, 
 Yuri Zaporozhets <yuriz@vodafonemail.de>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261128221127.147325-1-yuriz@vodafonemail.de>
References: <20261128221127.147325-1-yuriz@vodafonemail.de>
Subject: Re: [PATCH] PCI: dwc: Don't warn when the 32-bit MSI address
 allocation fails
Message-Id: <179683762034.687951.139460301184820220.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:03:40 +0530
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


On Sat, 28 Nov 2026 23:11:27 +0100, Yuri Zaporozhets wrote:
> Since commit f3a296405b6e ("PCI: dwc: Strengthen the MSI address
> allocation logic"), dw_pcie_msi_host_init() first tries to allocate the
> iMSI-RX target address below 4 GiB, and falls back to a 64-bit address
> if that fails. The fallback exists for platforms that have no 32-bit DMA
> addresses, so on those platforms the first allocation is expected to
> fail. The cfg0_base shortcut taken before it does not apply when the
> "config" window itself is above 4 GiB, as it is on the K3.
> 
> [...]

Applied, thanks!

[1/1] PCI: dwc: Don't warn when the 32-bit MSI address allocation fails
      commit: 570becf6960fda543f5253796ebc058ec92146a1

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


