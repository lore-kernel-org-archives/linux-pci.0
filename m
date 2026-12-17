Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515851;
	b=Szjd7LIIJ0LLZ9P8XlAaLmQrpEYaVl2wqT2og7+ukKJTPtjmfE7aiWVKF0AeiZvwoygs
	 ivFCANh4EfKZ+gwVuUghgzuYPMSh9ZcN6lOEZI/c30HqM1/5Z6kHYvSSwdnwcJhR4ehzO
	 jAJgB5oq/v8EFwrID30W10tUSR4I1NNpygMcpjgubolDAtP40T3JVYw2BtCL+4B3wWTvP
	 vOrTiFyTwNU4EkFF37vyiE+7hhnwb+3A68oKikb62ljO0uSE+HHjYMmfyatRarZLBT6F1
	 Ain+HAZKksGYN5RmhucB5OAJdFUivUN//S/OokakdGkn/Pn9/A+vdMOPVIXHjcc6WiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515851;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=lHywGmtqMcK68L92f3iXBWnJp9JtsJoKUUJrCZXquOY=;
	b=3zjb1lldjV7NeK8G3KgY0queo11TB76p9gUowjTvrjM4Lvo57bD6Hv+919atGoCn1MdG
	 TUtTzfNDAPMuisdZnRC/pVb7aCMq3bKU6N66kB/p8TdvusGsXH0yPM9u5TZGPQMATn88v
	 nUJsF9eXJNc2FaConuloK/SsMVr6MdWLiX5KWErzbWezm7nJRJQyq95FcL+fPyA0Zhfxq
	 nx/JU9gNu1ZGliNhR7fLx85p3Xdt3usQio3VCMxAfoOl8iwKLyAaJhHeIyytUnCa0+tvQ
	 /UEGQKOVzOyB/SKTd8HNH7aCkr24djE9tZRRXx8LLtb+dL1sjjt7YzpMY0pYiNsE2Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIizCSAq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A37F606A32E;
	Thu, 17 Dec 2026 13:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIizCSAq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 723D11F01564;
	Thu, 17 Dec 2026 13:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515850;
	bh=lHywGmtqMcK68L92f3iXBWnJp9JtsJoKUUJrCZXquOY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ZIizCSAqZK2pFNDWCU9OS5GHPe9vri6bt6GlcoWrJdsrOCBaU9IwxZZHwjb/37FW3
	 h9YZsY9W3FPounri/wwYk5fgggtI6bYxPsBUNG9GOKd3aw5MIZXbMtiJJMoNuUxkcy
	 wBvhjZ3bNzA74hUBQtcYBT52+kKeSi8qdZVCq7Fa2gwCE+/q/CksGUB+8ByCd2rFLH
	 l/MxM3kcpWMPLBzocG70CpKNcywC0WhQg0yUUkaloi2YPsMVLiS7tU9CwI0+NJdA06
	 SlKqYgk1SJUS+bOMj3wfLYFrWDhwHrq948dtPtlgDkS9WTN9BEQzMZfNs+Q4xmbh1V
	 fiTk7ECvPdH8g==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Yanghan Ye <yyh94306@gmail.com>
Cc: Rob Herring <robh@kernel.org>, linux-pci@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 stable@vger.kernel.org
In-Reply-To: <20261211014906.2957119-1-yyh94306@gmail.com>
References: <20261211014906.2957119-1-yyh94306@gmail.com>
Subject: Re: [PATCH] PCI: mediatek-gen3: Fix inverted max-link-speed
 comparison
Message-Id: <179751584707.107641.11410340834812407985.b4-ty@b4>
Date: Thu, 17 Dec 2026 19:27:27 +0530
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


On Thu, 10 Dec 2026 17:49:06 -0800, Yanghan Ye wrote:
> In mtk_pcie_setup(), the controller capability check tests
> `max_speed <= err` instead of `err <= max_speed`. As a result, a valid
> max-link-speed limit lower than the controller maximum (such as Gen2 on
> a Gen3 controller) is silently ignored, while a speed higher than the
> controller maximum is accepted and programmed into pcie->max_link_speed.
> 
> Invert the comparison to `err <= max_speed` so pcie->max_link_speed is
> only overridden when the requested link speed is within the controller's
> supported capability.
> 
> [...]

Applied, thanks!

[1/1] PCI: mediatek-gen3: Fix inverted max-link-speed comparison
      commit: 78b62050105a27f8a7cef9834334b6ba0f2d2f0e

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


