Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048719;
	b=BlA3wYp1s8f5HqRGJORnavoIAGDpMNY1WO9bV2AuDHwhrC0md81xnPm+Tw195RL15G6K
	 c3jjKpJH4sK80HcUiOgMxB0eHaut+eswGxSTkw6/lbjKXtQ2nAmlTOlnMVcNVmfpWHlLv
	 JDAg1iMIpYugvh4PrEthRr0Zla3Xba83MrGlmn5XffbBjRWkYEBuhwUmgTWtoFf4Jt3DX
	 324UldSZQStORYYCxWwkUVxNgSaVw7dED/AJcQKz23OYYLfj3jq4bsEaoJk4ee3YE60KS
	 iWtGJ9xntRsikHKKIYGdvSqTz6FcrxH8hgQ6DNc6v7W7Juwjj0oW2UXa0x9VwVyfJug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048719;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZZJZBj9bWBfOS0/Nrjcy53tNTyjaFhYzzkEW2GK+9vY=;
	b=DuzRZUnHZpLMM/cKSPiX+at0vKkEPt1/t5zhbKgVn17lBZ2Oj3ri22bChScECKIzeXAP
	 Ii2CwlHvyQSJg9qNKnJALwvsP/rkExygPYvseEmvJFUlTObyvMgLuwvredQdEXC4p5b/q
	 FK9Lf1nQd4XRyIhfCGSxJqdsSgSbJNCmXxb0Nwgn1JAsR4nKMBgevGpT0J2pD/meM+1/2
	 5rd+YhzQNJPjoGPt8yged4ZUE1a6RCJcSLW4IucqKf/6K1Ing7mnh4xItYhebnRYgYYjX
	 BJ6f7Ri7Ywa5wOSoN3BZE1DtXRI7nRnyichat2+8gvhZWwxs5dtTJ7eOZTYmY94RONw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opqRYC8V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0604606A31A
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 04:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opqRYC8V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 203A11F01562;
	Sat, 12 Dec 2026 04:11:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797048719;
	bh=ZZJZBj9bWBfOS0/Nrjcy53tNTyjaFhYzzkEW2GK+9vY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=opqRYC8VHoEJTupgQ+C6gSiEsA8TuKuHkNLJpFu3i/SiniEbkTvDghPcjuKfAOFgc
	 QZpQSYWnoqz3Z4KC0rbUfDW7UsM9BF3V9fc088GeqRVGjmqeGEh9ZDLd+VK3D9RHFY
	 PkkOKv0i6jI5vVVlit6wuaI6/KVlEeUaUOnphXj3ffnbO7PDSBJuF63BFeLDakxTAE
	 +6yYMX8AePOSunplI+cguPGtY8r4PwN4rUh1jyBUsIfEqigJ0OK4Lwhya5QRCU77uE
	 slpe1hY4moene76C7kUIfFMhXb+4ElE6nF23w1qgVmtIYWzBOhq2LnVEYo4uzkwTfy
	 O5BX0ToPCruaQ==
Message-ID: <sashiko-outbox-264988@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: Skip MPS/MRRS bus walk for PCIE_BUS_TUNE_OFF
 mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Feng Tang" <feng.tang@linux.alibaba.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261212040754.54389-1-feng.tang@linux.alibaba.com>
References: <20261212040754.54389-1-feng.tang@linux.alibaba.com>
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
Date: Sat, 12 Dec 2026 04:11:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: commit message cites stale pre-rebase hash 07558df913a0
--

commit 3851b3a2886ee0f4abb5ffcad7327d7de1e258ec
Author: Feng Tang <feng.tang@linux.alibaba.com>

PCI: Skip MPS/MRRS bus walk for PCIE_BUS_TUNE_OFF mode

This commit returns early from pcie_bus_configure_settings() when
pcie_bus_config is PCIE_BUS_TUNE_OFF and removes the redundant
PCIE_BUS_TUNE_OFF and PCIE_BUS_DEFAULT checks from pcie_bus_configure_set().

> As commit 07558df913a0 ("PCI: Configure Root Port MPS after scanning its
> hierarchy") handles DEFAULT mode inside pcie_bus_configure_settings()
> already, remove the check for it too.

[Severity: Low]
As reported by Priyank Rathod on v1 [1], should this reference commit
0fda29334ade ("PCI: Configure Root Port MPS after scanning its hierarchy")
instead?  After the rebase onto pci/enumeration, the cited pre-rebase hash
is no longer an ancestor in git history.

[1] https://lore.kernel.org/r/20261211224352.638659-1-rathodpriyank@google.=
com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212040754.5438=
9-1-feng.tang@linux.alibaba.com?part=3D1
