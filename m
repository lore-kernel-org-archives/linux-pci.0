Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837633;
	b=ElQq4uaPXl2CfpAqhtjy3X0IXIEM0jrAijF7cy4MOJxJSOhrC8Mr6rxcETbHwDssjn1G
	 0kc4m2EtNO98MeRCvdcifub4WW/9D9agOoPC75YE9L7Lo4k3PA+17zFDr2iKSToq5z2zt
	 eoJKvNOaOV2KmnwpHmlwdqJJrwP99eKv8pXNI28sQOn0T2DJJV2p6h/rHQZGAanNzTxik
	 Qf6vLSgybNUXlda0AgzmMyighEt2StmeJ3Yl0whbWTSdjc8tqsUUSkBPv3MrKU1zFHOoR
	 UecPzVVmPZU6HbqLa1uVLX4XOuEdW/stNnjgZJdny4ebQ1X9z80NEfCHL28yfaR5FfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837633;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Age4nQoxUEIyyVN75VHw9RdRznUoFfSLiqby24vDUDs=;
	b=YDGhH33SPRnVa9cbjU87Mx++kB/f/SMwD8nTsDbSBXdM15bwborT3uD5aRguGCofSv4Q
	 fppXBXwgANbtpfjbm/9ZA8W19qFD8r9jdci4cSODM0MaHsSwHQ9AcvcMVpZes94b2eMuD
	 TEaYTQsnod3yqStnaOA2Za2K7rpNT760gzkZDTO2yGyfgqZWZtpp/YC1S0/FfxWe6aaMx
	 guXVBbe0eD2qYAlVTd7oDNRodEXHyboAa0/d6CsrufQs7P58Z6pNk3IBVvfBHch7X7Gge
	 HlMRo0R5sj5JzRsOKJ+e7/MUIgnVOmSoBMXTWLegzZcbt2pcOOkrtTPct5PrFQMkzFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJjAlSqb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B97606A686
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 17:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJjAlSqb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 787061F00936;
	Wed,  9 Dec 2026 17:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837633;
	bh=Age4nQoxUEIyyVN75VHw9RdRznUoFfSLiqby24vDUDs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=oJjAlSqb9go4h6PTSKcNVzf8/M0/xpprEA0CSt5QdfyEbBVBLJhBfSWjF+zsMBRNv
	 dY5Y9VxbjKZuTgsrP2rewNfbFXnN6Icq7BqgNh0teDM6s7gu2qNiez+tm6p4kglPPs
	 AHu2XcvwunlDm1VrNLSPw0HAJ/jc+cINMNm9jm/G7yyl3GLpmxrtI3kwbOa771R3hk
	 9sKQt8esC3fM8ZSH44AucZCgR3QzXPPK24mYwh1kUG3uhN13dSbEfJH/gER5lphT9h
	 Z0hpVC4Kk/53W4b0eJtnzegYfQ5IGejHxCLp7CfJOeLTqOx8GQT/W6ANTM2aE3Ksyo
	 t9d0ONo+OAEoA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: lpieralisi@kernel.org, kwilczynski@kernel.org, bhelgaas@google.com, 
 heiko@sntech.de, Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: robh@kernel.org, maz@kernel.org, pgwipeout@gmail.com, 
 linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org
In-Reply-To: <20261201-52610d65e6-pci-rockchip@mail.sdu.edu.cn>
References: <20261201-52610d65e6-pci-rockchip@mail.sdu.edu.cn>
Subject: Re: [PATCH] PCI: rockchip-dw: Fix potential stale INTx handler on
 probe failure
Message-Id: <179683762895.688010.15361759140694055216.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:03:48 +0530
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


On Tue, 01 Dec 2026 20:29:50 +0800, Guangshuo Li wrote:
> If host initialization fails, probe cleanup releases the Rockchip
> controller but leaves the chained INTx handler and its domain
> registered. Both retain pointers to the freed controller.
> 
> Clear the chained handler and remove the unused domain before returning
> the host initialization error.
> 
> [...]

Applied, thanks!

[1/1] PCI: rockchip-dw: Fix potential stale INTx handler on probe failure
      commit: cc744aa829fa97cd9c698caf7cc6e327a7b14de9

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


