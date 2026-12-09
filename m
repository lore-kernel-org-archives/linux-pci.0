Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801933;
	b=y63RlcGrYejsLg+deXr8WBvmU2JZXuwdF8FF5I4jXnPBc09lboz8uq9ymEhgv1d2sw5c
	 cA5i+midLEXvZH62BGO9uqFU21pvx1Oh5wNLp3NBR4gn8Af1nqSWUjxmk0TI3mGD5ykhA
	 K4ExcY9IV51KRJmIN2VSG23L8Bx6mBkOobaIgsm5q77TgT+/NklqjCXCuY6U/K0LoFCWI
	 ZqklEDsAfcA0N13jMHMNmDd+yxuOl56XhMrox78SFfF9a8VYmr0ZIqCjDIk9WCQyh50CF
	 YrVOEsN7y6ctnhhFjJuIQyXXOPI6puNjJLrgCkGOP/qPkQAwtlW+mPdZUmRiyNTq8qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801933;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X5xXnISq6RmKetxkiGsGys6dTkeWlXGN2mWABNN1Li4=;
	b=K8Ac0BLXVrEEFR14WjGZzNedqRXLPy0nL+ou6tQe91gpCDVPZC2w1l2K5YI+LVKasy+Z
	 2/cueF1GUnfvIJXXqIXn3bhO/sBK1FFE6UOQBd7GGi6k9sNvAGJlCvMPLtyUDvqKLRaNG
	 6p68D0jdIQ5LLPWcYU0PBCc2xB6M/ehlt+XfRMqHVvhDiMSeerwAq8NfmgDjgpYBGrX7A
	 Hbrpb7ucah169zK0ijrnHiERcEr/b2hIYELOmsDg1bPBwtmnB0q8kn9LQ5spIJNfm77uT
	 6tmJVQzz8B/K4Vd/y/8jan25rhhXm2fKIW7sFVDu4NKdUY+++uGjIV7qFFSKfa5cV7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90AE1606A31D;
	Wed,  9 Dec 2026 07:38:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 238A81F00936;
	Wed,  9 Dec 2026 07:38:47 +0000 (UTC)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] PCI: dw-rockchip: Clear stale link down interrupt
 before unmasking it
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Niklas Cassel <cassel@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Heiko Stuebner <heiko@sntech.de>, 
 Wilfred Mallawa <wilfred.mallawa@wdc.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, James Le Cuirot <chewi@gentoo.org>, 
 stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org
In-Reply-To: <20261123121217.1107902-2-cassel@kernel.org>
References: <20261123121217.1107902-2-cassel@kernel.org>
Date: Wed, 09 Dec 2026 13:08:39 +0530
Message-Id: <179680191957.82809.8414332996685211269.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1516;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=XkNoeW1ZEkx0xSmLZh+y5zfUVrVkstquVO7Ac4LlNDE=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGQWCPpBG4ju3RRCnp+PTKS+XMGXD/AOEAFaEo
 QpF4r8iFl6JATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxkFggAKCRBVnxHm/pHO
 9U/vB/9U95sggmUrkAX60hr6aRKltumgVDKMvFb6M6eSmNA0KdJQdTjE0kY3bhj4grjX7ZplSiW
 e0LAeDxPwcaa9KOPopYb6Vo1IGT+1gz/ZAymI+nHGD9v5CefsI/9a62ncDct+/eP/GKKxxCupbW
 bo2WH1jK1O/Bj5YcpKvYLW96OgwbIpy/rutrH6Qtqb5XT9U/3yd7JDRi8tOPIg2JHglVY7g6aH7
 kG6BtBfPLTZ7GhvuuSd4NczjaDAJe5MVpCmEAeffygqKpDOuCn//zkjsMMsY07BENogFSiEM6+8
 WaAArcwbxDwv89U73P7b4DQlFzxhP8aaCIreqHU8NqJ8dmTE
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-23 13:12 +0100, Niklas Cassel wrote:
> PCIE_LINK_REQ_RST_NOT_INT is set by smlh_req_rst_not, which according to
> the RK3568 TRM "is asserted after power-on reset until first link up".
> The bit is thus already pending when the driver unmasks the interrupt
> after resetting the controller, both in probe and in .reset_root_port(),
> so the interrupt fires as soon as it is unmasked, even though the link
> is up. Since each recovery resets the controller again, this results in
> an endless loop, as seen on a Quartz64 Model B (RK3566):
> 
>   pcieport 0000:00:00.0: Recovering Root Port due to Link Down
>   pcieport 0000:00:00.0: Root Port has been reset
>   pcieport 0000:00:00.0: AER: device recovery successful
>   pcieport 0000:00:00.0: Recovering Root Port due to Link Down
> 
> Clear the bit before unmasking the interrupt, and in .reset_root_port()
> only unmask it once the link is back up, like in probe. Also keep the
> interrupt masked while .reset_root_port() resets the controller, so the
> link down caused by the reset itself is not reported.
> 
> Fixes: b376b3ff9cb0 ("PCI: dw-rockchip: Implement .reset_root_port() and use for link down")
> Reported-by: James Le Cuirot <chewi@gentoo.org>
> Closes: https://lore.kernel.org/linux-pci/08cc96c5171fc969b074371692e6d95d46eba60b.camel@gentoo.org/
> Cc: stable@vger.kernel.org
> Signed-off-by: Niklas Cassel <cassel@kernel.org>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani


