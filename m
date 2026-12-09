Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837615;
	b=VxCiKACPZP/47ncUIbinI4VIgD3Yqu7nurKS2yYIwYWMv/C+qEj7Fw6tvha5zBp/pIGz
	 PgJcw8Sw7cXAtZJcebQHel4CcbR/EvHQhMSjV5OZnoHYWO6LbMGZBNCRvMa3ppw4S2uql
	 eWdZSqweE9Fnthml364Kq8QupQH918rpL0X4+vk2uUmDJBhh+24zL7YyB823eyTw8fciQ
	 pzPsmOkBADEojmJxyFoGoC4REYjiFVIyo8FpW+cZV2lKfx1HWuOZr3qVh7Muc9h6FCjl+
	 GzMsGRj+844kgAGK3GKECGOp7h2IUV6+oR3sJms2DTDuIr5Dx4uYELIleAioAAINDAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837615;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=WTJ0ApbprO/S2KFiKFSVuGQAYcnyfbGeT3y+V1/+UFY=;
	b=wCxSZxNs2N72QBF71duykiplvosdrkuOvHu+DbE7TCvOpUg3Pn1+TdOPlx60827a9VcS
	 M6UsWzKm5gKooEoNM2mLMy3ESwXaoYRn/Vac8OlBHOR33B/A1iwQembCUfIvV9dp7DK91
	 rHhF93jO8flTa0UvvdV9GokQ++HCWt1iOU8l2H6AbVG4Tx9cKU+fkUA4uX5XwjQ7Y00gi
	 nExNDz3b3SkWoQBRr6Zq1i8t3l8no+SbbM2EZnOUp/M4vpfGk2g9k3YAIq/zp5cp7uJpm
	 20dcxwyhaFlMeo3/sQs6CPEE3pIDT+0QrO+c2rTgL7Tm0ir0pX0p8k31SlzPdq+NQJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Xu/O04zV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5C4606A69B;
	Wed,  9 Dec 2026 17:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xu/O04zV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB5F1F00A04;
	Wed,  9 Dec 2026 17:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837614;
	bh=WTJ0ApbprO/S2KFiKFSVuGQAYcnyfbGeT3y+V1/+UFY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Xu/O04zVAs7zBelsVjdzqipEESfHlcRx2D8FPGPyClp1PtkWEZpmAjVdFcREQLUSE
	 oOUK08NbzjAYCjKFDVMHbTRw5j0lT6c29Pdel4SA0KyBDl9oEsTSetzVjwNlzm7UxP
	 fzDAAcLZh22xijFSVykM2JQaQrNaTd46Ig/BBS6hZ4ayf6ZYdLDOc2ZTC0yas8cj6d
	 pZ5RPBJsilkJ7Ih6s1iHBmUgP4M1D2DcIz19zV2R9x09F8sKRzJzHrPEZglLk/wwO2
	 crwtwTrqLGjp2Y2oWYt6ROFkJtEWJjDGG0A05ISaCcX8exhAu6c5u41Kx3I2V2Sx3Z
	 w7sDdhegJ1lFA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: linux-pci@vger.kernel.org, Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Richard Zhu <hongxing.zhu@nxp.com>, 
 Lucas Stach <l.stach@pengutronix.de>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Sahil Malhotra <sahil.malhotra@nxp.com>
In-Reply-To: <20261124131432.695946-1-stefan.ghetu@nxp.com>
References: <20261124131432.695946-1-stefan.ghetu@nxp.com>
Subject: Re: [PATCH] PCI: imx6: Fix kernel oops on user-mode external
 aborts
Message-Id: <179683760899.687900.13689136123313269106.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:03:28 +0530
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


On Tue, 24 Nov 2026 15:14:32 +0200, Stefan Ghetu wrote:
> When a user-space process (e.g., memtool) accesses an OP-TEE protected
> memory region, the SoC raises an external abort (FSR code 8). The
> imx6q_pcie_abort_handler() registered for this fault code attempts to
> decode the faulting instruction by directly dereferencing the saved PC:
> 
>     unsigned long instr = *(unsigned long *)pc;
> 
> [...]

Applied, thanks!

[1/1] PCI: imx6: Fix kernel oops on user-mode external aborts
      commit: 7d85a7415b7b98dfc50eca7dfdfdd35fdec0e725

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


