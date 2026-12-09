Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829680;
	b=VPyamdk5/qRxcHu1zjY4jhvOG8FdMNsFGEVo8ElyG4XN1yvaj7Vbg2rToOebGeZuUzk4
	 1QU0PvCwl0Qg3IFZUfENnuUtS5DxbDN+VbzHh/1WDrA1Oie4tpy3zjmpuLiPW+90fwWht
	 1CmMXU0gEedA1XrzGfnvKLbHVEVTIhwqxFIoYMa6BSbJmTpVF/m/bxJVsJbAjpWNB1BIn
	 hgXwrMeUHWR6N8QsL7ZdLLMsXt2JzTgPsNfn10xf40Kz5KAQXID07GJEpJWAPCTHTmqYd
	 2cGwwcLpqBI4aNicje+zRtvTlOdcio1RrfGn6nS93qYihjEPVtUtvS+Hode/rFDJ2+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829680;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=36YZDjCuPK0xKu2zNacq3psdAX13aHbWbSn3DZ5nlwM=;
	b=AXDNcU7AkmrOOFJ/w0XARwxXWks/llQ5jsumXukpQBuXeafHnF51U1hZc95FZFm6E4lU
	 Yo++8fMmzIdS/49OGgJdvwm5xMLGtL7gyblZ46pj/qKFl2PMgRekcVEvGX9Pn6kXa3PMR
	 PzFsgtq28VLE/kDPxVeoJKuqTUuzl3Jq1IEDst/TXnDsNltidsbaRFrvA2cxgyohrsj67
	 vuFgoLmhGnZt9+bRTE94SxVkfott5AnSJlNPRc+D0Rwl7YeJi0Yy8T8/vVQ/uTOkcx7Fm
	 CKrGl5l7Z+MEa96Sj9tbsJZTJ/zOTMgmr0hZzLq0fUYkBp5XcWcgdI+7xctwnhZ8c5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCiaMz7B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0903606A32D;
	Wed,  9 Dec 2026 15:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCiaMz7B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48AEE1F0092B;
	Wed,  9 Dec 2026 15:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829680;
	bh=36YZDjCuPK0xKu2zNacq3psdAX13aHbWbSn3DZ5nlwM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=WCiaMz7BfYJ/Lxos9hq2nKR6Xz5z5h2YLUzl33PlfRBc6sIXRLx1nckGZHIcK6eoV
	 hDfjic8+DiVLgozI4KGiQbEMb4ZTTIpXgFfkajFbId+rDncMDEFBIhu7uP+oXj3Yix
	 3HMFtwbLcrBPmJcO3bNIn49OGRWpnz5+1OQtQ1fQ5XkmpfDH2GJ82vpYTnN97ykYeh
	 Z6R5or/tmgKkXOzNTnLMXiPv2xTaNVgbZ9yHQK91atwpYM9fvcZASXiM3CPuLH4fik
	 RWBE4JBXEw8RKiwXQN6yzw51me/gPlVM7sWmBdVp7DeWrQyQZyN1r9YLrcBSFfEDpj
	 zLsUP3aXeuC6w==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Richard Zhu <hongxing.zhu@nxp.com>, 
 Lucas Stach <l.stach@pengutronix.de>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Rob Herring <robh@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, linux-pci@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261123124110.563397-1-stefan.ghetu@nxp.com>
References: <20261123124110.563397-1-stefan.ghetu@nxp.com>
Subject: Re: [PATCH] PCI: imx6: Use dev_err_probe() when parsing Root Port
 nodes
Message-Id: <179682967483.651011.10934402957737964715.b4-ty@b4>
Date: Wed, 09 Dec 2026 20:51:14 +0530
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


On Mon, 23 Nov 2026 14:41:10 +0200, Stefan Ghetu wrote:
> pci_host_common_parse_ports() returns -EPROBE_DEFER when the PERST#
> GPIO of a Root Port node is provided by a GPIO controller that has not
> probed yet, e.g. an I2C GPIO expander. imx_pcie_host_init() logs this
> at error level on every probe attempt:
> 
>   imx6q-pcie 4c300000.pcie: Failed to parse Root Port nodes: -517
> 
> [...]

Applied, thanks!

[1/1] PCI: imx6: Use dev_err_probe() when parsing Root Port nodes
      (no commit info)

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


