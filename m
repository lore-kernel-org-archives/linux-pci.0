Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376440;
	b=e35bxIWoXxB6X/RuOxT7AfxfW7vhXyoT561l2mJbSNwjza7B29Gwc8Famql7ZIlmnXIH
	 undDjr7Cs10raKRV1rL2ocJ1EbhvOkXnukLUcqsbOJ6sy81cdxIxWIhCGLk4lZxWKw1XS
	 YInGFcLSIhH8MNldM7a2LF+7WR0LG0JwInAEBl7jVr0ifK81c/C6bJvJcxTr0GFnrtECH
	 FW8qGAXAWZaj27e7wCKIzabiWH4IbbRwcCNA/RBVxOeF8EYMpic8TP5/B/1R+6T45Vmq/
	 o3nCK1MfMIenxvQCMRbqGf+ozVIqyIJ36iwBhlBq5I9VbclXZaFJgybNQ6xha2vZBSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376440;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1iuLRuoFJKduMXQLOXM0Se+uXWWMNXU9vZUmhy+Yr0Y=;
	b=f9bnszgJKlyesuwLDzV0g59s6Cy4ooESsx8c25U3AMJiD0vEDlXKctftw1uUaTD5lOtd
	 leL4R31ttmgEdK8Ug9LOvwisIpgXRU07/fpxX2tgjXfFHWTiIoLNeYznjUk/kSAum3aGM
	 KGHio8miwirsyf8iNTZBrzxnwGrh7lM3Bg/pLyGb/I1D4OCFo9WeX8jg/GNEt9pGuHvs4
	 3KRji71rCPM+ieApk1t5iy/oC0Mo6ieZBQbIR36g1ai4NaURw4npAnL8TRhTE/iEsSOQI
	 o2cZKSBUq3ji0ksEgw/eMJc95sL1L13p0TJ37gsFrx+qgPRaFyWKjO6pHRqFShbufLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yd90KJNo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8916D606A324
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 23:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yd90KJNo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5134E1F01564;
	Tue, 15 Dec 2026 23:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376440;
	bh=1iuLRuoFJKduMXQLOXM0Se+uXWWMNXU9vZUmhy+Yr0Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yd90KJNohxUTr0xC4K5aBIsW3bSv5mX3Wq6uz0OGWnYLVU1vmB5UJFbsRh5Ued5yi
	 dtM7Iin/zIsSlZcbsmvGbcjfufHprC1Er4fT7B+SATY+8NQyZf/c43YJoJt3ij7ybp
	 9C3/1XWewuH0ViMG7MOJXNCgJXHB8KYWnKU9hfwe2aeRu7M653cuoCNXv5YcvPB8Xx
	 ZCNd/fDY1avJ1HEhm6O6ZyI3MzUctY+oyAKZKbqDVTK3V4FB7yR5Hzf+EYAa8TKgQq
	 cgdZw9g5k3zVW58YVmFJ64zQc07xQ/rbRJjK/Gns7rJzD2tXXR1MndsdSDeNuR7v7P
	 UeZd3mWaAKaRg==
Message-ID: <sashiko-outbox-271575@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/7] PCI: meson: add PCIe support for the Amlogic T7
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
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
Date: Tue, 15 Dec 2026 23:13:59 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1-3: no issues found.
- Patch 4 ("dt-bindings: PCI: amlogic,axg-pcie: add T7"): 2 potential
  issues (2 Low)
- Patch 5 ("PCI: meson: add T7 support"): 3 potential issues (2 Medium,
  1 Low)
- Patch 6 ("arm64: dts: amlogic: t7: add the PCIe A controller"): 3
  potential issues (1 High, 2 Medium)
- Patch 7 ("arm64: dts: amlogic: t7: khadas-vim4: enable the M.2..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 4-7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215230037.4602=
15-1-tanure@linux.com
