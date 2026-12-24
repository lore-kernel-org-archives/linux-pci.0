Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099845;
	b=utU6e4Y8qFzCqcbypWlQ5UjemPkNuMdvdjCFj1KdM8viQ8SU9E0oplqNcL+dExUyWeBR
	 1Wtx0U2qEDau0pMkpyU7Xkko3GjLZgsDmFv8b3jJSpMqvvdWNF+BHVKbaipe/+T6MrLOA
	 z4nq3xHpaCbzvBbs41I5mNisugUevfHMMTspogzvm2cakNSq6laakjZIj0Ztt/XB70g7n
	 w5NWyNTRSrbcRnmzGBBRR2SK/Btm6J3s36FiheZDiYDYVntYWHLXMdh6+X+NjlcBVPTnR
	 Lpk7TSU4E6sn6OXr8dBS8qCrD61Hvf3nIqSZG14g1lKS2fds4o5uYAUkxKtFAV6397A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099845;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zUize4dcuE5Xilyx0k/EM10A+LkQPO2HSZi7hNaY6aU=;
	b=R6D2PbSTwRU7DhS88LA9qUyt2YeSZYoeJlRI1PyM2FzZURkDcLxHzvHiKVVuWmHk7LrH
	 LSEqf/Ai8ymeULQ39/WzwSCIWnJxsvYudwVNQl2x8WUXHKu9HRm/IZsjfqJBuy1vwC8MX
	 QUSkuv1CEUePgC324iuV3a0aItmxQZ92bP+Qk5J+bILAGHxE16yR5E2oIw8AWtFTNYWRi
	 6+zSuhgjKzvw92Ovn/EjEB8D4KqUnIix2E6Nd6wfEhPcBfekYPxioYvoYDsPEWAc/t6AT
	 /vds8QN4jzM4zdQPlswwMNtrWbRN9XxDSfG1v6QzzTBQaZJ8UPkt5iMFsGhsWmA/R4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYl9+UZf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE81606A31A
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 08:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYl9+UZf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6EBC1F000D9;
	Thu, 24 Dec 2026 08:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798099844;
	bh=zUize4dcuE5Xilyx0k/EM10A+LkQPO2HSZi7hNaY6aU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UYl9+UZfjjZLMG+ECGIezNUkCLl3/4wTEXhfSpb5NPezfVpw/fDMi1TI8LpZWoNrc
	 TlQLujmV628T/Vijyi/Z1SaomHrDT2Gs1sTeyK4DKKiN9z8sGZJSM/jiOaGRvoOFel
	 3Cs5yvRygT8X34yx8Lvo1dOzioi5tartoqF3OdrnmOwdFKDiTVotizfL2YSAbrU7qE
	 U6LXPejWj/3qgzMWLMIKN2AkaXsO7aRs8YERu39VGkekdq5GHEGcnlmjq8mFd7ofRX
	 Z1WaPDgndB+5f8C2EayclYHRs3y0ScmPxoPemLm4c+Fh9zK3i1lETXySraJ3tObJn+
	 QMJRyYFtWer6A==
Message-ID: <sashiko-outbox-287051@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: dwc-plat: Drop the unused platform_get_irq() code
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manivannan Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261224080623.21783-1-manivannan.sadhasivam@oss.qualcomm.com>
References: <20261224080623.21783-1-manivannan.sadhasivam@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 08:10:44 +0000

> From the initial commit onwards, this driver never used the IRQ index 1
> obtained via 'platform_get_irq(pdev, 1)'. It earlier used IRQ index 0, the
> 'msi' SPI interrupt, but that code got moved to the DWC core with commit
> 5bcb1757e637 ("PCI: dwc: Move MSI interrupt setup into DWC common code").
> Also, the DT binding for this platform mandates a minimum of only one IRQ
> ('msi'). So this code breaks the platforms that supply only one 'msi' IRQ
> like the ARM64 FPGA platform mentioned in the bug report, with the error
> below:
>=20
>   dw-pcie: error -ENXIO: IRQ index 1 not found
>=20
> Drop this unused code so the driver conforms to the binding.
>=20
> Fixes: 5a3aa2a8fae4 ("PCI: designware: Add driver for prototyping kits ba=
sed on ARC SDP")
> Reported-by: Enze Xie <enzexie86@gmail.com>
> Closes: https://lore.kernel.org/linux-pci/d1676e34-1c4a-4b10-92af-a98f2d9=
c6279@gmail.com
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224080623.2178=
3-1-manivannan.sadhasivam@oss.qualcomm.com?part=3D1
