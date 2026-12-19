Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797683165;
	b=FFGJt4ArOTzFCFgw97fjpwJ8ydLJaKx8jk5CsNwSb9KLsj47kX5mskeyCRy+WmtsXZRr
	 gk6xn+bf1l/LPzjbC3RQokKRNgQMZEhZG1EPozlxxoKETU3Q5JJPWIwVCmIof4WT3HQeG
	 nVlpinon/91g4Ed1ri3waz9kD6iH4LTzLlAoBvY+lEXHmKgHVEP0Q8hjfX/X2+VbJWlZF
	 KaqtwXj1tKP7VNcUgIQiAN2cEjsToKoelPN36M9bUMRRem5KyrGMw/s+jl/1WdqgGOTqn
	 sSbhr5oH1rLOXF7Trvtz46+kMB0wTywWc0AEgmg5yTotcThZSyz3WbdRjFtvdzAYg9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797683165;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=HiiCCRMxKMycroU9AIQZOxDCPAHFifwHB5WOF3nffWQ=;
	b=iOIBfSHWtV6kEyDn9M+Iy4WDCBTzeba+hWoqzFY/A6pFeyaztEbItZ2Wa5eNtEl1dG46
	 2XXOTINV04hhjqBYlhoPxq0cAbelNKiWIBeJ711mIrRHqNrLnvW5G2OXgCwadiouCmYeV
	 cyH45KjQWz5vUX6SvAIkemsUEahy1jaW62ZaLMVLpt7yIJrcJW7vu4Q6i43wIkOgImF8w
	 1VLaC6hMtGv6uamMH3gfD+KN2cLlk3mosBDk0BLAuMonTP6U5y0IwkXk0x+S7UT86O7f4
	 QOBhjxLthqtY4qiQvsvGdZEnmsmpVCK69+s9RWAmtuyTt1wc1WVVHqCM9j+SIfaKkXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8NmDzct;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44097606A32F;
	Sat, 19 Dec 2026 12:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8NmDzct
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3AF31F000D9;
	Sat, 19 Dec 2026 12:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797683164;
	bh=HiiCCRMxKMycroU9AIQZOxDCPAHFifwHB5WOF3nffWQ=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=k8NmDzctbWc9YHNuHBhuyy4SvmuSb5fsnYPGTrEJozOt7lbhYqoVlh5zfAhjmPs4a
	 EvLhOSt6owKSR+0N+VD7PSS/WLcLR9QXZV4j5ua7/Rh068n3+EpxtdsaIRNu4iEfuC
	 nW3sIzijsv90Sfs32/IAASuhdp77U2Xz//vmGDAnVJ6OqZokh1fGVho+mHdT/ThM7y
	 3wCr06u1+Em0R9F2ZLLOv+w/bLrO9vr3Vye5W/RdeUSjSU5/4YQncT2isCCokZF4eX
	 kRuqg1SN7l3mklUrU/Grb2CnUzYFceULGhTxq6pbXevBj6aT3Ydg9GVW+IFwkPEudB
	 UetqnJo/+vplQ==
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 19 Dec 2026 13:26:00 +0100
Message-Id: <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
Subject: Re: [RFC] vfio/vgsp: mediated vGPU driver for GSP-capable NVIDIA
 GPUs
Cc: "alex@shazbot.org" <alex@shazbot.org>, "jgg@nvidia.com"
 <jgg@nvidia.com>, "kevin.tian@intel.com" <kevin.tian@intel.com>,
 "kwankhede@nvidia.com" <kwankhede@nvidia.com>, "acourbot@nvidia.com"
 <acourbot@nvidia.com>, "airlied@redhat.com" <airlied@redhat.com>,
 "simona.vetter@ffwll.ch" <simona.vetter@ffwll.ch>, "aliceryhl@google.com"
 <aliceryhl@google.com>, "lyude.paul@maintainer.cc"
 <lyude.paul@maintainer.cc>, "bhelgaas@google.com" <bhelgaas@google.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "nova-gpu@lists.linux.dev"
 <nova-gpu@lists.linux.dev>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "nouveau@lists.freedesktop.org"
 <nouveau@lists.freedesktop.org>, "linux-pci@vger.kernel.org"
 <linux-pci@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
To: "Arthur Rasmusson" <arthur@vgpu.io>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io>
In-Reply-To: <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io>

On Sat Dec 19, 2026 at 9:27 AM CET, Arthur Rasmusson wrote:
> I am writing to gather early architectural feedback before preparing a
> patch series to upstream vgsp, a GPL-2.0 pure-C VFIO mediated device
> (mdev) host driver (proposed at drivers/vfio/pci/vgsp/) for GSP-capable
> NVIDIA GPUs (Turing TU10x and newer).

The Nova driver project provides the designated upstream solution for the
hardware and features described above.

As a general rule, the kernel does not accept duplicate efforts upstream [1=
].

Thanks,
Danilo

[1] https://docs.kernel.org/process/3.Early-stage.html#early-discussion
