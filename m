Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354864;
	b=P8JyW2vKeueQ+cJAD475QTyG68ygqZf20CwMot5duo1urs/3MIWiyMaaXfShh5jvgqoF
	 O/wJzZkIftDLE/zdLh1dO4g0Zc7MmxEl04Bv3hQFYNaJSU7MvlVEQERgpxBiAo0L6IEGW
	 UUjDYVC052j9dZcaGn4oGcj/CE1oWHjryEelD0gHUY+e2s4K/+Bh6JuI+LnI1PloVv8GS
	 HioeWIvMnE7fdVIYeUtX1dtzhfrPlO+DNsPbqVEkm6Fd+CR+3hs0GsBDacY6WBTj1T+Kx
	 OdyEL277V+Gpbuv1PReD+O+CbPAp7QYNozwWnmJiS1yjjVV4gaQP+50L4557SgwY3jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354864;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=kL2JHPRPONCAzoRBTU/Vq1D3bLxcvBZ/q/ElulpjNe4=;
	b=I6+z9XLJNeKlpkBGE3qCisxIHH0wLvNm1Nu0nO89tl7TLMQhO8zXRyUDrt1GD2K+VvDa
	 xfQrKTR60PfyarFhP6LB9nMVD+huG59n6AAsuqBK9cBl3/RTU6Vr31mrB/N3sLKZ7wV/Z
	 WvekECfsliIZHS3bPXFW2avlqrMXNUBrnmiTO36RSDc1ZLjGYlr7BnxIVp+iM8uLANSWO
	 tvt5raCNc82BFMl7d3b4UIKRHhwOeppNCXyq4hnpOlvbm8xUMOVlvEKhvwx30XehYY1/+
	 Ba7eFYkzNNZHmRybi1HsSMkv97tLEgu9bNoBrE7sQKUsByAFJPYTFzzxg79ThbFlAug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdojTDp+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F9C606A32F
	for <linux-pci@vger.kernel.org>; Fri,  4 Dec 2026 03:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdojTDp+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C03C1F000CE;
	Fri,  4 Dec 2026 03:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796354863;
	bh=kL2JHPRPONCAzoRBTU/Vq1D3bLxcvBZ/q/ElulpjNe4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PdojTDp+e3/EaJKFXzhJpaPAA5ruDERUyNEA9ZHdVwSuSZFMIYotCs+2DQtcHbdZ8
	 YuGGl8AvWBlLOxGKomsZmva2zlI4yH4DxrZ1YyOCX7kwldd8HBMqh+4rfhD0R8ZXat
	 KgaaJn34YbdLNz2H6W2q+/AxlujImq1rLmlCnzLp9Oodaed0vNd4xW8DXyu5HKunNv
	 pxjBDshOYcJQ3oITTo+Qy8HZg9GvUKwVHftdl09BwDBlDND1Rl/0bsGM+0BzPNSTNp
	 zPKoO0tamXvnbvMtli/H/kV0MLc5wMDl9Lbh3c5tegYTqZLAq3V0CqYbl9G6i3K7rb
	 koZX6jRdFfrcQ==
Message-ID: <sashiko-outbox-249048@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/5] Tegra264 GB10B boards the bus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mikko Perttunen" <mperttunen@nvidia.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261204-b4-t264-igpu-pci-v2-0-e36cd85f4778@nvidia.com>
References: <20261204-b4-t264-igpu-pci-v2-0-e36cd85f4778@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 03:27:43 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 5-patch series:

- Patch 1: no issues found.
- Patch 2 ("PCI/pwrctrl: Add the Tegra264 iGPU to the generic ma..."): 1
  potential issue (1 High)
- Patch 3 ("PCI: tegra264: Power endpoint devices before enumera..."): 3
  potential issues (3 Medium)
- Patch 4 ("arm64: tegra: Add node for the GB10B GPU on Tegra264"): 1
  potential issue (1 Low)
- Patch 5 ("arm64: tegra: Enable and mark the Tegra264 GPU PCIe..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2-5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-b4-t264-ig=
pu-pci-v2-0-e36cd85f4778@nvidia.com
