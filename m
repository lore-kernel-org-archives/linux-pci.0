Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837562;
	b=UmfiN9l5UeJVKbyM3zqqZmONnCMC9I/y8svdslBhvPC8q8IkpIvTrPaN7vEiyfRHqy5r
	 JcqXJyZC9RRrqKM9OAqUdMLIz8iRa9zUPLrwlfzR5j7wv/eVfGE4G1JkKJbViHJ7d2q2B
	 jvq/iUK5lUKrSnu1p+qmZj+uPCOxYQ5VI/4ORIkF19DefcfWGgFWLySBjn+Q8zTjYyHI8
	 X3CZE3u4guTBKNTOiLE2pmrHM51vsheuzQeplmiepLQknAGX17GLRYpzh9WU/U2PUng2E
	 LvhkVz2DWN6uUZIa9NNMwktQniLc1kYEp6A6ajaiG8zks0Qn70O8mufNXlS9JQYtWEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837562;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=GGdYArSoOia2HhoF7xdM7n44tKKDLJfO1vgE0JIow54=;
	b=L5253HBiD6KMOfpomFnobbXHvRieorMoxIgKRFjMv01IybcyL9/p6cd0k/9jy9643CQs
	 cR7RDOyYYiU7B7aROl1TmMtwDG3R161miQdBXSQhbBnIGm/u6jRZV0myCYL7i+kiiYw1g
	 n1lauMVaWBL6qQnSV1AJOjuAwKOrO2lYQspTj0SawEoRoGYqu6GyJbRmx0Uj+sR4qpXX0
	 WE+6hFApQvlsIqZl3eP3bM4DxPZKAQo0ugdsMInG+OeO1Pmw3HXPWfKD8VdaCEhgisC0d
	 j4zSEws/Cs4Y8cLIctPYf1YJ8lXyCCLoHg2x2fNGMIoGQjevs7Gx+wbED+lo3fvj64g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfZ3I8ci;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA9A606A32D;
	Wed,  9 Dec 2026 17:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfZ3I8ci
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CDA21F00A10;
	Wed,  9 Dec 2026 17:32:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837562;
	bh=GGdYArSoOia2HhoF7xdM7n44tKKDLJfO1vgE0JIow54=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jfZ3I8cik8bJNDV7+AhQr7QZyUI561+cgZ+a1zs65WZ2goDxBEOSPxbO3M+F0i+Sn
	 oB2m5KhMG3Z6GK8iftXOjv8SyA2v2vaOtLngboYdWpiWcNNLBiK+z16ZP+biQadxXL
	 fTK1tWkrwy1BbyztkFQJi5d6wWL/Cht9NxhvDzMSIHyggi3nZ18BFRC9fBGJe4Ac9Q
	 Y35Lt3y23G6Y34deLpwkJ5pObwhiqmi+LIwXD8rzdhxd2fREIWOGVt/l409F5pb1P2
	 tNO2PUdxYWmk3aNOOjWrZrAYV0HO4r1NmKsvcF5JcpEWv7r7cyqNo1xA3BSnNyH32V
	 Thpd7D/w6GrrA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Conor Dooley <conor.dooley@microchip.com>, 
 Daire McNamara <daire.mcnamara@microchip.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Jiawen Liu <1298662399@qq.com>
Cc: Rob Herring <robh@kernel.org>, linux-riscv@lists.infradead.org, 
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <tencent_06BA22104833DD66A70640855FE04AFC7A07@qq.com>
References: <tencent_06BA22104833DD66A70640855FE04AFC7A07@qq.com>
Subject: Re: [PATCH] PCI: microchip: handle clock cleanup registration
 failures
Message-Id: <179683755889.687621.12116087758634708741.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:02:38 +0530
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


On Sun, 29 Nov 2026 17:44:54 +0400, Jiawen Liu wrote:
> mc_pcie_init_clk() enables a FIC clock and registers a devres action to
> disable it. If registering that action fails, the reset helper disables
> the clock immediately, but the ignored error makes mc_pcie_init_clk()
> return a valid clock pointer. Probe can then continue without retaining
> the required clock enable.
> 
> Return the registration error before proceeding with PCI host setup.
> 
> [...]

Applied, thanks!

[1/1] PCI: microchip: handle clock cleanup registration failures
      commit: b92d6c701dfb87a723b674c06b3da93f2a77706d

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


