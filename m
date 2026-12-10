Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909799;
	b=MiYwnk88ocOwSzq39H/V48mpoaAaKctgt9dRv5aRC1GbfEBMkHgTLVj3Eab0AuqKVWtl
	 +mcw6D32dKnjQj5YdVMW3AGZC0wyE/kn3HOoHNQTFIJmMMll70kq+pSCZa4sbuaT9B/6q
	 peK8aMlLH0znadsaK7TQQsEtz1lryDblmuUMBMhYDKxwqiEezHq9S7Th6eZYHh/qBxEgc
	 8qxIJlPnz4FNa+agePwejGoUgtkjMgS7aZ+3sm/RupijmdpzORYZ90AVuXCu6R3t2PTTx
	 TZHUPwH9LQQgEhZZxoHhX674rGKGsHIgE0MX/8DBdFAe3IXnNTkMTv8M3pqWMDXxw+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909799;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=sNwqYHBnYC6rdBmgUJGgdDNGJXeTtJZ6C9116LmjSyM=;
	b=NRsyp+8gRdbx1dSucELhakxs5yUNgV2tneK4vWiVzY4XrI1SUXFErsQGJtqCL+AeJuIR
	 GbE11CkyZEZqcCZshAgTq1Elo5uEvmVXj51Ln16Xu0WEFwLB9sG/cyWjWgQygakevdBiS
	 DM1oOqTZnOvE7kfEJNaC/frwTqvy83GZGm3Ai4aqpV0HCldkVkY97ScYxDmSTLgawTEY6
	 PKYYAluMXh8FNI01yt+qzU7SN3gUhMn+B2xJtIuCuqC6tWj2Q3ZCEskL0jtHaq1bfqIwN
	 N07Tmos6XVZIFpXSJ4IBrFHyWzoMA0J3TS+HvSsDD+NOskSnpqQvphO6FeKoTTufwEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=meRLD3h7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FACC606A31D;
	Thu, 10 Dec 2026 13:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=meRLD3h7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF2FF1F0092B;
	Thu, 10 Dec 2026 13:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909799;
	bh=sNwqYHBnYC6rdBmgUJGgdDNGJXeTtJZ6C9116LmjSyM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=meRLD3h7vfAl+7ooBqGQcGf0t8UQCrT4/SGTjT0b42HnE3Gl9KcIlSBxbP4Isg/2+
	 lSP7KiwX8EEvPMPuN3strZVAPFDfpIKZGShNBcjWG9UUe9Io9+sEd5d70GEU1cexF4
	 AssPnjd9TidewuUJeqUWIVQFVrnIBiOx+NxNXTmIuyZsVuPx7KMbBg0+lQdagZJNU/
	 zc1zZuxb6a2CPkSNUIwYENfbYMeT8I2HZ9xXQkBYnX73KIFqgpXq1V5kOGnCTsNqaL
	 NWLF+lmt8rWXYX3ofJb+4koZGuy6iX0xGWDd1XcMtNfB50tJrODRrjyY4RHsGCWSvf
	 8mMKJA3nNEWLA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: lpieralisi@kernel.org, kwilczynski@kernel.org, robh@kernel.org, 
 bhelgaas@google.com, p.zabel@pengutronix.de, 
 Claudiu Beznea <claudiu.beznea@kernel.org>
Cc: claudiu.beznea@tuxon.dev, linux-pci@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
In-Reply-To: <20261208201605.4099948-1-claudiu.beznea@kernel.org>
References: <20261208201605.4099948-1-claudiu.beznea@kernel.org>
Subject: Re: (subset) [PATCH v2 0/7] PCI: rzg3s-host: Fixes
Message-Id: <179690979530.798630.1173037558076317883.b4-ty@b4>
Date: Thu, 10 Dec 2026 19:06:35 +0530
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


On Tue, 08 Dec 2026 22:15:58 +0200, Claudiu Beznea wrote:
> This series adds fixes for the Renesas rzg3s-host PCIe controller driver,
> identified while working on support for handling link up/down events [1].
> 
> The patches were previously part of [1]. Following the discussion there,
> they were split out into this series.
> 
> This series also includes Ovidiu's patch, as suggested by him, since it
> is needed for our testing.
> 
> [...]

Applied, thanks!

[1/7] PCI: rzg3s-host: Track the controller suspend state
      commit: f1222ec3acffd92697887dd363064dc78ff6ecbd
[2/7] PCI: rzg3s-host: Follow hardware manual clock/reset initialization order
      commit: ae9e14def5e08329720ffe7cda997d4ac9483dfc
[3/7] PCI: rzg3s-host: Fix runtime PM handling in the NOIRQ suspend/resume phase
      commit: 34bc98e4e93e2620d26b019009ffcb3ae745c9ce
[4/7] PCI: rzg3s-host: Create the INTx IRQ domain before setting the chained handlers
      commit: 96bf17efc5402ce4b41305ead406102b19ed81be
[5/7] PCI: rzg3s-host: Initialize the IRQ domains after the IRQs are masked
      commit: 22aa841729a95bd7b44e27e8dcad9daa27d459d1
[6/7] PCI: rzg3s-host: Drop read-modify-write approach for the R/W1C registers
      commit: 77c9418e785ca61ffe49907b3daed72196194cb8

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


