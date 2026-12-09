Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835371;
	b=d9m9E4F1pNLXaUT65bSfJdAkYmgM2z4m4SbN9cMB5A/HzIWiDoqrr51h+tX5XqKteBqB
	 pjlDieVpIpEQq4hccTcbHVGdN1Qa9O3wPR7Z1N4HaRt+/5ik3p7tOjrdoLUPpi6sItYiV
	 DJRvGs3kb/sOn4Hz/tOrDBzDuo6YHwlaWbHHORK+giUk8AOffmH85QQMOfGpTQtj5p32G
	 iPBbszxZaMXMQD7+KFf3w2ciERqCGMN5L+JTS45gyRQvvsEYs1dHwzXVhuEOt0xFDunqR
	 Hkf3RkRBnqXmsURghrAMUGZR+ASRb27dV870qq/tD88ZFDwq1xl2xujmh27s1Tz3+OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835371;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=HnFHWFZUFnemfZR43L0NjwF+twHozSxVfzU1MzPum8E=;
	b=DaTp93RTSf2uXrQ/xpRakGV+zq4W2iVJ8lOq9B8cIFlku4X3Uc7+SsYYgLGr1KEaJvLh
	 +4FsckbVEs56mdeFdjzCF5f+dgYIPDHdAfJ3oVMxQM5ArC2AXB/WtTgWX6K7rU3Q94qTl
	 4kv7GFq6Z4qi80+dm2XUZFmKrs/jRPrVbQhNBJ4dmdJDXxNHenqOPSS+wSRmhhjowIAJ4
	 lxnPbCxJFMXeCtfxcbgmrt3PIezD9VtPJ2OuXECdjCFsuHuFSo69H6AoF9yi0JpcpW8mn
	 YXrHMapDCrp2zYcgb06IS7MW3MosJ47A992srXa/Ir9rXVlLTDtXvJPeaAVtaEPtATg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC72606A684
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 16:56:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B99C41F0092B;
	Wed,  9 Dec 2026 16:56:07 +0000 (UTC)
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
Subject: Re: [PATCH] PCI: uniphier: Tear down legacy interrupts on host
 removal
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: hayashi.kunihiko@socionext.com, lpieralisi@kernel.org, 
 kwilczynski@kernel.org, mani@kernel.org, bhelgaas@google.com, 
 mhiramat@kernel.org, p.zabel@pengutronix.de, robh@kernel.org, 
 linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261130-7242f82796-u44-0@mail.sdu.edu.cn>
References: <20261130-7242f82796-u44-0@mail.sdu.edu.cn>
Date: Wed, 09 Dec 2026 22:26:03 +0530
Message-Id: <179683536385.82809.1150165211496527075.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=495;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=JE3Fa84WntYkJIB6OLiVN0oFtgeziVq2SxTJ/bmLbO0=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGYgm8aW0ybMdERT0JwtBWFSyocDLV10yVNNgt
 VUz9VvYgBSJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxmIJgAKCRBVnxHm/pHO
 9cgoB/45byKz+jH/M8xUO8HUbU4mJQLxgYISkvUEPJTEmIts9cU0ZI8W0hgYtxe/Nh4uYCoq4aP
 D/T348uFvCR/N98k9mtFXTCDDjWzEN/80Ijhsx2eGtdOqorqf2DKsb3dlwV5kAebkcTJs97b0I3
 UMQZfiUVB+ARetPxHrXe/gRo+yi3bLHAyQ9MaQTgfF0yx2G6zGiXmk5SLkTo9w2vGn4K3nIWFlw
 NvTSnX+Irhi63CB3+FuhzA83rDv7zEHiYUc0Bt4DuhOACCo04wPd+/E0QObdrfdhBKj4WVYtRw7
 BCrQXfRC27astJpMxb76qVSztun3yWEJWGqROebtNkjWlXkA
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-30 00:30 +0800, Guangshuo Li wrote:
> The host driver leaves its chained handler and INTx domain installed
> when host initialization fails or the driver is removed. Detach the
> handler and release the interrupt mappings in the host deinit callback.
> On removal, stop the root bus before releasing the controller resources.
> 

Sorry, this is not recommended. Please see the NOTE section:
https://docs.kernel.org/PCI/controller/pci-controller-drivers.html#remove

- Mani


