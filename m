Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819929;
	b=4PBbofl4J0Z6mjCvMuGqsX4HOcwgQwxtmWm+FQsRSYqFdbFUxCE94PTJpqxmpcB+Fork
	 gX3cCaj/LWdUEMKnEjbOkoZGWMY5pteQmgcmMgZ3crAMyGr0xTLJ/u/Jk7nWYj+pSnurO
	 L4P0rlcGBGJTOCaVlmrIZ0X+fo8JYOF4OQTg5vKcOAAQhioZIF9s1AVO765F4m0DhTG7i
	 oFR7CnNLbM7c+4zGORsinxruyUWqTkIfHjQ9W9nDmeeIvzqQ52XWk/jcNSQJF8XT0SVRf
	 HsKHAYXIZkvOIE4VMJrrS/dFkrmwdAXQeYCJu91SvmKyVFIbj2IdDpjIwXG7fKpVt0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819929;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=n8pzPsppcisDp0WsJUqgbQVyHJWdeQtH0T4b/czjVKs=;
	b=tVl/m8pd5XJCgosZ6TzC4iTZyc5lhbf6+yPmGh2L6XxCmFOFvq6XOU9oZ77mNtcKc0ta
	 TZwZHV05Go/OdU6xKdtcCpXzQ2qfssQg+oLYb+mrgyv+aelCf03BrxVYsrmkBScruKMby
	 GeyX6vkRaNinoWKdJTfWxc6yZPYJO4UmHA6n+fdfwrPOtzeTa4hSbOIbn6+NhADF90Q+M
	 wMt3uriggJJUWPD5sQONnyBTriBWiohzavZDCusLe4KrEYCNRX1pvXrhiPpd18Fn+VgzT
	 vAMsqNnGjJYrMQpSxWKlZXEjXzD7ut0ZVk1pRhvGtKBTZHrhjRsFQqbIbJzlp4p7Kxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SBe9e8/5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0E2606A31D;
	Wed,  9 Dec 2026 12:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SBe9e8/5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9343E1F00936;
	Wed,  9 Dec 2026 12:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819929;
	bh=n8pzPsppcisDp0WsJUqgbQVyHJWdeQtH0T4b/czjVKs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=SBe9e8/5xSnfSgPKG+PY08ybtvzlUfLPWE2HLpLOS/Q7fL/LYukcqtoUV7XVC9hn5
	 dYDY/SnhiNAtpDH80f3KXussM8BmtnZffHNCzbMMXLOo1T/IpEWM+XV3qpU0IM+nvm
	 DnbFMZvlAMB+X4WL8ZD+bmFiwFk5+0gRvR1dsE0Q38H6uQKnIyPmJdzmpikm11KZdY
	 Xo728B50/biQv82XCyEqsqiqwf0yMZpQbEXrS0MEOpe4fHdPvjoooZfRPrzY1vGPiK
	 4NaWdqIAczIlq3ofIexLQx9eMtpPREytxKWhgvTJ56XQaiwFNdhg2yudwq3yH3/Rh8
	 SWKXe5tT83R3Q==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>
Cc: linux-pci@vger.kernel.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-rockchip@lists.infradead.org, 
 linux-arm-msm@vger.kernel.org
In-Reply-To: <20261111041821.2259326-1-shawn.lin@rock-chips.com>
References: <20261111041821.2259326-1-shawn.lin@rock-chips.com>
Subject: Re: [PATCH] PCI: dwc: Check the pme_turn_off callback return value
Message-Id: <179681992606.611958.15987397570051520202.b4-ty@b4>
Date: Wed, 09 Dec 2026 18:08:46 +0530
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


On Wed, 11 Nov 2026 12:18:21 +0800, Shawn Lin wrote:
> dw_pcie_suspend_noirq() invokes the optional host ->pme_turn_off()
> callback but ignores its result, so a platform that fails to send
> PME_Turn_Off still has the link brought down as if the handshake had
> completed.
> 
> Turn the callback into an int returning function and propagate its
> error from dw_pcie_suspend_noirq(), matching how the generic
> dw_pcie_pme_turn_off() path is already handled.
> 
> [...]

Applied, thanks!

[1/1] PCI: dwc: Check the pme_turn_off callback return value
      commit: e0d1e235988722c8293c249eec800df5b23d803b

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


