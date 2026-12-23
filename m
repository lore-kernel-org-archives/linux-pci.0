Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988906;
	b=Mb6annXk6vwn0dHGgsM3bHEgYz2mgpjPNV88Fs03C/yGGlQVmaSHEyCeDdXBwvWpS5kH
	 v62n3x/F0ebPHyaQfoUxtZqeTebFqp6i7jpzKOuL42xzYu8uq7JFokuVyOXtnEfkCBP3a
	 fsyXbdkNZhER6/zA5MM6QjirdR6VAE5axYvQquxVcreUdD+rwZZmDSesbx7BQsgC2zAq4
	 0FN77uHiB2HYkVR1FymZx4OXON4Hdrq9PAVCEHkAMFkVzfQ+rT+x15EhcCFH0tmwpZhkw
	 c99zfEO1wyrBWtxSuiOlHw4IU4BZ1WCmf06IfKL0On5DNZ+sI/ULAcnJNskpF625xzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988906;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=CjFaNxFmJfQyEvpJNuZdlREQ3lwWcTCENuEjSSp3cjM=;
	b=d2Qqp2n0/6yhsI8J4L/Nfa+g4pmPCQ8Wi81yzkkS06KKC9Po1Vz8kUNpQGPLyK67dUqY
	 ZARrFKiiB0MDibwOQRehKdy3xyFIJ2P4w0caFygNsxAAWITytyA5aFPhfQ9A6YGYyIaZ/
	 M3wPKNbmLvu0NGcDkQXwmVe5Sj+0zVJjE+K/Vl++HWJ/noP6cVmccuofwEUiUlKzxQoCf
	 3IoruxTCjxa22AoZEyXLiC9PQ0Zs6Kqtp7xFqUzIb08LWO5j/ZX02GkX5Lf5imbKU2IFy
	 f/JES1sUXlqZjsSoAr86H9z0Esc0s8l5qk/JP3K96RBNWF7bNZd0fqbS6aCM/3CFA0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2qcd3h8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94608606A31A;
	Wed, 23 Dec 2026 01:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2qcd3h8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09A911F000D9;
	Wed, 23 Dec 2026 01:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988906;
	bh=CjFaNxFmJfQyEvpJNuZdlREQ3lwWcTCENuEjSSp3cjM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Q2qcd3h8eJT0I7rqJPACmAJVc4IrLMnwR38E1FBz5NHMqGDwqgzXt1Kqr/wdENRPJ
	 sGfLGKPOMOujrrt27LwxFARBaL+yxF6W1bjKnVq1gLiznbJmo5CCmxzQIjF8YOiDf0
	 QKHmSFjjbmbAaN9TPayTOR3bycbGpBpHnTGD7tShzEzw6RLBqtBMZSm8ATK9Fwh8jG
	 Lv0qdXF2WpF8AackivSokF+KTbws+p0RY04tBa02PiPaf7XX4okwHuvlcsX4Ecs8Ap
	 8o/sRxykQJCd7QQYmku4X2cnUt3NBiK/U69tP+6cc56q17bWUNmMZpuc5McQQNNCL5
	 Je0czAJ4sxE3A==
Date: Tue, 22 Dec 2026 17:21:44 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Yuho Choi <oss.patchbox@gmail.com>
cc: Juergen Gross <jgross@suse.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, 
    Bjorn Helgaas <bhelgaas@google.com>, xen-devel@lists.xenproject.org, 
    linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xen/pcifront: Cancel the AER work after unbinding the
 event channel
In-Reply-To: <20261222012334.1125418-2-oss.patchbox@gmail.com>
Message-ID: <e238cca3-87e0-35b7-7a92-d9790cb6adcf@kernel.org>
References: <20261222012334.1125418-2-oss.patchbox@gmail.com>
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

On Tue, 22 Dec 2026, Yuho Choi wrote:
> free_pdev() cancels op_work before it unbinds the event channel. A
> backend event that arrives in between makes pcifront_handler_aer()
> queue the work again, and the work then runs after pdev and the shared
> info page have been freed.
> 
> Cancel the work after unbind_from_irqhandler(), when nothing can queue
> it any more.
> 
> Fixes: 956a9202cd12 ("xen-pcifront: Xen PCI frontend driver.")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

