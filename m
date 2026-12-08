Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762001;
	b=w43DWOmvtskabDsifSupz/aHQW5fvM/PkppmT72S5wTG5FPCrTyCL71OqAtO2+nFT/oz
	 9SsI7UT37Qte08Y/sc2ObsPcakx2gMkaXA8KBYYbvUcfGQDRwjuQgVNdiWhQAawO+tDo0
	 oEOmfUWBx1xiXju2+rC0/FKUbncfwr+mGc4mKSVVGaKS16KRnLhSfsk9fR2L4G+rhWoof
	 uxnouykXIyihhKyTPPYUoXJs30WOUZr1ucxUyGUz+FoNZJYDkYAHLXfrVrWFLyjQoagZO
	 YzC4tjxkQ8p3yT6HdJHKRKAo1aNviF0986J15dxDZaX7bdyMpnmPipWiDDV23Vqe8Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762001;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+brp+LYm/ixo4DPPKM2HzgbbrXCTMZKeZqrUl7YcQhg=;
	b=aNGESGcZItEEr/mcrsb66gbBUMSaITNkrfSvMyx+BJbYCj7PxI9XnwR/Xu7Mi2dpCHPs
	 6biYFwR3E+3xD0qgBASMkwTNIzrTYQX1QVr3+VbmNCn+FrGFQBv9687/KHl/RcYAeKJOD
	 kUUriT4+NhsG3gvXkH1gGXUawFuqvBK3N0pO0GHzHyVqA47z4H2E5oGZId2xbpgG5nr9w
	 0oaAL4nsAgrNFW99mTLt0A7qA9XxtCFmRWW0YYv5MWbZhb8FmUoxd0tiZruenCupcgVtL
	 u2429qINMif5gRbDXwoTJI81SDteyaoEdje/pexj50umg5/DqWAznfjtU1FmO8S8sXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlfCp60V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF94606A32D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 20:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlfCp60V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DFF71F0092B;
	Tue,  8 Dec 2026 20:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762001;
	bh=+brp+LYm/ixo4DPPKM2HzgbbrXCTMZKeZqrUl7YcQhg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nlfCp60V0781Tb+XvEtUnG4ovF7YYHdfnZjuWWASvvxbzQdFWwN/LFjQVMG7qEVfO
	 sedNigqG/syooiCJEuF0RaptGXrebFwnupQKKXafD2kLsUDD/pxtjO6eaVrWfgDiQC
	 ueu7dgj7PtDS2ALGsVqqHaAyeyYiXltLHZBUwRK0OEla2sAeKUTHiZD6hZkU4Ys0g5
	 Zj5B8KVBpG5tbyM23umqBx8NEtL2WrP5NOTdoJ/MZ1KO2+jIrZIydeGGuuNSIUfl6T
	 hio5hRBoSmE8e5+CaiMMTQCf0Q57RGdbajc4CppzOc1O2tMrBgiissXSk+UHfLjdJS
	 w3k5/anf7ybng==
Message-ID: <sashiko-outbox-257423@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/7] PCI: rzg3s-host: Track the controller suspend
 state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Beznea" <claudiu.beznea@kernel.org>
Cc: linux-pci@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261208201605.4099948-2-claudiu.beznea@kernel.org>
References: <20261208201605.4099948-1-claudiu.beznea@kernel.org>
 <20261208201605.4099948-2-claudiu.beznea@kernel.org>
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
Date: Tue, 08 Dec 2026 20:33:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: rzg3s-host: missing Fixes trailer for bug-fix commit
--

commit 176a5cb9bcdae2725dc732669f8b2566f36c7192
Author: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

> PCI: rzg3s-host: Track the controller suspend state
>
> When rzg3s_pcie_resume_noirq() fails, its error path leaves the
> controller powered off, with the runtime PM usage count dropped, the
> reference clock disabled and the resets asserted. The PM core does not
> track resume failures, so it calls rzg3s_pcie_suspend_noirq() again on
> the next system suspend. This drops the runtime PM usage count a second
> time, triggering "Runtime PM usage count underflow!" and failing the
> suspend with -EINVAL. Had it not failed, the suspend path would also
> disable the reference clock and assert the shared resets again,
> unbalancing their reference counts.
>
> Add a flag to track whether the controller is suspended, set on a
> successful suspend and cleared only on a successful resume. This is a
> preparatory patch for the upcoming fixes, which use it to skip the
> suspend sequence and avoid unbalancing the refcounted resources.
>
> Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

[Severity: Low]
Although described as a preparatory patch, this change fixes the
double-suspend bug in rzg3s_pcie_suspend_noirq() introduced when the driver
was added, and later fixes in this series depend on host->suspended.  Should
this include:

  Fixes: 7ef502fb35b2 ("PCI: Add Renesas RZ/G3S host controller driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208201605.4099=
948-1-claudiu.beznea@kernel.org?part=3D1
