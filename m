Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520166;
	b=exne4zM86sqXQ7a2Qe8cjUcwIQjheML6DHcoiCzC8bNJb9Q2WYbKjU0671HyjZ/P2nT7
	 iihBscM9U1SsV4JfHH/ZN9S2aoMX8duwLecG4Td4aTcdEAzyxqNnhdPhHJedhtIqV5sBb
	 +KB0juP8HRpTEk0gnwC6EgKcxlmvjWzjFBOjiEFf06Rw7Th7PEFA/PzeQ2oqt6KudRlq0
	 pXTjy8nxYxVrBf0HRvPKzIkivA1cxvCrkCWzZK/VpVcgltrXQrG17R9STsP2CbyCVgvvI
	 lLQ3LIu4ApAyYRVkXfZo+Gy3blrYYywTNcD5FJf9fLdYxjY4ysNXrvWfjg707yUYzWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520166;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=PiFZXfPZkRu0+gYNXq3TvvalsKYHsynLO2U8UNIDMc0=;
	b=qzw0pBvZ5/BCu/tgF8Ir2YbgbnWpd8IV/fzKVfoTGdZ3e7rOXdHvPTwIlZzK6GA1AytY
	 RjTCDy9MZZZ7FK0BNibAQqPllBpSe95gjG46F9AX6J0aGP1Yy0Ge/Q09zjveutEmlgX5u
	 u7GL0iV0EULiY2zR8+dLmkaJqObINlRdCwg7fU1Sefq3jmPuhlqL9QrjNNgFNuk+MJ83H
	 4xWTK/K0nmgX53oW85G8T4BZF4GrCcf4RMtn3hncaqIGcYn3+/SZhK0h50/VX8I/Jo8ko
	 CejHknY3xPeDmpHzG1wNlFaT6s3ww4QRfmEbZbEEPpJD66UEJAelJD+/87F57x7RcTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Boys/NMo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE1F606A33A;
	Thu, 17 Dec 2026 15:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Boys/NMo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE32D1F01825;
	Thu, 17 Dec 2026 15:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520165;
	bh=PiFZXfPZkRu0+gYNXq3TvvalsKYHsynLO2U8UNIDMc0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Boys/NMo2QhntIYPFha0Ngxby52Cb0wjVyYKGbGD0r+gRDpEHd39bBoGz5Jy8QylK
	 YslsgAiiMDoMVBmjYLBqOrRmMtpR0KpTjOpFmQrAkI6rCjD8t2utn0tGnSTxwiiq7c
	 dEy6niNq+f655x3CJgDpuBawqixHSBI0BAIzTek4LqrRO2S//McP6EYZWEO6B7iVMV
	 /hVK59RqYp73A7boA/aBXnDsEM5laRQy3pj9lKv3gl7GsnrKxEWLP8LRWvt7z2m2vS
	 FwsZjVX+VdLrFSK3tUhep+rW5WkWeIL9qeDsFwKvO3ew1sRHPVNZak+r16XN968i+3
	 LZx8LpxbwmcHQ==
From: Manivannan Sadhasivam <mani@kernel.org>
To: bhelgaas@google.com, lpieralisi@kernel.org, kwilczynski@kernel.org, 
 minghuan.Lian@nxp.com, mingkai.hu@nxp.com, roy.zang@nxp.com, 
 Hans Zhang <18255117159@163.com>
Cc: robh@kernel.org, linux-pci@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 Liwen Gan <1006811761@qq.com>
In-Reply-To: <20261212104130.2574701-1-18255117159@163.com>
References: <20261212104130.2574701-1-18255117159@163.com>
Subject: Re: [PATCH] PCI: layerscape-ep: Use threaded IRQ for PME event
 handler
Message-Id: <179752016131.120983.5651652539958536032.b4-ty@b4>
Date: Thu, 17 Dec 2026 20:39:21 +0530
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


On Sat, 12 Dec 2026 18:41:30 +0800, Hans Zhang wrote:
> ls_pcie_ep_event_handler() is registered with devm_request_irq() as a
> hard IRQ handler and calls dw_pcie_ep_linkup()/dw_pcie_ep_linkdown() on
> Link Up/Down events. Those call pci_epc_linkup()/pci_epc_linkdown(), which
> take the epc->list_lock mutex, so they must not run in atomic context.
> 
> Register the handler with devm_request_threaded_irq() so it runs in
> process context.
> 
> [...]

Applied, thanks!

[1/1] PCI: layerscape-ep: Use threaded IRQ for PME event handler
      commit: 34bb50ce3411bafda7cd9011ec7867cde91aaeda

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


