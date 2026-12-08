Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710722;
	b=lnsa0thyc7QQ3KalDKwdPgfKFOC8TPP8bir/gNP3X03KKH2LCAkSb7oov5kG0wnn9/XK
	 C0ynypBdF0T8F50IOGL79H7rZqAuN1Rp4AlG7J+wt3O/Y16O0bLhtoyXSWQoCHkDxoE+X
	 wfp5sKOJwMUifl/Y3zoaGtUIYOenQ5xCytybVcqIWla6l0829Cx0xkVFSlYHgdEpiYYpN
	 r/PxgClca6rYVaW9zRjGdOu1YadGRDVLQhfgiP+gLo9nd0xy8HiDoEetTaLS0WGNGYaAT
	 YgitwXxtyXo/82N8q0DlWx+zKMleKAcRcirJQ0xC33yNLNif9UWTLjrS33AiaFI994g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710722;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=LDDtJ30iQvj9UwnfVApXp2WjCdJu7E6AOuNhfxkISww=;
	b=dRvVqGtStbHY+B/VT373tfNj/g++7ROuz/iy6lBjRSpW3+CADE0Xd4a7PaFJFPylZbTI
	 ioF0Ematj4xkoP3QaLrGmeyrT25OaPUyziec4mbAGaEWp55bcQgkm5qSs5DDybOshhteO
	 83w20Vy/jb0VhXj6iRp/PfZQwnGDG/yvOj+M9zQ/o3/npL4ycJ4ZKZdO0p5eVManluW5v
	 oGfpcaAsL4KQqzTFKlr97/k134kvwuxTOFNeU5FZctD5DPIu2ofhACyiY5R4d66bI7GpK
	 VCA9oZvyavYeqF3zjn8zxqeHzY0e2qEmrnZ7hjyeHOyiO/7VlNGJKsTZOcwSFz4wiJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=do2s4UwF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CBD606A31D;
	Tue,  8 Dec 2026 06:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=do2s4UwF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 746971F0092B;
	Tue,  8 Dec 2026 06:18:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796710722;
	bh=LDDtJ30iQvj9UwnfVApXp2WjCdJu7E6AOuNhfxkISww=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=do2s4UwFJKCk4VRvQ0usJPYW0rphY2aEK/gfJT6Y2cHDnpYNxQhHVqCULj540gzZv
	 Cz/BjbE2gzI+nvgoTpAY8Fl89nX2qSthvbZCIKLs/FBbgborKTgmwI7Ryzrwoizjws
	 PT9OREjOLLqeLUAcyd9PrqttIx9GjC1Chg7z5sOH0m+aUSgdlpmskUZpYIzYBhivfV
	 IlZd2s8qv0DjfnGHGhakeVspZaPWCFF2hgq6UJqVAHyn7PlitHnIHicedQ3Udf/7PJ
	 DO8Sy3gpIGpJ3n7HqQh/qCtx1kiXU/wfL2Z/abjqvG6e4HgqJ4GfLg+0V/BVeRJwAX
	 a4f6Z74Ef0hOg==
Date: Tue, 8 Dec 2026 11:48:34 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Alex Elder <elder@riscstar.com>
Cc: bhelgaas@google.com, robh@google.com, krzk+dt@kernel.org, 
	conor+dt@kernel.org, daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, 
	lorenzo.bianconi@oss.qualcomm.com, linux-pci@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] PCI: of: update endpoint ranges dynamically
Message-ID: <axehCAXfsI3j_eNP@debian>
References: <20261105212412.591931-1-elder@riscstar.com>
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
In-Reply-To: <20261105212412.591931-1-elder@riscstar.com>

On Thu, Nov 05, 2026 at 03:24:10PM -0600, Alex Elder wrote:
> This series fixes a bug in PCI devicetree handling code.
> 
> If a PCI endpoint function is represented in devicetree, and it
> implements a PCI endpoint bus, its ranges property must be created
> dynamically.  This is because the PCI function's BAR addresses are
> assigned during PCI enumeration, and a static ranges property cannot
> assume a particular static BAR address matches what was assigned.
> 
> The solution is to dynamically generate a ranges property for PCI
> functions defined in devicetree that implement a PCI endpoint bus.

Irrespective of the binding comment I made, this series looks good to me.
So FWIW,

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
