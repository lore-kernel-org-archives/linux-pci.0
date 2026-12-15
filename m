Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338275;
	b=XmFGDFr+Jhm2d5Ma3Z9Zj4QFb4a3caqTMdE5gG7dgegr4Oabbd0O71C6qm+DyYiCUHx1
	 QKThBz9Ib6wc3l4hjQ3LjkO01gbNLzK0qY088zI/ZLuSsZ1HSWwvh+iFGMN+lJ2pIA+wQ
	 GGgnV9Pva1UK3CXqUrCdXb5UBIFoJ9164w4vT27IqrYSjSBNWFza7vaqwxSKdiCcP3ec6
	 0K8fEAyB4Z/mZAYvdVjak6jGN86obCG5VwP5R//6nfyynXSEPvxqQAjG5nTmeo9ks0YnC
	 1oi0LXbq466Zr6iNGNgt9lHEk+Jp3Hj06e3tTZA//2coXSJoJJbpe/JAGyE4i0/n9ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338275;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=36yioKchH6eOFcGcLuy0bE3YD7gYcF7evYdviQLHRbg=;
	b=wBFXJOI+fpJ3tbxWvgqTmNsqynKfD8jHyG9VSCGwwdUCywZpe6MIDjP6gbSEKlsd0CE8
	 r2ebjdqdKF2s/CU9pjlPa6pHVD6/YoSKPNVtoWyGFqrhUhxWxS43Gh/NEyxfQJPfcST9d
	 p3biCUueilBiF7VkwS+Vgq96Fmmu/Mq1ue00VxPL40ii3ywRqwMQnk8OqOapsqXofwSNP
	 0mKs4fHSAIGwTi2xdLLmKG/xJm93U2dTnV8hjcnME4f4FtB8SWB7vQjzbeEM5Yhk9GkBX
	 OjP1eLvw1Ov95Csdrp9hRHrY8Vi+YwrYw41OjrmyXLIT/DoeZym1WS2ch4AZ7Lsi5Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hgb12QJr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1B6606A326;
	Tue, 15 Dec 2026 12:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hgb12QJr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E2C01F01567;
	Tue, 15 Dec 2026 12:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338274;
	bh=36yioKchH6eOFcGcLuy0bE3YD7gYcF7evYdviQLHRbg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Hgb12QJrRBgxXnQaUU1swXQYGaANrxQKGgQsl8+x+oRgc/rYgo0yYkVSAustq0VNQ
	 SGATnu9KncVeyr2qtBnTx5jyK5oQ6zoafvPZImIQ4UgV9LY8yPHK++/+PPmo1pMmZK
	 qZnOvQYKA6qnNT/LX15eO516I9d+b2URGCKlOm1ZEDIRgTiZmroOr8UkBW1Nowv5Wd
	 /RkrtwxeQ5H70fTHXadn8aJpVyxq+yb/OM0YYclydtH1M/JbbSNWj38b4hFxVc1DIw
	 sFLGoxrrFMW0aJ8ul6ov0vX/pgLgWs/wTJkDVEyUqf0NrMVBn8kptx9eN1DepgubxU
	 QaIp3w7n0SS+Q==
From: Vinod Koul <vkoul@kernel.org>
To: linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org, 
 dmaengine@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>, 
 Logan Gunthorpe <logang@deltatee.com>
Cc: Frank Li <Frank.li@nxp.com>, Kelvin Cao <kelvin.cao@microchip.com>
In-Reply-To: <20261103170033.471034-1-logang@deltatee.com>
References: <20261103170033.471034-1-logang@deltatee.com>
Subject: Re: [PATCH 0/2] More switchtec device IDs
Message-Id: <179733827188.276377.8279442563344514766.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:07:51 +0530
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
X-Mailer: b4 0.14.3


On Tue, 03 Nov 2026 11:00:31 -0600, Logan Gunthorpe wrote:
> These patches add some missing device IDs to the PCI quirk and the
> dmaengine driver. The same device ID was added to the main PCI driver
> back in commit 5e6c21c56998 ("PCI: switchtec: Add Gen6 Device IDs").
> 
> As, like last time, these patches touch both the PCI and
> the dmaengine tree so I'll humbly suggest that they
> go through the PCI tree again.
> 
> [...]

Applied, thanks!

[1/2] dmaengine: switchtec-dma: Add Gen6 secure device IDs
      commit: dc7738e34f33bf2b9388004b2ae86ca87a2e0c6d
[2/2] PCI: switchtec: Add Gen6 secure switches to NTB DMA alias quirk
      (no commit info)

Best regards,
-- 
~Vinod


