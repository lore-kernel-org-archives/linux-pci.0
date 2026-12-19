Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665346;
	b=OLraY7gPeFlfibLYMWnQMb5w34vk8c1JibPJwM6EBLouaQUDPiqdTr4jhZ3tGP5s/B5F
	 wBrlOSbbQrMkK0BQVLX2lShT3t8uGJSE7zK3MW1m4XV8PyRowtyUxFhRHNFM58Yi4MUIs
	 ME3eOF0RbBob4dvRNJAJUKWLmTgsVdcEGQ+OhEWu38bT+tm/sXrD3UfhX+IPjKUr/gWP4
	 TjJQ6dTGrgy6k2wVpyOr5TgQL9sODXw1KuQeQr6da/lzgO0Gt8vyxZMvSSx7VghIzuXaP
	 BAaTAeCsI0iNnHeG2oKS+kLGO4r38CcoC0QX2KJIQofQCSBVqakGvyYbRSTm7wAEzPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665346;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hrM1WqwwdUdNOCsUN5EofBE0WHm3Z63tEkhXYrQP2GY=;
	b=ZmSPNvmIV39LKAeJuq2sIp19OZ8Nnl/+pXWRdLRgpJbuFzDiH3efXgdSc9P4uWfaLM1N
	 iIt9mYa90WvvZsCDCU7PeFD9+ATneM6BecY/eNtsvjqGCHjlC3TOjV/IpkAIon71VEBO5
	 PmkjJuvCMLtDRj6yA2fd01QXSpfCowKkmjpR1WvDEHk5dCoKz31uvNTSBEdn2qhEwGiJH
	 dzs0jKj/KZppXSz8VT6fcS0/uO30MFGAe1mql9XSHvp78OA6V07FOYAns3KcSoTMzA07C
	 3I9R7WaLo3gGXLPloayUz4377ERrR4yozYMeF8Ne7X/72KlLBBNC7aeuxi+StyGnH8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuEPQyS2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF81606A33C
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 07:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuEPQyS2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 018541F000E8;
	Sat, 19 Dec 2026 07:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797665346;
	bh=hrM1WqwwdUdNOCsUN5EofBE0WHm3Z63tEkhXYrQP2GY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=PuEPQyS2Eb2BGZTDH1fXAhhFe5PWyuVNUHxSFlRoMsJINSP6tUoPi+4UFrogkfKTj
	 riu5jk/GWh9H9IIbMfs/UqmooRoE3iCuDJ8CIeeLQkIIMeWWdPD6Q1FbrZUKogFgTj
	 J/c/VsIYpFjWtadhWJXqFZ7LUW066rluvLDbosQoO2wWrHyPFsovUwQ0PNee65S4GU
	 f9E+QibSoaQx/NC2b/4pmgwF4FbPP3ordWS5WolUJk2HeOAmxgcWTzI/aso5NFK41x
	 ZpHLL/KxLoVV9jcgmy6NffbaG8f33Tt3rUrNpo751H2nVtRByGFlHcwGzC2JrAa5dw
	 /VwTj6t2vxWGQ==
Message-ID: <sashiko-outbox-279183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/9] PCI: Enable 10-Bit Tag support for PCIe Endpoints
 and VFs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpaC1DaGllbihDQykgQ2hpZW4=?= <cchihchien@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261218072840.122022-1-cchihchien@google.com>
References: <20261218072840.122022-1-cchihchien@google.com>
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
Date: Sat, 19 Dec 2026 07:29:05 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 2, 3, and 8: no issues found.
- Patch 1 ("PCI: Use cached devcap in more places"): 1 potential issue
  (1 Low)
- Patch 4 ("PCI: Add helpers for PCIe Tag capabilities and enabl..."): 8
  potential issues (3 Medium, 5 Low)
- Patch 5 ("PCI/P2PDMA: Check PCIe Tag compatibility"): 4 potential
  issues (1 High, 3 Medium)
- Patch 6 ("PCI: Enable 10-Bit Tag support for PCIe Endpoints"): 3
  potential issues (1 Medium, 2 Low)
- Patch 7 ("PCI/IOV: Enable 10-Bit Tag support for PCIe VFs"): 2
  potential issues (2 Low)
- Patch 9 ("PCI: pciehp: Clear 10-Bit Tag Requester Enable on re..."): 5
  potential issues (3 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 1, 4-7,
and 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218072840.1220=
22-1-cchihchien@google.com
