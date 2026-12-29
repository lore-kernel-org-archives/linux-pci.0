Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555958;
	b=ey+Bn1zipE6bn3bh+PW4qhcAqgc6RJdqOWVRRWFIa67xJrWQhSme4JUcVqtl2M9xfshZ
	 UReruqSb4fpBvse0iJbtFy26pVEsa/MR0UEnUWFDQIaGzfV55dE6HO6OpzCD9mo/gm+j1
	 /bkgYBBjegPRFoVU01J5C7byZJPZrPAU87u7lonbjvYiRf26gxbXEPWb8P+30F+QSKcD3
	 kXdApWGbRZAr+33njnGoyVgPhhEXFrmXo/eHaXB/kGoMeKzocOY0noM00rvnAThDbY2Nq
	 yfXsoB0/IfzjIIw0rmFh3qPq3pH+MOwFmqRY19dq9bo5mJYVtutsiaHkvvWNeaEVprg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555958;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=cWRNWoy7mX7dckf7PfZOVFrNyJ99yDKSJp8KxDiJmek=;
	b=BWxyF2qj6v2Wiwf87mf5rxpIoSNDJdLzlKooOgLoy1GLmZ46zE7nm7BQU3YIze8GcYpN
	 MNOwcoasGdWhq6qRcIHvgl0alDOoMCiq44JrdQkWQIerEEAEPAfvvBM6FBRuCOGEdReIF
	 a+cb9bsGGHRb3O9M5+FUlvgY728esEC33Q4J/X1qemRNWzHUjTOAsSXVqvD4z3r0MwQ30
	 LwpZkrghMG94wHUhbtFnzlSwysMPgd/jX9g4W5hDSLjmJ01QUiCl8tigtyRIJXjeFkEek
	 HModchyahRNQlMtU8AHUwX+IrtQhP9HX786BQIGkUYY7rJq/CfO4N9zdjK/tJAQRaXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EIswebmv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631C1606A31F;
	Tue, 29 Dec 2026 14:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EIswebmv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B605E1F000D9;
	Tue, 29 Dec 2026 14:52:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555958;
	bh=cWRNWoy7mX7dckf7PfZOVFrNyJ99yDKSJp8KxDiJmek=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EIswebmvYj4HfXGTc1kkLxtkN8AMixP9qx+ndbUUwN/k3fjXko+X0QMYTtN016js3
	 g/5ydRn6VpMsqgJSNOyXPJWsMkP3hRVs9bGzTMR/a7TO5iKiR83G0gjYaXQEeLSSNI
	 nTjgnZ/AtRDamv3eea472OIxj3POxtgMTjDthrSCxf3IOCp6GMVmhthlereDGmYWVi
	 6rH9zYPX/x+HoFXB2RFoQcrpaGB72s17IjAgbhq9LENQCN5oC+VJm4dluNVk6ftzor
	 hdf87h/BjpzBmwmLWESiRN0ONv820/gK1zFJ4at8kLvK3hWHs/V/mgyYlTnAsNt4zV
	 SdvA8Vdicm/SA==
Date: Tue, 29 Dec 2026 20:22:26 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>, 
	linux-pci@vger.kernel.org
Subject: Re: [PATCH v4 1/3] PCI: dwc: Add dw_pcie_unmask_msi() to restore
 chained MSI handlers
Message-ID: <azPFxgSIP0DBu2xJ@debian>
References: <20261222-pcie-controller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com>
 <20261222-pcie-controller-reset-v4-1-e95dc45e9ea2@oss.qualcomm.com>
 <sashiko-outbox-283228@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-283228@kernel.org>

On Mon, Dec 21, 2026 at 08:20:00PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] PCI: dwc: dw_pcie_unmask_msi() loops MAX_MSI_CTRLS instead of
>   num_ctrls
> - [Low] PCI: dwc: missing mask state tracking risks unbalanced
>   irq_chip_pm_get()/put()

Both look valid. But the API name dw_pcie_unmask_msi() is misleading. This API
(also its counterpart dw_pcie_mask_msi()) are not really masking/unmasking the
MSIs itself, but they are just attaching/detaching the chained MSI handlers.
I've sent a patch that renames dw_pcie_unmask_msi() to dw_pcie_detach_msi():
https://lore.kernel.org/linux-pci/20261229143646.47343-1-manivannan.sadhasivam@oss.qualcomm.com

You should rebase this series on top of that and rename this API to
dw_pcie_attach_msi().

Also, the concern raised in 'Medium' applies to dw_pcie_detach_msi() as well. So
I've submitted a patch to fix that as well:
https://lore.kernel.org/linux-pci/20261229145010.49253-1-manivannan.sadhasivam@oss.qualcomm.com

- Mani

-- 
மணிவண்ணன் சதாசிவம்
