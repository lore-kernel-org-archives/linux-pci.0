Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829650;
	b=HPuoFUqgBkVdpDHbkNA2C7IYvehcyGh53qXvjIa+NqJLLI14waLIXNEYnNrwT35vSHsY
	 UimNDWZuKIkTim3CNpkkders8uOj+VPZsXYd0pU3GUASS/zPoELs+qfswSwYGs1o0iRT2
	 /yXeeBudMYujUHoNKCga66ZBL3Oc9LSxkPe3QGULZB45wkQruQbBYQ/D0LNMIrYv3XYdE
	 zaxFhLtREHRoju/+5fdciSf531/tLDD4T0DCzOz6+4xzgtS3VM4Ay0OFE+faS+Gw/fRfW
	 0TMJNvayY8r9iC7n3bo21nJZy5lBAbQcJkUo2kD5ehxF3PAXy5BwJic9E2MnQ+pNL2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829650;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=7otzRCoNKdrnB+HC1OyNLvtf5l/KdD5RHQXeb1fcwts=;
	b=X09Iv5BvFkqXMECDlhcpU371obDoWgVh/9/bpc2SLU1yvb7ohKc6sq/cephXak8OkVDH
	 Gz4UqKB7GC1BtS5l/icqGeTAcjZCp4Axq86RHuQ1cuHgjmLPAfOipgr9G7/aXX2N40KKJ
	 MCHtyIUI5vXTKqnqvvCNm/l5RnIfo4pGEwy6rwN8FoB7CAr3EfmnpqgUQHGFZJdGBYH4C
	 subt/po4MTwRo5OGGiE+OSXNR7ApUSwHcgNUINvhTVd9XLdkDRoWV8FvwuG5u6DN41VIa
	 E3bwiRpbx9/OCrCGcutwHHcxTf1mELG6CK1QX72IG+CjYrRVST2FRPfIKI7TDBwZeoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdY83edL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D3B3606A32D;
	Wed,  9 Dec 2026 15:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdY83edL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B3741F0092B;
	Wed,  9 Dec 2026 15:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829649;
	bh=7otzRCoNKdrnB+HC1OyNLvtf5l/KdD5RHQXeb1fcwts=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=IdY83edLCnw41XOihsNoK5F508qGDF1SCA5eNCjbarG+RDx8vqC0DtWz8c83FGI4P
	 iXlwDBIVY92vpvrwctJ/xDqWqYufP8QapjD4OsPaQWLz1hFjk1aSd0e/y1CyLG53xL
	 90032C7kjY4IPxDgzVTXnhzLakI6R8p+glJRcBOBMgqN6i+k1JYO2riHviq5rIqRGI
	 MbY5JYc9TXOSX2awuUSvrkRmxDfypRUAXvCCCmzKvC01mIH8PDJXd2SEgDWhrUqhiO
	 DHFT3s09pOGLiOpl1MmZtTWHEq+/sWM1+0rYfppXRfzErdmZH92nNZCPJ2aigNVHJV
	 +dJHfq1pOICSA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
 Hongyan Xu <getshell@seu.edu.cn>
Cc: Marc Zyngier <maz@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=E9=91=B9=E5=8D=BBki?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <179474326811.103840.15695658964160156282@seu.edu.cn>
References: <179474326811.103840.15695658964160156282@seu.edu.cn>
Subject: Re: [PATCH v2] PCI: apple: Prevent module unloading without IRQ
 teardown
Message-Id: <179682964573.650866.18009482246295701519.b4-ty@b4>
Date: Wed, 09 Dec 2026 20:50:45 +0530
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0


On Sun, 15 Nov 2026 19:47:48 +0800, Hongyan Xu wrote:
> The driver suppresses userspace bind attributes but still registers
> a module exit callback. Unloading it leaves the PCI hierarchy and
> unmanaged IRQ domains and handlers referring to released resources
> and unloaded driver code. Removing only the root bus does not make
> the remaining IRQ state safe.
> 
> Register the driver without an exit callback so a normally loaded
> module cannot be unloaded. This follows the maintainer's suggested
> first step while complete controller removal remains unsupported.
> Keep the tristate option, so loading the driver as a module remains
> possible. This change addresses module unload, not dynamic removal
> of the platform device or existing probe-error cleanup.
> 
> [...]

Applied, thanks!

[1/1] PCI: apple: Prevent module unloading without IRQ teardown
      (no commit info)

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


