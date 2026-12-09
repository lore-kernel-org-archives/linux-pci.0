Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837644;
	b=ptdgtfTaFXHUpnzXj8OudXMDep6U7uAoA9kGk1uy/sEa0kidrwElDknpPOfMrdsOGeJ6
	 V5+BEvZzewBC8uQz7GJo0nu8kbXXJd/VGPxKbSj58Fovq9ygK18RtH2uLmF0+Nh17bkyL
	 SGPqmScbzpVK5EY7MvkL+oSPmVNMTrln9kf9ZXSQEPbheWAEHO/DZByR7ehOJ7RWwS2Wf
	 IjosbWGPRuNAriBa7K1zf86FB9LYsssMuAczTt2kzlvC/AjTFu1pH3Jb1hE1blN/6zcep
	 bIx0PRnuRJ2NNI9q4l/i9yowRkgAj/mceg/YWGhrdpXdmEsPUwwG4pLeAWDPIlAAmqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837644;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=rDgLjd6BWCayp8xeDrsTcVNqTGE/+37hgtifXd5ofyw=;
	b=dPPE8ulW/PJNtsi/VWGx+lWiD+zwiCeBu7zvt0RjKjOi2zvO2wocnIAufvOxmYOTqJeQ
	 lb1jx+WeurVfWhrnPjsbY1KHT04mnheQH5CEmAO1nOZ73IcbS8pqv/TqEZN3nipCJ91ZO
	 d6piT0S9gaiKKHC/3R9yYImiCglGWoQpftzDzuT110T6fpJdd07jBa6FirQAhp9wfaVL/
	 SuadpiyKSqvN5hkTjk0YCsu5vtG8HdkiXzfb2r15tiUc82olf++UtfcCffataDgY+edNq
	 jpr0fp6L8JIslFgZOj1/Eke5f/lqtdBrasQZ1KbOSU8eGIQBWNLmdcsYUAj23DpgfNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7LMS5Eo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77ED8606A685;
	Wed,  9 Dec 2026 17:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7LMS5Eo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AAA31F00A04;
	Wed,  9 Dec 2026 17:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837644;
	bh=rDgLjd6BWCayp8xeDrsTcVNqTGE/+37hgtifXd5ofyw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Q7LMS5Eo0u06WMkkkG+VHAIirO/T462BSUH/ui9CL5gfqXmu3QZaVcTDMHeYe/xx9
	 oVi5m4gJkrq7QCZ8wQSYIs0Tbwos8Cq8d9XbYZpV8JgJqlBuEGabpftq6ipnuKeqoN
	 dZKnhtGIotdKGEff4wqx+Az7PlXYTp8PcA2iF8jSazRhCP5kQwhBDQASnXNx4XFQJt
	 4JoCkAWom8nKlQig2esg2PrP/7U16KsusPiXql7/RHBxHC7qOSB5hHP7T56ZOlbRGE
	 PBmJFP9JGiWXsidr0RIfPWSGmh3q0LN92KLLSzS3B3Ok+o6H91z9xlrrwcRRKpLZIr
	 lHVcTF8Ug6XYQ==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Yige Jiang <yigejiang86@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 stable@vger.kernel.org
In-Reply-To: <179630907465.68028.13430770028885227002.mt7621-v2@gmail.com>
References: <179630907465.68028.13430770028885227002.mt7621-v2@gmail.com>
Subject: Re: [PATCH v2] PCI: mt7621: Release port reset controls on host
 registration failure
Message-Id: <179683763905.688077.195214579613918021.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:03:59 +0530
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


On Thu, 03 Dec 2026 22:51:20 +0800, Yige Jiang wrote:
> mt7621_pcie_parse_port() takes an exclusive reset control for each
> root port. If pci_host_probe() fails, mt7621_pcie_probe() returns the
> error from mt7621_pcie_register_host() without releasing the reset
> controls for the ports on pcie->ports. A subsequent probe can then
> fail to acquire those controls.
> 
> Use the existing remove_resets path on host registration failure to
> release the controls and return the original error.
> 
> [...]

Applied, thanks!

[1/1] PCI: mt7621: Release port reset controls on host registration failure
      commit: 2f8af638116192b9f5f0924f6ff472036195ddfb

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


