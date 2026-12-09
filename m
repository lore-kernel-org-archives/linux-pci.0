Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837593;
	b=LCoJxsFEKHEF2+I1aJfavkMY/VDaxEZ5T73TZhJvZTlw7WKrgSCcEZ6SDMR6b0stPZrE
	 Y3ncUA4pUNA+H4C/43R1I8P1bYO/xV/15uOvxnvLq6qsEAgM6rMMlpoegkz4ZqMjClMHG
	 31L5/K9wEH/yOdsbxIg1r09nFsBwfZmIna/RysP1jbF8ZwVZXEUWWo3oAaOuxG6d9hF9D
	 DNYcbf8bUtvgWGL8mGQI/YmdhiUJCLE6zMsS2pFJoj+nbjZwIGAyBwAvjmvcV8OwdKvMP
	 xErdLjzt0GAZevwL7ANn6CAb8h+MrEpWzKJEql8bfJcT7/xYR+vqot/Io82eQt8YR5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837593;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Hs7QbqBJFgyFhfsRH4Ovxo6GemPEOoJoqhAlALhKUfg=;
	b=qv897eXFXoOZSsz5ocMD9nKEpdkEw9RTqwKPJ86ApfPhF6Ew6RSb6lL9rq9Ec1SiLggS
	 +H7pxHmoeDvpsVUyLF7Qvums8e1gyvbd6WQ7Oly4sQRoU78rK29NHGdJHZMecjqqjSolo
	 pdgK/HFKLE6RL001+WZMZlkZFpyQLXuy6RQS+jRTRuH3foGZKWsSBgRgTKB/3Z0Gp0hjz
	 BHAxSUpnf4LWZwvASnRklINQOvnNAF3yG3RPGW12RH5XScke1heM1C5Rjajkpf+OKBQQG
	 cNpDb/etF7FjjRKSpYM2+m+too6b/sA5xrPkcn8ifxW5ikpAbklQNn0Al3mQpno7pAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJN6StSo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC35A606A688;
	Wed,  9 Dec 2026 17:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJN6StSo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24BE51F00936;
	Wed,  9 Dec 2026 17:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837593;
	bh=Hs7QbqBJFgyFhfsRH4Ovxo6GemPEOoJoqhAlALhKUfg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=QJN6StSoD1RVDeuU87QSChbGBQkk+kkg1k7LNdX1begC3sk1gwr/pGtXmOAOIVLSb
	 T/cgwbdXBSDSSO9SxKUmcZ2Ki29j5jBQhShj0TtlGUjBd1K5FuUtTAlPAthud6maPB
	 CcH2562PMCPgGsGQN/lYk/dTLm45ZKwL/Ic9waJpE0pKWwYJ2Qm+rz32OaI9F8AbbT
	 T+lKytoh+RRHbOviyXItVL92cZPFYr6qTX9WSpPWOQ8s5QtRGVC7nZjGMFY/qiER3C
	 bChymdUIHmKt196AtOjNgKEb20YGb2QeKDd1Y5DWoPLLO/Bv4Ugne7L0q586VytwUm
	 hCaAVg12M/2JQ==
From: Manivannan Sadhasivam <mani@kernel.org>
To: =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jayaraj Devaraj <jayarajdmit@gmail.com>
Cc: Paul Walmsley <pjw@kernel.org>, Greentime Hu <greentime.hu@sifive.com>, 
 Samuel Holland <samuel.holland@sifive.com>, Rob Herring <robh@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261201192218.35189-1-jayarajdmit@gmail.com>
References: <20261201192218.35189-1-jayarajdmit@gmail.com>
Subject: Re: [PATCH v2] PCI: fu740: Check return value of
 clk_prepare_enable()
Message-Id: <179683758866.687770.12522274661955527005.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:03:08 +0530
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


On Wed, 02 Dec 2026 00:52:18 +0530, Jayaraj Devaraj wrote:
> fu740_pcie_host_init() ignores the return value of the second
> clk_prepare_enable() call on pcie_aux, so a failure to enable the
> clock is silently ignored and the controller is programmed anyway.
> 
> Check the return value and propagate the error.
> 
> 
> [...]

Applied, thanks!

[1/1] PCI: fu740: Check return value of clk_prepare_enable()
      commit: 9bda93c212e9d3bf0ad4c1f3d09eca5d2796bfcc

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


