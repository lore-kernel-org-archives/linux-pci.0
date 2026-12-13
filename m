Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180225;
	b=TkK9/s+QjReeAtBgkuZDCW7tCZ+Vsrm2I+VYE4GRoO7D1x1XGBfgrVI/ye4b2nE5a0D4
	 NIPb/eYmB6f3YyDh5WVvfTDPgPFIfV2CwSZrUhzbn/+iEU+RlHdTMkSJGLIwMV8x40vai
	 pQMucAz4hF3rUB/f0Ov2sTq+QNsY9tnAVH25GAvixvB5qkL3nhR8iKlX1WkAYid8gpPOh
	 zNlDTI+2z1st6YtdRPsNR0eibCJd89IfXZIxl96vavF79F3IvUn/oxnyepvC20iLE+S5y
	 D1vsglv3LRTygunnIJmKt7mrzoGcWL8nNzNKvg4qfw5dwuEz18blQdHk8yYxifAtZHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180225;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xyS7H/iHeXECO8hvWwcBgLImsPXmHpQd/1HEyWf1KLc=;
	b=Ai7wM/bmyrbnwZvWucsAlmsX7eWiEv1KL0nLkmZx+wnzj+KrkMd+zWB/dyj9NtPJhbfk
	 U5c7bqXIJr1GMuO8AivTeuunT3C9DEOjD34ktjozJSnflpTUM0QUMr6uk3fErrlmW2zdt
	 bBZyyqFDdEPZrGMVUGG1p8cdB1vQECykAULN794KiQMKyaeUhlE18YhRByd8oAeoJETn8
	 C5bABGKGHgnpLj4CyDqwvGD6iBt9EWfU5aymhFCnQdg5FERvnQvMd/UEu4+m4XAeGO6wN
	 bKgThKC4HGSWmpqCs0cmIR5fxaonT80kUM3PEAxXygYRmGKTuoOwWf3C6sgh72aVTAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WgX19mXd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7AA606A31D
	for <linux-pci@vger.kernel.org>; Sun, 13 Dec 2026 16:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WgX19mXd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEA121F00936;
	Sun, 13 Dec 2026 16:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180224;
	bh=xyS7H/iHeXECO8hvWwcBgLImsPXmHpQd/1HEyWf1KLc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WgX19mXd34I2Er5ulaU/M32rOBv0HXxavBKKnJ6fEOemDaFxvxzJKybVvnRMPnwpa
	 4cxpWvPp7yxZkexVh5oQroAjMoEODqFWhd5Zl4ia/MF4pk1HnJFCAPgqt5HI2UcxXp
	 lPEClFAsWAJ7lu4BEfC6lCwEIal39hcDsmGmGKKtn4eU0NTEkS7w6fHJe2Nff1S7eG
	 b7u7PhJRvgiBRYilCnBlVb/pA+q6crWUNPauMP4vFYQT6Y1Lx4vHwFOJBQdd9jhG7j
	 /CxurApPZLY5vTvs8uwOGud8X+dYWaXbY9/Zx1Rsy2ye6ldqcyodhfIJ4e0cBMUsU3
	 VQshxBMRpbyDA==
Message-ID: <sashiko-outbox-266983@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/11] PCI: Fix IRQ domain, endpoint lifecycle,
 overflow, and teardown bugs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261213162627.3282537-1-lee@kernel.org>
References: <20261213162627.3282537-1-lee@kernel.org>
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
Date: Sun, 13 Dec 2026 16:43:43 +0000

Sashiko has finished reviewing this 11-patch series:

- Patches 1-7, 9, and 11: no issues found.
- Patch 8 ("PCI: dwc: Synchronise in-flight MSI handlers after c..."): 3
  potential issues (3 Medium)
- Patch 10 ("PCI: mediatek: Tear down port IRQs and domains on pr..."):
  1 potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 8 and 10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213162627.3282=
537-1-lee@kernel.org
