Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027812;
	b=217NOHG0auRUSJgLSiljnisNE79EJPZ9hX9BlGLOQs2MjBnE3oLnslAnkLhCiJc+a0u1
	 udEvO1y9rzQr/LzjFYKpllCC0xIbc/zNw4ovy8keJsF9/lYZJqzHk/YiIuucGl1p2OXp2
	 9YiV/3XD6FobJ/qBDUdCqmPH/sJAhM7RY+HWzQ2Pa/WB3P2BRha1juMVLMInndjlhm859
	 nDcv96OGvy0yg/mTO6CX5W+Q4ptEyazGJDCGGsF8aMwBq+sFxpF9YKKIK3SSkkhpsMF+z
	 hxd0LEMMRhmL8aKvFM+ORIsX+oh//2lGs9ewQVkhLybTd2oWoRHBx3jdrA7C7t84QkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027812;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=r2p0zduIIe7KfCeMsagPwNLduk7ZSAuyQBIW3U+ID+M=;
	b=Zq98L6Y1f8JQ6TDUauuOGc7VMm9bxakzj0s8oKb+XqklMrHzIbH7JogIbRKSDmnl6me4
	 EVU6unYT1PAdO6Pdzk0k7MVYoTGA34qtx+juaCEtb4kREa4rM4AG8imo89BW1pmMxDHvD
	 23HTGvxGF7cWIjMby7jWvsCwjcuQX/70Luf1jY17KpSRiYXp+dA+cG9sO3v6pNwSdWnsP
	 B3vmMuUaSKinCiWh/AmsRozG8OIibBr6baTvpxwdLphqKSMn/avNKeLeDOTqeUJoUQQJf
	 GhLcXzv9rFFViDY+qxIRQapBeyDsIOleLk6gIAeniDz3ZgWdu5fiGkP58gy5gY1xt2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdJWaMUI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DAD606A325;
	Fri, 11 Dec 2026 22:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdJWaMUI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C8381F01563;
	Fri, 11 Dec 2026 22:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027812;
	bh=r2p0zduIIe7KfCeMsagPwNLduk7ZSAuyQBIW3U+ID+M=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jdJWaMUITvJXxJqI9QIByCwFd/axei0gBgjmfsboladx0eTeGWuHMqNuNxVcel13k
	 W42cSiivI/HlooF29iPTNxXFBJ+ZwQK4lwVg+dMDkiYwdLjlpX42yybZN4wYNcNVrI
	 tW3pNh+jx6PfCfm/E/4szZUX39IhgJfwAlo1XPjogA2EqMsfaiFiBwltRdNCKkhfbV
	 fNwN4AFPH9qoPWZkwfQxIXeqlWd9jhTl0gUE5sLF//e7GXaOJeO/WhcWq2vF23hrkA
	 Vv3NLNU61oKMs3CYR7gRK3OlAyxBrXkgrryrcYNBWhobZcf55SkoqIU2tvT6wjZuuj
	 t+mw8WfN2zl3w==
Date: Fri, 11 Dec 2026 22:23:27 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Srirangan Madhavan <smadhavan@nvidia.com>
Cc: Alison Schofield <alison.schofield@intel.com>, Bjorn Helgaas
 <bhelgaas@google.com>, Dave Jiang <dave.jiang@intel.com>, Davidlohr Bueso
 <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>, Vishal Verma
 <vishal.l.verma@intel.com>, linux-cxl@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, Li Ming
 <ming.li@zohomail.com>, Joshua Machauer <machaujo@amazon.de>, Alex
 Williamson <alex.williamson@redhat.com>, vsethi@nvidia.com,
 alwilliamson@nvidia.com, Sai Yashwanth Reddy Kancherla
 <skancherla@nvidia.com>, Vishal Aslot <vaslot@nvidia.com>, Manish Honap
 <mhonap@nvidia.com>, Jiandi An <jan@nvidia.com>, Richard Cheng
 <icheng@nvidia.com>, linux-tegra@vger.kernel.org, Alejandro Lucero Palau
 <alejandro.lucero-palau@amd.com>
Subject: Re: [PATCH v18 08/19] cxl: Move cxl_rwsem into built-in code
Message-ID: <20261211222327.2faf1fe4@jic23-hlaptop>
In-Reply-To: <20261205041453.3946529-9-smadhavan@nvidia.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
	<20261205041453.3946529-9-smadhavan@nvidia.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat,  5 Dec 2026 04:14:42 +0000
Srirangan Madhavan <smadhavan@nvidia.com> wrote:

> Keep the region and DPA locks available to built-in CXL state management
> when cxl_core is modular.
> 
> Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>
> Reviewed-by: Richard Cheng <icheng@nvidia.com>
> Reviewed-by: Dave Jiang <dave.jiang@intel.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
